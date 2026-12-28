"""Regression tests for the exact-draft reviewer handoff and timing boundary."""
import base64
import copy
import hashlib
import json
import sys
import unittest
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from wpa_news_editorial_synthesis import extract_record, request, validate_origin, RECORD_PATH
from wpa_news_release import edition_timing, validate_fresh, validate_pack
from wpa_news_editorial_qc import apply_edits, inspect
from test_wpa_news_release import fixture, DAY
from test_wpa_news_editorial_qc import sample, NOW


class SynthesisTests(unittest.TestCase):
    def test_request_binds_exact_bytes_and_is_not_evidence(self):
        raw = json.dumps(fixture()).encode()
        result = request(raw)
        self.assertEqual(result["draft_sha256"], hashlib.sha256(raw).hexdigest())
        self.assertEqual(result["request_status"], "AWAITING_SOURCE_REVIEW")
        self.assertEqual(result["source_verification"], "NOT_PERFORMED")
        self.assertEqual(result["items"][0]["disposition"], "UNREVIEWED")
        self.assertEqual(result["items"][0]["facts_mk"], "")
        self.assertEqual(result["items"][0]["evidence_url"], "")
        self.assertEqual(result["human_gate"], "PENDING")
        self.assertNotEqual(request(raw+b"\n")["draft_sha256"], result["draft_sha256"])

    def test_invalid_draft_fails_request(self):
        pack = fixture()
        pack["boundaries"]["automatic_external_publication"] = True
        with self.assertRaises(ValueError):
            request(json.dumps(pack).encode())

    def record(self):
        raw = json.dumps(sample()[2], ensure_ascii=False).encode()
        response = {"path": RECORD_PATH, "type": "file", "encoding": "base64",
                    "content": base64.b64encode(raw).decode(), "size": len(raw)}
        return raw, response, hashlib.sha256(raw).hexdigest()

    def test_immutable_data_record_preserves_exact_bytes(self):
        raw, response, digest = self.record()
        self.assertEqual(extract_record(response, digest), raw)

    def test_record_tampering_or_unsafe_path_rejected(self):
        raw, response, digest = self.record()
        for edit in ({"path": "scripts/run.py"}, {"type": "symlink"},
                     {"size": len(raw)+1}, {"content": "%%%"},
                     {"encoding": "utf-8"}, {"size": 1024*1024}):
            with self.subTest(edit=edit), self.assertRaises(ValueError):
                extract_record(dict(response, **edit), digest)
        with self.assertRaises(ValueError):
            extract_record(response, "0"*64)

    def origin(self):
        run = {"id": 47546803609, "run_number": 145,
               "path": ".github/workflows/wpa-media-programmes-production.yml",
               "event": "schedule", "head_branch": "main", "status": "completed"}
        artifact = {"id": 15943691993, "name": "wpa-media-daily-145",
                    "size_in_bytes": 32807, "expired": False}
        return run, artifact

    def test_origin_allows_completed_failed_editorial_run(self):
        run, art = self.origin()
        run["conclusion"] = "failure"
        self.assertEqual(validate_origin(run, [{"artifacts": []}, {"artifacts": [art]}],
                                         art["name"], run["id"]), art["id"])

    def test_origin_rejects_wrong_workflow_run_name_and_artifact(self):
        run, art = self.origin()
        for change in ({"path": ".github/workflows/other.yml"}, {"status": "in_progress"},
                       {"head_branch": "untrusted"}, {"id": 123}, {"run_number": 146}):
            with self.subTest(change=change), self.assertRaises(ValueError):
                validate_origin(dict(run, **change), [{"artifacts": [art]}],
                                art["name"], 47546803609)
        for listing in ([], [{"artifacts": [art, art]}],
                        [{"artifacts": [dict(art, expired=True)]}],
                        [{"artifacts": [dict(art, size_in_bytes=3*1024*1024)]}]):
            with self.assertRaises(ValueError):
                validate_origin(run, listing, art["name"], run["id"])

    def test_unreviewed_request_cannot_be_used_as_review(self):
        _, raw, review = sample()
        review["items"][0]["disposition"] = "UNREVIEWED"
        with self.assertRaises(ValueError):
            apply_edits(raw, review, NOW)

    def test_delayed_candidate_is_not_morning_delivery(self):
        early = edition_timing(DAY+"T05:45:00Z")
        late = edition_timing(DAY+"T17:16:00Z")
        summer = edition_timing("2026-07-20T04:45:00Z")
        self.assertEqual(early["state"], "BEFORE_OR_AT_TARGET")
        self.assertEqual(summer["state"], "BEFORE_OR_AT_TARGET")
        self.assertEqual(late["state"], "AFTER_TARGET")
        self.assertEqual(late["late_minutes"], 676)
        self.assertFalse(late["publication_performed"])
        with self.assertRaises(ValueError):
            edition_timing(DAY+"T17:16:00Z", "2026-11-30T00:01:00Z")

    def test_review_recomputes_timing_and_neutral_greeting(self):
        pack, _, review = sample()
        pack["script_lines"][0]["text"] = "Добро утро. Ова е WPA NEWS — дневниот бриф на Светската академија за протокол."
        raw = json.dumps(pack).encode()
        review["draft_sha256"] = hashlib.sha256(raw).hexdigest()
        revised = apply_edits(raw, review, NOW)
        self.assertTrue(revised["script_lines"][0]["text"].startswith("Добредојдовте."))
        self.assertEqual(revised["edition_timing"]["state"], "AFTER_TARGET")
        self.assertEqual(inspect(revised, DAY)["status"], "PREFLIGHT_PASS")
        self.assertEqual(revised["editorial_review"]["human_gate"], "PENDING")

    def test_freshness_rechecked_at_editorial_time(self):
        pack = fixture()
        validate_fresh(pack, datetime(2026, 11, 29, 6, 0, tzinfo=timezone.utc))
        with self.assertRaises(ValueError):
            validate_fresh(pack, datetime(2026, 11, 29, 15, 0, tzinfo=timezone.utc))
        with self.assertRaises(ValueError):
            validate_fresh(pack, datetime(2026, 11, 29, 5, 0, tzinfo=timezone.utc))
        pack["source_items"][0]["published_at"] = "2026-11-27T06:00:00Z"
        with self.assertRaises(ValueError):
            validate_fresh(pack, datetime(2026, 11, 29, 6, 1, tzinfo=timezone.utc))

    def test_timing_metadata_tamper_rejected(self):
        pack = fixture()
        pack["edition_timing"] = edition_timing(pack["generated_at"])
        validate_pack(pack, DAY)
        pack["edition_timing"]["publication_performed"] = True
        with self.assertRaises(ValueError):
            validate_pack(pack, DAY)


if __name__ == "__main__":
    unittest.main()
