import copy
import unittest
from wpa_virtual_sande_operating_loop import actuals, packet, packet_text
from wpa_institutional_synthesis import fingerprint


def ledger():
    return dict(schema_version=1, period_start="2025-01-01", period_end="2025-01-31", currency="EUR",
                gross_sales_cents=10000, refunds_cents=1000, payment_fees_cents=500, direct_cost_cents=2000,
                fixed_cost_cents=1000, api_cost_cents=1000, tax_reserve_cents=500, approved_api_budget_cents=700,
                evidence_sha256={k: "a"*64 for k in ("sales", "costs", "api_invoice", "budget")})


def digest(r):
    r["report_sha256"] = fingerprint(r)
    return r


class OperatingLoopTests(unittest.TestCase):
    def test_no_actuals_is_unknown(self):
        self.assertEqual(actuals()["status"], "NOT_PROVIDED")
        self.assertFalse(actuals()["self_sustaining_proven"])

    def test_reported_ledger_arithmetic_and_budget(self):
        r = actuals(ledger())
        self.assertEqual(r["net_sales_cents"], 8500)
        self.assertEqual(r["costs_and_reserve_cents"], 4500)
        self.assertEqual(r["operating_balance_cents"], 4000)
        self.assertEqual(r["api_budget_status"], "OVER_REPORTED_BUDGET")
        self.assertFalse(r["spend_authorised"])
        self.assertFalse(r["self_sustaining_proven"])

    def test_deficit_and_invalid_inputs(self):
        x = ledger()
        x["gross_sales_cents"] = 0
        self.assertEqual(actuals(x)["status"], "DEFICIT_REVIEW")
        for change in ({"api_cost_cents": -1}, {"api_cost_cents": True}, {"currency": "USD"},
                       {"period_end": "2999-01-01"}, {"customer": "not allowed"}, {"evidence_sha256": {}}):
            with self.assertRaises(ValueError):
                actuals(dict(ledger(), **change))

    def test_packet_link_and_privacy(self):
        core = digest({"algorithm": "WPA_SYNTHESIS_LOOP_R01", "status": "REVIEW_CANDIDATE", "tasks": []})
        val = digest({"algorithm": "WPA_VALUE_LOOP_R01", "status": "REVIEW_CANDIDATE",
                      "products": [{"state": "REVIEW_REQUIRED"}]*10, "scenarios": [
                          {"name": k, "basis": "ASSUMPTION", "monthly_surplus_cents": 1, "break_even_units": 1}
                          for k in ("conservative", "base", "high")]})
        pos = digest({"algorithm": "WPA_POSITIVE_SYNTHESIS_R02", "status": "REVIEW_CANDIDATE",
                      "core_report_sha256": core["report_sha256"], "value_loop": {"report_sha256": val["report_sha256"]},
                      "candidates": [{"critical": False, "truth": {"state": "HOLD"}, "claim": "PRIVATE_RAW_CLAIM"}]})
        p = packet(core, val, pos)
        self.assertNotIn("PRIVATE_RAW_CLAIM", packet_text(p))
        self.assertEqual(p["candidate_hold_count"], 1)
        self.assertEqual(p["private_financial_data"], "NOT_SHARED")
        self.assertFalse(p["self_sustaining_proven"])
        bad = copy.deepcopy(pos)
        bad["core_report_sha256"] = "0"*64
        with self.assertRaises(ValueError):
            packet(core, val, bad)
        bad = copy.deepcopy(val)
        bad["status"] = "BLOCKED"
        with self.assertRaises(ValueError):
            packet(core, bad, pos)


if __name__ == "__main__":
    unittest.main()
