#!/usr/bin/env python3
"""Editorial preflight and bounded revision. No network, provider, or publication authority."""
import argparse
import copy
import hashlib
import json
import re
from datetime import datetime, timedelta, timezone
from pathlib import Path
from urllib.parse import urlsplit
from zoneinfo import ZoneInfo
from generate_wpa_institute_daily import canon as canonical_article_url

SKOPJE = ZoneInfo('Europe/Skopje')
SCHEMA = 'wpa-news-editorial-input/1.0'
CYR = re.compile(r'[\u0400-\u04ff]{2,}')
LAT = re.compile(r'[A-Za-z]{3,}')


def digest(value):
    return hashlib.sha256(value).hexdigest()


def write_json(path, value):
    Path(path).write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def stamp(value):
    result = datetime.fromisoformat(value.replace('Z', '+00:00'))
    if result.tzinfo is None:
        raise ValueError('Timestamp must include timezone')
    return result


def https(value):
    try:
        u = urlsplit(value)
        return u.scheme == 'https' and bool(u.hostname) and not u.username and not u.password
    except (ValueError, TypeError):
        return False


def text_issues(text):
    if not isinstance(text, str) or len(CYR.findall(text)) < 6:
        return ['INSUFFICIENT_MACEDONIAN_TEXT']
    issues = []
    if '\u2026' in text or '...' in text:
        issues.append('TRUNCATED_TEXT')
    if len(LAT.findall(text)) > len(CYR.findall(text)) or re.search(r'\b(?:[A-Za-z]{2,}\s+){4}[A-Za-z]{2,}\b', text):
        issues.append('RAW_LATIN_PASSAGE')
    return issues


def inspect(pack, day):
    issues, warnings = [], []
    if pack.get('product_date') != day:
        return {'status': 'HOLD', 'issues': ['WRONG_EDITION_DATE'], 'warnings': []}
    boundaries = pack.get('boundaries', {})
    if boundaries.get('human_gate_required') is not True or boundaries.get('automatic_external_publication') is not False:
        return {'status': 'HOLD', 'issues': ['HUMAN_GATE_DRIFT'], 'warnings': []}
    sources = pack.get('source_items', [])
    if not sources:
        return {'status': 'HOLD', 'issues': ['NO_SOURCE_ITEMS'], 'warnings': []}
    lines = pack.get('script_lines', [])
    reports = [x for x in lines if x.get('kind') == 'source_report']
    analyses = [x for x in lines if x.get('kind') == 'wpa_analysis']
    by_url = {x['original_url']: x for x in sources}
    identities = [canonical_article_url(x.get('original_url')) for x in sources]
    if not all(identities):
        issues.append('INVALID_SOURCE_IDENTITY')
    if len(set(identities)) != len(identities):
        issues.append('DUPLICATE_SOURCE_IDENTITY')
    for i, item in enumerate(reports + analyses, 1):
        for error in text_issues(item.get('text')):
            issues.append(f'SCRIPT_{i}_{error}')
        title = by_url.get(item.get('source_url'), {}).get('title', '')
        if item.get('kind') == 'source_report' and len(LAT.findall(title)) >= 3 and title.casefold() in item.get('text', '').casefold():
            issues.append(f'SCRIPT_{i}_RAW_ORIGINAL_TITLE')
    for i, short in enumerate(pack.get('shorts', []), 1):
        issues.extend(f'SHORT_{i}_{e}' for e in text_issues(short.get('script')))
    norm = [' '.join(x.get('text', '').casefold().split()) for x in analyses]
    if len(norm) != len(set(norm)):
        issues.append('REPEATED_ANALYSIS')
    review = pack.get('editorial_review', {})
    kept = {x.get('source_url'): x for x in review.get('items', []) if x.get('disposition') == 'KEEP'}
    if (review.get('schema') != SCHEMA or review.get('source_verification') != 'REVIEWER_ATTESTED_NOT_MACHINE_VERIFIED'
            or review.get('product_date') != day or review.get('human_gate') != 'PENDING'
            or not re.fullmatch(r'[a-f0-9]{64}', str(review.get('draft_sha256', ''))) or set(kept) != set(by_url)):
        issues.append('SOURCE_REVIEW_RECORD_MISSING')
    else:
        for url, item in kept.items():
            if not https(item.get('evidence_url')) or not item.get('evidence_note') or item.get('source_type') not in ('official_statement', 'secondary_report'):
                issues.append('SOURCE_EVIDENCE_INCOMPLETE')
            try:
                if stamp(item['checked_at']) < stamp(pack['generated_at']) or stamp(item['checked_at']).astimezone(SKOPJE).date().isoformat() != day:
                    issues.append('SOURCE_REVIEW_TIMESTAMP_MISMATCH')
            except (ValueError, TypeError, KeyError, AttributeError):
                issues.append('SOURCE_EVIDENCE_INCOMPLETE')
            for group, field in ((reports, 'facts_sha256'), (analyses, 'analysis_sha256')):
                matched = [x['text'] for x in group if x.get('source_url') == url]
                if len(matched) != 1 or digest(matched[0].encode('utf-8')) != item.get(field):
                    issues.append('EDITORIAL_TEXT_BINDING_MISMATCH')
    if pack.get('runtime_estimate_minutes', 0) < 8:
        warnings.append('SHORT_EDITION_ACCEPTABLE_NO_PADDING')
    return {'status': 'REVISE' if issues else 'PREFLIGHT_PASS', 'issues': sorted(set(issues)), 'warnings': warnings}


