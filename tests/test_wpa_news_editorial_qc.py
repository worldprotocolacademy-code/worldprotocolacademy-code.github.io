import copy
import json
import sys
import unittest
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))
from wpa_news_editorial_qc import apply_edits, digest, inspect, text_issues

DAY = '2026-11-29'
NOW = datetime(2026, 11, 29, 21, 20, tzinfo=timezone.utc)
F = '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442\u043a\u0430'
M = '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442'
FACT = '\u0421\u043f\u043e\u0440\u0435\u0434 \u0438\u0437\u0432\u043e\u0440\u043e\u0442, \u043e\u0432\u0430 \u0435 \u0441\u0430\u043c\u043e \u0441\u0438\u043d\u0442\u0435\u0442\u0438\u0447\u043a\u0438 \u043f\u0440\u0438\u043c\u0435\u0440 \u0437\u0430 \u0442\u0435\u0441\u0442.'
ANALYSIS = '\u041e\u0432\u0430\u0430 \u0430\u043d\u0430\u043b\u0438\u0437\u0430 \u0435 \u0441\u0430\u043c\u043e \u0437\u0430 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043d\u0430 \u0444\u0443\u043d\u043a\u0446\u0438\u0458\u0430\u0442\u0430.'


def sample():
    url = 'https://example.org/story'
    pack = {'product_date': DAY, 'generated_at': DAY + 'T21:10:00Z',
            'boundaries': {'human_gate_required': True, 'automatic_external_publication': False},
            'presenters': {'female': {'public_alias': F}, 'male': {'public_alias': M}},
            'source_items': [{'original_url': url, 'title': 'Official source test story', 'source': 'Fixture', 'domain': 'protocol'}],
            'script_lines': [{'speaker': F, 'kind': 'speech', 'text': FACT},
                             {'speaker': F, 'kind': 'source_report', 'text': FACT + ' Official source test story...', 'source_url': url},
                             {'speaker': M, 'kind': 'wpa_analysis', 'text': ANALYSIS, 'source_url': url},
                             {'speaker': M, 'kind': 'speech', 'text': FACT}],
            'shorts': [{'script': FACT + ' This is an untranslated long excerpt...'}], 'runtime_estimate_minutes': 1.0}
    raw = json.dumps(pack).encode()
    review = {'schema': 'wpa-news-editorial-input/1.0', 'product_date': DAY, 'draft_sha256': digest(raw),
              'items': [{'source_url': url, 'disposition': 'KEEP', 'evidence_note': 'Synthetic source evidence; not a real claim.',
                         'checked_at': DAY + 'T21:15:00Z', 'evidence_url': url, 'source_type': 'official_statement',
                         'facts_mk': FACT, 'analysis_mk': ANALYSIS}]}
    return pack, raw, review


class EditorialQC(unittest.TestCase):
    def test_raw_revise(self):
        p, _, _ = sample()
        result = inspect(p, DAY)
        self.assertEqual(result['status'], 'REVISE')
        self.assertTrue(any('TRUNCATED' in e for e in result['issues']))
        self.assertIn('SOURCE_REVIEW_RECORD_MISSING', result['issues'])

    def test_stale_hold(self):
        self.assertEqual(inspect(sample()[0], '2026-11-30')['status'], 'HOLD')

    def test_gate_hold(self):
        p, _, _ = sample(); p['boundaries']['human_gate_required'] = False
        self.assertEqual(inspect(p, DAY)['status'], 'HOLD')

    def test_clean_short_candidate(self):
        _, raw, review = sample(); p = apply_edits(raw, review, NOW)
        self.assertEqual(inspect(p, DAY)['status'], 'PREFLIGHT_PASS')
        self.assertEqual(p['editorial_review']['human_gate'], 'PENDING')
        self.assertFalse(p['boundaries']['automatic_external_publication'])
        self.assertEqual(p['shorts'][0]['script'], FACT + ' ' + ANALYSIS)
        self.assertEqual(p['word_count'], sum(len(x['text'].split()) for x in p['script_lines']))
        self.assertEqual(p['script_lines'][1]['speaker'], F)
        self.assertEqual(p['script_lines'][2]['speaker'], M)

    def test_wrong_digest(self):
        _, raw, review = sample(); review['draft_sha256'] = '0' * 64
        with self.assertRaises(ValueError): apply_edits(raw, review, NOW)

    def test_all_drop(self):
        _, raw, review = sample(); review['items'][0]['disposition'] = 'DROP'
        with self.assertRaisesRegex(ValueError, 'No retained'): apply_edits(raw, review, NOW)

    def test_duplicate(self):
        _, raw, review = sample(); review['items'].append(copy.deepcopy(review['items'][0]))
        with self.assertRaises(ValueError): apply_edits(raw, review, NOW)

    def test_dw_tracking_variants_require_one_retained_article(self):
        p, _, review = sample()
        first = 'https://www.dw.com/en/fixture/a-12345678?maca=en-rss-en-top-fixture'
        second = 'https://www.dw.com/en/fixture/a-12345678?maca=en-rss-en-all-fixture'
        p['source_items'][0]['original_url'] = first
        for x in p['script_lines']:
            if 'source_url' in x:
                x['source_url'] = first
        p['source_items'].append(dict(p['source_items'][0], original_url=second, source='Fixture channel alias'))
        p['script_lines'][3:3] = [dict(x, source_url=second) for x in p['script_lines'][1:3]]
        self.assertIn('DUPLICATE_SOURCE_IDENTITY', inspect(p, DAY)['issues'])
        raw = json.dumps(p).encode()
        review['draft_sha256'] = digest(raw)
        review['items'][0].update(source_url=first, evidence_url=first)
        review['items'].append(dict(review['items'][0], source_url=second, evidence_url=second))
        with self.assertRaisesRegex(ValueError, 'DUPLICATE_SOURCE_IDENTITY'):
            apply_edits(raw, review, NOW)
        review['items'][1] = {'source_url': second, 'disposition': 'DROP',
                              'evidence_note': 'Synthetic duplicate channel of the same article.'}
        revised = apply_edits(raw, review, NOW)
        self.assertEqual(inspect(revised, DAY)['status'], 'PREFLIGHT_PASS')
        self.assertEqual([x['original_url'] for x in revised['source_items']], [first])
        self.assertEqual(revised['editorial_review']['human_gate'], 'PENDING')

    def test_missing_source_evidence(self):
        _, raw, review = sample(); review['items'][0]['evidence_url'] = 'javascript:bad'
        with self.assertRaises(ValueError): apply_edits(raw, review, NOW)

    def test_untranslated_edit(self):
        _, raw, review = sample(); review['items'][0]['facts_mk'] = 'Untranslated English source text'
        with self.assertRaises(ValueError): apply_edits(raw, review, NOW)

    def test_future_check(self):
        _, raw, review = sample(); review['items'][0]['checked_at'] = DAY + 'T22:15:00Z'
        with self.assertRaises(ValueError): apply_edits(raw, review, NOW)

    def test_text_changed_after_review(self):
        _, raw, review = sample(); p = apply_edits(raw, review, NOW)
        p['script_lines'][1]['text'] += ' ' + FACT
        self.assertIn('EDITORIAL_TEXT_BINDING_MISMATCH', inspect(p, DAY)['issues'])

    def test_english_detection(self):
        self.assertTrue(text_issues(FACT + ' The minister made an official statement'))
        self.assertFalse(text_issues(FACT))


if __name__ == '__main__':
    unittest.main()
