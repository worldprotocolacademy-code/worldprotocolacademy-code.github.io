import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import wpa_integrity_guardian as g


DOI = "10.1038/nphys1170"
REF = {"id": "R1", "doi": DOI, "title": "Measured measurement", "year": 2009,
       "first_author_family": "Aspelmeyer", "public_doi_confirmed": True}
CROSSREF = {"status": "ok", "message-type": "work", "message": {
    "DOI": DOI, "title": ["Measured measurement"],
    "published": {"date-parts": [[2009, 1]]},
    "author": [{"family": "Aspelmeyer"}]}}
DATACITE_DOI = "10.14454/qdd3-ps68"
DATACITE = {"data": {"type": "dois", "id": DATACITE_DOI, "attributes": {
    "doi": DATACITE_DOI, "state": "findable", "titles": [{"title": "Fixture title"}],
    "publicationYear": 2020, "creators": [{"familyName": "Fixture"}]}}}
MK = "Дипломатскиот протокол бара внимателно почитување на достоинството на секоја делегација при официјални меѓународни средби и институционални разговори."
EN = "The diplomatic protocol requires careful respect for every visiting delegation during official international meetings and institutional conversations."


def encoded(value):
    return json.dumps(value).encode()


class MetadataTests(unittest.TestCase):
    def test_explicit_network_opt_in(self):
        with patch.object(g, "https_metadata", side_effect=AssertionError("network forbidden")):
            self.assertEqual(g.audit_reference(REF)["status"], "NOT_SEARCHED")
            self.assertEqual(g.audit_reference(dict(REF, public_doi_confirmed=False), g.https_metadata)["status"], "NOT_SEARCHED")

    def test_crossref_exact_metadata_and_fixture_label(self):
        def fetch(provider, doi):
            self.assertEqual((provider, doi), ("crossref", DOI))
            return 200, encoded(CROSSREF)
        report = g.audit_reference(REF, fetch, "TEST_FIXTURE")
        self.assertEqual(report["status"], "METADATA_MATCH_WITHIN_FIELDS")
        self.assertEqual(report["transport"], "TEST_FIXTURE")
        self.assertEqual(report["coverage"], "BIBLIOGRAPHIC_METADATA_ONLY")
        self.assertEqual(report["attempts"][0]["response_sha256"], g.sha(encoded(CROSSREF)))
        self.assertTrue(all(report["checks"].values()))

    def test_title_year_author_mismatch(self):
        for field, wrong in (("title", "Other title"), ("year", 2021), ("first_author_family", "Other")):
            with self.subTest(field=field):
                record = g.audit_reference(dict(REF, **{field: wrong}), lambda *_: (200, encoded(CROSSREF)))
                self.assertEqual(record["status"], "METADATA_MISMATCH_REVIEW")
                self.assertIs(record["checks"][field], False)

    def test_missing_fields_and_update_signals_require_review(self):
        r = g.audit_reference(dict(REF, year=None), lambda *_: (200, encoded(CROSSREF)))
        self.assertEqual(r["status"], "METADATA_INCOMPLETE_REVIEW")
        changed = json.loads(encoded(CROSSREF))
        changed["message"]["update-to"] = [{"update-type": "retraction"}]
        r = g.audit_reference(REF, lambda *_: (200, encoded(changed)))
        self.assertEqual(r["status"], "METADATA_INCOMPLETE_REVIEW")

    def test_datacite_only_after_404(self):
        calls = []
        def fetch(provider, doi):
            calls.append((provider, doi))
            return (404, b"") if provider == "crossref" else (200, encoded(DATACITE))
        r = g.audit_reference(dict(REF, doi=DATACITE_DOI, title="Fixture title", year=2020,
                                   first_author_family="Fixture"), fetch)
        self.assertEqual(r["status"], "METADATA_MATCH_WITHIN_FIELDS")
        self.assertEqual(calls, [("crossref", DATACITE_DOI), ("datacite", DATACITE_DOI)])

    def test_both_404_not_fabrication_verdict(self):
        r = g.audit_reference(REF, lambda *_: (404, b""))
        self.assertEqual(r["status"], "NOT_FOUND_IN_CHECKED_REGISTRIES")
        self.assertEqual(len(r["attempts"]), 2)

    def test_invalid_responses_and_failure_do_not_pass(self):
        mismatch = json.loads(encoded(CROSSREF))
        mismatch["message"]["DOI"] = "10.1038/other"
        for status, payload in [(429, b""), (403, b""), (503, b""), (301, b""),
                                (200, b"not JSON"), (200, encoded(mismatch)),
                                (200, b"x" * (g.MAX_RESPONSE + 1))]:
            with self.subTest(status=status):
                r = g.audit_reference(REF, lambda *_: (status, payload))
                self.assertEqual(r["status"], "EXTERNAL_CHECK_INCOMPLETE")
                self.assertEqual(len(r["attempts"]), 1)

    def test_invalid_doi_does_not_trigger_network(self):
        for invalid in ("https://example.org/10.1/x", "10.1234/../x", "10.1234/x?secret=foo", "10.1234/x\r\n"):
            with self.subTest(invalid=invalid):
                if invalid.endswith("\r\n"):
                    # Surrounding whitespace is deliberately accepted; not embedded CRLF.
                    invalid = "10.1234/x\r\nInjected"
                r = g.audit_reference(dict(REF, doi=invalid), lambda *_: self.fail("network called"))
                self.assertEqual(r["status"], "MANUAL_IDENTIFIER_REVIEW")
        self.assertEqual(g.lookup_url("crossref", "https://doi.org/10.1038/NPHYS1170"),
                         "https://api.crossref.org/works/" + DOI)

    def test_rate_limit_stops_next_network_request(self):
        with patch.object(g, "https_metadata", return_value=(429, b"")) as fetch:
            transport = g.paced_transport()
            self.assertEqual(transport("crossref", DOI)[0], 429)
            with self.assertRaises(OSError):
                transport("datacite", DATACITE_DOI)
            self.assertEqual(fetch.call_count, 1)

    def test_data_not_disclosed_as_payload(self):
        # The transport receives provider + public DOI only, not manuscript or title.
        with patch.object(g, "https_metadata", return_value=(200, encoded(CROSSREF))) as fetch:
            g.audit_reference(REF, g.paced_transport())
            fetch.assert_called_once_with("crossref", DOI)


