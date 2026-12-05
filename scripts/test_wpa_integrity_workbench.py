"""Actual Tk widgets and R02 subprocess, synthetic local-only fixture."""
import json
import os
import tempfile
import time
import tkinter as tk
import unittest
from pathlib import Path
from unittest.mock import patch

import wpa_integrity_guardian as engine
import wpa_integrity_workbench as wb

TEXT = "Дипломатскиот протокол бара внимателно почитување на достоинството на секоја делегација при официјални меѓународни средби и институционални разговори."


class Fixture(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.folder = Path(self.temp.name).resolve()
        (self.folder / "manuscript.txt").write_text(TEXT, encoding="utf-8")
        (self.folder / "source.txt").write_text(TEXT, encoding="utf-8")
        self.ref = wb.reference_record("10.1038/nphys1170", "Measured measurement", "2009", "Aspelmeyer", False)
        self.source = {"path": "source.txt", "kind": "EXTERNAL_SOURCE_SNAPSHOT",
                       "source_url": "https://example.org/synthetic-fixture",
                       "locator": "Synthetic fixture, paragraph 1",
                       "rights_basis": "EXPLICIT_PERMISSION",
                       "rights_evidence": "Synthetic acceptance fixture only",
                       "comparison_permission_confirmed": True,
                       "source_identity_confirmed": True}

    def request(self):
        return wb.make_request(self.folder, "manuscript.txt", [self.ref], [self.source])

    def test_request_exact_bytes_and_offline_default(self):
        request = self.request()
        self.assertEqual(request["document"]["sha256"], engine.sha((self.folder / "manuscript.txt").read_bytes()))
        self.assertEqual(request["sources"][0]["id"], "S001")
        self.assertFalse(request["references"][0]["public_doi_confirmed"])
        self.assertEqual(request["schema"], engine.SCHEMA)

    def test_unconfirmed_source_not_read(self):
        bad = dict(self.source, comparison_permission_confirmed=False)
        with patch.object(wb, "file_record", wraps=wb.file_record) as read:
            with self.assertRaises(ValueError):
                wb.make_request(self.folder, "manuscript.txt", [], [bad])
            self.assertEqual(read.call_count, 1)
            self.assertEqual(read.call_args.args[1], "manuscript.txt")

    def test_workspace_rejects_repository_and_nested_git(self):
        with self.assertRaises(ValueError):
            wb.private_workspace(wb.REPO)
        (self.folder / ".git").mkdir()
        (self.folder / "child").mkdir()
        with self.assertRaises(ValueError):
            wb.private_workspace(self.folder / "child")

    def test_paths_duplicates_and_same_document_rejected(self):
        with self.assertRaises(ValueError):
            wb.file_record(self.folder, "../manuscript.txt")
        with self.assertRaises(ValueError):
            wb.make_request(self.folder, "manuscript.txt", [self.ref, self.ref], [])
        with self.assertRaises(ValueError):
            wb.make_request(self.folder, "manuscript.txt", [], [dict(self.source, path="manuscript.txt")])
        (self.folder / "symlink.txt").symlink_to(self.folder / "source.txt")
        with self.assertRaises(ValueError):
            wb.file_record(self.folder, "symlink.txt")

    def test_reference_validates_bibliographic_fields(self):
        with self.assertRaises(ValueError):
            wb.reference_record("10.1038/nphys1170", "", "2009", "", False)
        with self.assertRaises(ValueError):
            wb.reference_record("10.1038/nphys1170", "Title", "invalid", "", False)
        self.assertTrue(wb.reference_record("https://doi.org/10.1038/NPHYS1170", "Title", "2009", "", True)["public_doi_confirmed"])

    def test_report_bound_unsigned_note(self):
        request_path = wb.new_path(self.folder, "request")
        engine.write_private(request_path, self.request())
        report_path = wb.new_path(self.folder, "report")
        engine.write_private(report_path, engine.review(request_path))
        raw, report = wb.report_bytes(report_path)
        digest = engine.sha(raw)
        args = (report_path, "Reviewer fixture", "No conflict declared",
                "Checked synthetic source, paragraph 1; attribution requires review.",
                "", "REQUEST_AUTHOR_RESPONSE", digest)
        draft = wb.reviewer_draft(*args)
        self.assertEqual(draft["report_sha256"], digest)
        self.assertEqual(draft["document_sha256"], report["document_sha256"])
        self.assertFalse(draft["reviewer_authenticated"])
        self.assertFalse(draft["independence_verified"])
        self.assertIsNone(draft["editor_decision"])
        self.assertFalse(draft["publication_authorised"])
        report_path.write_bytes(raw + b"\n")
        with self.assertRaises(ValueError):
            wb.reviewer_draft(*args)

    def test_unsafe_report_rejected(self):
        path = self.folder / "fake-report.json"
        path.write_text(json.dumps({"schema": "wpa-integrity-review-report/1.0",
                                   "human_gate": "PENDING", "publication_authorised": False}))
        with self.assertRaises(ValueError):
            wb.report_bytes(path)


class Desktop(Fixture):
    def test_real_tk_input_run_and_review_export(self):
        self.assertTrue(os.environ.get("DISPLAY"), "Actual Tk acceptance requires Xvfb or display")
        root = tk.Tk()
        self.addCleanup(root.destroy)
        ui = wb.Workbench(root)
        root.update()
        self.assertFalse(ui.network.get())
        with patch.object(wb.filedialog, "askdirectory", return_value=str(self.folder)), \
                patch.object(wb.messagebox, "askyesno", return_value=True):
            ui.choose_workspace()
        with patch.object(wb.filedialog, "askopenfilename", return_value=str(self.folder / "manuscript.txt")):
            ui.choose_document()
        self.assertEqual(ui.document, "manuscript.txt")
        # Exercise the actual DOI/source dialog submission handlers without mouse coordinates.
        with patch.object(ui, "dialog", side_effect=lambda title, fields, checks, submit:
                          submit({"doi": "10.1038/nphys1170", "title": "Measured measurement",
                                  "year": "2009", "author": "", "confirmed": False})):
            ui.add_reference()
        with patch.object(wb.filedialog, "askopenfilename", return_value=str(self.folder / "source.txt")), \
                patch.object(ui, "dialog", side_effect=lambda title, fields, checks, submit:
                             submit({k: v for k, v in self.source.items() if k != "path"})):
            ui.add_source()
        self.assertEqual(ui.ref_list.size(), 1)
        self.assertEqual(ui.src_list.size(), 1)
        ui.start()
        self.assertIsNotNone(ui.process)
        self.addCleanup(lambda: ui.cancel() if ui.process is not None else None)
        deadline = time.monotonic() + 20
        while ui.process is not None and time.monotonic() < deadline:
            root.update()
            time.sleep(.03)
        self.assertIsNone(ui.process, "Desktop subprocess timed out")
        self.assertIsNotNone(ui.report)
        self.assertEqual(ui.report["references"][0]["status"], "NOT_SEARCHED")
        self.assertEqual(ui.report["sources"][0]["status"], "MATCH_CANDIDATES_REVIEW")
        self.assertEqual(ui.report["human_gate"], "PENDING")
        self.assertIn("HUMAN GATE PENDING", ui.status.get())
        self.assertEqual(json.loads(ui.result.get("1.0", "end"))["document_sha256"],
                         ui.report["document_sha256"])
        report_path = ui.report_path
        with patch.object(wb.filedialog, "askopenfilename", return_value=str(report_path)):
            ui.open_report()
        self.assertIn("не е автентицирано", ui.status.get())
        note = ui.save_note("Synthetic reviewer", "No conflict declared",
                            "Synthetic source and attribution require independent review.",
                            "", "FURTHER_SOURCE_CHECK_REQUIRED")
        value = json.loads(note.read_bytes())
        self.assertEqual(value["report_sha256"], engine.sha(report_path.read_bytes()))
        self.assertEqual(value["status"], "UNSIGNED_REVIEWER_DRAFT")
        self.assertFalse(value["publication_authorised"])
        self.assertFalse(ui.network.get())


if __name__ == "__main__":
    unittest.main(verbosity=2)
