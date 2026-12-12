import copy
import unittest
from wpa_first_sale import GATES, PRODUCTS, economics, evaluate


def fixture():
    rows = []
    for pid, price in PRODUCTS.items():
        rows.append({"id": pid, "price_cents": price, "currency": "EUR", "published": False,
                     "files": [{"name": "reviewed.zip", "size_bytes": 123}],
                     "approved_delivery": [{"name": "reviewed.zip", "size_bytes": 123, "sha256": "a"*64}],
                     "gate_records": {g: {"state": "REVIEWED_PASS_RECORDED", "evidence_sha256": "b"*64} for g in GATES},
                     "cost_scenario": None})
    return {"schema_version": 1, "as_of": "2026-12-12", "provider_can_publish": True,
            "email_confirmed": True, "products": rows}


class FirstSaleTests(unittest.TestCase):
    def test_even_all_records_never_authorise_publication(self):
        report = evaluate(fixture())
        self.assertEqual(report["status"], "HUMAN_REVIEW_REQUIRED")
        self.assertFalse(report["release_authorised"])
        self.assertFalse(report["commercial_activation"])
        for p in report["products"]:
            self.assertFalse(p["publish_authorised"])
            self.assertFalse(p["actual_buyer_bytes_verified"])
            self.assertFalse(p["review_records_authenticated"])

    def test_provider_ready_is_not_legal_readiness(self):
        data = fixture()
        data["products"][0]["gate_records"] = {}
        report = evaluate(data)
        self.assertEqual(report["products"][0]["status"], "BLOCKED")
        self.assertIn("MISSING_GATE:seller_tax", report["products"][0]["blockers"])
        self.assertEqual(report["products"][1]["status"], "HUMAN_REVIEW_REQUIRED")

    def test_duplicate_and_mixed_editions_detected(self):
        data = fixture()
        p = data["products"][1]
        p["files"] = [{"name": "Standard.zip", "size_bytes": 123},
                      {"name": "STANDARD.zip", "size_bytes": 123},
                      {"name": "Founders.zip", "size_bytes": 124}]
        reasons = evaluate(data)["products"][1]["blockers"]
        for code in ("DUPLICATE_BUYER_FILENAMES", "MIXED_STANDARD_AND_FOUNDER_EDITION", "BUYER_FILE_MANIFEST_NOT_RECONCILED"):
            self.assertIn(code, reasons)

    def test_name_and_size_drift(self):
        data = fixture()
        data["products"][0]["files"][0]["size_bytes"] = 124
        self.assertIn("BUYER_FILE_MANIFEST_NOT_RECONCILED", evaluate(data)["products"][0]["blockers"])

    def test_published_requires_reconciliation(self):
        data = fixture()
        data["products"][0]["published"] = True
        self.assertIn("ALREADY_PUBLISHED_RECONCILE_WITH_HUMAN", evaluate(data)["products"][0]["blockers"])

    def test_provider_hold(self):
        data = fixture()
        data["provider_can_publish"] = False
        self.assertTrue(all("PROVIDER_NOT_READY" in p["blockers"] for p in evaluate(data)["products"]))

    def test_economics_conservative_reserves(self):
        r = economics(1900, 10, 1500, 100, 500, 600, 12000)
        self.assertEqual(r["gross_cents"], 19000)
        self.assertEqual(r["contribution_cents"], 8200)
        self.assertEqual(r["monthly_surplus_before_income_tax_cents"], -3800)
        self.assertEqual(r["break_even_units"], 15)
        self.assertIsNone(economics(100, 1, 1000, 100, 0, 0, 20)["break_even_units"])

    def test_invalid_numeric_and_private_data_fields(self):
        with self.assertRaises(ValueError):
            economics(1900, True, 1500, 100, 500, 600, 12000)
        with self.assertRaises(ValueError):
            economics(1900, 10, 9000, 100, 2000, 0, 0)
        data = fixture()
        data["buyer_email"] = "not permitted"
        with self.assertRaises(ValueError):
            evaluate(data)

    def test_determinism(self):
        a = fixture()
        self.assertEqual(evaluate(a), evaluate(copy.deepcopy(a)))


if __name__ == "__main__":
    unittest.main()
