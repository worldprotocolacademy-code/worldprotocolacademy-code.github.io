#!/usr/bin/env python3
"""Bounded public-media intake and measurement for Positive Synthesis R02.
Separate read-only public probe; no network in the R01/R02 core or offline tests.
"""
import argparse
from collections import Counter
from datetime import datetime, timezone, timedelta
import hashlib
import json
from pathlib import Path
from urllib.parse import urlsplit
from urllib.request import Request, build_opener, HTTPRedirectHandler, ProxyHandler

from wpa_institutional_synthesis import fingerprint, reject_duplicate_keys
from wpa_self_correction import dump, reserve_output
from wpa_positive_synthesis import check_digest, read_input, ENGINE as CORE_ENGINE

ENGINE = "WPA_POSITIVE_MEDIA_VALIDATION_R01"
LIVE = "https://wpa-live-production-bridge.worldprotocolacademy.workers.dev/api/v1/live?limit=40"
MAX_BYTES = 4_000_000
LABELS = ("YES", "NO", "UNKNOWN")


def stamp(value):
    if not isinstance(value, str):
        raise ValueError("Timestamp required")
    d = datetime.fromisoformat(value.replace("Z", "+00:00"))
    if d.tzinfo is None:
        raise ValueError("Timezone required")
    return d.astimezone(timezone.utc)


def valid_url(value):
    if not isinstance(value, str) or not value or len(value) > 2000 or any(ord(c) < 33 for c in value):
        return None
    try:
        u = urlsplit(value)
        if u.scheme != "https" or not u.hostname or u.username or u.password or u.port not in (None, 443):
            return None
        return value
    except ValueError:
        return None


class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
        return None


def capture_live():
    # Fixed existing WPA endpoint, no arbitrary URLs, credentials, cookies or redirect.
    opener = build_opener(ProxyHandler({}), NoRedirect())
    req = Request(LIVE, headers={"Accept": "application/json", "User-Agent": "WPA-Positive-Review/1"})
    with opener.open(req, timeout=20) as response:
        if response.status != 200 or response.geturl() != LIVE:
            raise ValueError("Unexpected endpoint response")
        if response.headers.get_content_type() != "application/json":
            raise ValueError("Unexpected content type")
        raw = response.read(MAX_BYTES + 1)
    if len(raw) > MAX_BYTES:
        raise ValueError("Oversize live response")
    data = json.loads(raw.decode("utf-8"), object_pairs_hook=reject_duplicate_keys,
                      parse_constant=lambda _: (_ for _ in ()).throw(ValueError("Nonfinite JSON")))
    return data, hashlib.sha256(raw).hexdigest()


def first_date(row):
    for key in ("published_at", "publication_date", "pub_date", "date_published", "publishedAt", "published"):
        if row.get(key):
            try:
                return stamp(row[key])
            except (TypeError, ValueError):
                return None
    return None


