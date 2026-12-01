import unittest, tempfile, json
from pathlib import Path
from datetime import datetime, timezone
from wpa_proactive_observations import collect, SOURCES
from wpa_institutional_synthesis import synthesize, DENY

class ProactiveTests(unittest.TestCase):
    def setUp(self):
        self.t=tempfile.TemporaryDirectory(); self.root=Path(self.t.name)
        self.addCleanup(self.t.cleanup)
        self.now=datetime(2026,12,1,12,tzinfo=timezone.utc)
        self.gen="2026-12-01T10:00:00Z"
        self.write("watch_status",{"generated":self.gen,"sources_total":48,"sources_live":47,"sources_dead":1,"tier_a_total":28,"tier_a_live":27,"items_total":10,"live_ratio":0.9792,"classification_version":"WW3.0"})
        self.write("watch_items",[{"id":str(i)} for i in range(10)])
        self.write("journal_queue",{"generated":self.gen,"upstream_watch_generated":self.gen,"schema_version":"2.3","classification_version":"JW2.3","status":"production_editorial_candidates","policy":"Topic candidates only. No automatic journal publication.","queue":[{"topic_id":"one","review_hold":None}]})
        self.write("journal_topics",[{"id":"one","review_hold":None}])
        self.write("media_status",{"generated_at":self.gen})
        self.write("institution_verification",{"verification_program":{"record_level_counts_published":False}})
    def write(self,k,v):
        p=self.root/SOURCES[k];p.parent.mkdir(parents=True,exist_ok=True);p.write_text(json.dumps(v),encoding="utf-8")
    def update(self,k,changes):
        p=self.root/SOURCES[k];d=json.loads(p.read_text());d.update(changes);self.write(k,d)
    def run_collect(self): return collect(self.root,self.now)
    def test_healthy_snapshots_are_not_live_verification(self):
        r=self.run_collect();self.assertEqual([x["key"] for x in r["signals"]],["INSTITUTIONAL_RECORD_REVIEW_OPEN"]);self.assertFalse(r["live_verified"]);self.assertFalse(r["automatic_release"]);self.assertEqual(len(r["sources"]),6)
    def test_staleness_and_out_of_sync(self):
        self.update("watch_status",{"generated":"2026-11-12T12:00:00Z"})
        self.update("media_status",{"generated_at":"2026-11-12T12:00:00Z"})
        r=self.run_collect();keys={s["key"] for s in r["signals"]}
        self.assertTrue({"WATCH_STATUS_STALE","MEDIA_STATUS_STALE","JOURNAL_WATCH_SNAPSHOT_MISMATCH"}<=keys)
        self.assertTrue(all(s["evidence"][0]["basis"]=="LOCAL_REPOSITORY_SNAPSHOT_NOT_LIVE" for s in r["signals"]))
    def test_malformed_missing_future_and_mismatched_counts(self):
        self.update("watch_status",{"generated":"2026-12-02T12:00:00Z","items_total":11})
        self.write("journal_topics",[{"id":"other"}])
        (self.root/SOURCES["media_status"]).unlink()
        keys={s["key"] for s in self.run_collect()["signals"]}
        self.assertTrue({"WATCH_STATUS_TIME_UNKNOWN","WATCH_SNAPSHOT_INTEGRITY_UNKNOWN","JOURNAL_QUEUE_INTEGRITY_UNKNOWN","MEDIA_STATUS_TIME_UNKNOWN"}<=keys)
    def test_no_canonical_write_and_provenance(self):
        before={p:p.read_bytes() for p in self.root.rglob("*") if p.is_file()}
        r=self.run_collect()
        self.assertEqual(before,{p:p.read_bytes() for p in self.root.rglob("*") if p.is_file()})
        self.assertTrue(all(len(x["sha256"])==64 for x in r["sources"].values()))
    def test_existing_synthesis_deduplicates_and_propagates(self):
        self.update("watch_status",{"generated":"2026-11-12T12:00:00Z"})
        o=self.run_collect()
        policy={"schema_version":1,"algorithm":"WPA_SYNTHESIS_LOOP_R01","source_registry":"data/wpa-module-registry.json",**{k:False for k in DENY},"governance_sources":[],"domains":[{"id":"governance","mk":"G","depends":[],"mode":"READ","modules":[],"anchors":[]},{"id":"research","mk":"R","depends":["governance"],"mode":"READ","modules":[],"anchors":[]},{"id":"journal","mk":"J","depends":["research"],"mode":"READ","modules":[],"anchors":[]},{"id":"media","mk":"M","depends":["journal"],"mode":"READ","modules":[],"anchors":[]}]}
        r=synthesize(policy,{"modules":[]},[],{"symbols":{"status":"PASS"}},observations=o)
        t=next(t for t in r["tasks"] if t["key"]=="WATCH_STATUS_STALE")
        self.assertEqual(t["affected_domains"],["journal","media","research"])
        self.assertEqual(r["authority"],"HUMAN_GATE_HOLD")
        self.assertTrue(all(v is False for v in r["governance"].values()))
        self.assertEqual(r["comparison"]["automatically_resolved"],[])

if __name__=="__main__": unittest.main()
