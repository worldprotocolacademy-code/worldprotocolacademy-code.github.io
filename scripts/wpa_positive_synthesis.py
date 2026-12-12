#!/usr/bin/env python3
"""WPA Positive Synthesis R02: bounded evidence, opportunity, scenario, impact and learning adapter."""
from __future__ import annotations

import argparse
import hashlib
import json
import re
from pathlib import Path

from wpa_institutional_synthesis import DENY, RANK, fingerprint, reject_duplicate_keys
from wpa_self_correction import checked_path, dump, reserve_output

ENGINE = "WPA_POSITIVE_SYNTHESIS_R02"
CORE = "WPA_SYNTHESIS_LOOP_R01"
VALUE = "WPA_VALUE_LOOP_R01"
SHA = re.compile(r"[0-9a-f]{64}")
IDENT = re.compile(r"[a-zA-Z0-9][a-zA-Z0-9_.:-]{0,95}")
REVIEW = ("UNREVIEWED", "SUPPORT_RECORDED", "DISPUTE_RECORDED", "REFUTATION_RECORDED")
VALUE_DENY = ("commercial_activation", "external_calls", "automatic_publication", "canonical_writes")
MAX_JSON = 12_000_000
MAX_SOURCE = 16_000_000


def fields(obj, required, optional=()):
    if not isinstance(obj, dict) or not set(required) <= set(obj) or set(obj) - set(required) - set(optional):
        raise ValueError("Invalid record fields")
    return obj


def text(value, maximum=2000):
    if not isinstance(value, str) or not value.strip() or len(value) > maximum or "\x00" in value:
        raise ValueError("Invalid bounded text")
    return value.strip()


def identifier(value):
    if not isinstance(value, str) or not IDENT.fullmatch(value):
        raise ValueError("Invalid stable identifier")
    return value


def integer(value):
    if type(value) is not int or not -1_000_000_000 <= value <= 1_000_000_000:
        raise ValueError("Invalid bounded integer")
    return value


def array(value, maximum):
    if not isinstance(value, list) or len(value) > maximum:
        raise ValueError("Invalid bounded list")
    return value


def check_digest(report, algorithm):
    if not isinstance(report, dict) or report.get("algorithm") != algorithm:
        raise ValueError("Unexpected report algorithm")
    raw = dict(report)
    actual = raw.pop("report_sha256", None)
    if not isinstance(actual, str) or not SHA.fullmatch(actual) or fingerprint(raw) != actual:
        raise ValueError("Report digest mismatch")
    return actual


def read_input(path):
    if not path.is_file() or path.is_symlink() or path.stat().st_size > MAX_JSON:
        raise ValueError("Input must be a bounded local JSON file")
    return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=reject_duplicate_keys,
                      parse_constant=lambda _: (_ for _ in ()).throw(ValueError("Non-finite JSON")))


def core_context(core):
    digest = check_digest(core, CORE)
    if core.get("status") not in ("BLOCKED", "REVIEW_CANDIDATE") or core.get("authority") != "HUMAN_GATE_HOLD":
        raise ValueError("Invalid core review state")
    if core.get("governance") != {k: False for k in DENY}:
        raise ValueError("Core authority drift")
    domains = {identifier(d["id"]) for d in array(core["domains"], 100)}
    if not domains or len(domains) != len(core["domains"]):
        raise ValueError("Invalid core domain inventory")
    inventory = {}
    for row in array(core["inventory"], 10000):
        if row.get("status") != "SOURCE_PRESENT":
            continue
        rel = row["path"].removeprefix("/")
        if rel.endswith("/"):
            rel += "index.html"
        h = row.get("sha256")
        if not isinstance(h, str) or not SHA.fullmatch(h):
            raise ValueError("Invalid registered source digest")
        if rel in inventory and inventory[rel] != h:
            raise ValueError("Contradictory inventory digests")
        inventory[rel] = h
    tasks = {}
    for t in array(core["tasks"], 5000):
        tid = identifier(t["id"])
        if tid in tasks or t["priority"] not in RANK or t["domain"] not in domains:
            raise ValueError("Invalid core task")
        if t.get("human_gate_required_for_release") is not True or t.get("action") != "REVIEW_AND_PREPARE_ONLY":
            raise ValueError("Core task authority drift")
        tasks[tid] = {k: t[k] for k in ("id", "key", "domain", "priority", "state", "explanation", "affected_domains", "action", "human_gate_required_for_release")}
    if any(t["priority"] == "P0" for t in tasks.values()) != (core["status"] == "BLOCKED"):
        raise ValueError("Contradictory core blocking state")
    return digest, domains, inventory, tasks