def media_report(payload, now, digest, origin):
    if not isinstance(payload, dict) or payload.get("demo") or payload.get("demo_mode") or payload.get("demoMode") or payload.get("synthetic") or payload.get("ok") is False:
        raise ValueError("Not a real media candidate payload")
    if str(payload.get("mode", "")).lower() in ("demo", "synthetic", "mock"):
        raise ValueError("Demo payload prohibited")
    generated = stamp(payload["generated_at"])
    if generated > now + timedelta(minutes=5):
        raise ValueError("Future generated timestamp")
    fresh = now - generated <= timedelta(hours=48)
    raw = payload["items"]
    if not isinstance(raw, list) or len(raw) > 1000:
        raise ValueError("Invalid feed items")
    rows, seen = [], set()
    for index, item in enumerate(raw):
        if not isinstance(item, dict):
            raise ValueError("Invalid feed item")
        title = item.get("title")
        if not isinstance(title, str) or not title.strip() or len(title) > 3000:
            raise ValueError("Missing or oversized title")
        if item.get("demo") or item.get("synthetic") or str(item.get("verification_note", "")).upper().startswith("DEMO"):
            raise ValueError("Synthetic item prohibited")
        url = valid_url(item.get("original_url") or item.get("link") or item.get("url"))
        published = first_date(item)
        source = item.get("source")
        source = source.strip() if isinstance(source, str) and len(source) <= 300 else None
        rid = "MED-" + fingerprint([url, item.get("id"), title])[:24]
        duplicate = rid in seen
        seen.add(rid)
        flags = []
        if not fresh: flags.append("STALE_SNAPSHOT")
        if not published: flags.append("PUBLICATION_DATE_UNKNOWN")
        elif published > now + timedelta(minutes=5): flags.append("FUTURE_PUBLICATION")
        elif now - published > timedelta(days=7): flags.append("ARCHIVAL_ITEM")
        if not url: flags.append("ORIGINAL_URL_UNAVAILABLE")
        if not source: flags.append("SOURCE_UNAVAILABLE")
        if duplicate: flags.append("DUPLICATE_REVIEW")
        rows.append({"row_id": f"{rid}-{index}", "candidate_id": rid,
                     "title": title, "source": source, "original_url": url,
                     "published_at": published.isoformat() if published else None,
                     "record_sha256": fingerprint(item), "flags": flags,
                     "state": "HOLD" if flags else "EDITORIAL_REVIEW_REQUIRED",
                     "criticality": "UNASSESSED", "constructiveness": "UNASSESSED",
                     "fact_verified": False, "release_authorised": False})
    eligible = sum(r["state"] == "EDITORIAL_REVIEW_REQUIRED" for r in rows)
    result = {"algorithm": ENGINE, "origin": origin, "snapshot_sha256": digest,
              "generated_at": generated.isoformat(), "as_of": now.isoformat(),
              "status": "REVIEW_REQUIRED" if fresh and eligible else "MEDIA_HOLD",
              "counts": {"received": len(raw), "retained": len(rows), "eligible_for_review": eligible,
                         "held": len(raw)-eligible, "verified_facts": 0,
                         "distinct_source_names": len({r["source"] for r in rows if r["source"]}),
                         "flag_counts": dict(sorted(Counter(f for r in rows for f in r["flags"]).items()))},
              "rows": rows, "live_endpoint_read": origin == "FIXED_PUBLIC_ENDPOINT",
              "authority": "HUMAN_GATE_HOLD", "release_authorised": False,
              "automatic_ranking": False, "social_impact_measured": False}
    result["report_sha256"] = fingerprint(result)
    return result


def ratio(n, d):
    return {"numerator": n, "denominator": d, "value": round(n/d, 6) if d else None}


def benchmark(r02, labels, chronological_ids, k=10):
    """A blinded human-labelled, same-corpus comparison. No reviewer authentication implied."""
    check_digest(r02, CORE_ENGINE)
    if r02.get("authority") != "HUMAN_GATE_HOLD" or r02.get("release_authorised") is not False:
        raise ValueError("Invalid R02 authority")
    rows = r02["candidates"]
    ids = [r["id"] for r in rows]
    if type(k) is not int or not 1 <= k <= 100 or not ids or len(ids) != len(set(ids)):
        raise ValueError("Invalid benchmark corpus")
    if not isinstance(chronological_ids, list) or len(chronological_ids) != len(ids) or set(chronological_ids) != set(ids):
        raise ValueError("Baseline must contain same frozen corpus exactly once")
    if not isinstance(labels, dict) or set(labels) != set(ids):
        raise ValueError("Independent labels required for every candidate")
    for lab in labels.values():
        if not isinstance(lab, dict) or set(lab) != {"critical", "constructive", "supported"} or any(v not in LABELS for v in lab.values()):
            raise ValueError("Invalid adjudicated label")
    def score(order):
        top = order[:k]
        return {"critical_recall_at_k": ratio(sum(labels[i]["critical"]=="YES" for i in top),
                                              sum(labels[i]["critical"]=="YES" for i in ids)),
                "critical_retention_full": ratio(sum(labels[i]["critical"]=="YES" for i in order),
                                                 sum(labels[i]["critical"]=="YES" for i in ids)),
                "supported_constructive_at_k": ratio(sum(labels[i]["constructive"]=="YES" and labels[i]["supported"]=="YES" for i in top),len(top)),
                "unsupported_at_k": ratio(sum(labels[i]["supported"]=="NO" for i in top),len(top)),
                "unknown_support_at_k": ratio(sum(labels[i]["supported"]=="UNKNOWN" for i in top),len(top))}
    return {"status": "ADJUDICATED_LABELS_SUPPLIED_REVIEW_REQUIRED",
            "core_report_sha256": r02["report_sha256"], "labels_sha256": fingerprint(labels),
            "baseline_order_sha256": fingerprint(chronological_ids), "k": k,
            "r02": score(ids), "chronological": score(chronological_ids),
            "reviewer_identity_authenticated": False, "independently_validated": False,
            "social_impact_measured": False, "release_authorised": False}


