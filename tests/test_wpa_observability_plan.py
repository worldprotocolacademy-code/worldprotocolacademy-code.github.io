import importlib.util
import pathlib
import unittest

P = pathlib.Path(__file__).resolve().parents[1] / "scripts/wpa_observability_plan.py"
SPEC = importlib.util.spec_from_file_location("plan", P)
M = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(M)

class PolicyTests(unittest.TestCase):
    def setUp(self):
        self.policy = M.read_policy()
        self.stage, self.prod, self.room, self.media, self.commerce, self.student = self.policy["workers"]
        self.live = dict(worker=self.stage["worker"], observed_at="2026-12-01T10:00:00Z",
                         logs_enabled=True, persist=True, invocation_logs=True,
                         exports_verified_absent=True, error_coverage_verified=True)
    def test_inventory(self):
        rows = M.inspect_source(self.policy)
        self.assertEqual(len(rows), 6)
        self.assertTrue(all(r["live_status"] == "UNVERIFIED" for r in rows))
    def test_unknown_is_hold(self):
        self.assertEqual(M.plan_worker(self.stage, None)["status"], "HOLD")
    def test_no_enable(self):
        for k in ("logs_enabled", "persist"):
            self.assertIsNone(M.plan_worker(self.stage, {**self.live, k: False})["candidate"])
    def test_no_change_when_off(self):
        self.assertEqual(M.plan_worker(self.stage, {**self.live, "invocation_logs": False})["status"], "NO_CHANGE")
    def test_evidence_and_exports_required(self):
        for key in ("error_coverage_verified", "exports_verified_absent", "observed_at"):
            self.assertEqual(M.plan_worker(self.stage, {**self.live, key: None})["status"], "HOLD")
    def test_single_field_and_rollback(self):
        row = M.plan_worker(self.stage, self.live)
        self.assertEqual(row["status"], "HUMAN_GATE")
        self.assertEqual(row["candidate"], {"field":"observability.logs.invocation_logs","before":True,"after":False})
        self.assertEqual(row["rollback"]["value"], True)
    def test_production_gate(self):
        observed = {**self.live, "worker": self.prod["worker"]}
        self.assertEqual(M.plan_worker(self.prod, observed)["status"], "HOLD")
        self.assertEqual(M.plan_worker(self.prod, {**observed, "staging_accepted":True})["status"], "HUMAN_GATE")
    def test_disabled_never_enabled(self):
        for w in (self.media, self.commerce, self.student):
            self.assertIsNone(M.plan_worker(w, {**self.live, "worker":w["worker"]})["candidate"])
    def test_price_example(self):
        self.assertEqual(M.paid_cost(75,17.5)["additional_usd"], "7.00")
        self.assertEqual(M.paid_cost(50,10)["additional_usd"], "0.00")
    def test_bad_usage(self):
        for v in (-1, "NaN", "Infinity", True):
            with self.assertRaises(ValueError):
                M.paid_cost(v,0)

if __name__ == "__main__":
    unittest.main()
