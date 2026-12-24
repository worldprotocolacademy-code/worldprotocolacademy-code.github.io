#!/usr/bin/env python3
"""Read-only WPA value planning adapter. No commercial or release authority."""
import argparse
import hashlib
import json
from pathlib import Path
from wpa_self_correction import checked_path, dump

REGISTER = "data/wpa-value-loop-r01.json"
POLICY = "data/wpa-synthesis-loop-policy.json"
DENY = ("commercial_activation", "external_calls", "automatic_publication", "canonical_writes")
FIELDS = ("units", "price_cents", "variable_cost_cents", "monthly_fixed_cents", "fee_bps", "refund_bps")

def scenario(s):
    if any(type(s.get(k)) is not int or not 0 <= s[k] <= 100_000_000 for k in FIELDS):
        raise ValueError("Invalid scenario input")
    if s["fee_bps"] + s["refund_bps"] > 10000:
        raise ValueError("Invalid deductions")
    # Integer cents; conservative per-unit rounding; no float ambiguity.
    price = s["price_cents"]
    net = price * (10000 - s["fee_bps"] - s["refund_bps"]) // 10000
    margin = net - s["variable_cost_cents"]
    fixed = s["monthly_fixed_cents"]
    units = s["units"]
    return {"name": s["name"], "basis": "ASSUMPTION", "gross_cents": price * units,
            "net_after_assumed_deductions_cents": net * units,
            "total_cost_cents": fixed + s["variable_cost_cents"] * units,
            "monthly_surplus_cents": margin * units - fixed,
            "break_even_units": (fixed + margin - 1) // margin if margin > 0 else None}

def read(root, rel):
    return json.loads(checked_path(root, rel).read_text(encoding="utf-8"))

def digest(root, rel):
    return hashlib.sha256(checked_path(root, rel).read_bytes()).hexdigest()

def evaluate(root, synthesis=None):
    reg = read(root, REGISTER)
    policy = read(root, POLICY)
    if reg["schema_version"] != 1 or reg["algorithm"] != "WPA_VALUE_LOOP_R01" or any(reg.get(k) is not False for k in DENY):
        raise ValueError("Governance drift")
    if policy.get("commercial_activation") is not False:
        raise ValueError("Synthesis commercial boundary drift")
    domains = {d["id"] for d in policy["domains"]}
    ids = [p["id"] for p in reg["products"]]
    if len(ids) != len(set(ids)) or len(ids) != 10:
        raise ValueError("Unexpected portfolio")
    if reg["pilot"]["id"] not in ids:
        raise ValueError("Unknown pilot")
    if synthesis is not None:
        if synthesis.get("algorithm") != policy["algorithm"] or synthesis.get("status") not in ("BLOCKED","REVIEW_CANDIDATE"):
            raise ValueError("Invalid synthesis report")
        raw = dict(synthesis)
        expected = raw.pop("report_sha256", None)
        if hashlib.sha256(dump(raw)).hexdigest() != expected:
            raise ValueError("Synthesis report digest mismatch")
    rows = []
    for p in reg["products"]:
        if p["domain"] not in domains or any(p[k] is not None for k in ("actual_revenue_eur","actual_cost_eur","validated_demand")):
            raise ValueError("Unverified commercial claims or unknown domain")
        try:
            sha = digest(root, p["source"])
        except (OSError, ValueError):
            sha = None
        related = [] if synthesis is None else [t["id"] for t in synthesis["tasks"] if p["domain"] in t["affected_domains"]]
        rows.append({"id":p["id"], "sector":p["sector"], "candidate":p["candidate"], "audience":p["audience"],
                     "source":p["source"], "source_sha256":sha,
                     "state":"REVIEW_REQUIRED" if sha else "SOURCE_BLOCKED",
                     "synthesis_tasks":related, "next_step":p["next_step"],
                     "actual_revenue_eur":None,"actual_cost_eur":None,"validated_demand":None})
    report = {"algorithm":reg["algorithm"],"status":"BLOCKED" if any(not p["source_sha256"] for p in rows) or (synthesis is not None and synthesis["status"]=="BLOCKED") else "REVIEW_CANDIDATE",
              "commercial_authority":"HUMAN_GATE_HOLD", "synthesis_status":synthesis["status"] if synthesis is not None else "NOT_PROVIDED",
              "governance":{k:False for k in DENY},
              "source_digests":{p:digest(root,p) for p in [REGISTER]+reg["governance_sources"]},
              "products":rows,"pilot_sha256":digest(root,reg["pilot"]["source"]),
              "scenarios":[scenario(s) for s in reg["pilot"]["scenarios"]],
              "scenario_basis":reg["pilot"]["scenario_basis"],"market_gates":reg["market_gates"],
              "release_authorised":False,"live_verified":False}
    report["report_sha256"] = hashlib.sha256(dump(report)).hexdigest()
    return report

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--synthesis",type=Path,help="Optional existing local R01 report")
    a=p.parse_args()
    report=evaluate(a.root, json.loads(a.synthesis.read_text(encoding="utf-8")) if a.synthesis else None)
    print(dump(report).decode(),end="")
    return 1 if report["status"]=="BLOCKED" else 0

if __name__ == "__main__":
    raise SystemExit(main())