def apply_edits(raw, review, now):
    """Accept explicit reviewer text, never infer or automatically validate factual claims."""
    pack = json.loads(raw)
    day = now.astimezone(SKOPJE).date().isoformat()
    if pack['product_date'] != day or review.get('product_date') != day or review.get('draft_sha256') != digest(raw) or review.get('schema') != SCHEMA:
        raise ValueError('Review must bind to the exact current draft')
    items = {x['original_url']: x for x in pack['source_items']}
    edits = review.get('items', [])
    if not isinstance(edits, list) or len(edits) != len(items) or {x.get('source_url') for x in edits} != set(items):
        raise ValueError('Exactly one KEEP/DROP record per original source is required')
    retained, records, reports, analyses = [], [], {}, {}
    old_lines = pack['script_lines']
    female = pack['presenters']['female']['public_alias']
    male = pack['presenters']['male']['public_alias']
    generated = stamp(pack['generated_at'])
    for edit in edits:
        url = edit['source_url']
        disposition = edit.get('disposition')
        note = edit.get('evidence_note')
        if disposition not in ('KEEP', 'DROP') or not isinstance(note, str) or len(note.strip()) < 15:
            raise ValueError('Each source needs a decision and specific evidence note')
        record = {'source_url': url, 'disposition': disposition, 'evidence_note': note}
        if disposition == 'KEEP':
            checked = stamp(edit.get('checked_at', ''))
            if checked < generated or checked > now + timedelta(minutes=5) or checked.astimezone(SKOPJE).date().isoformat() != day:
                raise ValueError('Review timestamp does not match current draft')
            if not https(edit.get('evidence_url')) or edit.get('source_type') not in ('official_statement', 'secondary_report'):
                raise ValueError('Source link and attribution category required')
            fact, analysis = edit.get('facts_mk'), edit.get('analysis_mk')
            if text_issues(fact) or text_issues(analysis):
                raise ValueError('Complete Macedonian fact and analysis required')
            item = items[url]
            host = female if len(retained) % 2 == 0 else male
            other = male if host == female else female
            common = {'source_url': url, 'source': item['source'], 'domain': item['domain']}
            reports[url] = dict(common, speaker=host, kind='source_report', text=fact.strip())
            analyses[url] = dict(common, speaker=other, kind='wpa_analysis', text=analysis.strip())
            retained.append(item)
            record.update(evidence_url=edit['evidence_url'], checked_at=edit['checked_at'], source_type=edit['source_type'], facts_sha256=digest(fact.strip().encode('utf-8')), analysis_sha256=digest(analysis.strip().encode('utf-8')))
        records.append(record)
    if not retained:
        raise ValueError('No retained sourced story: HOLD')
    positions = [i for i, x in enumerate(old_lines) if x.get('kind') in ('source_report', 'wpa_analysis')]
    if not positions or any(x.get('kind') not in ('source_report', 'wpa_analysis') for x in old_lines[positions[0]:positions[-1]+1]):
        raise ValueError('Unexpected original script layout')
    lines = copy.deepcopy(old_lines[:positions[0]])
    for item in retained:
        url = item['original_url']
        lines.extend((reports[url], analyses[url]))
    lines.extend(copy.deepcopy(old_lines[positions[-1]+1:]))
    # The same dated edition may be prepared after the target; never call it morning delivery.
    from wpa_news_release import edition_timing
    pack['edition_timing'] = edition_timing(pack['generated_at'], now.isoformat())
    if lines and lines[0].get('kind') == 'speech' and lines[0].get('text', '').startswith('Добро утро. Ова е WPA NEWS'):
        lines[0]['text'] = lines[0]['text'].replace('Добро утро.', 'Добредојдовте.', 1)
    pack['source_items'], pack['script_lines'] = retained, lines
    pack['shorts'] = []
    for i, item in enumerate(retained[:3], 1):
        url = item['original_url']
        script = reports[url]['text'] + ' ' + analyses[url]['text']
        pack['shorts'].append({'id': f'SHORT-{i:02d}', 'target_seconds': [35, 50], 'estimated_seconds': round(len(script.split()) * 60 / 145, 1), 'host': reports[url]['speaker'], 'hook': reports[url]['text'].split('. ', 1)[0], 'script': script, 'source_url': url, 'source': item['source'], 'human_gate': 'REQUIRED'})
    pack['word_count'] = sum(len(re.findall(r'\S+', x['text'])) for x in lines)
    pack['runtime_estimate_minutes'] = round(pack['word_count'] / 145, 1)
    pack['status'] = ('SHORT_EDITION_' if pack['runtime_estimate_minutes'] < 8 else '') + 'READY_FOR_HUMAN_GATE__VOICE_VIDEO_RENDER_PENDING'
    pack['editorial_review'] = {'schema': SCHEMA, 'draft_sha256': digest(raw), 'product_date': day, 'source_verification': 'REVIEWER_ATTESTED_NOT_MACHINE_VERIFIED', 'items': records, 'human_gate': 'PENDING'}
    result = inspect(pack, day)
    if result['status'] != 'PREFLIGHT_PASS':
        raise ValueError('Editorial revision failed preflight: ' + ', '.join(result['issues']))
    return pack


