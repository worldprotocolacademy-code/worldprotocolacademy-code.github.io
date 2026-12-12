import copy
from datetime import date, datetime, timezone, timedelta
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from wpa_institutional_synthesis import fingerprint
from wpa_positive_synthesis import attach_media_report
from wpa_positive_journal_input import evaluate as watch_evaluate, TOPICS, QUEUE
from wpa_positive_media_validation import media_report, benchmark, outcomes, valid_url, LIVE, capture_live


class MediaValidationTests(unittest.TestCase):
    def setUp(self):
        self.now=datetime(2026,12,12,12,tzinfo=timezone.utc)
        self.items=[
            {"id":"a","title":"Critical public-interest report","source":"Example A","original_url":"https://a.example/report","published_at":self.now.isoformat()},
            {"id":"b","title":"Constructive response report","source":"Example B","original_url":"https://b.example/report","published_at":self.now.isoformat()}]
        self.payload={"generated_at":self.now.isoformat(),"items":self.items}
    def report(self, data=None):
        return media_report(self.payload if data is None else data,self.now,"a"*64,"LOCAL_SNAPSHOT_ORIGIN_UNAUTHENTICATED")
    def test_retains_every_record_no_verification_or_automatic_ranking(self):
        r=self.report()
        self.assertEqual(r["counts"]["received"],2)
        self.assertEqual(r["counts"]["retained"],2)
        self.assertEqual(r["counts"]["eligible_for_review"],2)
        self.assertFalse(r["release_authorised"])
        self.assertFalse(r["live_endpoint_read"])
        self.assertTrue(all(not x["fact_verified"] and x["criticality"]=="UNASSESSED" for x in r["rows"]))
    def test_stale_snapshot_hold(self):
        self.payload["generated_at"]=(self.now-timedelta(days=3)).isoformat()
        r=self.report()
        self.assertEqual(r["status"],"MEDIA_HOLD")
        self.assertEqual(r["counts"]["held"],2)
    def test_stale_future_and_undated_item_retained(self):
        self.items[0]["published_at"]=(self.now+timedelta(days=1)).isoformat()
        self.items[1].pop("published_at")
        r=self.report()
        self.assertEqual(r["counts"]["held"],2)
        self.assertEqual(r["counts"]["retained"],2)
        self.assertIn("FUTURE_PUBLICATION",r["rows"][0]["flags"])
        self.assertIn("PUBLICATION_DATE_UNKNOWN",r["rows"][1]["flags"])
    def test_bad_urls_hold_and_duplicates_preserved(self):
        self.items[0]["original_url"]="https://name:secret@a.example/"
        self.items.append(copy.deepcopy(self.items[1]))
        r=self.report()
        self.assertEqual(r["counts"]["retained"],3)
        self.assertIn("ORIGINAL_URL_UNAVAILABLE",r["rows"][0]["flags"])
        self.assertIn("DUPLICATE_REVIEW",r["rows"][2]["flags"])
        self.assertIsNone(valid_url("file:///etc/passwd"))
        self.assertIsNone(valid_url("https://example.test:123/a"))
    def test_demo_rejected(self):
        for data in (dict(self.payload,demo=True),dict(self.payload,mode="demo")):
            with self.assertRaises(ValueError): self.report(data)
        self.items[0]["verification_note"]="DEMO SYNTHETIC"
        with self.assertRaises(ValueError): self.report()
    def test_future_snapshot_rejected(self):
        self.payload["generated_at"]=(self.now+timedelta(hours=1)).isoformat()
        with self.assertRaises(ValueError): self.report()
    def test_benchmark_same_corpus_and_unknown_explicit(self):
        r={"algorithm":"WPA_POSITIVE_SYNTHESIS_R02","authority":"HUMAN_GATE_HOLD","release_authorised":False,
           "candidates":[{"id":"a"},{"id":"b"},{"id":"c"}]}
        r["report_sha256"]=fingerprint(r)
        labs={"a":{"critical":"YES","constructive":"NO","supported":"YES"},
              "b":{"critical":"NO","constructive":"YES","supported":"YES"},
              "c":{"critical":"UNKNOWN","constructive":"UNKNOWN","supported":"UNKNOWN"}}
        result=benchmark(r,labs,["c","b","a"],2)
        self.assertEqual(result["r02"]["critical_recall_at_k"]["value"],1)
        self.assertEqual(result["chronological"]["critical_recall_at_k"]["value"],0)
        self.assertEqual(result["chronological"]["unknown_support_at_k"]["value"],.5)
        self.assertFalse(result["independently_validated"])
        with self.assertRaises(ValueError): benchmark(r,labs,["a","a","c"],2)
    def test_zero_denominator_null_and_aggregate_only(self):
        r=outcomes({"metric":"knowledge_correct","baseline":{"success":0,"eligible":0},"intervention":{"success":4,"eligible":5}})
        self.assertIsNone(r["difference_percentage_points"])
        self.assertFalse(r["causal_effect_established"])
        r=outcomes({"metric":"knowledge_correct","baseline":{"success":2,"eligible":5},"intervention":{"success":4,"eligible":5}})
        self.assertEqual(r["difference_percentage_points"],40)
        with self.assertRaises(ValueError):
            outcomes({"metric":"knowledge_correct","baseline":{"success":True,"eligible":5},"intervention":{"success":4,"eligible":5}})
    def test_live_handoff_is_digest_bound_and_unranked(self):
        core={"algorithm":"WPA_POSITIVE_SYNTHESIS_R02","authority":"HUMAN_GATE_HOLD","release_authorised":False,"candidates":[]}
        core["report_sha256"]=fingerprint(core)
        media=self.report()
        out=attach_media_report(core,media)
        self.assertEqual(out["candidates"],[])
        self.assertEqual(out["journal_live_discovery"]["counts"]["retained"],2)
        self.assertNotEqual(out["report_sha256"],core["report_sha256"])
        media["rows"][0]["fact_verified"]=True
        media.pop("report_sha256")
        media["report_sha256"]=fingerprint(media)
        with self.assertRaises(ValueError): attach_media_report(core,media)
    def test_watch_real_schema_stale_and_pair_mismatch(self):
        with tempfile.TemporaryDirectory() as td:
            root=Path(td)
            (root/TOPICS).parent.mkdir(parents=True)
            topic={"id":"JWT-test","title":"Fixture","source_url":"https://example.test/a","date":"2026-12-04","discipline":"protocol"}
            q={"generated":"2026-12-04T12:00:00Z","queue":[{"topic_id":"JWT-test","stage":"detected_event","peer_review":"not_started"}]}
            (root/TOPICS).write_text(json.dumps([topic]))
            (root/QUEUE).write_text(json.dumps(q))
            r=watch_evaluate(root,date(2026,12,12))
            self.assertEqual(r["status"],"STALE_HOLD")
            self.assertEqual(r["candidate_count"],1)
            self.assertFalse(r["candidates"][0]["fact_verified"])
            q["queue"][0]["topic_id"]="JWT-other"
            (root/QUEUE).write_text(json.dumps(q))
            with self.assertRaises(ValueError): watch_evaluate(root,date(2026,12,12))


if __name__=="__main__":
    unittest.main()
