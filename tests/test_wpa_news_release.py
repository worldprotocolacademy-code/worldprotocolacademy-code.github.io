import copy
import json
import sys
import tempfile
import unittest
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))
from wpa_news_release import OUTPUTS, choose_mode, output_hashes, validate_pack, validate_web

DAY = '2026-11-29'
FEMALE = '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442\u043a\u0430'
MALE = '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442'
URL = 'https://example.org/official'


def fixture():
    item = {'original_url': URL, 'title': 'Official visit', 'source': 'Fixture', 'domain': 'protocol',
            'published_at': DAY + 'T04:00:00Z', 'relevance_score': 90, 'source_confidence': 95}
    report = {'speaker': FEMALE, 'kind': 'source_report', 'text': 'Fixture report', 'source_url': URL, 'source': 'Fixture', 'domain': 'protocol'}
    analysis = {**report, 'speaker': MALE, 'kind': 'wpa_analysis', 'text': 'Fixture analysis'}
    return {'schema': 'wpa-news-daily-production-pack/1.0', 'programme_id': 'WPA-NEWS-DAILY-v1',
            'product_date': DAY, 'generated_at': DAY + 'T05:45:00Z', 'word_count': 4, 'runtime_estimate_minutes': 0.0,
            'presenters': {'female': {'public_alias': FEMALE}, 'male': {'public_alias': MALE}},
            'boundaries': {'automatic_external_publication': False, 'human_gate_required': True,
                           'canonical_presenter_faces_locked': True, 'source_facts_and_wpa_analysis_separated': True,
                           'macedonian_editorial_review_required_before_on_air': True},
            'canonical_input': {'system': 'WPA Journal Live', 'original_sources_authoritative': True,
                                'packet_generated_at': DAY + 'T05:30:00Z'},
            'source_items': [item], 'script_lines': [report, analysis],
            'shorts': [{'source_url': URL, 'human_gate': 'REQUIRED', 'host': FEMALE, 'script': 'Fixture short'}]}


class NewsGates(unittest.TestCase):
    def test_winter_delayed(self):
        now = datetime(2026, 11, 29, 14, 30, tzinfo=timezone.utc)
        self.assertEqual(choose_mode('schedule', '45 5 * * *', '', now), 'daily')
        self.assertEqual(choose_mode('schedule', '45 4 * * *', '', now), 'skip')

    def test_summer_delayed(self):
        now = datetime(2026, 7, 20, 14, 30, tzinfo=timezone.utc)
        self.assertEqual(choose_mode('schedule', '45 4 * * *', '', now), 'daily')
        self.assertEqual(choose_mode('schedule', '45 5 * * *', '', now), 'skip')

    def test_recovery_weekly_manual(self):
        now = datetime(2026, 11, 29, 14, 30, tzinfo=timezone.utc)
        self.assertEqual(choose_mode('schedule', '15 8 * * *', '', now), 'daily')
        self.assertEqual(choose_mode('schedule', '15 5 * * 0', '', now), 'weekly')
        self.assertEqual(choose_mode('workflow_dispatch', '', 'daily', now), 'daily')
        with self.assertRaises(ValueError):
            choose_mode('workflow_dispatch', '', 'publish', now)

    def test_valid_short_pack(self):
        self.assertEqual(list(validate_pack(fixture(), DAY)), [URL])

    def test_wrong_date(self):
        with self.assertRaisesRegex(ValueError, 'date'):
            validate_pack(fixture(), '2026-11-30')

    def test_stale_packet(self):
        p = fixture(); p['canonical_input']['packet_generated_at'] = '2026-11-28T01:00:00Z'
        with self.assertRaisesRegex(ValueError, 'stale'):
            validate_pack(p, DAY)

    def test_stale_item(self):
        p = fixture(); p['source_items'][0]['published_at'] = '2026-11-25T01:00:00Z'
        with self.assertRaisesRegex(ValueError, 'Stale'):
            validate_pack(p, DAY)

    def test_gate_and_identity(self):
        for key in ('human_gate_required', 'canonical_presenter_faces_locked', 'macedonian_editorial_review_required_before_on_air'):
            p = fixture(); p['boundaries'][key] = False
            with self.assertRaises(ValueError):
                validate_pack(p, DAY)
        p = fixture(); p['boundaries']['automatic_external_publication'] = True
        with self.assertRaises(ValueError):
            validate_pack(p, DAY)

    def test_missing_analysis(self):
        p = fixture(); p['script_lines'].pop()
        with self.assertRaisesRegex(ValueError, 'mapping'):
            validate_pack(p, DAY)

    def test_bad_source(self):
        p = fixture(); p['source_items'][0]['original_url'] = 'javascript:alert(1)'
        with self.assertRaises(ValueError):
            validate_pack(p, DAY)

    def test_web_hashes_detect_corruption(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp); p = fixture()
            for name in OUTPUTS.values():
                (root / name).write_text('fixture\n', encoding='utf-8')
            (root / 'latest.json').write_text(json.dumps(p), encoding='utf-8')
            (root / 'shorts.json').write_text(json.dumps(p['shorts']), encoding='utf-8')
            (root / 'captions.vtt').write_text('WEBVTT\n\nfixture\n', encoding='utf-8')
            s = {k: p[k] for k in ('product_date', 'generated_at', 'programme_id', 'word_count', 'runtime_estimate_minutes')}
            s.update(release_state='PENDING_HUMAN_GATE', source_count=1, boundaries=p['boundaries'],
                     outputs={k: '/media/news/production/' + n for k, n in OUTPUTS.items()},
                     integrity={'algorithm': 'sha256', 'files': output_hashes(root)})
            (root / 'status.json').write_text(json.dumps(s), encoding='utf-8')
            self.assertEqual(validate_web(root, DAY)['source_count'], 1)
            (root / 'teleprompter.md').write_text('changed', encoding='utf-8')
            with self.assertRaisesRegex(ValueError, 'integrity'):
                validate_web(root, DAY)


if __name__ == '__main__':
    unittest.main()