def evidence_link(root, inventory, ref, cache):
    fields(ref, ("path", "sha256", "excerpt"))
    rel = text(ref["path"], 500)
    expected = ref["sha256"]
    excerpt = ref["excerpt"]
    text(excerpt, 4000)
    if not isinstance(expected, str) or not SHA.fullmatch(expected):
        raise ValueError("Invalid evidence digest")
    result = {"path": rel, "sha256": expected,
              "excerpt_sha256": hashlib.sha256(excerpt.encode("utf-8")).hexdigest(),
              "state": "NOT_LINKED"}
    if inventory.get(rel) != expected:
        result["reason"] = "NOT_IN_CURRENT_REGISTERED_INVENTORY"
        return result
    try:
        if rel not in cache:
            p = checked_path(root, rel)
            if p.stat().st_size > MAX_SOURCE:
                raise ValueError("Source too large")
            data = p.read_bytes()
            if len(cache) >= 4:
                cache.pop(next(iter(cache)))
            cache[rel] = (hashlib.sha256(data).hexdigest(), data.decode("utf-8"))
        actual, contents = cache[rel]
        if actual != expected:
            result["reason"] = "SOURCE_CHANGED"
        elif excerpt not in contents:
            result["reason"] = "EXCERPT_NOT_FOUND"
        else:
            result["state"] = "EXACT_LOCAL_EXCERPT_LINKED"
    except (OSError, ValueError, UnicodeError):
        result["reason"] = "SOURCE_UNAVAILABLE"
    return result


def evidence_list(root, inventory, refs, cache):
    rows = [evidence_link(root, inventory, x, cache) for x in array(refs, 8)]
    keys = [(x["path"], x["excerpt_sha256"]) for x in rows]
    if len(set(keys)) != len(keys):
        raise ValueError("Duplicate evidence reference")
    return sorted(rows, key=lambda x: (x["path"], x["excerpt_sha256"]))


def all_linked(rows):
    return bool(rows) and all(r["state"] == "EXACT_LOCAL_EXCERPT_LINKED" for r in rows)


def scenario(record):
    if record is None:
        return {"status": "NOT_PROVIDED"}
    fields(record, ("unit", "low", "base", "high", "basis"))
    low, base, high = (integer(record[k]) for k in ("low", "base", "high"))
    if not low <= base <= high:
        raise ValueError("Scenario values must be ordered")
    return {"status": "ILLUSTRATIVE_ASSUMPTIONS", "unit": text(record["unit"], 80),
            "low": low, "base": base, "high": high, "basis": text(record["basis"]),
            "probability": None, "forecast_verified": False}


def impact(root, inventory, record, cache):
    if record is None:
        return {"status": "NOT_MEASURED", "observed": None, "delta": None}
    fields(record, ("metric", "unit", "baseline", "observed", "target", "direction", "evidence"))
    metric, unit = text(record["metric"], 120), text(record["unit"], 80)
    baseline, observed, target = (integer(record[k]) for k in ("baseline", "observed", "target"))
    direction = record["direction"]
    if direction not in ("INCREASE", "DECREASE"):
        raise ValueError("Invalid impact direction")
    if (direction == "INCREASE" and target < baseline) or (direction == "DECREASE" and target > baseline):
        raise ValueError("Target contradicts metric direction")
    links = evidence_list(root, inventory, record["evidence"], cache)
    linked = all_linked(links)
    return {"status": "REPORTED_MEASUREMENT_REVIEW_REQUIRED" if linked else "MEASUREMENT_EVIDENCE_MISSING",
            "metric": metric, "unit": unit, "direction": direction, "baseline": baseline if linked else None,
            "observed": observed if linked else None, "target": target,
            "delta": observed - baseline if linked else None,
            "target_reached_reported": ((observed >= target) if direction == "INCREASE" else (observed <= target)) if linked else None,
            "evidence": links, "independently_verified": False}


