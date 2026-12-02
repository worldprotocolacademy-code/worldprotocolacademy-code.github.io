import json
import tempfile
import unittest
from pathlib import Path
from wpa_self_correction import sha, checked_path, draft_candidates, projection_candidates, protected_check, package, reserve_output, scan_active, symbols_candidates

class CorrectionTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.base = Path(self.tmp.name)
        self.root = self.base / "input"
        self.root.mkdir()
        self.file = self.root / "draft.md"
        self.file.write_text("Title: Assoc. Prof. Dr. Sande Smiljanov\n", encoding="utf-8")
        self.plan = {"schema_version":1,"edits":[{"path":"draft.md","before_sha256":sha(self.file.read_bytes()),"old":"Assoc. Prof. Dr. Sande Smiljanov","new":"Asst. Prof. Dr. Sande Smiljanov","expected_occurrences":1,"evidence_ref":"Author-confirmed current title; draft only"}]}
    def tearDown(self):
        self.tmp.cleanup()
    def test_exact_candidate_original_unchanged(self):
        original=self.file.read_bytes()
        changes=draft_candidates(self.root,self.plan)
        self.assertIn(b"Asst. Prof.",changes["draft.md"][1])
        self.assertEqual(original,self.file.read_bytes())
    def test_stale_sha(self):
        self.file.write_text("changed")
        with self.assertRaises(ValueError): draft_candidates(self.root,self.plan)
    def test_count_mismatch(self):
        self.plan["edits"][0]["expected_occurrences"]=2
        with self.assertRaises(ValueError): draft_candidates(self.root,self.plan)
    def test_traversal_and_symlink(self):
        for rel in ("../secret.md","/tmp/x.md","a/../draft.md","./draft.md","a\\b.md"):
            with self.assertRaises(ValueError): checked_path(self.root,rel,existing=False)
        (self.root/"link.md").symlink_to(self.file)
        with self.assertRaises(ValueError): checked_path(self.root,"link.md")
    def test_protected_and_binary(self):
        with self.assertRaises(ValueError): draft_candidates(self.root,self.plan,{"draft.md"})
        self.plan["edits"][0]["path"]="book.pdf"
        with self.assertRaises(ValueError): draft_candidates(self.root,self.plan)
    def test_duplicate_edit(self):
        self.plan["edits"].append(dict(self.plan["edits"][0]))
        with self.assertRaises(ValueError): draft_candidates(self.root,self.plan)
    def test_invalid_json_candidate(self):
        p=self.root/"x.json"; p.write_text('{"value":"old"}')
        self.plan["edits"][0].update(path="x.json",before_sha256=sha(p.read_bytes()),old='"old"',new='"broken')
        with self.assertRaises(ValueError): draft_candidates(self.root,self.plan)
    def test_canonical_projection_and_protected_guard(self):
        raw=self.file.read_bytes()
        cfg={"templates":["draft.md"],"json_projections":[],"protected":{"archived.txt":sha(b"original")}}
        (self.root/"archived.txt").write_bytes(b"original")
        self.assertEqual(protected_check(self.root,cfg),[])
        c=projection_candidates(self.root,cfg,{"draft.md":b"new"})
        self.assertEqual(c["draft.md"][:2],(raw,b"new"))
        with self.assertRaises(ValueError): projection_candidates(self.root,cfg,{"archived.txt":b"new"})
        (self.root/"archived.txt").write_bytes(b"tamper")
        self.assertEqual(len(protected_check(self.root,cfg)),1)
        self.assertEqual(self.file.read_bytes(),raw)
    def test_package_hashes_and_no_overwrite(self):
        raw=self.file.read_bytes(); changes=draft_candidates(self.root,self.plan)
        output=reserve_output(self.root,self.base/"candidate")
        entries=package(output,{"draft":changes},{"test":True})
        m=json.loads((output/"manifest.json").read_text())
        self.assertEqual(m["release"],"HUMAN_GATE_HOLD")
        self.assertEqual(sha((output/"draft/after/draft.md").read_bytes()),entries[0]["after_sha256"])
        self.assertEqual((output/"draft/before/draft.md").read_bytes(),raw)
        self.assertEqual(self.file.read_bytes(),raw)
        with self.assertRaises(ValueError): reserve_output(self.root,output)
    def test_output_cannot_enter_source(self):
        with self.assertRaises(ValueError): reserve_output(self.root,self.root/"candidate")
    def test_scan_is_review_not_write(self):
        raw=self.file.read_bytes()
        out=scan_active(self.root,{"active_text_targets":["draft.md"]},{})
        self.assertEqual(out[0]["rule"],"AUTHOR-TITLE-001")
        self.assertEqual(out[0]["status"],"REVIEW_REQUIRED")
        self.assertEqual(self.file.read_bytes(),raw)
    def test_absent_symbols_dependency(self):
        c,s=symbols_candidates(self.root,{},False)
        self.assertEqual(c,{})
        self.assertEqual(s["status"],"DEPENDENCY_PENDING")
    def test_incomplete_symbols_dependency(self):
        p=self.root/"wpaws/protocol-symbols/data/factographic-register-v1.json";p.parent.mkdir(parents=True);p.write_text("{}")
        c,s=symbols_candidates(self.root,{},False)
        self.assertEqual(c,{})
        self.assertEqual(s["status"],"INCOMPLETE_DEPENDENCY")


    def test_real_combined_symbols_adapter_isolated_repair(self):
        # Exact integrated source projection; no writes to the checkout.
        from wpa_self_correction import REGISTER, SYMBOL_GUARD, SYMBOL_TARGETS
        checkout = Path(__file__).resolve().parents[1]
        if not (checkout / REGISTER).is_file() or not (checkout / SYMBOL_GUARD).is_file():
            self.skipTest("Factographic dependency not integrated")
        sources = (REGISTER, SYMBOL_GUARD) + SYMBOL_TARGETS
        fixture = self.base / "combined"
        fixture.mkdir()
        originals = {}
        for rel in sources:
            raw = (checkout / rel).read_bytes()
            originals[rel] = raw
            dest = fixture / rel
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(raw)
        changes, state = symbols_candidates(fixture, {}, False)
        self.assertEqual(state["status"], "PASS")
        self.assertEqual(changes, {})
        runtime = SYMBOL_TARGETS[1]
        data = json.loads(originals[runtime])
        gq = next(r for r in data["records"] if r["id"] == "gq")
        self.assertNotIn("Малабо", gq["capital_mk"])
        gq["capital_mk"] = "Малабо"
        tampered = (json.dumps(data, ensure_ascii=False, indent=2) + "\n").encode()
        (fixture / runtime).write_bytes(tampered)
        changes, state = symbols_candidates(fixture, {}, True)
        self.assertEqual(state["status"], "CANDIDATES_VERIFIED_IN_COPY")
        self.assertIn(runtime, changes)
        self.assertEqual(changes[runtime][0], tampered)
        restored = json.loads(changes[runtime][1])
        self.assertEqual(restored, json.loads(originals[runtime]))
        self.assertEqual((fixture / runtime).read_bytes(), tampered)
        for rel, raw in originals.items():
            self.assertEqual((checkout / rel).read_bytes(), raw)

if __name__=="__main__":
    unittest.main()
