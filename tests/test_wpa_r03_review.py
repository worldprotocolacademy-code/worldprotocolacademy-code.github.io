import copy
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from test_wpa_daily_conductor import NOW, ROOT, packet, c
import wpa_r03_review as r

class R03(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory()
        self.out=Path(self.tmp.name)
        self.m=c.run(c.bytes_json(packet()),NOW,ROOT,self.out,True)
        self.pack=self.out/(self.m["date"]+"-"+self.m["run_id"][:20])
        self.product=self.read("daily-brief/product.json")
        self.policy=json.loads((ROOT/"media/data/language-audio-policy.json").read_text())
    def tearDown(self): self.tmp.cleanup()
    def read(self,key): return json.loads((self.pack/key).read_bytes())
    def test_six_bilingual_drafts_exact_sources_and_fixture(self):
        doc=self.read("sublimate/review.json")
        self.assertTrue(doc["fixture"])
        self.assertEqual(doc["input_sha256"],self.m["input_sha256"])
        self.assertEqual(doc["snapshot"]["type"],"selected_daily_brief_review_subset")
        self.assertEqual(set(x["domain"] for x in doc["results"]),set(c.DOMAINS))
        for row in doc["results"]:
            self.assertEqual(row["status"],"DRAFT_HUMAN_GATE")
            self.assertEqual(set(row["documents"]),{"mk","en"})
            for text in row["documents"].values():
                self.assertIn("SYNTHETIC FIXTURE",text)
                self.assertIn("Human Gate",text)
                for url in row["source_urls"]: self.assertIn(url,text)
        self.assertFalse(doc["automatic_publication"])
        self.assertEqual(doc["provider_calls"],0)
    def test_missing_domain_is_hold_not_filler(self):
        p=copy.deepcopy(self.product);p["items"]=p["items"][:1]
        d=r.sublimate(ROOT,p,NOW,self.m["input_sha256"],True)
        self.assertEqual(sum(x["status"]=="HOLD_NO_EVIDENCE" for x in d["results"]),5)
        self.assertTrue(all(not x["documents"] for x in d["results"] if x["status"]=="HOLD_NO_EVIDENCE"))
    def test_news_digest_voice_and_editorial_hold(self):
        p=self.read("news_recording/review-plan.json")
        self.assertEqual(p["pack_sha256"],r.sha((self.pack/"news/review-draft.json").read_bytes()))
        self.assertEqual(p["editorial_preflight"],"REVISE")
        self.assertEqual(p["language"],"mk")
        self.assertEqual(p["human_gate"],"PENDING")
        self.assertFalse(p["automatic_recording"])
        self.assertEqual({x["identity_id"] for x in p["lines"]},{v[0] for v in r.ROLES.values()})
    def test_tv_digest_and_source_links(self):
        result=self.read("protocol_tv_render/review-plan.json")
        self.assertEqual(result["episode_sha256"],r.sha((self.pack/"protocol-tv/episode-master.json").read_bytes()))
        self.assertEqual(result["target_minutes"],[24,30])
        self.assertEqual(result["status"],"HOLD_AUTHORIAL_EXPANSION_AND_VOICE_RIGHTS")
        self.assertFalse(result["automatic_recording"])
    def test_tv_forged_line_source_rejected(self):
        ep=self.read("protocol-tv/episode-master.json")
        line=next(x for s in ep["segments"] for x in s["script"] if x["kind"]=="source_report")
        line["source_url"]="https://unrelated.example/forgery"
        with self.assertRaisesRegex(ValueError,"untraceable"): r.television(c.bytes_json(ep),NOW,self.product,self.policy)
    def test_tv_identity_change_rejected(self):
        ep=self.read("protocol-tv/episode-master.json");ep["presenters"]["female"]["identity_id"]="different"
        with self.assertRaisesRegex(ValueError,"identity"): r.television(c.bytes_json(ep),NOW,self.product,self.policy)
    def test_language_fallback_rejected(self):
        p=copy.deepcopy(self.policy);p["no_silent_fallback"]=False
        with self.assertRaises(ValueError): r.news_plan((self.pack/"news/review-draft.json").read_bytes(),NOW,p)
    def test_engine_failure_does_not_create_fake_document(self):
        with patch.object(r,"sublimate",side_effect=ValueError("failure")):
            writes={}
            states=r.review(self.pack,ROOT,self.product,NOW,self.m["input_sha256"],True,writes.__setitem__)
            self.assertEqual(states["sublimate"]["status"],"HOLD_LOCAL_ENGINE_OR_INPUT")
            self.assertNotIn("sublimate/review.json",writes)
            self.assertIn("news_recording/review-plan.json",writes)