def review_index(ledger, expected):
    """Pin independently supplied editorial decisions, never candidate self-attestation."""
    if ledger is None and expected is None:
        return {}
    if not isinstance(ledger, dict) or fingerprint(ledger) != expected:
        raise ValueError("Missing or mismatched editorial digest")
    fields(ledger, ("policy", "decisions"))
    if ledger["policy"] != "R03":
        raise ValueError("Unknown editorial policy")
    index = {}
    for item in array(ledger["decisions"], 100):
        fields(item, ("binding", "votes"))
        key = text(item["binding"], 64)
        if not SHA.fullmatch(key) or key in index:
            raise ValueError("Invalid or duplicate review binding")
        reviewers = set()
        votes = array(item["votes"], 8)
        for vote in votes:
            fields(vote, ("reviewer", "decision", "basis"))
            reviewer = identifier(vote["reviewer"]).casefold()
            if reviewer in reviewers or vote["decision"] not in ("SUPPORT", "REJECT", "UNKNOWN"):
                raise ValueError("Invalid review vote")
            text(vote["basis"], 1000)
            reviewers.add(reviewer)
        index[key] = len(votes) >= 2 and all(v["decision"] == "SUPPORT" for v in votes)
    return index


def candidate(root, inventory, domains, row, cache, reviews):
    fields(row, ("id", "domain", "claim", "critical", "evidence", "review"),
           ("response", "scenario", "impact", "feedback", "critical_reason"))
    cid = identifier(row["id"])
    domain = identifier(row["domain"])
    claim = text(row["claim"])
    if domain not in domains or type(row["critical"]) is not bool or row["review"] not in REVIEW:
        raise ValueError("Invalid candidate domain or review")
    links = evidence_list(root, inventory, row["evidence"], cache)
    linked = all_linked(links)
    contested = row["review"] in ("DISPUTE_RECORDED", "REFUTATION_RECORDED")
    response = row.get("response")
    if response is not None:
        fields(response, ("action", "owner_role", "expected_outcome"))
        response = {k: text(response[k]) for k in ("action", "owner_role", "expected_outcome")}
    reason = text(row["critical_reason"], 1000) if "critical_reason" in row else None
    binding = fingerprint({"policy": "R03", "candidate": row})
    # Conservative literal check. Numeric presence alone never establishes support.
    number = r"(?<![0-9])[-+−]?\d+(?:[.,]\d+)*(?:\s*[%‰])?"
    def numbers(value):
        return {re.sub(r"\s", "", n) for n in re.findall(number, value)}
    cited = set()
    for ref in row["evidence"]:
        cited.update(numbers(ref["excerpt"]))
    holds = []
    if not linked:
        holds.append("NO_EXACT_LINK")
    if contested:
        holds.append("CONTESTED")
    if row["critical"] and not reason:
        holds.append("CRITICAL_REASON_REQUIRED")
    if numbers(claim) - cited:
        holds.append("NUMBER_NOT_IN_EXCERPT")
    if not reviews.get(binding):
        holds.append("TWO_CONCORDANT_REVIEWS_REQUIRED")
    constructive = not holds and response is not None
    truth = ("CONTESTED_REVIEW_REQUIRED" if contested else
             "EXACT_EVIDENCE_LINKED_REVIEW_REQUIRED" if linked else "EVIDENCE_HOLD")
    feedback = row.get("feedback")
    if feedback is not None:
        fields(feedback, ("lesson", "evidence"))
        feedback_links = evidence_list(root, inventory, feedback["evidence"], cache)
        feedback = {"lesson": text(feedback["lesson"]), "evidence": feedback_links,
                    "state": "LEARNING_REVIEW_REQUIRED" if all_linked(feedback_links) else "LEARNING_EVIDENCE_HOLD",
                    "automatically_applied": False}
    return {"id": cid, "domain": domain, "claim": claim, "critical": row["critical"],
            "critical_reason": reason,
            "relevance": {"binding": binding, "holds": holds, "eligible": not holds,
                          "reviewer_identity_authenticated": False},
            "truth": {"state": truth, "evidence": links, "review_record_supplied": row["review"],
                      "fact_verified": False, "reviewer_identity_authenticated": False},
            "opportunity": {"state": "CONSTRUCTIVE_CANDIDATE" if constructive else "HOLD_OR_CONTEXT_ONLY",
                            "response": response, "efficacy_verified": False},
            "scenario": scenario(row.get("scenario")),
            "impact": impact(root, inventory, row.get("impact"), cache),
            "feedback": feedback, "human_gate_required_for_release": True,
            "release_authorised": False}


