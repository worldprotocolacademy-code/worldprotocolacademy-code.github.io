"""Offline R04 review of current public claims. No publication or runtime calls."""
import argparse
from datetime import timedelta
import hashlib
from pathlib import Path
from urllib.parse import urlsplit

from wpa_positive_media_validation import stamp, valid_url
from wpa_positive_synthesis import (array, checked_path, dump, evaluate, fields, fingerprint,
                                    identifier, read_input, reserve_output, review_index)

REV7 = "data/global-institutions/v1.0-corrected-4f-rev7/WPA_Global_Institutions_Master_v1.0-CORRECTED-4F-REV7.json"
PIN = "d2573ae1bfa65b468a124b3f3beede66d510d6ea086c985f89ce2b85da385c52"


DISCOVERY = {"journal/live/index.html", "journal/watch/topics.json",
             "journal/watch/editorial-queue.json", REV7}


def registry(root):
    path = checked_path(root, REV7)
    if path.stat().st_size > 4000000 or hashlib.sha256(path.read_bytes()).hexdigest() != PIN:
        raise ValueError("REV7 pin mismatch")
    data = read_input(path)
    index = {r["id"]: r["verification_status"] for r in data["institutions"]}
    if len(index) != 250 or len(data["institutions"]) != 250:
        raise ValueError("Registry mismatch")
    return index


def binding(row, dossier):
    return fingerprint({"policy": "R04", "registry": PIN, "candidate": row, "dossier": dossier})


def checks(row, dossier, now, institutions):
    fields(dossier, ("sources", "institutions", "correction_ref", "correction_state"))
    ids = [identifier(i) for i in array(dossier["institutions"], 20)]
    statuses = {i: institutions.get(i, "UNKNOWN") for i in ids}
    verified = all(s.startswith("VERIFIED — ") for s in statuses.values())
    refs = row["evidence"]
    sources = array(dossier["sources"], 8)
    if len(sources) != len(refs):
        raise ValueError("One ordered source per evidence reference required")
    origins, hosts, bodies, quotes = set(), set(), set(), set()
    primary = False
    provenance = bool(sources)
    fresh = bool(sources)
    for source, ref in zip(sources, refs):
        fields(source, ("url", "origin", "role", "published", "captured", "ref_digest"))
        if source["ref_digest"] != fingerprint(ref):
            raise ValueError("Source reference changed")
        url = valid_url(source["url"])
        if not url or chr(92) in url:
            raise ValueError("Invalid public URL")
        host = urlsplit(url).hostname.rstrip(".").removeprefix("www.")
        if not host or "." not in host:
            raise ValueError("Missing public hostname")
        hosts.add(host)
        origins.add(identifier(source["origin"]).casefold())
        bodies.add(ref["sha256"])
        quotes.add(" ".join(ref["excerpt"].casefold().split()))
        primary |= source["role"] == "PRIMARY"
        # Discovery and registry pages cannot stand in for an original news source.
        provenance &= ref["path"] not in DISCOVERY
        provenance &= source["role"] in ("PRIMARY", "CORROBORATING")
        published, captured = stamp(source["published"]), stamp(source["captured"])
        fresh &= published <= captured <= now and now - captured <= timedelta(hours=48)
        fresh &= now - published <= timedelta(days=7)
    independent = len(sources) >= 2 and all(len(s) == len(sources) for s in (origins, hosts, bodies, quotes))
    return {"primary_and_provenance": primary and provenance,
            "independent_source_screen": independent, "fresh_at_review": fresh,
            "correction_clear": dossier["correction_state"] == "CLEAR" and
                                bool(identifier(dossier["correction_ref"])),
            "institution_context": verified}, statuses


