import copy
import tempfile
import unittest
from unittest.mock import patch
from subprocess import CompletedProcess
from pathlib import Path
from wpa_institutional_synthesis import DENY, affected, validate_policy, synthesize, collect_inventory, path_record, fingerprint, run_audit

class SynthesisTests(unittest.TestCase):
    def setUp(self):
        self.policy={"schema_version":1,"algorithm":"WPA_SYNTHESIS_LOOP_R01","source_registry":"data/wpa-module-registry.json",
            **{k:False for k in DENY},"governance_sources":["g.json"],
            "domains":[
            {"id":"governance","mk":"Governance","depends":[],"mode":"READ_ONLY","modules":["g"],"anchors":["g.json"]},
            {"id":"research","mk":"Research","depends":["governance"],"mode":"REVIEW","modules":["r"],"anchors":[]},
            {"id":"academic","mk":"Academic","depends":["research"],"mode":"CANDIDATE","modules":[],"anchors":[]},
            {"id":"symbols","mk":"Symbols","depends":["research"],"mode":"REGISTER","modules":["s"],"anchors":[]},
            {"id":"virtual_sande","mk":"Assistant","depends":["symbols"],"mode":"REVIEW","modules":[],"anchors":[]},
            {"id":"commerce","mk":"Store","depends":["academic","symbols"],"mode":"HOLD","modules":[],"anchors":[]},
            {"id":"technology","mk":"Technical","depends":["governance"],"mode":"CI","modules":[],"anchors":[]}]}
        self.registry={"modules":[{"id":"g","path":"/g.json","status":"DECLARED"},{"id":"r","path":"/r.md","status":"DECLARED"},{"id":"s","path":"/lab/","status":"DECLARED"}]}
        self.audit={"engine":"WPA_SELF_CORRECTION_R01","state":"REVIEW_CANDIDATE","audit_returncode":0,"protected_files_verified":80,"publication_projections_checked":60,"active_text_targets":16,"repository_candidate_count":0,"symbols":{"status":"PASS"},"findings":[]}
        self.inventory=[{"domain":"governance","path":"g.json","status":"SOURCE_PRESENT","live_verified":False}]
    def run_report(self,audit=None,previous=None):
        return synthesize(self.policy,self.registry,self.inventory,self.audit if audit is None else audit,previous)
    def test_graph_and_transitive_dependencies(self):
        d,*_=validate_policy(self.policy,self.registry["modules"])
        self.assertEqual(affected(d,"symbols"),["commerce","symbols","virtual_sande"])
        self.assertIn("commerce",affected(d,"governance"))
    def test_cycle_rejected(self):
        self.policy["domains"][0]["depends"]=["commerce"]
        with self.assertRaises(ValueError): self.run_report()
    def test_authority_drift_rejected(self):
        self.policy["automatic_publication"]=True
        with self.assertRaises(ValueError): self.run_report()
    def test_duplicate_owner_rejected(self):
        self.policy["domains"][1]["modules"].append("g")
        with self.assertRaises(ValueError): self.run_report()
    def test_duplicate_canonical_identity(self):
        self.registry["modules"].append(self.registry["modules"][0])
        with self.assertRaises(ValueError): self.run_report()
    def test_deduplicates_same_correction_across_projections(self):
        self.audit["findings"]=[{"rule":"SYMBOLS-GQ-001","path":"a.html"},{"rule":"SYMBOLS-GQ-001","path":"b.json"}]
        r=self.run_report()
        self.assertEqual(len(r["tasks"]),1)
        self.assertEqual(len(r["tasks"][0]["evidence"]),2)
        self.assertEqual(r["tasks"][0]["affected_domains"],["commerce","symbols","virtual_sande"])
        self.assertTrue(r["tasks"][0]["human_gate_required_for_release"])
    def test_protected_failure_blocks(self):
        self.audit["status"]="BLOCKED"; self.audit["audit_returncode"]=1
        r=self.run_report()
        self.assertEqual(r["status"],"BLOCKED")
        self.assertEqual(r["tasks"][0]["priority"],"P0")
    def test_incomplete_or_contradictory_audit_blocks(self):
        cases = [
            {}, {"audit_returncode": None}, {"audit_returncode": False},
            {"audit_returncode": "0"}, {"state": "UNKNOWN"},
            {"status": "PASS"}, {"status": "BLOCKED"},
            {"protected_failures": [{"path": "protected"}]},
            {"protected_files_verified": 0}, {"findings": None},
            {"symbols": None}, {"symbols": {"status": "BLOCKED"}},
            {"symbols": {"status": "DRIFT_OR_CHECK_FAILURE"}},
            {"symbols": {"status": "UNKNOWN"}},
        ]
        for change in cases:
            with self.subTest(change=change):
                audit = dict(self.audit, **change) if change else {}
                self.assertEqual(self.run_report(audit)["status"], "BLOCKED")
        for key in ("engine", "state", "audit_returncode", "findings", "symbols"):
            with self.subTest(missing=key):
                audit = dict(self.audit)
                del audit[key]
                self.assertEqual(self.run_report(audit)["status"], "BLOCKED")

    def test_child_process_exit_is_captured_and_cannot_be_spoofed(self):
        import json
        payload = dict(self.audit)
        del payload["audit_returncode"]
        with patch("wpa_institutional_synthesis.checked_path", return_value=Path("audit.py")):
            for code in (0, 1, -9):
                with self.subTest(code=code), patch("wpa_institutional_synthesis.subprocess.run",
                        return_value=CompletedProcess([], code, json.dumps(payload), "")):
                    report = run_audit(Path("."), None)
                    self.assertEqual(report["audit_returncode"], code)
                    self.assertEqual(self.run_report(report)["status"],
                                     "REVIEW_CANDIDATE" if code == 0 else "BLOCKED")
            for raw in ('{"state":"REVIEW_CANDIDATE","state":"BLOCKED"}',
                        json.dumps(dict(payload, audit_returncode=0)), "not json"):
                with patch("wpa_institutional_synthesis.subprocess.run",
                        return_value=CompletedProcess([], 0, raw, "")):
                    self.assertEqual(self.run_report(run_audit(Path("."), None))["status"], "BLOCKED")

    def test_missing_governance_blocks(self):
        self.inventory[0].update(status="SOURCE_MISSING_OR_UNAVAILABLE",mandatory_governance=True)
        self.assertEqual(self.run_report()["status"],"BLOCKED")
    def test_new_module_is_not_silently_ignored(self):
        self.registry["modules"].append({"id":"new","path":"/new"})
        r=self.run_report()
        self.assertEqual(r["mapped_modules"],3)
        self.assertIn("MODULE_UNASSIGNED:new",[t["key"] for t in r["tasks"]])
    def test_missing_register_dependency_not_live_failure(self):
        self.audit["symbols"]={"status":"DEPENDENCY_PENDING"}
        r=self.run_report()
        self.assertEqual(r["status"],"REVIEW_CANDIDATE")
        self.assertEqual(r["tasks"][0]["state"],"DEPENDENCY_PENDING")
    def test_deterministic_report_and_nonclosure(self):
        self.audit["findings"]=[{"rule":"AUTHOR-TITLE-001","path":"book.html"}]
        a=self.run_report(); b=self.run_report()
        self.assertEqual(a,b)
        check=copy.deepcopy(a); h=check.pop("report_sha256")
        self.assertEqual(h,fingerprint(check))
        self.audit["findings"]=[]
        c=self.run_report(previous=a)
        self.assertEqual(c["comparison"]["not_observed_this_cycle"],[a["tasks"][0]["id"]])
        self.assertEqual(c["comparison"]["automatically_resolved"],[])
    def test_registry_maturity_not_live_evidence(self):
        with tempfile.TemporaryDirectory() as temp:
            root=Path(temp); (root/"g.json").write_text("{}"); (root/"r.md").write_text("draft"); (root/"lab").mkdir(); (root/"lab/index.html").write_text("lab")
            rows=collect_inventory(root,self.policy,self.registry)
            self.assertTrue(all(x["status"]=="SOURCE_PRESENT" for x in rows))
            self.assertTrue(all(x["live_verified"] is False for x in rows))
    def test_path_traversal_and_symlink(self):
        with tempfile.TemporaryDirectory() as temp:
            root=Path(temp); (root/"g.json").write_text("{}"); (root/"link.json").symlink_to(root/"g.json")
            for x in ["../g.json","/../g.json","link.json","https://example.test/x"]:
                self.assertNotEqual(path_record(root,x)["status"],"SOURCE_PRESENT")
    def test_priority_order_and_no_governance_mutation(self):
        self.audit["symbols"]={"status":"DEPENDENCY_PENDING"}
        self.audit["findings"]=[{"rule":"AUTHOR-TITLE-001","path":"book.html"}]
        self.audit["audit_returncode"]=1
        r=self.run_report()
        self.assertEqual([x["priority"] for x in r["tasks"]],["P0","P1","P2"])
        self.assertTrue(all(v is False for v in r["governance"].values()))

if __name__=="__main__":
    unittest.main()