def value_context(value, tasks, core_status):
    if value is None:
        return {"status": "NOT_PROVIDED", "products": []}
    digest = check_digest(value, VALUE)
    if (value.get("status") not in ("BLOCKED", "REVIEW_CANDIDATE") or
            value.get("commercial_authority") != "HUMAN_GATE_HOLD" or
            value.get("governance") != {k: False for k in VALUE_DENY} or
            value.get("release_authorised") is not False or value.get("live_verified") is not False):
        raise ValueError("Value Loop authority drift")
    if value.get("synthesis_status") not in ("NOT_PROVIDED", core_status):
        raise ValueError("Value Loop synthesis state differs")
    products = []
    for p in array(value["products"], 10):
        if any(k not in p or p[k] is not None for k in ("actual_revenue_eur", "actual_cost_eur", "validated_demand")):
            raise ValueError("Unexpected commercial measurement")
        ids = array(p["synthesis_tasks"], 5000)
        if len(set(ids)) != len(ids) or any(t not in tasks for t in ids):
            raise ValueError("Value Loop task mapping differs")
        products.append({"id": identifier(p["id"]), "task_ids": sorted(ids),
                         "state": p["state"], "source_sha256": p["source_sha256"]})
    if len(products) != 10 or len({p["id"] for p in products}) != 10:
        raise ValueError("Unexpected Value Loop portfolio")
    return {"status": "LINKED_FOR_REVIEW_ONLY", "report_sha256": digest,
            "exact_core_binding": "NOT_AVAILABLE_IN_R01_VALUE_REPORT",
            "products": sorted(products, key=lambda p: p["id"]),
            "commercial_activation": False}


def maintenance_opportunities(tasks, core_hash):
    # Convert existing maintenance findings to concrete review actions without changing their state.
    # These are institutional improvement candidates, not new factual claims or task closures.
    rows = []
    for t in sorted(tasks.values(), key=lambda t: (RANK[t["priority"]], t["domain"], t["id"])):
        key = t["key"]
        if key.startswith("MISSING_SOURCE:"):
            action = "Restore or obtain the registered source, verify its digest and rerun the existing guard."
        elif key.startswith("MODULE_UNASSIGNED:") or key.startswith("MODULE_MAPPING_OBSOLETE:"):
            action = "Prepare a governed domain mapping correction for review; do not remove a module automatically."
        elif t["priority"] == "P0":
            action = "Preserve the blocker, inspect its evidence, repair in isolation and repeat the original test."
        elif t["state"] == "DEPENDENCY_PENDING":
            action = "Identify the missing dependency, record its owner and obtain verifiable evidence before activation."
        elif t["state"] == "CANDIDATE_REVIEW":
            action = "Review the isolated candidate against its canonical source and repeat domain acceptance tests."
        else:
            action = "Inspect the recorded inconsistency, prepare a bounded correction and measure the result."
        rows.append({"task_id": t["id"], "domain": t["domain"], "priority": t["priority"],
                     "core_state": t["state"], "proposed_action": action, "core_report_sha256": core_hash,
                     "state": "CONSTRUCTIVE_REVIEW_REQUIRED", "efficacy_verified": False,
                     "human_gate_required_for_release": True, "automatically_applied": False})
    return rows


