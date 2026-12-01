import sys
import unittest
from pathlib import Path
from unittest.mock import patch
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"scripts"))
import wpa_discoverability as d
import wpa_proactive_agent_fabric as fabric

class DiscoverabilityTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=d.catalog_links()
        cls.by_id={r["id"]:r for r in cls.rows}
    def test_inventory_uses_canonical_records(self):
        self.assertEqual(len(self.rows),len(d.load_catalog()))
        self.assertEqual(len(self.rows),len(self.by_id))
        self.assertTrue(all(r["external_indexing"]=="UNVERIFIED" for r in self.rows))
    def test_recent_records_in_primary_and_secondary_sitemaps(self):
        for id in ("AC-028","WP-016"):
            r=self.by_id[id]
            self.assertTrue(r["in_primary_sitemap"])
            self.assertTrue(r["in_scholar_sitemap"])
            self.assertEqual(r["status"],"SOURCE_METADATA_MATCH",r["issues"])
    def test_robots_search_permissions_and_training_reservations(self):
        raw=(d.ROOT/"robots.txt").read_text()
        self.assertIn("Sitemap: https://worldprotocolacademy.mk/sitemap-scholar.xml",raw)
        for bot in ("Googlebot","OAI-SearchBot","Claude-SearchBot","PerplexityBot"):
            self.assertIn("User-agent: "+bot+"\nAllow: /",raw)
        for bot in ("GPTBot","ClaudeBot"):
            self.assertIn("User-agent: "+bot+"\nDisallow: /",raw)
    def test_bilingual_relevance(self):
        for query in ("protocol geometry ceremonial parity","протоколарна геометрија церемонијална рамноправност"):
            rows=d.recommend(query,self.rows)
            self.assertTrue(rows)
            self.assertEqual(rows[0]["id"],"WP-016")
            self.assertEqual(rows[0]["doi"],"10.5281/zenodo.24446404")
    def test_pn004_sports_topic_relevance(self):
        r=self.by_id["PN-004"]
        self.assertEqual(r["status"],"SOURCE_METADATA_MATCH",r["issues"])
        self.assertEqual(r["doi"],"10.5281/zenodo.21469146")
        for query in ("FIFA World Cup final", "football trophy ceremony",
                      "церемонија на доделување трофеј", "светско првенство во фудбал"):
            rows=d.recommend(query,self.rows)
            self.assertTrue(rows,query)
            self.assertEqual(rows[0]["id"],"PN-004",query)
        self.assertEqual(d.recommend("Ronaldo transfer salary",self.rows),[])
        for agent in fabric.AGENTS:
            p=fabric.build_prompt(agent,"FIFA World Cup final","fixture")
            self.assertIn("10.5281/zenodo.21469146",p)
            self.assertIn("compare independent sources",p)

    def test_no_unrelated_promotion(self):
        for query in ("weather forecast tomorrow","pasta recipe","протокол","WPA",""):
            self.assertEqual(d.recommend(query,self.rows),[])
    def test_conflicting_and_invalid_sources_blocked(self):
        self.assertIn("SCHOLAR_JSON_DOI_DISAGREEMENT",self.by_id["WP-009"]["issues"])
        self.assertEqual(d.recommend("WP-009",[self.by_id["WP-009"]]),[])
        good=self.by_id["WP-016"]
        for url in ("https://evil.example/scholar/fake.html","javascript:alert(1)","https://worldprotocolacademy.mk/scholar/p21.html?q=1"):
            self.assertEqual(d.recommend("WP-016",[{**good,"url":url}]),[])
    def test_exact_identifier_and_output_boundary(self):
        r=d.recommend("WP-016",self.rows)
        self.assertEqual(len(r),1)
        self.assertEqual(r[0]["peer_review"],"NOT_INFERRED")
        self.assertIn("verify actual text",r[0]["reason"])
    def test_agent_prompt_adds_candidates_only_on_relevance(self):
        for agent in ("gpt","claude","kimi","grok","harvey"):
            p=fabric.build_prompt(agent,"protocol geometry ceremonial parity","fixture")
            self.assertIn("OPTIONAL WPA READING CANDIDATES",p)
            self.assertIn("10.5281/zenodo.24446404",p)
            self.assertIn("not evidence of the claims",p)
            self.assertIn("compare independent sources",p)
        self.assertIn("No relevant WPA reading candidate",fabric.build_prompt("gpt","pasta recipe","fixture"))
    def test_dry_run_does_not_call_provider(self):
        with patch.object(fabric,"call_generic",side_effect=AssertionError("provider call forbidden")):
            r=fabric.run("research","fixture",True)
            self.assertEqual(set(r["agents"]),set(fabric.AGENTS))
    def test_pn004_campaign_remains_review_gated(self):
        import json
        from urllib.parse import urlsplit, parse_qs
        campaign=json.loads((d.ROOT/"marketing/campaigns/WPA_GLOBAL_REACH_001_PN004.json").read_text(encoding="utf-8"))
        queue=json.loads((d.ROOT/"data/wpa-social-distribution-queue.json").read_text(encoding="utf-8"))
        self.assertEqual(campaign["source"]["doi"],"https://doi.org/10.5281/zenodo.21469146")
        self.assertEqual(campaign["source"]["pages"],49)
        self.assertEqual(campaign["status"],"HUMAN_REVIEW_PENDING")
        self.assertEqual(campaign["controls"]["additional_spend_usd"],0)
        for key in ("paid_advertising","external_api_calls","automatic_publishing","automatic_outreach","follower_harvesting","third_party_footage","commercial_offer_activated"):
            self.assertIs(campaign["controls"][key],False)
        self.assertIs(campaign["controls"]["requires_human_approval"],True)
        for channel,link in campaign["links"].items():
            u=urlsplit(link); q=parse_qs(u.query)
            self.assertEqual(u.scheme,"https")
            self.assertEqual(u.netloc,"worldprotocolacademy.mk")
            self.assertEqual(u.path,"/scholar/wpa-pn-004.html")
            self.assertEqual(q["utm_source"],[channel])
            self.assertEqual(q["utm_campaign"],["wpa_global_reach_001"])
        items=[i for i in queue["items"] if i["trace_id"]==campaign["id"]]
        self.assertEqual(len(items),1)
        self.assertEqual(items[0]["state"],"HUMAN_REVIEW_PENDING")
        self.assertFalse(items[0]["automatic_publishing"])
        self.assertTrue(all(v["publishing_adapter"]=="NOT_CONNECTED" for v in queue["channels"].values()))

    def test_collaboration_gates(self):
        for relevance,permission,human,evidence in ((False,True,True,"test"),(True,False,True,"test"),(True,True,False,"test"),(True,True,True,"")):
            r=d.collaboration_candidate("instagram","collab","sports ceremony",relevance,permission,evidence,human)
            self.assertEqual(r["status"],"HUMAN_GATE_HOLD")
            self.assertFalse(r["automatic_publish"])
        r=d.collaboration_candidate("instagram","collab","sports ceremony",True,True,"synthetic accepted invitation",True)
        self.assertEqual(r["status"],"MANUAL_DRAFT_REVIEWED")
        self.assertFalse(r["automatic_follow"])
        self.assertEqual(r["paid_spend_usd"],0)
        self.assertFalse(r["guaranteed_reach"])
        with self.assertRaises(ValueError):
            d.collaboration_candidate("instagram","scrape-followers","sports",True,True,"test",True)

if __name__=="__main__":unittest.main()
