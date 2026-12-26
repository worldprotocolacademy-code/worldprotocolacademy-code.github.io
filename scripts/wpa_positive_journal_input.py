"""Read-only Journal Watch discovery adapter for WPA Positive Synthesis R02.
No external fetching, fact verification, sentiment classification or publication.
"""
import argparse
from datetime import date, datetime, timezone
import hashlib
import json
from pathlib import Path
from urllib.parse import urlsplit

from wpa_institutional_synthesis import fingerprint
from wpa_self_correction import checked_path, dump, reserve_output

TOPICS = "journal/watch/topics.json"
QUEUE = "journal/watch/editorial-queue.json"
ENGINE = "WPA_POSITIVE_JOURNAL_INPUT_R01"


def read_snapshot(root, path):
    p = checked_path(root, path)
    if p.stat().st_size > 12_000_000:
        raise ValueError("Snapshot too large")
    raw = p.read_bytes()
    return json.loads(raw.decode("utf-8")), hashlib.sha256(raw).hexdigest()


def identity(value):
    if not isinstance(value, str) or not value.startswith("JWT-") or len(value) > 96:
        raise ValueError("Invalid topic identifier")
    return value


def source_url(value):
    if not isinstance(value, str) or len(value) > 2000:
        return None
    try:
        u = urlsplit(value)
        return value if u.scheme == "https" and u.hostname and not u.username and not u.password else None
    except ValueError:
        return None


def evaluate(root, as_of):
    if type(as_of) is not date:
        raise ValueError("Explicit review date required")
    topics, topic_hash = read_snapshot(root, TOPICS)
    queue, queue_hash = read_snapshot(root, QUEUE)
    if not isinstance(topics, list) or len(topics) > 5000 or not isinstance(queue, dict):
        raise ValueError("Invalid Journal Watch snapshot")
    entries = queue["queue"]
    if not isinstance(entries, list) or len(entries) > 5000:
        raise ValueError("Invalid editorial queue")
    generated = datetime.fromisoformat(queue["generated"].replace("Z", "+00:00"))
    if generated.tzinfo is None:
        raise ValueError("Missing timestamp offset")
    age = (as_of - generated.astimezone(timezone.utc).date()).days
    if age < 0:
        raise ValueError("Future snapshot")
    indexed = {}
    for entry in entries:
        key = identity(entry["topic_id"])
        if key in indexed:
            raise ValueError("Duplicate editorial identifier")
        indexed[key] = entry
    ids = [identity(row["id"]) for row in topics]
    if len(ids) != len(set(ids)) or set(ids) != set(indexed):
        raise ValueError("Topic/queue mismatch")
    rows = []
    for topic in topics:
        tid = topic["id"]
        q = indexed[tid]
        title = topic["title"]
        if not isinstance(title, str) or not title.strip() or len(title) > 3000:
            raise ValueError("Invalid title")
        rows.append({"id": tid, "source_candidate_title": title, "source_url": source_url(topic.get("source_url")),
                     "source_date_reported": topic.get("date"), "discipline_reported": topic.get("discipline"),
                     "upstream_editorial_stage": q.get("stage"),
                     "upstream_peer_review_state": q.get("peer_review"),
                     "upstream_review_hold": bool(topic.get("review_hold") or q.get("review_hold")),
                     "record_sha256": fingerprint(topic), "criticality": "UNASSESSED",
                     "constructive_value": "UNASSESSED", "fact_verified": False,
                     "release_authorised": False, "state": "STALE_HOLD" if age > 2 else "EDITORIAL_REVIEW_REQUIRED"})
    report = {"algorithm": ENGINE, "as_of": as_of.isoformat(), "snapshot_generated": queue["generated"],
              "age_calendar_days_utc": age, "status": "STALE_HOLD" if age > 2 else "EDITORIAL_REVIEW_REQUIRED",
              "source_digests": {TOPICS: topic_hash, QUEUE: queue_hash}, "candidate_count": len(rows),
              "candidates": sorted(rows, key=lambda r: r["id"]), "live_verified": False,
              "authority": "HUMAN_GATE_HOLD", "commercial_activation": False,
              "release_authorised": False, "automatic_ranking": False,
              "limitations": ["Snapshot only; not a current external source check.",
                              "No claim is verified by title, metadata, freshness or a local hash.",
                              "All rows remain visible for manual criticality and constructive review; no automatic promotion.",
                              "Editor checks original sources, selects exact evidence, supplies criticality and response to R02."]}
    report["report_sha256"] = fingerprint(report)
    return report


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    p.add_argument("--as-of", type=date.fromisoformat, required=True)
    p.add_argument("--report", type=Path)
    a = p.parse_args()
    try:
        root = a.root.resolve(strict=True)
        out = evaluate(root, a.as_of)
        if a.report:
            target = reserve_output(root, a.report)
            with target.open("xb") as stream:
                stream.write(dump(out))
        print(dump({k:out[k] for k in ("algorithm", "as_of", "snapshot_generated", "age_calendar_days_utc",
                    "status", "candidate_count", "release_authorised", "report_sha256")}).decode(), end="")
        # A stale input remains a disclosed editorial hold, not a broken code test.
        return 0
    except (OSError, ValueError, TypeError, KeyError, AttributeError) as exc:
        print(dump({"algorithm": ENGINE, "status": "BLOCKED", "reason": type(exc).__name__}).decode(), end="")
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