def evaluate(root, core, records=None, value=None, previous=None, *, ledger=None, ledger_digest=None):
    core_hash, domains, inventory, tasks = core_context(core)
    if records is None:
        records = {"schema_version": 1, "candidates": []}
    fields(records, ("schema_version", "candidates"))
    if type(records["schema_version"]) is not int or records["schema_version"] != 1:
        raise ValueError("Unknown input schema")
    cache = {}
    reviews = review_index(ledger, ledger_digest)
    rows = [candidate(root, inventory, domains, r, cache, reviews) for r in array(records["candidates"], 100)]
    if len({r["id"] for r in rows}) != len(rows):
        raise ValueError("Duplicate candidate identifier")
    normalized_claims = {" ".join(r["claim"].casefold().split()) for r in rows}
    if len(normalized_claims) != len(rows):
        raise ValueError("Duplicate claim; reconcile without dropping critical context")
    def order(r):
        # Critical public-interest information stays first, even if negative or disputed.
        # Constructiveness breaks ties only for evidence-linked, non-contested candidates.
        eligible = r["relevance"]["eligible"]
        tier = 0 if r["critical"] else (1 if r["opportunity"]["state"] == "CONSTRUCTIVE_CANDIDATE" else
                                        2 if eligible else 3)
        return (tier, r["domain"], r["id"])
    rows.sort(key=order)
    current = {r["id"]: fingerprint(r) for r in rows}
    prior = {}
    if previous is not None:
        check_digest(previous, ENGINE)
        if previous.get("authority") != "HUMAN_GATE_HOLD" or previous.get("governance") != {k: False for k in DENY}:
            raise ValueError("Prior report authority drift")
        for r in array(previous["candidates"], 100):
            cid = identifier(r["id"])
            if cid in prior:
                raise ValueError("Duplicate prior candidate")
            prior[cid] = fingerprint(r)
    value_link = value_context(value, tasks, core["status"])
    blocked = (core["status"] == "BLOCKED" or
               (value is not None and value["status"] == "BLOCKED") or
               any(r["critical"] and not r["relevance"]["eligible"] for r in rows))
    result = {"algorithm": ENGINE, "schema_version": 1, "status": "BLOCKED" if blocked else "REVIEW_CANDIDATE",
              "authority": "HUMAN_GATE_HOLD", "core_report_sha256": core_hash, "core_status": core["status"],
              "governance": {k: False for k in DENY}, "release_authorised": False, "live_verified": False,
              "critical_review_queue": [r["id"] for r in rows if r["critical"] and not r["relevance"]["eligible"]],
              "reviewed_order": [r["id"] for r in rows if r["relevance"]["eligible"]],
              "ranking_policy": "R03", "ledger_digest": ledger_digest,
              "ranking_basis": "CRITICAL_THEN_REVIEWED_CONSTRUCTIVE_THEN_REVIEWED_CONTEXT_THEN_HOLD; NO_SENTIMENT_SCORE",
              "maintenance": sorted(tasks.values(), key=lambda t: (RANK[t["priority"]], t["domain"], t["id"])),
              "candidates": rows, "maintenance_opportunities": maintenance_opportunities(tasks, core_hash), "value_loop": value_link,
              "learning": {"baseline_provided": previous is not None,
                           "new": sorted(current.keys() - prior.keys()) if previous is not None else [],
                           "changed_review_required": sorted(k for k in current.keys() & prior.keys() if current[k] != prior[k]),
                           "unchanged": sorted(k for k in current.keys() & prior.keys() if current[k] == prior[k]),
                           "not_observed_not_resolved": sorted(prior.keys() - current.keys()),
                           "automatically_resolved": [], "automatically_ingested": []},
              "limitations": ["Exact excerpt and hash linkage is not semantic fact verification or independent corroboration.",
                              "Criticality and review records are supplied, not inferred or authenticated.",
                              "Scenario values are assumptions; impact values are reported, not independently measured.",
                              "No censorship, automatic publication, external platform integration, payments, or doctrine changes.",
                              "No proof of world-first or uniqueness. No automated learning promotion."]}
    result["report_sha256"] = fingerprint(result)
    return result


