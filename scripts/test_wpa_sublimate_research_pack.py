import copy, json, pathlib, sys, tempfile, unittest
from datetime import date, datetime, timezone
ROOT=pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"scripts"))
import build_wpa_sublimate_research_pack as w
NOW=datetime(2026,12,1,12,tzinfo=timezone.utc)
START=date(2026,11,24)
END=date(2026,11,30)
def fixture(day="2026-11-30"):
    return {"schema_version":"1.2","product":"WPA Institute Daily Brief","status":"AUTO_GENERATED_READY_FOR_HUMAN_GATE","product_date":day,"generated_at":day+"T12:00:00Z","human_gate":{"state":"PENDING"},"canonical_input":{"system":"WPA Journal Live","endpoint":w.ENDPOINT,"original_sources_authoritative":True,"packet_generated_at":day+"T11:00:00Z"},"boundaries":{"peer_reviewed":False,"official_institutional_position":False,"automatic_external_publication":False,"automatic_doi":False,"human_gate_required_for_consequential_release":True},"items":[{"id":str(i),"title":"Do not republish headline","summary":"Do not republish summary","source":"Source "+str(i),"domain":d,"original_url":"https://example.org/article/"+str(i)+"?utm_source=fixture","published_at":day+"T09:00:00Z","source_health_status":"healthy","relevance_score":80,"source_confidence":90} for i,d in enumerate(["protocol","diplomacy","communicology"])]}
class Tests(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory()
        self.root=pathlib.Path(self.tmp.name)
    def tearDown(self):self.tmp.cleanup()
    def put(self,x,name="packet.json"):
        f=self.root/name
        f.write_text(json.dumps(x),encoding="utf-8")
        return f
    def test_partial_and_deterministic(self):
        f=self.put(fixture())
        a=w.build([f],START,END,NOW)
        self.assertEqual(a,w.build([f],START,END,NOW))
        self.assertEqual(a["unique_article_urls"],3)
        self.assertEqual(len(a["period"]["missing_dates"]),6)
        self.assertEqual(a["period"]["coverage"],"PARTIAL")
        self.assertEqual(len(a["learning_tasks"]),3)
        self.assertNotIn("Do not republish",json.dumps(a))
        self.assertNotIn("Do not republish",w.markdown(a))
        self.assertEqual(a["boundaries"]["human_gate"],"HOLD")
    def test_cross_day_dedup_and_sha(self):
        a=self.put(fixture("2026-11-29"),"a.json")
        b=self.put(fixture(),"b.json")
        pack=w.build([b,a],START,END,NOW)
        self.assertEqual(pack,w.build([a,b],START,END,NOW))
        self.assertEqual(pack["unique_article_urls"],3)
        self.assertEqual(len(pack["source_candidates"][0]["observations"]),2)
        self.assertEqual(len(pack["input_manifest"][0]["sha256"]),64)
    def test_fail_closed(self):
        for field in ["stale","unknown","unsafe","status","boundary","score","duplicate"]:
            p=fixture()
            if field=="stale":p["canonical_input"]["packet_generated_at"]="2026-11-28T12:00:00Z"
            elif field=="unknown":p["items"][0]["published_at"]=None
            elif field=="unsafe":p["items"][0]["original_url"]="javascript:alert(1)"
            elif field=="status":p["human_gate"]["state"]="APPROVED"
            elif field=="boundary":p["boundaries"]["automatic_external_publication"]=True
            elif field=="score":p["items"][0]["source_confidence"]=20
            else:p["items"][1]["original_url"]=p["items"][0]["original_url"]
            with self.subTest(field=field),self.assertRaises(ValueError):
                w.build([self.put(p)],START,END,NOW)
    def test_date_and_duplicates(self):
        f=self.put(fixture())
        with self.assertRaises(ValueError):w.build([f,f],START,END,NOW)
        with self.assertRaises(ValueError):w.build([f],date(2026,11,25),END,NOW)
        with self.assertRaises(ValueError):w.build([self.put(fixture("2026-11-22"))],START,END,NOW)
    def test_campaign_boundaries(self):
        a=w.campaigns()
        self.assertEqual(len(a),4)
        for r in a:
            self.assertEqual(r["status"],"HUMAN_GATE_HOLD")
            self.assertTrue(all(v is False for v in r["human_gate"].values()))
            self.assertTrue(all(v is None for v in r["metrics"].values()))
            self.assertFalse(r["auto_publish"] or r["auto_outreach"])
            self.assertIsNone(r["commercial_route"]["purchase_url"])
        self.assertEqual([r["score"] for r in a],sorted([r["score"] for r in a],reverse=True))
if __name__=="__main__":unittest.main()
