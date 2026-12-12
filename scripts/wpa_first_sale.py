#!/usr/bin/env python3
"""WPA first-sale readiness: private snapshot, delivery reconciliation, cost scenarios.
No network, payment, publication, buyer data or institutional release authority.
"""
import argparse
from collections import Counter
from datetime import date
import hashlib
import json
import re
from pathlib import Path

from wpa_self_correction import dump, reserve_output

ENGINE = "WPA_FIRST_SALE_R01"
PRODUCTS = {"state-symbols-2026": 1900, "wpa-compendium-2026": 5900}
GATES = ("seller_tax", "rights_and_licence", "edition_and_corrections",
         "consumer_terms_privacy", "buyer_delivery_test", "costs_and_support")
SHA = re.compile(r"[0-9a-f]{64}")


def integer(value, low=0, high=100_000_000):
    if type(value) is not int or not low <= value <= high:
        raise ValueError("Invalid bounded integer")
    return value


def bounded_text(value, limit=200):
    if not isinstance(value, str) or not value.strip() or len(value) > limit or "\x00" in value:
        raise ValueError("Invalid text field")
    return value


def exact(obj, keys):
    if not isinstance(obj, dict) or set(obj) != set(keys):
        raise ValueError("Unexpected input fields")
    return obj


def digest(value):
    return hashlib.sha256(dump(value)).hexdigest()


