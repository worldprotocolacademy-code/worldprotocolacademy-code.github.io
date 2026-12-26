import json
import sys
import unittest
from pathlib import Path
from datetime import datetime, timezone
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"scripts"))
import wpa_source_registry_bridge as b
import wpa_daily_conductor as c
from test_wpa_daily_conductor import packet,NOW
import tempfile

def item(url,title="A shared sufficiently long title on credentials",domain="protocol"):
    return {"original_url":url,"title":title,"domain":domain}

class SourceBridge(unittest.TestCase):
    def setUp(self):
        self.rows,self.invalid,self.overlay=b.load_sources(ROOT,c.strict_load)
        self.real="https://press.vatican.va/content/salastampa/en/bollettino/pubblico/2026/12/03/261203a.html"
    def test_official_reference_scope_not_article_verification(self):
        x=b.reconcile([item(self.real)],self.rows)[0]
        self.assertEqual(x["status"],"ORIGIN_SCOPE_MATCH")
        self.assertEqual(x["matches"][0]["id"],"WPA-VAT-PO-BULLETIN")
        self.assertFalse(x["article_verified"])
        self.assertEqual(x["independent_corroboration"],"NOT_ESTABLISHED")
    def test_host_path_spoof_and_private(self):
        urls=[self.real.replace("press.vatican.va","press.vatican.va.evil.example"),
              self.real.replace("press.vatican.va","press.vatican.va@evil.example"),
              self.real.replace("/pubblico/","/pubblicoX/"),
              self.real.replace("/pubblico/","/secure/"),
              self.real.replace("/pubblico/","/pubblico/../"),
              self.real.replace("/pubblico/","/pubblico/%2e%2e/"),
              self.real.replace("https:","http:")]
        self.assertTrue(all(x["status"]=="NO_EXACT_REGISTRY_ORIGIN" for x in b.reconcile([item(u) for u in urls],self.rows)))
    def test_domain_mismatch(self):
        self.assertEqual(b.reconcile([item(self.real,domain="artificial_intelligence")],self.rows)[0]["status"],"ORIGIN_DOMAIN_MISMATCH")
    def test_title_collision_does_not_establish_syndication_or_independence(self):
        a=b.reconcile([item(self.real),item("https://other.example/article")],self.rows)
        self.assertTrue(all(len(x["title_collision_urls"])==2 and x["independent_corroboration"]=="NOT_ESTABLISHED" for x in a))
    def test_ambiguous_registry(self):
        x=next(r for r in self.rows if r["id"]=="WPA-VAT-PO-BULLETIN")
        y={**x,"id":"other"}
        self.assertEqual(b.reconcile([item(self.real)],[x,y])[0]["status"],"AMBIGUOUS_REGISTRY_ORIGIN")
    def test_archive_not_news(self):
        cases=b.archived_cases(self.overlay,NOW)
        self.assertEqual(len(cases),1)
        self.assertEqual(cases[0]["classification"],"ARCHIVE_ONLY")
        self.assertFalse(cases[0]["fresh_news_eligible"])
        self.assertEqual(cases[0]["human_gate"],"PENDING")
    def test_future_reference_review_rejected(self):
        with self.assertRaises(ValueError):b.archived_cases(self.overlay,datetime(2026,12,1,tzinfo=timezone.utc))
    def test_integration_handoff_and_archive_separation(self):
        p=packet()
        p["items"][0]["original_url"]=self.real
        with tempfile.TemporaryDirectory() as d:
            root=Path(d); m=c.run(c.bytes_json(p),NOW,ROOT,root,fixture=True)
            dest=next(root.glob(m["date"]+"-"+m["run_id"][:20]))
            self.assertEqual(m["stages"]["source_reconciliation"]["matched"],1)
            handoff=json.loads((dest/"virtual-sande/evidence-handoff.json").read_text())
            match=next(x for x in handoff["items"] if x["original_url"]==self.real)
            self.assertFalse(match["source_origin"]["article_verified"])
            a=json.loads((dest/"vatican/archival-research.json").read_text())
            self.assertEqual(a["items"][0]["date"],"2026-12-03")
            self.assertFalse(a["items"][0]["fresh_news_eligible"])

if __name__=="__main__":unittest.main()