class TextTests(unittest.TestCase):
    def test_macedonian_and_english_offsets(self):
        for text in (MK, EN):
            doc = "Opening. " + text.upper() + " Closing."
            hits, capped = g.compare_text(doc, text)
            self.assertFalse(capped)
            self.assertEqual(len(hits), 1)
            hit = hits[0]
            a, b = hit["document_chars"]
            c, d = hit["source_chars"]
            self.assertEqual(g.norm(doc[a:b]), g.norm(text[c:d]))
            self.assertGreaterEqual(hit["tokens"], 12)
            self.assertNotIn("text", hit)
            self.assertEqual(hit["attribution_status"], "UNCLEAR_REQUIRES_HUMAN")

    def test_short_common_phrase_or_no_match(self):
        self.assertEqual(g.compare_text("World Protocol Academy", "World Protocol Academy"), ([], False))
        self.assertEqual(g.compare_text(MK, EN), ([], False))

    def test_result_limit(self):
        source = " ".join("word" + str(n) for n in range(12))
        doc = ("separator " + source + " end ") * (g.MAX_MATCHES + 2)
        hits, capped = g.compare_text(doc, source)
        self.assertEqual(len(hits), g.MAX_MATCHES)
        self.assertTrue(capped)

    def test_token_limit(self):
        with self.assertRaises(ValueError):
            g.text_tokens("a " * (g.MAX_TOKENS + 1))


class RequestTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name).resolve()
        self.doc = self.file("doc.txt", MK)
        self.source = dict(self.file("source.txt", MK), id="S1",
                           kind="EXTERNAL_SOURCE_SNAPSHOT", source_url="https://example.org/source",
                           locator="Version 1, page 3", rights_basis="EXPLICIT_PERMISSION",
                           rights_evidence="Synthetic fixture permission record",
                           comparison_permission_confirmed=True, source_identity_confirmed=True)

    def file(self, name, text):
        raw = text.encode("utf-8")
        (self.root / name).write_bytes(raw)
        return {"path": name, "sha256": g.sha(raw)}

    def job(self, sources=None, references=None):
        path = self.root / "request.json"
        path.write_text(json.dumps({"schema": g.SCHEMA, "document": self.doc,
                                    "sources": sources if sources is not None else [self.source],
                                    "references": references if references is not None else [REF]}), encoding="utf-8")
        return path

    def test_rights_gate_before_any_source_read(self):
        for changed in ({"comparison_permission_confirmed": False}, {"rights_basis": "UNKNOWN"},
                        {"source_identity_confirmed": False}, {"kind": []}, {"rights_basis": []},
                        {"source_url": "https://user:secret@example.org/x"}):
            with patch.object(g, "local_text", side_effect=AssertionError("must not read")):
                result = g.audit_source(self.root, MK, dict(self.source, **changed))
            self.assertEqual(result["status"], "RIGHTS_OR_IDENTITY_HOLD")

    def test_hash_mismatch_and_path_escape(self):
        for change in ({"sha256": "a" * 64}, {"path": "../secret.txt"}, {"path": "/secret.txt"}):
            r = g.audit_source(self.root, MK, dict(self.source, **change))
            self.assertEqual(r["status"], "SOURCE_INPUT_INVALID_OR_UNAVAILABLE")

    def test_symlink_rejected(self):
        (self.root / "link.txt").symlink_to(self.root / "source.txt")
        r = g.audit_source(self.root, MK, dict(self.source, path="link.txt"))
        self.assertEqual(r["status"], "SOURCE_INPUT_INVALID_OR_UNAVAILABLE")

    def test_full_report_never_clears_manuscript(self):
        with patch.object(g, "https_metadata", side_effect=AssertionError("network forbidden")):
            report = g.review(self.job())
        self.assertEqual(report["document_sha256"], self.doc["sha256"])
        self.assertEqual(report["request_sha256"], g.sha((self.root / "request.json").read_bytes()))
        self.assertEqual(report["references"][0]["status"], "NOT_SEARCHED")
        self.assertEqual(report["sources"][0]["status"], "MATCH_CANDIDATES_REVIEW")
        self.assertEqual(report["sources"][0]["coverage"], "SUPPLIED_SNAPSHOT_ONLY")
        self.assertEqual(report["sources"][0]["rights_and_identity"], "REVIEWER_ATTESTED_NOT_INDEPENDENTLY_VERIFIED")
        self.assertFalse(report["manuscript_transmitted"])
        self.assertFalse(report["external_fulltext_adapter"])
        self.assertIsNone(report["plagiarism_verdict"])
        self.assertEqual(report["human_gate"], "PENDING")
        self.assertEqual(report["status"], "REVIEW_REQUIRED")
        self.assertNotIn(MK, json.dumps(report, ensure_ascii=False))

    def test_empty_coverage_is_not_clearance(self):
        r = g.review(self.job([], []))
        self.assertEqual(r["status"], "REVIEW_REQUIRED")
        self.assertFalse(r["publication_authorised"])

    def test_duplicate_and_excessive_records_rejected(self):
        with self.assertRaises(ValueError):
            g.review(self.job([self.source, self.source]))
        with self.assertRaises(ValueError):
            g.review(self.job([], [dict(REF, id=str(i)) for i in range(g.MAX_REFERENCES+1)]))

    def test_output_does_not_overwrite(self):
        path = self.root / "report.json"
        g.write_private(path, {"status": "REVIEW_REQUIRED"})
        with self.assertRaises(FileExistsError):
            g.write_private(path, {"status": "CLEAR"})
        self.assertEqual(json.loads(path.read_text())["status"], "REVIEW_REQUIRED")


if __name__ == "__main__":
    unittest.main()