def economics(price_cents, units, fee_bps, fixed_fee_cents, refund_bps,
              variable_cost_cents, monthly_fixed_cents):
    # All inputs in same currency; fixed fee is a user assumption, not FX conversion.
    price, units, fee, fixed_fee, refunds, variable, fixed = map(integer, (
        price_cents, units, fee_bps, fixed_fee_cents, refund_bps,
        variable_cost_cents, monthly_fixed_cents))
    if fee + refunds > 10000:
        raise ValueError("Deductions exceed price")
    net = price * (10000 - fee - refunds) // 10000 - fixed_fee
    margin = net - variable
    return {"basis": "ASSUMPTION_NOT_FORECAST", "gross_cents": price * units,
            "after_assumed_fees_and_refunds_cents": net * units,
            "contribution_cents": margin * units,
            "monthly_surplus_before_income_tax_cents": margin * units - fixed,
            "break_even_units": (fixed + margin - 1) // margin if margin > 0 else None}


def inspect_product(row, seller_ready):
    exact(row, ("id", "price_cents", "currency", "published", "files", "approved_delivery",
                "gate_records", "cost_scenario"))
    pid = row["id"]
    if pid not in PRODUCTS or row["currency"] != "EUR" or type(row["published"]) is not bool:
        raise ValueError("Unexpected product or currency")
    price = integer(row["price_cents"])
    blockers = []
    if price != PRODUCTS[pid]:
        blockers.append("EXISTING_PRICE_CHANGED_REVIEW_REQUIRED")
    if not seller_ready:
        blockers.append("PROVIDER_NOT_READY")
    if row["published"]:
        blockers.append("ALREADY_PUBLISHED_RECONCILE_WITH_HUMAN")
    files = row["files"]
    if not isinstance(files, list) or len(files) > 200:
        raise ValueError("Invalid buyer file list")
    observed = []
    for f in files:
        exact(f, ("name", "size_bytes"))
        observed.append((bounded_text(f["name"]), integer(f["size_bytes"], 1, 250_000_000)))
    if not observed:
        blockers.append("NO_BUYER_FILES")
    if len(set(name.casefold() for name, _ in observed)) != len(observed):
        blockers.append("DUPLICATE_BUYER_FILENAMES")
    if pid == "wpa-compendium-2026" and any("founder" in n.casefold() for n, _ in observed) and any(
            "standard" in n.casefold() for n, _ in observed):
        blockers.append("MIXED_STANDARD_AND_FOUNDER_EDITION")
    approved = row["approved_delivery"]
    if not isinstance(approved, list) or len(approved) > 200:
        raise ValueError("Invalid approved manifest")
    expected = []
    for f in approved:
        exact(f, ("name", "size_bytes", "sha256"))
        if not isinstance(f["sha256"], str) or not SHA.fullmatch(f["sha256"]):
            raise ValueError("Invalid approved file digest")
        expected.append((bounded_text(f["name"]), integer(f["size_bytes"], 1, 250_000_000)))
    if not expected or len(set(n.casefold() for n, _ in expected)) != len(expected) or Counter(observed) != Counter(expected):
        blockers.append("BUYER_FILE_MANIFEST_NOT_RECONCILED")
    # Metadata can be reconciled only; actual uploaded bytes need independent testing.
    gate_records = row["gate_records"]
    if not isinstance(gate_records, dict) or set(gate_records) - set(GATES):
        raise ValueError("Unknown commercial gate")
    for gate in GATES:
        record = gate_records.get(gate)
        if record is None:
            blockers.append("MISSING_GATE:" + gate)
            continue
        exact(record, ("state", "evidence_sha256"))
        if record["state"] not in ("REVIEWED_PASS_RECORDED", "FAIL", "PENDING"):
            raise ValueError("Invalid gate record")
        h = record["evidence_sha256"]
        if not isinstance(h, str) or not SHA.fullmatch(h):
            raise ValueError("Invalid private evidence digest")
        if record["state"] != "REVIEWED_PASS_RECORDED":
            blockers.append("UNPASSED_GATE:" + gate)
    s = row["cost_scenario"]
    result = None
    if s is not None:
        exact(s, ("units", "fee_bps", "fixed_fee_cents", "refund_bps", "variable_cost_cents", "monthly_fixed_cents"))
        result = economics(price, **s)
    return {"id": pid, "price_cents": price, "currency": "EUR", "buyer_file_count": len(observed),
            "status": "BLOCKED" if blockers else "HUMAN_REVIEW_REQUIRED",
            "blockers": sorted(blockers), "scenario": result,
            "manifest_metadata_only": True, "actual_buyer_bytes_verified": False,
            "review_records_authenticated": False, "publish_authorised": False,
            "commercial_activation": False}


def evaluate(snapshot):
    exact(snapshot, ("schema_version", "as_of", "provider_can_publish", "email_confirmed", "products"))
    if type(snapshot["schema_version"]) is not int or snapshot["schema_version"] != 1:
        raise ValueError("Unknown snapshot schema")
    date.fromisoformat(snapshot["as_of"])
    if any(type(snapshot[k]) is not bool for k in ("provider_can_publish", "email_confirmed")):
        raise ValueError("Invalid provider state")
    products = snapshot["products"]
    if not isinstance(products, list) or len(products) != len(PRODUCTS):
        raise ValueError("Expected existing two-product store")
    if {p["id"] for p in products} != set(PRODUCTS):
        raise ValueError("Invalid product set")
    seller_ready = snapshot["provider_can_publish"] and snapshot["email_confirmed"]
    rows = sorted((inspect_product(p, seller_ready) for p in products), key=lambda p: p["id"])
    out = {"algorithm": ENGINE, "as_of": snapshot["as_of"], "status": "BLOCKED" if any(
        p["status"] == "BLOCKED" for p in rows) else "HUMAN_REVIEW_REQUIRED",
           "products": rows, "snapshot_sha256": digest(snapshot),
           "authority": "HUMAN_GATE_HOLD", "release_authorised": False,
           "commercial_activation": False, "external_calls": False,
           "limitations": ["Provider status and file metadata are reported, not authenticated by this offline tool.",
                           "No actual uploaded bytes, reviewer identity, tax or rights approval can be inferred.",
                           "No personal data, sales claims, prediction, payment or publication.",
                           "Use fresh private evidence and separate HG2/HG3 owner approval."]}
    out["report_sha256"] = digest(out)
    return out


def unique_pairs(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError("Duplicate JSON key")
        result[key] = value
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--snapshot", type=Path, required=True)
    parser.add_argument("--report", type=Path)
    a = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    try:
        if a.snapshot.is_symlink() or not a.snapshot.is_file() or a.snapshot.stat().st_size > 1_000_000:
            raise ValueError("Bounded private snapshot required")
        if a.snapshot.resolve().is_relative_to(root):
            raise ValueError("Private snapshot must remain outside repository")
        snapshot = json.loads(a.snapshot.read_text(encoding="utf-8"), object_pairs_hook=unique_pairs)
        result = evaluate(snapshot)
        if a.report:
            target = reserve_output(root, a.report)
            with target.open("xb") as stream:
                stream.write(dump(result))
        print(dump(result).decode(), end="")
        return int(result["status"] == "BLOCKED")
    except (OSError, ValueError, KeyError, TypeError, AttributeError) as exc:
        print(dump({"status": "BLOCKED", "reason": type(exc).__name__}).decode(), end="")
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
