import base64, hashlib, json, pathlib, sys, unittest
from urllib.parse import urlparse, parse_qs
ROOT=pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"scripts"))
from wpa_institutional_growth_r01 import build
class InstitutionalGrowthTests(unittest.TestCase):
    def test_frozen_archive_matches_both_pins(self):
        p=ROOT/"data/global-institutions/pilot-20"
        raw=(p/"v1.3.1/pilot20-v1.3.1.tar.gz.b64").read_bytes()
        pin=json.loads((p/"v1.3.2/bundle-integrity.json").read_text())
        self.assertEqual(hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest(),pin["source_git_blob_sha1"])
        self.assertEqual(hashlib.sha256(base64.b64decode(b"".join(raw.split()),validate=True)).hexdigest(),pin["archive_sha256"])
    def test_rank_and_boundary(self):
        a=build()["campaigns"]
        self.assertEqual(len(a),5)
        self.assertEqual(len({r["campaign_id"] for r in a}),5)
        self.assertEqual([r["score"] for r in a],sorted([r["score"] for r in a],reverse=True))
        for r in a:
            self.assertEqual(r["status"],"HUMAN_GATE_HOLD")
            self.assertTrue(all(v is False for v in r["human_gate"].values()))
            self.assertTrue(all(v is None for v in r["metrics"].values()))
            self.assertFalse(r["canonical_mutation"] or r["ranking_release"] or r["auto_publish"] or r["auto_outreach"])
            self.assertEqual(r["paid_spend"],0)
            self.assertIsNone(r["commercial_route"]["purchase_url"])
            self.assertTrue(r["draft"]["mk"] and r["draft"]["en"])
            u=urlparse(r["draft"]["url"])
            self.assertEqual(u.netloc,"worldprotocolacademy.mk")
            self.assertEqual(parse_qs(u.query)["utm_campaign"],["wpa_institutional_evidence_r01"])
            self.assertTrue((ROOT/u.path.lstrip("/")).is_file())
    def test_version_context_and_practicum(self):
        m=(ROOT/"wpa-global-institutions-master-list.html").read_text()
        p=(ROOT/"wpa-global-institutional-evidence-programme.html").read_text()
        k=(ROOT/"docs/WPA_INSTITUTIONAL_EVIDENCE_PRACTICUM_R01.md").read_text()
        for n in (m,p):
            self.assertIn("/data/global-institutions/pilot-20/v1.3.2/",n)
            self.assertIn("REV7",n)
            self.assertIn("WPA_INSTITUTIONAL_EVIDENCE_PRACTICUM_R01.md",n)
        self.assertIn("candidate_applied=false",k)
        self.assertIn("fictional",k.lower())
        self.assertIn("not zero",k.lower())
if __name__=="__main__":unittest.main()
