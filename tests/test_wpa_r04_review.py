import copy
from datetime import datetime, timezone
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from test_wpa_daily_conductor import ROOT, NOW, packet, c
import wpa_r04_review as r

class R04(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root=Path(self.tmp.name)
        self.now=datetime(2026,12,27,6,tzinfo=timezone.utc)
        self.p={"schema":"wpa-r04-operator-evidence/1","period_start":"2026-12-01","period_end":"2026-12-26",
                "currency":"EUR","fixture":True,"finance":[],"social":[]}
    def receipt(self,name):
        f=self.root/(name+".txt");f.write_text("Synthetic example "+name)
        return {"file":f.name,"sha256":r.sha(f.read_bytes())}
    def money(self,id,kind,amount):
        return {"id":id,"kind":kind,"product":"education","amount":amount,"receipt":self.receipt(id)}
    def social(self,id="1",channel="threads",url="https://www.threads.com/@fixture/post/ABC"):
        return {"id":id,"channel":channel,"format":"long","url":url,
                "published":"2026-12-23T12:00:00Z","checked":"2026-12-26T12:00:00Z",
                "publication_receipt":self.receipt(id+"pub"),"metrics_receipt":self.receipt(id+"metric")}
    def evaluate(self):
        return r.measurements(json.dumps(self.p).encode(),self.root,self.now,ROOT)
    def test_missing_not_zero_and_labelled_fixture(self):
        m=self.evaluate()
        self.assertEqual(m["basis"],"SYNTHETIC_FIXTURE")
        self.assertIsNone(m["products"]["education"]["revenue_cents"])
        self.assertIsNone(m["products"]["education"]["net_recorded_cents"])
        self.assertFalse(m["independent_verification"])
    def test_measured_zero_and_recorded_net_only(self):
        self.p["finance"]=[self.money("a","revenue_cents",0),self.money("b","cost_cents",20)]
        m=self.evaluate()
        self.assertEqual(m["products"]["education"]["net_recorded_cents"],-20)
        self.assertFalse(m["coverage_complete"])
        self.assertFalse(m["commercial_activation"])
    def test_incomplete_cost_no_net(self):
        self.p["finance"]=[self.money("a","revenue_cents",300)]
        self.assertIsNone(self.evaluate()["products"]["education"]["net_recorded_cents"])
    def test_duplicate_receipt_refused(self):
        row=self.money("a","revenue_cents",200)
        self.p["finance"]=[row,{**row,"id":"b"}]
        with self.assertRaises(ValueError): self.evaluate()
    def test_mutated_receipt_refused(self):
        row=self.money("a","cost_cents",10)
        (self.root/"a.txt").write_text("changed")
        self.p["finance"]=[row]
        with self.assertRaisesRegex(ValueError,"hash mismatch"): self.evaluate()
    def test_path_escape_and_symlink_refused(self):
        row=self.money("a","cost_cents",1);row["receipt"]["file"]="../a.txt"
        self.p["finance"]=[row]
        with self.assertRaises(ValueError): self.evaluate()
        row=self.money("original","cost_cents",1)
        (self.root/"alias.txt").symlink_to(self.root/"original.txt")
        row["receipt"]["file"]="alias.txt";self.p["finance"]=[row]
        with self.assertRaises(ValueError): self.evaluate()
    def test_closed_period_and_amount_type(self):
        self.p["period_end"]="2026-12-28"
        with self.assertRaises(ValueError): self.evaluate()
        self.p["period_end"]="2026-12-26";self.p["finance"]=[self.money("bool","cost_cents",True)]
        with self.assertRaises(ValueError): self.evaluate()
    def test_threads_manual_and_no_hype(self):
        self.p["social"]=[self.social()]
        m=self.evaluate();self.assertEqual(m["social"][0]["status"],"MANUAL")
        self.assertEqual(m["social"][0]["hype"],"NOT_APPLICABLE")
        self.assertNotIn("publication_receipt",m["social"][0])
    def test_correction_overrules_positive(self):
        row=self.social(channel="youtube",url="https://www.youtube.com/watch?v=Abc123_0-De")
        row.update(correction=True,impressions=400,views=100,ctr=9,hold=90,baseCtr=3,baseHold=40,comparable=True)
        self.p["social"]=[row];self.assertEqual(self.evaluate()["social"][0]["status"],"CORRECTION")
    def test_youtube_duplicate_identity_rejected(self):
        self.p["social"]=[self.social("a","youtube","https://www.youtube.com/watch?v=Abc123_0-De"),
                          self.social("b","youtube","https://youtu.be/Abc123_0-De?foo=bar")]
        with self.assertRaises(subprocess.CalledProcessError): self.evaluate()
    def test_invalid_host_and_future_snapshot(self):
        row=self.social(url="https://threads.com.evil/@fixture/post/ABC")
        self.p["social"]=[row]
        with self.assertRaises(subprocess.CalledProcessError): self.evaluate()
        row["checked"]="2026-12-28T12:00:00Z"
        with self.assertRaises(ValueError): self.evaluate()
    def test_daily_pipeline_real_inventory_and_portfolio(self):
        manifest=c.run(c.bytes_json(packet()),NOW,ROOT,self.root/"out",True)
        path=next((self.root/"out").glob(manifest["date"]+"-*"))
        report=json.loads((path/"r04/operating-review.json").read_bytes())
        for item in report["inventory"]:
            self.assertEqual(item["sha256"],r.sha((path/item["path"]).read_bytes()))
        val=json.loads((path/"r04/value-portfolio.json").read_bytes())
        self.assertEqual(len(val["products"]),10)
        self.assertTrue(all(item["actual_revenue_eur"] is None for item in val["products"]))
        self.assertTrue(all(not x["automatically_closed"] for x in report["tasks"]))
        self.assertEqual(json.loads((path/"r04/measurement-intake.json").read_bytes())["status"],"HOLD_NO_OPERATOR_EVIDENCE")
    def test_duplicate_json_rejected(self):
        with self.assertRaises(ValueError): r.load(b'{"x":1,"x":2}')
