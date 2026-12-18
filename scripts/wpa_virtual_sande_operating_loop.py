#!/usr/bin/env python3
"""Local WPA operating review: run existing engines; never activate services."""
from __future__ import annotations
import argparse
from datetime import date, datetime, timezone
import json
from pathlib import Path
import re
import subprocess
import sys

from wpa_self_correction import dump, read_json, reserve_output
import wpa_institutional_synthesis as core_engine
from wpa_proactive_observations import collect
import wpa_value_loop as value_engine
import wpa_positive_synthesis as positive_engine
import wpa_positive_journal_input as journal_engine
import wpa_first_sale as sale_engine

ENGINE = "WPA_VS_OPERATING_LOOP_R01"
PACKET = "WPA_VS_OPERATING_PACKET_R01"
HOLD = "HUMAN_GATE_HOLD"
MONEY = ("gross_sales_cents", "refunds_cents", "payment_fees_cents",
         "direct_cost_cents", "fixed_cost_cents", "api_cost_cents",
         "tax_reserve_cents", "approved_api_budget_cents")


def actuals(record=None):
    """Owner-reported EUR aggregate review; no accounting certification."""
    if record is None:
        return {"status": "NOT_PROVIDED", "basis": "UNKNOWN",
                "self_sustaining_proven": False, "spend_authorised": False}
    fields = {"schema_version", "period_start", "period_end", "currency", "evidence_sha256", *MONEY}
    if not isinstance(record, dict) or set(record) != fields:
        raise ValueError("Unexpected aggregate ledger fields")
    if type(record["schema_version"]) is not int or record["schema_version"] != 1 or record["currency"] != "EUR":
        raise ValueError("Expected EUR ledger v1")
    start, end = (date.fromisoformat(record[k]) for k in ("period_start", "period_end"))
    if start > end or end > datetime.now(timezone.utc).date():
        raise ValueError("Invalid closed ledger period")
    for k in MONEY:
        if type(record[k]) is not int or not 0 <= record[k] <= 100_000_000:
            raise ValueError("Invalid integer-cent aggregate")
    hashes = record["evidence_sha256"]
    if not isinstance(hashes, dict) or set(hashes) != {"sales", "costs", "api_invoice", "budget"}:
        raise ValueError("Missing evidence references")
    if any(not isinstance(x, str) or not re.fullmatch(r"[0-9a-f]{64}", x) for x in hashes.values()):
        raise ValueError("Invalid evidence digest")
    net = record["gross_sales_cents"] - record["refunds_cents"] - record["payment_fees_cents"]
    costs = sum(record[k] for k in ("direct_cost_cents", "fixed_cost_cents", "api_cost_cents", "tax_reserve_cents"))
    balance = net - costs
    remaining = record["approved_api_budget_cents"] - record["api_cost_cents"]
    return {"status": "DEFICIT_REVIEW" if balance < 0 else "BALANCED_REVIEW" if balance == 0 else "SURPLUS_REVIEW",
            "basis": "OWNER_REPORTED_NOT_INDEPENDENTLY_VERIFIED", "currency": "EUR",
            "period_start": start.isoformat(), "period_end": end.isoformat(),
            "net_sales_cents": net, "costs_and_reserve_cents": costs,
            "operating_balance_cents": balance, "api_budget_remaining_cents": max(0, remaining),
            "api_budget_status": "OVER_REPORTED_BUDGET" if remaining < 0 else "WITHIN_REPORTED_BUDGET",
            "evidence_sha256": hashes, "ledger_sha256": core_engine.fingerprint(record),
            "self_sustaining_proven": False, "spend_authorised": False}


def packet_text(p):
    return json.dumps(p, ensure_ascii=True, sort_keys=True, separators=(",", ":")) + "\n"


def packet(core, value, positive):
    """Bounded, non-confidential summary: exclude all private actuals and raw claims."""
    refs = {"institutional": core, "value": value, "positive": positive}
    if positive["core_report_sha256"] != core["report_sha256"] or positive["value_loop"]["report_sha256"] != value["report_sha256"]:
        raise ValueError("Engine linkage mismatch")
    for r in refs.values():
        positive_engine.check_digest(r, r["algorithm"])
    tasks = core["tasks"]
    candidates = positive["candidates"]
    p = {"version": PACKET, "human_gate": "HOLD", "release_authorised": False,
         "live_verified": False, "external_calls": False, "paid_calls": 0,
         "summary_only": True, "private_financial_data": "NOT_SHARED",
         "self_sustaining_proven": False,
         "status": "BLOCKED" if any(r["status"] == "BLOCKED" for r in refs.values()) else "REVIEW_CANDIDATE",
         "engines": {k: {"algorithm": v["algorithm"], "status": v["status"], "sha256": v["report_sha256"]}
                     for k, v in refs.items()},
         "task_counts": {k: sum(t["priority"] == k for t in tasks) for k in core_engine.RANK},
         "priority_sample": [{"id": t["id"], "domain": t["domain"], "priority": t["priority"], "state": t["state"]}
                             for t in sorted(tasks, key=lambda t: (core_engine.RANK[t["priority"]], t["domain"], t["id"]))[:8]],
         "candidate_count": len(candidates), "critical_count": sum(bool(r["critical"]) for r in candidates),
         "candidate_hold_count": sum(r["truth"]["state"] != "EXACT_EVIDENCE_LINKED_REVIEW_REQUIRED" for r in candidates),
         "portfolio_count": len(value["products"]),
         "portfolio_source_hold_count": sum(r["state"] == "SOURCE_BLOCKED" for r in value["products"]),
         "scenarios": [{"name": r["name"], "basis": r["basis"], "monthly_surplus_cents": r["monthly_surplus_cents"],
                        "break_even_units": r["break_even_units"]} for r in value["scenarios"]]}
    if len(packet_text(p)) > 6000:
        raise ValueError("Packet exceeds existing evidence window")
    return p


