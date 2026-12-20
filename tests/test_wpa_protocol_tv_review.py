import copy
import json
from datetime import datetime, timezone
from pathlib import Path
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
import generate_wpa_media_programmes as programmes
from wpa_protocol_tv_review import ROUTES, validate_bundle


class ProtocolTVReviewGateTests(unittest.TestCase):
    def setUp(self):
        self.now = datetime(2026, 12, 18, 12, tzinfo=timezone.utc)
        self.dir = tempfile.TemporaryDirectory()
        self.addCleanup(self.dir.cleanup)
        self.root = Path(self.dir.name)
        official = {
            'title': 'Official visit protocol update',
            'summary': 'Source-only text that must not become captions.',
            'domain': 'protocol', 'source': 'Official Protocol Office',
            'original_url': 'https://example.org/protocol',
            'relevance_score': 95, 'source_confidence': 95}
        self.excluded = dict(official, title='Opinion: a ceremonial dispute',
                             original_url='https://example.org/opinion/test')
        product = {
            'items': [official, self.excluded],
            'canonical_input': {'system': 'WPA Journal Live', 'packet_generated_at': '2026-12-18T11:59:00Z',
                                'original_sources_authoritative': True}}
        self.pack = programmes.build_weekly_pack(product, *programmes.load_context(ROOT), self.now)
        programmes.write(self.root / ROUTES[1], programmes.weekly_markdown(self.pack))
        programmes.write(self.root / ROUTES[2], programmes.vtt(programmes.weekly_spoken_lines(self.pack['segments'])))
        programmes.write(self.root / ROUTES[3], programmes.weekly_description(self.pack))

    def verify(self, pack):
        programmes.jwrite(self.root / ROUTES[0], pack)
        return validate_bundle(self.root, '2026-12-18')

    def test_episode_draft_and_attribution_filter(self):
        self.assertEqual(self.verify(self.pack)['human_gate'], 'PENDING_HUMAN_REVIEW')
        clinic = self.pack['segments'][1]
        self.assertEqual([x['url'] for x in clinic['source_map']], ['https://example.org/protocol'])
        self.assertEqual(clinic['source_map'][0]['title'], 'Official visit protocol update')
        captions = (self.root / ROUTES[2]).read_text(encoding='utf-8')
        self.assertNotIn('Official visit protocol update', captions)
        self.assertNotIn('Source-only text', captions)
        self.assertNotIn('Редакциска проверка:', captions)
        self.assertIn('Редакциска задача', (self.root / ROUTES[1]).read_text(encoding='utf-8'))

    def test_refuses_voice_or_release_claim(self):
        for field, v in [('voice_readiness','READY'), ('video_readiness','READY'), ('human_gate','APPROVED')]:
            with self.subTest(field=field):
                with self.assertRaisesRegex(ValueError, 'production state drift'):
                    self.verify(dict(self.pack, **{field: v}))
        p = copy.deepcopy(self.pack)
        p['boundaries']['automatic_external_publication'] = True
        with self.assertRaisesRegex(ValueError, 'release boundary drift'):
            self.verify(p)

    def test_tampered_captions_block(self):
        (self.root / ROUTES[2]).write_text('WEBVTT\n', encoding='utf-8')
        with self.assertRaisesRegex(ValueError, 'captions do not match'):
            self.verify(self.pack)

    def test_missing_or_duplicate_source_evidence_block(self):
        for mode in ('missing','duplicate'):
            with self.subTest(mode=mode):
                p = copy.deepcopy(self.pack)
                m = p['segments'][1]['source_map']
                if mode == 'missing':
                    m.clear()
                else:
                    m.append(m[0])
                with self.assertRaisesRegex(ValueError, 'attribution|duplicate'):
                    self.verify(p)

    def test_stale_candidate_block(self):
        p = copy.deepcopy(self.pack)
        p['canonical_input']['packet_generated_at'] = '2026-12-18T03:59:59Z'
        with self.assertRaisesRegex(ValueError, 'Stale'):
            self.verify(p)