def main():
    from wpa_news_release import validate_pack, validate_web, validate_fresh
    p = argparse.ArgumentParser()
    sub = p.add_subparsers(dest='command', required=True)
    audit = sub.add_parser('audit')
    audit.add_argument('--web', type=Path, required=True)
    audit.add_argument('--report', type=Path, required=True)
    audit.add_argument('--report-only', action='store_true')
    edit = sub.add_parser('apply')
    edit.add_argument('--draft', type=Path, required=True)
    edit.add_argument('--review', type=Path, required=True)
    edit.add_argument('--out', type=Path, required=True)
    a = p.parse_args()
    now = datetime.now(timezone.utc)
    day = now.astimezone(SKOPJE).date().isoformat()
    if a.command == 'audit':
        try:
            validate_web(a.web, day)
            raw = (a.web / 'latest.json').read_bytes()
            pack = json.loads(raw)
            from generate_wpa_media_programmes import daily_markdown, daily_description, vtt
            for filename, expected in [('teleprompter.md', daily_markdown(pack)), ('captions.vtt', vtt(pack['script_lines'])), ('video-description.md', daily_description(pack))]:
                if (a.web / filename).read_text(encoding='utf-8') != expected:
                    raise ValueError('Output is not synchronized with manifest: ' + filename)
            result = inspect(pack, day)
            result['draft_sha256'] = digest(raw)
        except (OSError, KeyError, ValueError, TypeError, AttributeError) as exc:
            result = {'status': 'HOLD', 'issues': [str(exc)], 'warnings': []}
        result.update(product_date=day, source_verification='NOT_PROVEN_BY_PREFLIGHT', human_gate='PENDING', external_release=False)
        a.report.parent.mkdir(parents=True, exist_ok=True)
        write_json(a.report, result)
        print('WPA NEWS EDITORIAL:', result['status'], ', '.join(result['issues']))
        return 0 if result['status'] == 'PREFLIGHT_PASS' or (a.report_only and result['status'] == 'REVISE') else 1
    from generate_wpa_media_programmes import daily_markdown, daily_description, vtt
    from wpa_news_editorial_synthesis import read_bounded, MAX_DRAFT, MAX_RECORD
    raw = read_bounded(a.draft, MAX_DRAFT)
    validate_pack(json.loads(raw), day)
    revised = apply_edits(raw, json.loads(read_bounded(a.review, MAX_RECORD)), now)
    validate_pack(revised, day)
    validate_fresh(revised, now)
    out = a.out.resolve()
    if out.exists() or 'media' in out.parts or '.git' in out.parts:
        raise ValueError('Use a new isolated output directory, never the public media tree')
    dated = out / 'daily' / day
    dated.mkdir(parents=True)
    write_json(dated / 'manifest.json', revised)
    write_json(out / 'daily' / 'latest.json', revised)
    for filename, text in [('teleprompter.md', daily_markdown(revised)), ('captions-draft.vtt', vtt(revised['script_lines'])), ('video-description.md', daily_description(revised))]:
        (dated / filename).write_text(text, encoding='utf-8')
    print('Corrected candidate created; estimated captions and Human Gate pending:', out)
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