def outcomes(record):
    """Aggregate-only pilot outcomes, never a causal or validated impact claim."""
    if not isinstance(record, dict) or set(record) != {"metric", "baseline", "intervention"}:
        raise ValueError("Invalid aggregate outcome")
    if record["metric"] not in ("knowledge_correct", "response_understood", "useful_action_intent", "verified_action_completed"):
        raise ValueError("Unknown outcome")
    results = {}
    for arm in ("baseline", "intervention"):
        a = record[arm]
        if not isinstance(a, dict) or set(a) != {"success", "eligible"}:
            raise ValueError("Aggregate counts only")
        n,d = a["success"],a["eligible"]
        if type(n) is not int or type(d) is not int or not 0 <= n <= d <= 1_000_000:
            raise ValueError("Invalid outcome counts")
        results[arm] = ratio(n,d)
    a,b = results["baseline"]["value"],results["intervention"]["value"]
    return {"metric": record["metric"], **results, "difference_percentage_points": round((b-a)*100,4) if a is not None and b is not None else None,
            "status":"REPORTED_AGGREGATE_REVIEW_REQUIRED", "causal_effect_established": False,
            "independently_validated":False}


def main(argv=None):
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    src=p.add_mutually_exclusive_group(required=True)
    src.add_argument("--live",action="store_true",help="One explicit GET to existing public Journal Live endpoint")
    src.add_argument("--snapshot",type=Path,help="Local captured live-format snapshot; origin not authenticated")
    p.add_argument("--as-of",help="Explicit ISO timestamp for reproducible offline evaluation")
    p.add_argument("--report",type=Path)
    a=p.parse_args(argv)
    try:
        if a.live:
            if a.as_of: raise ValueError("Live check uses actual UTC capture time")
            payload,digest=capture_live()
            now=datetime.now(timezone.utc)
            origin="FIXED_PUBLIC_ENDPOINT"
        else:
            if not a.as_of: raise ValueError("Offline snapshot requires explicit as-of time")
            payload=read_input(a.snapshot)
            digest=hashlib.sha256(a.snapshot.read_bytes()).hexdigest()
            now=stamp(a.as_of)
            origin="LOCAL_SNAPSHOT_ORIGIN_UNAUTHENTICATED"
        report=media_report(payload,now,digest,origin)
        if a.report:
            target=reserve_output(a.root.resolve(strict=True),a.report)
            with target.open("xb") as f: f.write(dump(report))
        print(dump({k:report[k] for k in ("algorithm","status","origin","generated_at","as_of","counts","report_sha256","live_endpoint_read","release_authorised")}).decode(),end="")
        return int(report["status"]=="MEDIA_HOLD")
    except (OSError,ValueError,TypeError,KeyError,AttributeError) as e:
        print(dump({"algorithm":ENGINE,"status":"MEDIA_UNAVAILABLE_OR_INVALID","reason":type(e).__name__,"release_authorised":False}).decode(),end="")
        return 1


if __name__=="__main__":
    raise SystemExit(main())
