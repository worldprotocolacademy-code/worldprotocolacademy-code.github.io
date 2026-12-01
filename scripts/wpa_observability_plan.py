#!/usr/bin/env python3
"""Read-only, local Cloudflare observability candidate planner. Never sends a request."""
import argparse
import json
import math
import pathlib
import tomllib
from decimal import Decimal

ROOT = pathlib.Path(__file__).resolve().parents[1]
POLICY = ROOT / "data/wpa-observability-cost-policy.json"

def read_policy():
    return json.loads(POLICY.read_text(encoding="utf-8"))

def inspect_source(policy):
    result = []
    for worker in policy["workers"]:
        path = ROOT / worker["config"]
        raw = path.read_text(encoding="utf-8")
        cfg = tomllib.loads(raw) if path.suffix == ".toml" else json.loads(raw)
        if cfg["name"] != worker["worker"]:
            raise ValueError("Worker identity mismatch: " + worker["config"])
        disabled = worker.get("disabled_var")
        if disabled and cfg.get("vars", {}).get(disabled) != "DISABLED":
            raise ValueError("Disabled scaffold requires review: " + worker["worker"])
        result.append({"worker": worker["worker"], "config": worker["config"],
                       "source_observability_explicit": "observability" in cfg,
                       "profile": worker["profile"], "live_status": "UNVERIFIED"})
    return result

def plan_worker(worker, observed):
    name = worker["worker"]
    out = {"worker": name, "status": "HOLD", "candidate": None}
    if worker["profile"] == "KEEP_DISABLED_SCAFFOLD":
        return {**out, "reason": "Preserve disabled scaffold; no activation or logging changes."}
    if not isinstance(observed, dict) or observed.get("worker") != name:
        return {**out, "reason": "No matching live configuration snapshot."}
    if not isinstance(observed.get("observed_at"), str) or not observed["observed_at"].strip():
        return {**out, "reason": "Missing observation timestamp."}
    if observed.get("logs_enabled") is not True or observed.get("persist") is not True:
        return {**out, "reason": "Do not enable persistence or logging."}
    if observed.get("invocation_logs") is False:
        return {**out, "status": "NO_CHANGE", "reason": "Invocation logs already off."}
    if observed.get("invocation_logs") is not True:
        return {**out, "reason": "Invocation setting unverified."}
    if observed.get("exports_verified_absent") is not True:
        return {**out, "reason": "Check export destinations and consumers before changing telemetry."}
    if observed.get("error_coverage_verified") is not True:
        return {**out, "reason": "Verify failures and security-event visibility in staging first."}
    if worker["profile"] == "PRODUCTION_GATED" and observed.get("staging_accepted") is not True:
        return {**out, "reason": "Staging acceptance is required before production change."}
    # Deliberately emit a field-level change, not a replacement settings object.
    # Never change sampling, logs.enabled, persist, trace settings, exports or audit records.
    return {**out, "status": "HUMAN_GATE", "reason": "Candidate only; compare live settings again before approval.",
            "observed_at": observed["observed_at"],
            "candidate": {"field": "observability.logs.invocation_logs", "before": True, "after": False},
            "rollback": {"field": "observability.logs.invocation_logs", "value": True}}

def number(value):
    if isinstance(value, bool):
        raise ValueError("Usage must be numeric")
    n = Decimal(str(value))
    if not n.is_finite() or n < 0:
        raise ValueError("Usage must be finite and nonnegative")
    return n

def paid_cost(ingestion_gb, storage_gb_month):
    ingestion, storage = number(ingestion_gb), number(storage_gb_month)
    i = max(Decimal(0), ingestion - Decimal(50)) * Decimal("0.25")
    s = max(Decimal(0), storage - Decimal(10)) * Decimal("0.10")
    return {"ingestion_usd": str(i.quantize(Decimal("0.01"))),
            "storage_usd": str(s.quantize(Decimal("0.01"))),
            "additional_usd": str((i+s).quantize(Decimal("0.01")))}

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--snapshot", type=pathlib.Path, help="Optional local sanitized live settings JSON")
    parser.add_argument("--ingestion-gb", type=str)
    parser.add_argument("--storage-gb-month", type=str)
    args = parser.parse_args()
    policy = read_policy()
    observed = json.loads(args.snapshot.read_text(encoding="utf-8")) if args.snapshot else []
    if not isinstance(observed, list) or any(not isinstance(row, dict) or not isinstance(row.get("worker"), str) for row in observed):
        parser.error("snapshot must be an array of named Worker records")
    names = [row["worker"] for row in observed]
    if len(names) != len(set(names)):
        parser.error("duplicate Worker snapshot")
    by_name = {row["worker"]: row for row in observed}
    output = {"status": "CANDIDATE_NOT_APPLIED", "source_inventory": inspect_source(policy),
              "plan": [plan_worker(w, by_name.get(w["worker"])) for w in policy["workers"]]}
    if (args.ingestion_gb is None) != (args.storage_gb_month is None):
        parser.error("provide both measured ingestion and measured storage")
    if args.ingestion_gb is not None:
        output["estimated_paid_additional_observability_only"] = paid_cost(args.ingestion_gb, args.storage_gb_month)
    print(json.dumps(output, indent=2))

if __name__ == "__main__":
    main()
