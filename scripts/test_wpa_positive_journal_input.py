import json
import tempfile
import unittest
from datetime import date
from pathlib import Path

from wpa_positive_journal_input import evaluate


class JournalInputTests(unittest.TestCase):
    def fixture(self, root, topic_ids=("JWT-1", "JWT-2"), queue_ids=None):
        base = root / "journal" / "watch"
        base.mkdir(parents=True, exist_ok=True)
        topics = [{"id": i, "title": "Adverse or constructive issue " + i,
                   "source_url": "https://example.test/" + i, "date": "2026-12-04",
                   "discipline": "research"} for i in topic_ids]
        entries = [{"topic_id": i, "stage": "detected_event", "peer_review": "not_started"}
                   for i in (topic_ids if queue_ids is None else queue_ids)]
        (base / "topics.json").write_text(json.dumps(topics), encoding="utf-8")
        (base / "editorial-queue.json").write_text(json.dumps({
            "generated": "2026-12-04T11:14:45.126Z", "queue": entries}), encoding="utf-8")

    def test_stale_retains_all_and_never_promotes(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            self.fixture(root)
            report = evaluate(root, date(2026, 12, 12))
            self.assertEqual(report["status"], "STALE_HOLD")
            self.assertEqual(report["age_calendar_days_utc"], 8)
            self.assertEqual(report["candidate_count"], 2)
            self.assertTrue(all(r["state"] == "STALE_HOLD" for r in report["candidates"]))
            self.assertFalse(report["automatic_ranking"])
            self.assertFalse(report["release_authorised"])

    def test_fresh_is_not_verified(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            self.fixture(root)
            r = evaluate(root, date(2026, 12, 5))
            self.assertEqual(r["status"], "EDITORIAL_REVIEW_REQUIRED")
            self.assertTrue(all(x["criticality"] == "UNASSESSED" and not x["fact_verified"]
                                for x in r["candidates"]))

    def test_mismatch_duplicates_and_future_block(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            self.fixture(root, queue_ids=("JWT-1",))
            with self.assertRaises(ValueError):
                evaluate(root, date(2026, 12, 12))
            self.fixture(root, topic_ids=("JWT-1", "JWT-1"))
            with self.assertRaises(ValueError):
                evaluate(root, date(2026, 12, 12))
            self.fixture(root)
            with self.assertRaises(ValueError):
                evaluate(root, date(2026, 12, 3))

    def test_actual_repository_snapshot(self):
        root = Path(__file__).resolve().parents[1]
        report = evaluate(root, date.today())
        self.assertGreater(report["candidate_count"], 0)
        self.assertFalse(report["live_verified"])
        self.assertFalse(report["release_authorised"])


if __name__ == "__main__":
    unittest.main()
