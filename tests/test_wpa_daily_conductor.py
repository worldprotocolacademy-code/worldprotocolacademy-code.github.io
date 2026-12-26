import copy
import json
import sys
import tempfile
import unittest
from pathlib import Path
from datetime import datetime, timezone, timedelta
from unittest.mock import patch

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"scripts"))
import wpa_daily_conductor as c

NOW=datetime(2026,12,27,6,tzinfo=timezone.utc)
def iso(t): return t.isoformat()
def packet():
    titles=["Vatican ambassador credentials protocol","Foreign ministers meet","Public relations briefing",
            "Security ceremony guidance","Communication framing research","Artificial intelligence governance"]
    return {"generated_at":iso(NOW-timedelta(minutes=5)), "items":[
        {"id":str(i),"title":titles[i],"summary":"Clearly synthetic test item.",
         "source":"Fixture offices "+str(i),"original_url":f"https://fixture{i}.example.org/item",
         "published_at":iso(NOW-timedelta(hours=2)),"primary_category":d,"relevance_score":95,
         "source_confidence":95,"source_health_status":"live","verification_status":"candidate"}
        for i,d in enumerate(c.DOMAINS)]}

class Conductor(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory()
        self.out=Path(self.tmp.name)
    def tearDown(self): self.tmp.cleanup()
    def execute(self,p):
        m=c.run(c.bytes_json(p),NOW,ROOT,self.out,fixture=True)
        path=next(self.out.glob(m["date"]+"-"+m["run_id"][:20]))
        return m,path
    def read(self,path,name):
        return json.loads((path/name).read_text())
    def test_daily_integrated(self):
        m,path=self.execute(packet())
        self.assertEqual(m["status"],"DRAFT_REVIEW_PACK")
        self.assertEqual(m["authority"],c.AUTHORITY)
        self.assertEqual(m["input_kind"],"SYNTHETIC_FIXTURE_NOT_NEWS")
        self.assertEqual(set(m["stages"]["daily_brief"]["coverage"]),set(c.DOMAINS))
        self.assertEqual(sum(m["stages"]["daily_brief"]["coverage"].values()),6)
        self.assertEqual(m["stages"]["news"]["status"],"REVIEW_ONLY_REVISE")
        self.assertEqual(m["stages"]["protocol_tv"]["status"],"DRAFT_HUMAN_AUTHORIAL_EXPANSION")
        self.assertEqual(m["stages"]["protocol_talks"]["status"],"HOLD_SOURCE_AND_AUTHORIAL_REVIEW")
        self.assertEqual(m["stages"]["protocol_talks"]["candidate_count"],2)
        ep=self.read(path,"protocol-tv/episode-master.json")
        self.assertEqual(ep["presenters"]["female"]["public_alias"],"Дипломатка")
        self.assertEqual(ep["presenters"]["male"]["public_alias"],"Дипломат")
        self.assertTrue(ep["boundaries"]["final_24_30_minute_script_requires_human_editorial_expansion"])
        self.assertEqual(len(self.read(path,"journal/editorial-candidates.json")["items"]),6)
        self.assertEqual(self.read(path,"vatican/pilot.json")["status"],"CANDIDATE_NEEDS_VERIFICATION")
        self.assertEqual(self.read(path,"virtual-sande/evidence-handoff.json")["input_sha256"],m["input_sha256"])
        self.assertTrue(all(x["status"]=="INVENTORIED_NOT_LIVE_VERIFIED" for x in self.read(path,"source-registry-audit.json").values()))
    def test_protocol_talks_review_queue_and_evidence(self):
        m,path=self.execute(packet())
        plan=self.read(path,"protocol-talks/review-plan.json")
        self.assertEqual(plan["input_sha256"],m["input_sha256"])
        self.assertEqual(plan["input_kind"],"SYNTHETIC_FIXTURE_NOT_NEWS")
        self.assertEqual(plan["guest_mode"],"HOSTS_ONLY")
        self.assertEqual({x["domain"] for x in plan["source_candidates"]},{"protocol","diplomacy"})
        self.assertFalse(plan["automatic_recording"]);self.assertFalse(plan["automatic_publication"])
        self.assertFalse(plan["automatic_guest_contact"]);self.assertFalse(plan["automatic_commercial_activation"])
        self.assertEqual(plan["provider_calls"],0)
        self.assertTrue(any(x["agent"]=="protocol_talks" for x in self.read(path,"agent-queue.json")["tasks"]))
        self.assertTrue(any(x["stage"]=="protocol_talks" for x in self.read(path,"r04/operating-review.json")["tasks"]))
        self.assertIn("protocol-talks/review-plan.json",m["files"])
    def test_protocol_talks_no_matching_source(self):
        p=packet();p["items"]=p["items"][2:]
        m,path=self.execute(p)
        self.assertEqual(m["stages"]["protocol_talks"]["status"],"HOLD_NO_RELEVANT_SOURCE")
        self.assertEqual(self.read(path,"protocol-talks/review-plan.json")["rundown"],[])
    def test_duplicates(self):
        p=packet()
        dup=copy.deepcopy(p["items"][0]);dup["original_url"]+="?utm_source=x";dup["source"]="Alias"
        p["items"].append(dup)
        m,_=self.execute(p)
        self.assertEqual(m["stages"]["journal_live"]["eligible_unique"],6)
    def test_stale(self):
        p=packet();p["generated_at"]=iso(NOW-timedelta(hours=9))
        m,path=self.execute(p)
        self.assertEqual(m["status"],"HOLD_NO_DAILY_PRODUCT")
        self.assertFalse((path/"daily-brief").exists())
        self.assertEqual(m["stages"]["news"]["status"],"HOLD_UPSTREAM")
        self.assertEqual(m["stages"]["protocol_talks"]["status"],"HOLD_UPSTREAM")
        self.assertFalse((path/"protocol-talks").exists())
    def test_future(self):
        p=packet();p["generated_at"]=iso(NOW+timedelta(seconds=1))
        self.assertEqual(self.execute(p)[0]["status"],"HOLD_NO_DAILY_PRODUCT")
    def test_invalid_item_and_future_filtered(self):
        p=packet();p["items"][0]["published_at"]=iso(NOW+timedelta(seconds=1))
        p["items"][1]["original_url"]="https://user:password@fixture.example.org/path"
        m,path=self.execute(p)
        self.assertEqual(m["stages"]["journal_live"]["selected"],4)
        self.assertEqual(self.read(path,"vatican/pilot.json")["status"],"HOLD_NO_MATCHING_FRESH_EVIDENCE")
    def test_empty(self):
        p=packet();p["items"]=[]
        self.assertEqual(self.execute(p)[0]["status"],"HOLD_NO_DAILY_PRODUCT")
    def test_replay_and_tamper(self):
        m,path=self.execute(packet())
        self.assertEqual(self.execute(packet())[0],m)
        (path/"agent-queue.json").write_text("{}")
        with self.assertRaisesRegex(ValueError,"integrity failed"): self.execute(packet())
    def test_no_independent_authority(self):
        m,path=self.execute(packet())
        self.assertIn(m["stages"]["sublimate"]["status"],("LOCAL_RULE_BASED_DRAFT","HOLD_LOCAL_ENGINE_OR_INPUT"))
        self.assertEqual(m["stages"]["sublimate"]["runtime"],"PROTECTED_WORKER_NOT_TESTED")
        self.assertEqual(m["stages"]["social_radar"]["status"],"HOLD_NO_VERIFIED_METRICS_INPUT")
        self.assertEqual(m["stages"]["value_loop"]["paid_provider_requests"],0)
        self.assertFalse(m["authority"]["automatic_publication"])
    def test_non_sunday(self):
        p=packet()
        later=NOW+timedelta(days=1)
        p["generated_at"]=iso(later-timedelta(minutes=5))
        for x in p["items"]: x["published_at"]=iso(later-timedelta(hours=2))
        m=c.run(c.bytes_json(p),later,ROOT,self.out,True)
        self.assertEqual(m["stages"]["protocol_tv"]["status"],"NOT_DUE_SUNDAY")
    def test_news_failure_independent(self):
        with patch.object(c.media,"build_daily_pack",side_effect=RuntimeError("test")):
            m,_=self.execute(packet())
        self.assertEqual(m["status"],"DRAFT_REVIEW_PACK")
        self.assertEqual(m["stages"]["news"]["status"],"HOLD_GENERATOR_OR_VALIDATION_FAILURE")
        self.assertEqual(m["stages"]["protocol_tv"]["status"],"DRAFT_HUMAN_AUTHORIAL_EXPANSION")
    def test_malformed_and_duplicate_json(self):
        m=c.run(b'{"items":[],"items":[]}',NOW,ROOT,self.out,True)
        self.assertEqual(m["status"],"HOLD_NO_DAILY_PRODUCT")
    def test_fixture_source_is_never_network(self):
        with patch.object(c,"fetch",side_effect=AssertionError("network denied")):
            self.assertEqual(self.execute(packet())[0]["status"],"DRAFT_REVIEW_PACK")
    def test_untrusted_vatican_nonprotocol(self):
        p=packet();p["items"][0]["title"]="Vatican weather"
        _,path=self.execute(p)
        self.assertEqual(self.read(path,"vatican/pilot.json")["status"],"HOLD_NO_MATCHING_FRESH_EVIDENCE")

if __name__=="__main__": unittest.main()
