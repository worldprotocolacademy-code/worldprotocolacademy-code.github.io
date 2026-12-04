import copy
import tempfile
import unittest
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
from pathlib import Path
from ledger import connect, ingest, status, OUTPUTS
NOW=datetime(2026,11,30,8,tzinfo=timezone.utc)
DAY='2026-11-30'
EDITION='WPA-NEWS-DAILY-v1:'+DAY

def fixture(rev='a'*64):
    hashes={n:'c'*64 for n in OUTPUTS}
    hashes['latest.json']=rev
    return {'schema':'wpa-news-social-handoff/0.2','product_date':DAY,'edition_key':EDITION,'manifest_sha256':rev,
      'human_gate':'PENDING','state':'HUMAN_REVIEW_PENDING','automatic_publication':False,'automatic_messaging':False,
      'source_verification':'REVIEWER_ATTESTED_NOT_MACHINE_VERIFIED','editorial_report_sha256':'d'*64,
      'verified_output_hashes':hashes,'language':'mk','programme_link':'https://worldprotocolacademy.mk/media/news/',
      'truth_trust':{'policy':'/data/wpa-bounded-algorithmic-learning.json','version':'1.0.0','status':'UNASSESSED','score':None,'release_authorised':False,'human_gate':'PENDING','independent_source_verification':False,'reviewer_identity_verified':False},
      'stories':[{'id':'STORY-1'}],'channel_drafts':[{'channel':c,'delivery_key':EDITION+':'+c+':mk','revision_sha256':rev,'language':'mk',
       'state':'HUMAN_REVIEW_PENDING','length_and_media_review_required':True,'story_ids':['STORY-1'],
       'text_blocks':[{'story_id':'STORY-1','text':'Synthetic fixture; no real news.'}]} for c in ['linkedin','telegram']]}

class Ledger(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.path=Path(self.tmp.name)/'queue.db'
        self.db=connect(self.path)
    def tearDown(self):
        self.db.close();self.tmp.cleanup()
    def test_repeat_and_restart(self):
        self.assertEqual(ingest(self.db,fixture(),now=NOW)['new_drafts'],2)
        self.db.close();self.db=connect(self.path)
        self.assertEqual(ingest(self.db,fixture(),now=NOW)['result'],'NO_CHANGE')
        self.assertEqual(status(self.db)['states'],{'REVIEW_PENDING':2})
        self.assertEqual(status(self.db)['events'],1)
    def test_explicit_correction_and_old_replay(self):
        a,b=fixture(),fixture('b'*64)
        ingest(self.db,a,now=NOW)
        with self.assertRaises(ValueError):ingest(self.db,b,now=NOW)
        self.assertEqual(status(self.db)['events'],1)
        self.assertEqual(ingest(self.db,b,now=NOW,supersedes='a'*64)['result'],'CORRECTION_REVIEW_PENDING')
        self.assertEqual(ingest(self.db,a,now=NOW)['result'],'HISTORICAL_REPLAY_IGNORED')
        self.assertEqual(status(self.db)['states'],{'REVIEW_PENDING':2,'SUPERSEDED':2})
        self.assertEqual(status(self.db)['editions'][0]['current_revision'],'b'*64)
        self.assertEqual(self.db.execute('SELECT count(*) FROM revisions').fetchone()[0],2)
    def test_same_revision_different_payload_rejected(self):
        a=fixture();ingest(self.db,a,now=NOW)
        b=copy.deepcopy(a);b['channel_drafts'][0]['text_blocks'][0]['text']='changed'
        with self.assertRaises(ValueError):ingest(self.db,b,now=NOW)
        self.assertEqual(status(self.db)['events'],1)
    def test_stale_invalid_and_authority_drift_no_writes(self):
        for patch in [{'automatic_publication':True},{'automatic_messaging':True},{'human_gate':'APPROVED'},{'product_date':'2026-11-29'},{'verified_output_hashes':{}},{'editorial_report_sha256':'invalid'},{'truth_trust':None}]:
            with self.assertRaises(ValueError):ingest(self.db,{**fixture(),**patch},now=NOW)
        a=fixture();a['channel_drafts'].append(a['channel_drafts'][0])
        with self.assertRaises(ValueError):ingest(self.db,a,now=NOW)
        self.assertEqual(status(self.db)['events'],0)
    def test_concurrent_same_candidate_single_transaction(self):
        def run(_):
            db=connect(self.path)
            try:return ingest(db,fixture(),now=NOW)['result']
            finally:db.close()
        with ThreadPoolExecutor(max_workers=4) as pool:
            results=list(pool.map(run,range(8)))
        self.assertEqual(results.count('INGESTED_REVIEW_PENDING'),1)
        self.assertEqual(results.count('NO_CHANGE'),7)
        self.assertEqual(status(self.db)['states'],{'REVIEW_PENDING':2})
        self.assertEqual(status(self.db)['events'],1)
        self.assertFalse(status(self.db)['external_delivery_verified'])
    def test_database_refuses_duplicate_pending(self):
        ingest(self.db,fixture(),now=NOW)
        self.assertEqual(self.db.execute('PRAGMA integrity_check').fetchone()[0],'ok')
        self.assertEqual(self.db.execute('PRAGMA foreign_key_check').fetchall(),[])
        # No publication state exists in the schema.
        import sqlite3
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute("UPDATE drafts SET state='PUBLISHED'")
if __name__=='__main__':unittest.main()