def attach_media_report(result, media):
    check_digest(result, ENGINE)
    check_digest(media, "WPA_POSITIVE_MEDIA_VALIDATION_R01")
    if (media.get("authority") != "HUMAN_GATE_HOLD"
            or media.get("release_authorised") is not False
            or media.get("automatic_ranking") is not False
            or media.get("social_impact_measured") is not False
            or media.get("status") not in ("REVIEW_REQUIRED", "MEDIA_HOLD")):
        raise ValueError("Media authority drift")
    rows = array(media["rows"], 1000)
    ids = [identifier(r["row_id"]) for r in rows]
    if len(set(ids)) != len(ids) or media["counts"]["retained"] != len(rows):
        raise ValueError("Media row mismatch")
    if any(r.get("fact_verified") is not False or r.get("release_authorised") is not False
           or r.get("criticality") != "UNASSESSED" or r.get("constructiveness") != "UNASSESSED"
           or r.get("state") not in ("HOLD", "EDITORIAL_REVIEW_REQUIRED") for r in rows):
        raise ValueError("Ungoverned media promotion")
    out = dict(result)
    out["journal_live_discovery"] = media
    out.pop("report_sha256")
    out["report_sha256"] = fingerprint(out)
    return out


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    p.add_argument("--synthesis", type=Path, required=True, help="Full local R01 report, not console summary")
    p.add_argument("--input", type=Path, help="Explicit public-source candidate JSON")
    p.add_argument("--ledger", type=Path, help="Separate editorial decisions")
    p.add_argument("--ledger-digest", help="Independent canonical ledger fingerprint")
    p.add_argument("--value", type=Path, help="Optional full Value Loop R01 report")
    p.add_argument("--previous", type=Path, help="Previous R02 review report")
    p.add_argument("--journal-as-of", help="Explicit UTC review date YYYY-MM-DD for the local Journal Watch snapshot")
    p.add_argument("--media-report", type=Path, help="Explicit local digest-bound Journal Live discovery report")
    p.add_argument("--report", type=Path, help="New output file outside repository")
    a = p.parse_args(argv)
    try:
        root = a.root.resolve(strict=True)
        if (a.ledger is None) != (a.ledger_digest is None):
            raise ValueError("Supply both ledger and digest")
        result = evaluate(root, read_input(a.synthesis), read_input(a.input) if a.input else None,
                          read_input(a.value) if a.value else None, read_input(a.previous) if a.previous else None,
                          ledger=read_input(a.ledger) if a.ledger else None, ledger_digest=a.ledger_digest)
        if a.journal_as_of:
            from datetime import date
            from wpa_positive_journal_input import evaluate as journal_input
            result["journal_watch_discovery"] = journal_input(root, date.fromisoformat(a.journal_as_of))
            result.pop("report_sha256")
            result["report_sha256"] = fingerprint(result)
        if a.media_report:
            result = attach_media_report(result, read_input(a.media_report))
        if a.report:
            output = reserve_output(root, a.report)
            with output.open("xb") as stream:
                stream.write(dump(result))
        # Console carries status and counts, not candidate text.
        print(dump({"algorithm": ENGINE, "status": result["status"], "authority": result["authority"],
                    "candidate_count": len(result["candidates"]), "maintenance_count": len(result["maintenance"]),
                    "journal_watch_status": result.get("journal_watch_discovery", {}).get("status", "NOT_PROVIDED"),
                    "journal_watch_candidate_count": result.get("journal_watch_discovery", {}).get("candidate_count", 0),
                    "journal_live_status": result.get("journal_live_discovery", {}).get("status", "NOT_PROVIDED"),
                    "journal_live_candidate_count": result.get("journal_live_discovery", {}).get("counts", {}).get("retained", 0),
                    "report_sha256": result["report_sha256"]}).decode(), end="")
        return int(result["status"] == "BLOCKED")
    except (OSError, ValueError, KeyError, TypeError, AttributeError) as exc:
        print(dump({"algorithm": ENGINE, "status": "BLOCKED", "reason": type(exc).__name__}).decode(), end="")
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