def run(root, *, records=None, previous_core=None, previous_positive=None, ledger=None, first_sale=None, as_of=None):
    policy = read_json(root, core_engine.POLICY)
    registry = read_json(root, core_engine.REGISTRY)
    if previous_core is not None:
        positive_engine.core_context(previous_core)
    core = core_engine.synthesize(policy, registry, core_engine.collect_inventory(root, policy, registry),
                                  core_engine.run_audit(root, None), previous_core, collect(root))
    value = value_engine.evaluate(root, core)
    positive = positive_engine.evaluate(root, core, records, value, previous_positive)
    positive["journal_watch_discovery"] = journal_engine.evaluate(root, as_of or datetime.now(timezone.utc).date())
    positive.pop("report_sha256")
    positive["report_sha256"] = core_engine.fingerprint(positive)
    summary = packet(core, value, positive)
    money = actuals(ledger)
    sale = sale_engine.evaluate(first_sale) if first_sale is not None else {"status": "NOT_PROVIDED"}
    report = {"algorithm": ENGINE, "status": summary["status"], "authority": HOLD,
              "operational_engines": {"institutional": core, "positive": positive, "value": value},
              "local_economics": money, "local_first_sale": sale, "packet": summary,
              "economic_readiness": "HOLD" if money["status"] in ("NOT_PROVIDED", "DEFICIT_REVIEW")
                  or money.get("api_budget_status") == "OVER_REPORTED_BUDGET" or sale["status"] != "HUMAN_REVIEW_REQUIRED"
                  else "HUMAN_REVIEW_REQUIRED",
              "live_verified": False, "commercial_activation": False, "automatic_deployment": False,
              "release_authorised": False, "paid_calls": 0,
              "limitations": ["Local snapshot, not live runtime or independent fact verification.",
                              "Financial measurements are supplied aggregates; pilot scenarios are assumptions.",
                              "First-sale metadata does not verify seller, buyer or tax compliance.",
                              "No automatic repair, publication, spending, reinvestment or knowledge promotion.",
                              "Packet excludes private actuals, seller snapshot, raw documents and candidate claims."]}
    report["report_sha256"] = core_engine.fingerprint(report)
    return report


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    for arg in ("records", "previous-core", "previous-positive", "ledger", "first-sale"):
        parser.add_argument("--" + arg, type=Path)
    parser.add_argument("--report", type=Path, required=True, help="New PRIVATE full report outside repository")
    parser.add_argument("--packet", type=Path, required=True, help="New review-only summary JSON outside repository")
    args = parser.parse_args(argv)
    try:
        root = args.root.resolve(strict=True)
        report_path, packet_path = (reserve_output(root, p) for p in (args.report, args.packet))
        if report_path == packet_path or report_path.is_relative_to(packet_path) or packet_path.is_relative_to(report_path):
            raise ValueError("Distinct outputs required")
        inputs = {}
        for key in ("records", "previous_core", "previous_positive", "ledger", "first_sale"):
            p = getattr(args, key)
            if p is not None:
                if key in ("ledger", "first_sale") and p.resolve(strict=True).is_relative_to(root):
                    raise ValueError("Private evidence must be outside repository")
                inputs[key] = positive_engine.read_input(p)
        result = run(root, **inputs)
        with report_path.open("xb") as stream:
            stream.write(dump(result))
        with packet_path.open("x", encoding="ascii", newline="\n") as stream:
            stream.write(packet_text(result["packet"]))
        print(json.dumps({"algorithm": ENGINE, "status": result["status"], "authority": HOLD,
                          "report_sha256": result["report_sha256"], "paid_calls": 0}))
        return int(result["status"] == "BLOCKED")
    except (OSError, ValueError, KeyError, TypeError, AttributeError, subprocess.SubprocessError) as exc:
        print(json.dumps({"algorithm": ENGINE, "status": "BLOCKED", "reason": type(exc).__name__}))
        return 1


if __name__ == "__main__":
    sys.exit(main())
