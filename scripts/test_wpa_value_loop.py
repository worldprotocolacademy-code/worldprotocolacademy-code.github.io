import unittest
from pathlib import Path
from wpa_value_loop import scenario, evaluate, DENY

class ValueLoopTests(unittest.TestCase):
    def test_base_economics(self):
        s = scenario(dict(name="base", units=15, price_cents=1900, variable_cost_cents=600,
                          monthly_fixed_cents=12000, fee_bps=500, refund_bps=500))
        self.assertEqual(s["monthly_surplus_cents"],4650)
        self.assertEqual(s["break_even_units"],11)
    def test_loss_and_invalid(self):
        s=dict(name="loss",units=1,price_cents=100,variable_cost_cents=101,monthly_fixed_cents=1,fee_bps=0,refund_bps=0)
        self.assertIsNone(scenario(s)["break_even_units"])
        for bad in (-1,True,1.5):
            with self.assertRaises(ValueError):
                scenario(dict(s,units=bad))
        with self.assertRaises(ValueError):
            scenario(dict(s,fee_bps=9000,refund_bps=2000))
    def test_repository_candidate(self):
        root=Path(__file__).resolve().parents[1]
        r=evaluate(root)
        self.assertEqual(len(r["products"]),10)
        self.assertEqual(r["status"],"REVIEW_CANDIDATE")
        self.assertTrue(all(r["governance"][k] is False for k in DENY))
        self.assertFalse(r["release_authorised"])
        self.assertFalse(r["live_verified"])
        self.assertTrue(all(p["actual_revenue_eur"] is None for p in r["products"]))
        self.assertEqual(r["synthesis_status"],"NOT_PROVIDED")
    def test_forged_synthesis_rejected(self):
        root=Path(__file__).resolve().parents[1]
        with self.assertRaises(ValueError):
            evaluate(root,{"algorithm":"WPA_SYNTHESIS_LOOP_R01","status":"REVIEW_CANDIDATE","report_sha256":"bad"})
