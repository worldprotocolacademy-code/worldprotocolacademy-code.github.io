"""Read-only proactive checks of a fixed local repository snapshot, not live endpoints."""
from __future__ import annotations
from datetime import datetime, timezone
import json
import hashlib
from wpa_self_correction import checked_path

SOURCES = {
    "watch_status": "tools/wpa-watch/status.json",
    "watch_items": "tools/wpa-watch/items.json",
    "journal_queue": "journal/watch/editorial-queue.json",
    "journal_topics": "journal/watch/topics.json",
    "media_status": "media/news/production/status.json",
    "institution_verification": "data/master-list-verification-status.json",
}
MAX_BYTES = 8_000_000

def timestamp(s):
    if not isinstance(s, str) or len(s) > 64 or "T" not in s:
        raise ValueError("Timestamp missing or malformed")
    x = datetime.fromisoformat(s.replace("Z", "+00:00"))
    if x.tzinfo is None:
        raise ValueError("Timestamp needs timezone")
    return x.astimezone(timezone.utc)

def count(x):
    return type(x) is int and x >= 0

def collect(root, now=None):
    now = now or datetime.now(timezone.utc)
    if not isinstance(now, datetime) or now.tzinfo is None:
        raise ValueError("Observation clock requires timezone")
    now = now.astimezone(timezone.utc)
    records, signals, data = {}, [], {}
    def add(key, domain, priority, detail, names, facts=None):
        signals.append({"key": key, "domain": domain, "priority": priority,
            "state": "REVIEW_REQUIRED", "explanation": detail,
            "evidence": [{"basis": "LOCAL_REPOSITORY_SNAPSHOT_NOT_LIVE",
                "observed_at": now.isoformat(), "inputs": [records[k] for k in names],
                "observations": facts or {}}]})
    for name, rel in SOURCES.items():
        records[name] = {"path": rel, "status": "UNAVAILABLE"}
        try:
            p = checked_path(root, rel)
            if p.stat().st_size > MAX_BYTES:
                raise ValueError("Input exceeds limit")
            raw = p.read_bytes()
            data[name] = json.loads(raw.decode("utf-8"))
            records[name] = {"path": rel, "status": "READABLE_JSON",
                             "sha256": hashlib.sha256(raw).hexdigest()}
        except (OSError, UnicodeError, ValueError, RecursionError):
            pass
    def age(name, field, domain, hours):
        try:
            value = data[name][field]
            elapsed = (now-timestamp(value)).total_seconds()/3600
            if elapsed < 0:
                raise ValueError("Future timestamp")
            if elapsed > hours:
                add(name.upper()+"_STALE", domain, "P1", "The repository snapshot exceeds the selected age limit. Inspect the existing producer and protected publication queue; do not represent it as current. This is not a live endpoint check.", [name], {"generated":value,"age_hours":round(elapsed,2),"threshold_hours":hours})
            return value
        except (KeyError, TypeError, ValueError, OverflowError):
            add(name.upper()+"_TIME_UNKNOWN", domain, "P1", "Local snapshot timestamp is missing, invalid or future; freshness is unknown.", [name])
            return None
    watch_time = age("watch_status","generated","research",8)
    queue_time = age("journal_queue","generated","journal",8)
    age("media_status","generated_at","media",36)
    try:
        w, items = data["watch_status"], data["watch_items"]
        fields = ("sources_total","sources_live","sources_dead","tier_a_total","tier_a_live","items_total")
        if not isinstance(w,dict) or not isinstance(items,list) or len(items)>2000 or not all(count(w.get(k)) for k in fields):
            raise ValueError()
        total, live, dead, a_total, a_live = (w[k] for k in fields[:5])
        ratio = w.get("live_ratio")
        if (not total or not a_total or live+dead!=total or not 0<=a_live<=a_total<=total
            or a_live>live or a_total-a_live>dead or type(ratio) not in (int,float)
            or not 0<=ratio<=1 or abs(ratio-live/total)>0.00011 or w["items_total"]!=len(items)
            or w.get("classification_version")!="WW3.0"):
            raise ValueError()
        if live<40 or live/total<0.90 or a_live/a_total<0.90 or len(items)<10:
            add("WATCH_SNAPSHOT_HEALTH_DEGRADED","research","P1","Recorded Watch source health falls below the existing pipeline gate.",["watch_status","watch_items"],{"live":live,"total":total,"tier_a_live":a_live,"tier_a_total":a_total,"items":len(items)})
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        add("WATCH_SNAPSHOT_INTEGRITY_UNKNOWN","research","P1","Watch data unavailable or counts and schema do not reconcile.",["watch_status","watch_items"])
    try:
        q, topics = data["journal_queue"], data["journal_topics"]
        rows=q["queue"]
        if (not isinstance(rows,list) or not isinstance(topics,list) or not 1<=len(topics)<=2000
            or len(rows)!=len(topics) or q.get("schema_version")!="2.3"
            or q.get("status")!="production_editorial_candidates"
            or q.get("policy")!="Topic candidates only. No automatic journal publication."
            or q.get("classification_version")!="JW2.3"):
            raise ValueError()
        ids=set()
        for t,r in zip(topics,rows):
            tid=t["id"]
            if not isinstance(tid,str) or not tid or tid in ids or r["topic_id"]!=tid or r.get("review_hold")!=t.get("review_hold"):
                raise ValueError()
            ids.add(tid)
        if not watch_time or not queue_time or not q.get("upstream_watch_generated"):
            raise ValueError()
        upstream=q["upstream_watch_generated"]
        if timestamp(upstream)>timestamp(queue_time):
            raise ValueError()
        if upstream!=watch_time:
            add("JOURNAL_WATCH_SNAPSHOT_MISMATCH","journal","P1","Editorial candidates reference a different Watch snapshot. Review the existing downstream workflow before reusing them.",["watch_status","journal_queue","journal_topics"],{"watch_generated":watch_time,"queue_generated":queue_time,"queue_upstream":upstream})
    except (KeyError,TypeError,ValueError,AttributeError,OverflowError):
        add("JOURNAL_QUEUE_INTEGRITY_UNKNOWN","journal","P1","Editorial candidate/queue identity, status or provenance cannot be reconciled.",["journal_queue","journal_topics"])
    try:
        v=data["institution_verification"]["verification_program"]
        if v["record_level_counts_published"] is not True:
            add("INSTITUTIONAL_RECORD_REVIEW_OPEN","research","P2","Full record-level verification totals remain unpublished. Route a claim-level source review; do not infer totals or rankings.",["institution_verification"])
    except (KeyError,TypeError):
        add("INSTITUTIONAL_VERIFICATION_STATUS_UNKNOWN","research","P1","Record-level verification status unavailable; do not infer verification.",["institution_verification"])
    return {"schema":"wpa-proactive-local-observations/1.0","as_of":now.isoformat(),
        "sources":records,"signals":signals,"live_verified":False,"external_calls":False,
        "automatic_repairs":False,"automatic_release":False,"scope":"Existing local snapshot and review queue only"}
