import copy
from datetime import timedelta
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from urllib.error import HTTPError, URLError
from test_wpa_daily_conductor import packet, NOW, ROOT, c
import wpa_autonomous_operations as r

def engines(audit="PASS",tasks=()):
    return {"audit":audit,"core":"REVIEW_CANDIDATE" if audit=="PASS" else "BLOCKED",
            "positive":"REVIEW_CANDIDATE" if audit=="PASS" else "BLOCKED","value":"REVIEW_CANDIDATE" if audit=="PASS" else "BLOCKED",
            "candidate_count":0,"tasks":list(tasks)}

class R05(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.state=Path(self.tmp.name)/"state"
    def cycle(self,now=NOW,p=None,retry=False,engine=None):
        with patch.object(r,"run_engines",return_value=engine if engine is not None else engines()):
            return r.operate(ROOT,self.state,now,c.bytes_json(packet() if p is None else p),retry)
    def test_success_inventory_and_authority(self):
        result=self.cycle()
        self.assertEqual(result["status"],"REVIEW_READY")
        self.assertFalse(result["release_authorized"])
        self.assertIsNone(result["actual_revenue"])
        path=self.state/"fixture"/result["cycle"]
        self.assertEqual(r.verify_cycle(path,"fixture")[0],result)
        self.assertEqual(r.read_json(path/"intake.json")["attempts"][0]["state"],"SYNTHETIC_FIXTURE")
    def test_replay_no_fetch_or_reexecution(self):
        old=self.cycle()
        with patch.object(r,"run_engines",side_effect=AssertionError("reexecuted")):
            self.assertEqual(r.operate(ROOT,self.state,NOW,c.bytes_json(packet())),old)
    def test_same_day_fixture_changed_rejected(self):
        self.cycle();p=packet();p["items"]=[]
        with self.assertRaisesRegex(ValueError,"same-day replay"): self.cycle(p=p)
    def test_hold_retry_is_bounded(self):
        first=self.cycle(p={"items":[]},engine=engines("HOLD"))
        self.assertEqual(first["status"],"HOLD")
        second=self.cycle(p=packet(),retry=True,engine=engines("HOLD"))
        self.assertTrue(second["cycle"].endswith("-02"))
        self.assertEqual(self.cycle(retry=True,engine=engines("HOLD")),second)
    def test_integrity_tamper_rejected(self):
        result=self.cycle();path=self.state/"fixture"/result["cycle"]/"issues.json"
        path.write_text("[]")
        with self.assertRaisesRegex(ValueError,"integrity"): self.cycle()
    def test_cross_day_prior_issue_not_resolved(self):
        task={"id":"WPA-fixture","priority":"P0","explanation":"Fixture blocker"}
        fir=self.cycle(engine=engines("HOLD",[task]))
        p=packet();later=NOW+timedelta(days=1)
        p["generated_at"]=later.isoformat()
        for x in p["items"]: x["published_at"]=(later-timedelta(hours=1)).isoformat()
        sec=self.cycle(later,p)
        self.assertEqual(sec["previous"]["cycle"],fir["cycle"])
        self.assertEqual(sec["status"],"HOLD")
        issues=r.read_json(self.state/"fixture"/sec["cycle"]/"issues.json")
        t=next(x for x in issues if x["id"]=="core:WPA-fixture")
        self.assertEqual(t["review_state"],"NOT_OBSERVED_REVIEW_REQUIRED")
        self.assertFalse(t["automatically_closed"])
    def test_missing_chain_rejected(self):
        first=self.cycle();later=NOW+timedelta(days=1)
        self.cycle(later)
        (self.state/"fixture"/first["cycle"]).rename(self.state/"removed")
        with self.assertRaisesRegex(ValueError,"chain"): self.cycle(later)
    def test_clock_rollback(self):
        self.cycle()
        with self.assertRaisesRegex(ValueError,"clock rollback"): self.cycle(NOW-timedelta(days=1))
    def test_fixture_public_separation(self):
        self.cycle()
        with patch.object(r,"run_engines",return_value=engines()):
            pub=r.operate(ROOT,self.state,NOW,fetch=lambda:c.bytes_json(packet()),sleep=lambda _:None)
        self.assertEqual(pub["mode"],"public");self.assertIsNone(pub["previous"])
    def test_bounded_transient_intake(self):
        with patch.object(self,"unused",create=True):
            from unittest.mock import Mock
            f=Mock(side_effect=[URLError("fixture"),TimeoutError(),b"{}"])
            sleeps=[]
            b,a=r.public_intake(f,sleeps.append)
            self.assertEqual(b,b"{}");self.assertEqual(len(a),3);self.assertEqual(sleeps,[2,4])
    def test_429_and_permanent_failure_not_retried(self):
        for code in (403,429):
            from unittest.mock import Mock
            f=Mock(side_effect=HTTPError("https://example.test",code,"fixture",{},None))
            b,a=r.public_intake(f,lambda _:self.fail("should not sleep"))
            self.assertEqual(b,b"{}");self.assertEqual(len(a),1)
    def test_unavailable_source_audit_does_not_claim_readiness(self):
        with patch.object(r,"run_engines",side_effect=ValueError("fixture")):
            result=r.operate(ROOT,self.state,NOW,c.bytes_json(packet()))
        self.assertEqual(result["status"],"HOLD");self.assertEqual(result["engines"]["audit"],"HOLD")
    def test_state_inside_source_denied(self):
        with self.assertRaises(ValueError): r.state_location(ROOT,ROOT/"state","fixture")
    def test_lock_prevents_parallel_execution(self):
        import fcntl
        folder=r.state_location(ROOT,self.state,"fixture")
        with (folder/".cycle.lock").open("wb") as lock:
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
            with self.assertRaises(BlockingIOError): self.cycle()
    def test_repair_preimages_and_protected_paths(self):
        root=Path(self.tmp.name)/"sources";root.mkdir()
        (root/"a.json").write_bytes(b"before")
        cfg=root/r.correction.CONFIG;cfg.parent.mkdir(parents=True)
        cfg.write_text(json.dumps({"templates":["a.json"],"json_projections":[],"protected":{}}))
        package=Path(self.tmp.name)/"repair"
        audit={"repository_candidate_count":1,"package_created":True}
        r.correction.package(package,{"repository":{"a.json":(b"before",b"after","fixture")}},audit)
        self.assertEqual(r.audit_package(root,package,audit)["candidate_count"],1)
        self.assertEqual((root/"a.json").read_bytes(),b"before")
        (root/"a.json").write_bytes(b"drift")
        with self.assertRaisesRegex(ValueError,"preimage"): r.audit_package(root,package,audit)

    def test_compact_export_restore_and_no_original_deletion(self):
        import shutil
        with patch.object(r,"run_engines",return_value=engines()):
            for i in range(3):
                now=NOW+timedelta(days=i)
                p=packet();p["generated_at"]=now.isoformat()
                for row in p["items"]: row["published_at"]=(now-timedelta(hours=1)).isoformat()
                r.operate(ROOT,self.state,now,fetch=lambda:c.bytes_json(p),sleep=lambda _:None)
            export=Path(self.tmp.name)/"archive"
            r.export_history(ROOT,self.state,export)
            old=NOW.astimezone(c.TZ).date().isoformat()+"-01"
            self.assertEqual({p.name for p in (export/old).iterdir()},{"receipt.json"})
            self.assertTrue((self.state/"public"/old/"issues.json").is_file())
            restored=Path(self.tmp.name)/"restored";restored.mkdir()
            shutil.copytree(export,restored/"public")
            next_time=NOW+timedelta(days=3)
            n=r.operate(ROOT,restored,next_time,fetch=lambda:b"{}",sleep=lambda _:None)
            self.assertIsNotNone(n["previous"])
            self.assertEqual(n["status"],"HOLD")