def assess(root, core, records, as_of, ledger=None, digest=None):
    now = stamp(as_of)
    baseline = evaluate(root, core, records)
    institutions = registry(root)
    original = {r["id"]: r for r in records["candidates"]}
    by_id = {r["id"]: r for r in baseline["candidates"]}
    if ledger is None and digest is None:
        ledger = {"policy": "R04", "decisions": []}
    elif not isinstance(ledger, dict) or fingerprint(ledger) != digest:
        raise ValueError("Editorial digest mismatch")
    fields(ledger, ("policy", "decisions"))
    if ledger["policy"] != "R04":
        raise ValueError("R04 review required")
    decisions, assessments = [], {}
    for item in array(ledger["decisions"], 100):
        fields(item, ("id", "dossier", "binding", "votes"))
        cid = identifier(item["id"])
        if cid in assessments or cid not in original:
            raise ValueError("Duplicate or unknown decision")
        row = original[cid]
        key = binding(row, item["dossier"])
        if item["binding"] != key:
            raise ValueError("Stale editorial decision")
        gates, contexts = checks(row, item["dossier"], now, institutions)
        votes = array(item["votes"], 8)
        # Validate all votes, even if other gates block this dossier.
        decision = {"binding": by_id[cid]["relevance"]["binding"], "votes": votes}
        single = {"policy": "R03", "decisions": [decision]}
        gates["review_consensus"] = review_index(single, fingerprint(single))[decision["binding"]]
        assessments[cid] = {"checks": gates, "institutions": contexts, "binding": key}
        if all(gates.values()):
            decisions.append(decision)
    internal = {"policy": "R03", "decisions": decisions}
    ranked = evaluate(root, core, records, ledger=internal, ledger_digest=fingerprint(internal))
    results = []
    for r in ranked["candidates"]:
        cid = r["id"]
        item = assessments.get(cid, {"checks": {"dossier_present": False}, "institutions": {}})
        reasons = [k for k, ok in item["checks"].items() if not ok]
        reasons += [h for h in r["relevance"]["holds"] if h != "TWO_CONCORDANT_REVIEWS_REQUIRED"]
        eligible = r["relevance"]["eligible"] and not reasons
        results.append(dict(item, id=cid, critical=r["critical"], holds=reasons,
                            eligible=eligible, fact_verified=False, release_authorised=False))
    order = [r["id"] for r in results if r["eligible"]]
    if order != ranked["reviewed_order"]:
        raise ValueError("Inconsistent ranking")
    result = dict(algorithm="WPA_POSITIVE_PROTOCOLOMETRY_R04", as_of=as_of, registry_sha256=PIN,
                  ledger_digest=digest, input_digest=fingerprint(records), core_digest=core["report_sha256"],
                  status=ranked["status"], authority="HUMAN_GATE_HOLD", release_authorised=False,
                  reviewed_order=order, critical_review_queue=ranked["critical_review_queue"],
                  rows=results, reviewer_identity_authenticated=False, independence_verified=False,
                  precision=None, automatic_publication=False, worker_deployed_by_this_run=False)
    result["report_sha256"] = fingerprint(result)
    return result


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for name in ("synthesis", "input", "report"):
        p.add_argument("--" + name, required=True, type=Path)
    p.add_argument("--as-of", required=True)
    p.add_argument("--ledger", type=Path)
    p.add_argument("--ledger-digest")
    a = p.parse_args()
    root = Path(__file__).resolve().parents[1]
    try:
        if (a.ledger is None) != (a.ledger_digest is None):
            raise ValueError("Ledger and digest must be paired")
        report = assess(root, read_input(a.synthesis), read_input(a.input), a.as_of,
                        read_input(a.ledger) if a.ledger else None, a.ledger_digest)
        with reserve_output(root, a.report).open("xb") as stream:
            stream.write(dump(report))
        print(report["status"], len(report["reviewed_order"]), report["report_sha256"])
        return int(report["status"] == "BLOCKED")
    except (OSError, ValueError, KeyError, TypeError, AttributeError, OverflowError) as exc:
        print("BLOCKED", type(exc).__name__)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
