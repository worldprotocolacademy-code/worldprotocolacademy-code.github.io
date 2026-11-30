#!/usr/bin/env python3
"""Private durable review queue. Not an authenticated publisher or delivery receipt ledger."""
import argparse
import hashlib
import json
import os
import re
import sqlite3
from datetime import date, datetime, timezone
from pathlib import Path
from zoneinfo import ZoneInfo

ROOT = Path(__file__).resolve().parents[2]
SCHEMA = """
CREATE TABLE IF NOT EXISTS editions (
  edition TEXT PRIMARY KEY, current_revision TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS revisions (
  edition TEXT NOT NULL REFERENCES editions(edition),
  revision TEXT NOT NULL, payload_sha256 TEXT NOT NULL,
  payload TEXT NOT NULL, created_at TEXT NOT NULL,
  PRIMARY KEY(edition, revision)
);
CREATE TABLE IF NOT EXISTS drafts (
  delivery_key TEXT NOT NULL, edition TEXT NOT NULL, revision TEXT NOT NULL,
  channel TEXT NOT NULL, language TEXT NOT NULL,
  state TEXT NOT NULL CHECK(state IN ('REVIEW_PENDING','SUPERSEDED')),
  PRIMARY KEY(delivery_key, revision),
  FOREIGN KEY(edition, revision) REFERENCES revisions(edition, revision)
);
CREATE UNIQUE INDEX IF NOT EXISTS one_pending_revision_per_delivery_key
ON drafts(delivery_key) WHERE state = 'REVIEW_PENDING';
CREATE TABLE IF NOT EXISTS events (
  seq INTEGER PRIMARY KEY, edition TEXT NOT NULL, revision TEXT NOT NULL,
  kind TEXT NOT NULL CHECK(kind IN ('INGEST','SUPERSEDE')),
  previous_revision TEXT, event_at TEXT NOT NULL
);
"""
HASH = re.compile(r'^[a-f0-9]{64}$')
CHANNEL = re.compile(r'^[a-z0-9_-]{1,40}$')
OUTPUTS = {'latest.json','teleprompter.md','transcript.md','captions.vtt','shorts.json','video-description.md','social-copy.md'}

def require(condition, message):
    if not condition:
        raise ValueError(message)

def canonical(obj):
    return json.dumps(obj, ensure_ascii=False, sort_keys=True, separators=(',',':'), allow_nan=False)

def digest(text):
    return hashlib.sha256(text.encode('utf-8')).hexdigest()

def local_day(now=None):
    return (now or datetime.now(timezone.utc)).astimezone(ZoneInfo('Europe/Skopje')).date().isoformat()

def validate(package, today):
    require(isinstance(package, dict) and package.get('schema') == 'wpa-news-social-handoff/0.2', 'Unexpected handoff schema')
    day = package.get('product_date')
    require(isinstance(day,str) and date.fromisoformat(day).isoformat() == day == today, 'Stale or invalid edition')
    edition = 'WPA-NEWS-DAILY-v1:' + day
    rev = package.get('manifest_sha256')
    require(package.get('edition_key') == edition and isinstance(rev,str) and HASH.fullmatch(rev), 'Invalid edition/revision')
    require(package.get('human_gate') == 'PENDING' and package.get('state') == 'HUMAN_REVIEW_PENDING' and package.get('automatic_publication') is False and package.get('automatic_messaging') is False, 'Authority drift')
    require(package.get('source_verification') == 'REVIEWER_ATTESTED_NOT_MACHINE_VERIFIED', 'Invalid source review state')
    quality = package.get('truth_trust')
    require(isinstance(quality,dict) and quality.get('policy') == '/data/wpa-bounded-algorithmic-learning.json' and quality.get('version') == '1.0.0' and quality.get('status') == 'UNASSESSED' and quality.get('score') is None and quality.get('release_authorised') is False and quality.get('human_gate') == 'PENDING' and quality.get('independent_source_verification') is False and quality.get('reviewer_identity_verified') is False, 'P0 quality review boundary drift')
    hashes = package.get('verified_output_hashes')
    require(isinstance(hashes,dict) and set(hashes)==OUTPUTS and all(isinstance(h,str) and HASH.fullmatch(h) for h in hashes.values()) and hashes['latest.json']==rev, 'Integrity map drift')
    require(isinstance(package.get('editorial_report_sha256'),str) and HASH.fullmatch(package['editorial_report_sha256']), 'Report hash missing')
    require(package.get('language')=='mk' and package.get('programme_link')=='https://worldprotocolacademy.mk/media/news/', 'Canonical language or URL drift')
    drafts = package.get('channel_drafts')
    stories = package.get('stories')
    require(isinstance(drafts,list) and 1 <= len(drafts) <= 100 and isinstance(stories,list) and 1 <= len(stories) <= 8, 'Invalid draft coverage')
    ids = {s['id'] for s in stories}
    require(len(ids)==len(stories), 'Duplicate story identifiers')
    seen=set()
    for d in drafts:
        c=d.get('channel')
        require(isinstance(c,str) and CHANNEL.fullmatch(c) and c not in seen,'Duplicate/invalid channel')
        seen.add(c)
        require(d.get('delivery_key') == edition+':'+c+':mk' and d.get('revision_sha256')==rev and d.get('language')=='mk' and d.get('state')=='HUMAN_REVIEW_PENDING' and d.get('length_and_media_review_required') is True, 'Draft binding or state drift')
        require(isinstance(d.get('story_ids'),list) and bool(d['story_ids']) and set(d['story_ids']) <= ids,'Invalid story mapping')
        blocks=d.get('text_blocks')
        require(isinstance(blocks,list) and [x['story_id'] for x in blocks]==d['story_ids'] and all(isinstance(x.get('text'),str) and x['text'].strip() for x in blocks),'Incomplete draft blocks')
    return edition,rev,drafts

def connect(db_path):
    db = sqlite3.connect(db_path,timeout=15,isolation_level=None)
    db.execute('PRAGMA foreign_keys=ON')
    db.execute('PRAGMA busy_timeout=15000')
    db.executescript(SCHEMA)
    return db

def ingest(db, package, *, supersedes=None, now=None):
    """Trusted local operator input only. Consistency is not authenticity/approval."""
    now=now or datetime.now(timezone.utc)
    edition, rev, drafts=validate(package,local_day(now))
    payload=canonical(package)
    sha=digest(payload)
    stamp=now.isoformat()
    db.execute('BEGIN IMMEDIATE')
    try:
        current=db.execute('SELECT current_revision FROM editions WHERE edition=?',(edition,)).fetchone()
        known=db.execute('SELECT payload_sha256 FROM revisions WHERE edition=? AND revision=?',(edition,rev)).fetchone()
        if known:
            require(known[0]==sha,'Same manifest revision with different handoff: HOLD')
            outcome='NO_CHANGE' if current and current[0]==rev else 'HISTORICAL_REPLAY_IGNORED'
            db.execute('COMMIT')
            return {'result':outcome,'edition':edition,'revision':rev,'new_drafts':0,'publication':False}
        if current:
            require(supersedes==current[0] and supersedes!=rev,'Correction requires exact current revision as --supersedes')
        else:
            require(supersedes is None,'Cannot supersede a missing edition')
            db.execute('INSERT INTO editions VALUES (?,?)',(edition,rev))
        db.execute('INSERT INTO revisions VALUES (?,?,?,?,?)',(edition,rev,sha,payload,stamp))
        if current:
            db.execute("UPDATE drafts SET state='SUPERSEDED' WHERE edition=? AND state='REVIEW_PENDING'",(edition,))
            db.execute('UPDATE editions SET current_revision=? WHERE edition=?',(rev,edition))
        db.executemany("INSERT INTO drafts VALUES (?,?,?,?,?,'REVIEW_PENDING')",[(d['delivery_key'],edition,rev,d['channel'],d['language']) for d in drafts])
        db.execute('INSERT INTO events (edition,revision,kind,previous_revision,event_at) VALUES (?,?,?,?,?)',(edition,rev,'SUPERSEDE' if current else 'INGEST',current[0] if current else None,stamp))
        db.execute('COMMIT')
        return {'result':'CORRECTION_REVIEW_PENDING' if current else 'INGESTED_REVIEW_PENDING','edition':edition,'revision':rev,'new_drafts':len(drafts),'publication':False}
    except BaseException:
        db.execute('ROLLBACK')
        raise

def status(db):
    return {'mode':'PRIVATE_DRAFT_LEDGER','automatic_publication':False,'automatic_messaging':False,
      'editions':[{'edition':e,'current_revision':r} for e,r in db.execute('SELECT edition,current_revision FROM editions ORDER BY edition')],
      'states':dict(db.execute('SELECT state,count(*) FROM drafts GROUP BY state')),
      'events':db.execute('SELECT count(*) FROM events').fetchone()[0],
      'external_delivery_verified':False}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--db',required=True,type=Path)
    sub=parser.add_subparsers(dest='command',required=True)
    i=sub.add_parser('ingest');i.add_argument('handoff',type=Path);i.add_argument('--supersedes')
    sub.add_parser('status')
    args=parser.parse_args()
    # Never place operational data in the public repository; no network service.
    target=args.db.resolve()
    require(not target.is_relative_to(ROOT),'Use a private database directory outside repository')
    require(target.parent.is_dir(),'Create a private database directory first')
    old_mask=os.umask(0o077)
    try:
        with connect(target) as db:
            if args.command=='status':
                result=status(db)
            else:
                require(args.handoff.is_file() and args.handoff.stat().st_size<=16*1024*1024,'Invalid handoff file')
                result=ingest(db,json.loads(args.handoff.read_bytes()),supersedes=args.supersedes)
            print(json.dumps(result,ensure_ascii=False,indent=2))
    finally:
        os.umask(old_mask)

if __name__=='__main__':
    try:
        main()
    except (OSError,ValueError,KeyError,TypeError,sqlite3.Error) as exc:
        raise SystemExit('HOLD: '+str(exc))
