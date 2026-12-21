"""Regression fixtures use silent/non-speech tones, never a real or synthetic presenter."""
from datetime import datetime, timedelta, timezone
import io
from pathlib import Path
import struct
import sys
import tempfile
import unittest
import wave

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))
import wpa_news_recording as r
from wpa_news_editorial_qc import apply_edits, SCHEMA

NOW = datetime(2026, 12, 18, 7, 10, tzinfo=timezone.utc)
DAY = '2026-12-18'
FACT = 'Според изворот, ова е синтетички пример со доволно зборови за проверка.'
NOTE = 'Оваа анализа е пример за проверка на целосниот дневен говор.'
URL = 'https://fixture.example.org/story'


def demo():
    p = {'schema': 'wpa-news-daily-production-pack/1.0', 'programme_id': 'WPA-NEWS-DAILY-v1',
         'product_date': DAY, 'generated_at': '2026-12-18T06:55:00Z',
         'canonical_input': {'system': 'WPA Journal Live', 'original_sources_authoritative': True,
                             'packet_generated_at': '2026-12-18T06:50:00Z'},
         'boundaries': {'human_gate_required': True, 'automatic_external_publication': False,
                        'canonical_presenter_faces_locked': True, 'source_facts_and_wpa_analysis_separated': True,
                        'macedonian_editorial_review_required_before_on_air': True},
         'presenters': {key: {'public_alias': alias, 'identity_id': char}
                        for key, (char, alias, _) in r.ROLES.items()}}
    fields = {'source_url': URL, 'source': 'Fixture', 'domain': 'protocol'}
    p['source_items'] = [{**fields, 'original_url': URL, 'title': 'Изворен пример',
                         'published_at': '2026-12-18T06:20:00Z', 'relevance_score': 90, 'source_confidence': 90}]
    p['script_lines'] = [
        {'speaker': 'Дипломатка', 'text': 'Добро утро и добредојдовте во денешното работно издание.', 'kind': 'speech'},
        {**fields, 'speaker': 'Дипломатка', 'text': FACT, 'kind': 'source_report'},
        {**fields, 'speaker': 'Дипломат', 'text': NOTE, 'kind': 'wpa_analysis'},
        {'speaker': 'Дипломат', 'text': 'Ова беше денешниот бриф, ви благодариме за вниманието.', 'kind': 'speech'},
    ]
    p['word_count'] = sum(len(x['text'].split()) for x in p['script_lines'])
    p['runtime_estimate_minutes'] = round(p['word_count'] / 145, 1)
    p['shorts'] = [{**fields, 'host': 'Дипломатка', 'human_gate': 'REQUIRED', 'script': FACT}]
    raw = r.json_bytes(p)
    edits = {'schema': SCHEMA, 'draft_sha256': r.digest(raw), 'product_date': DAY,
             'items': [{**fields, 'evidence_note': 'Synthetic fixture only; no evidence used publicly.',
                        'checked_at': '2026-12-18T06:57:00Z', 'evidence_url': URL,
                        'source_type': 'official_statement', 'facts_mk': FACT, 'analysis_mk': NOTE,
                        'disposition': 'KEEP'}]}
    return raw, r.json_bytes(apply_edits(raw, edits, NOW))


def make_wav(level, rate=r.RATE, n=12000, channels=1):
    buf = io.BytesIO()
    with wave.open(buf, 'wb') as w:
        w.setparams((channels, 2, rate, 0, 'NONE', 'not compressed'))
        w.writeframes(struct.pack('<hh', level, -level) * (n // 2))
    return buf.getvalue()


class Recording(unittest.TestCase):
    def setUp(self):
        ctx = tempfile.TemporaryDirectory()
        self.addCleanup(ctx.cleanup)
        self.dir = Path(ctx.name)
        self.audio = self.dir / 'raw'
        self.audio.mkdir()
        self.draft, self.raw = demo()
        self.plan = r.plan_for(self.raw, NOW)
        self.approval = r.approval_template(self.plan)
        self.approval.update(decision='APPROVE_EXACT_SCRIPT_FOR_PRIVATE_RECORDING',
                             editor_ref='fixture-editor', approved_at='2026-12-18T07:00:00Z')
        for i, role in enumerate(r.ROLES, 1):
            self.approval['approved_voices'][role].update(type='CONSENTED_HUMAN_RECORDING',
                                                           voice_id=f'fixture-voice-{i}', consent_ref=f'fixture-consent-{i}')
        for i, row in enumerate(self.plan['lines'], 1):
            (self.audio / row['filename']).write_bytes(make_wav(200 + i))
        self.intake = r.intake_template(self.raw, self.approval, self.audio, NOW)
        for row in self.intake['clips']:
            row.update(recorded_at='2026-12-18T07:05:00Z', text_match_attested=True)

    def mix(self):
        return r.assemble(self.raw, self.approval, self.intake, self.audio, NOW)

    def test_complete_line_order_and_measured_captions(self):
        plan = r.plan_for(self.raw, NOW)
        self.assertEqual(len(plan['lines']), 4)
        self.assertEqual([x['role'] for x in plan['lines']], ['female','female','male','male'])
        self.assertEqual([x['text'] for x in plan['lines']], [x['text'] for x in r.load_object(self.raw)['script_lines']])
        m = self.mix()
        receipt = r.load_object(m['mix-manifest.json'])
        self.assertEqual(receipt['frames'], 4*12000 + 3*12000)
        self.assertEqual(receipt['ordered_lines'][1]['start_frame'], 24000)
        self.assertIn('00:00:00.500 --> 00:00:00.750',m['captions.vtt'].decode())
        self.assertIn('Протоколка: ' + FACT, m['captions.vtt'].decode())
        self.assertEqual(receipt['human_gate'], 'PENDING')

    def test_presenter_disclosure_and_pronunciation_are_not_spoken(self):
        self.assertIs(self.plan['first_frame_is_spoken'], False)
        self.assertIn('WPA Media', self.plan['first_frame_mk'])
        sheet = r.pronunciation_sheet([
            {'line_id': 'L001', 'role': 'female', 'text': 'Во Скопје, на 21.12.2026, ОН објавија соопштение.'},
            {'line_id': 'L002', 'role': 'male', 'text': 'Ви благодариме.'}
        ])
        self.assertEqual(sheet['rows'][0]['suggested_terms'], ['Скопје', '21.12.2026', 'ОН'])
        self.assertEqual(sheet['rows'][1]['suggested_terms'], [])
        self.assertTrue(all(x['status'] == 'NOT_LISTENED' for x in sheet['rows']))
        self.assertTrue(sheet['not_for_speech'])
        mix = self.mix()
        self.assertNotIn('Виртуелни презентери', mix['captions.vtt'].decode())

    def test_draft_has_plan_but_cannot_record(self):
        self.assertEqual(r.plan_for(self.draft, NOW)['status'], 'PLAN_ONLY_NOT_AUTHORISED_TO_RECORD')
        with self.assertRaisesRegex(ValueError, 'editorial preflight'):
            r.approved_order(self.draft, self.approval, NOW)

    def test_wrong_date_or_stale_upstream_holds(self):
        with self.assertRaisesRegex(ValueError, 'Skopje date'):
            r.plan_for(self.raw, NOW + timedelta(days=1))
        with self.assertRaisesRegex(ValueError, 'stale'):
            r.plan_for(self.raw, NOW + timedelta(hours=9))

    def test_approved_text_changes_hold_even_for_non_news_intro(self):
        p = r.load_object(self.raw)
        p['script_lines'][0]['text'] = p['script_lines'][0]['text'].replace('утро', 'вечер')
        with self.assertRaisesRegex(ValueError, 'exact script'):
            r.approved_order(r.json_bytes(p), self.approval, NOW)

    def test_today_middle_time_correction_rejects_complete_old_audio_even_if_renamed(self):
        p = r.load_object(self.raw)
        p['script_lines'][1]['text'] += ' Терминот во оваа проба е во 10:00 часот.'
        p['editorial_review']['items'][0]['facts_sha256'] = r.digest(p['script_lines'][1]['text'].encode())
        p['word_count'] = sum(len(x['text'].split()) for x in p['script_lines'])
        p['runtime_estimate_minutes'] = round(p['word_count'] / 145, 1)
        v1 = r.json_bytes(p)
        self.approval['pack_sha256'] = r.digest(v1)
        intake_v1 = r.intake_template(v1, self.approval, self.audio, NOW)
        for line in intake_v1['clips']:
            line.update(recorded_at='2026-12-18T07:05:00Z', text_match_attested=True)
        self.assertIn('10:00',r.assemble(v1,self.approval,intake_v1,self.audio,NOW)['captions.vtt'].decode())
        p['script_lines'][1]['text'] = p['script_lines'][1]['text'].replace('10:00', '11:00')
        p['editorial_review']['items'][0]['facts_sha256'] = r.digest(p['script_lines'][1]['text'].encode())
        v2 = r.json_bytes(p)
        self.approval.update(pack_sha256=r.digest(v2), approved_at='2026-12-18T07:06:00Z')
        with self.assertRaisesRegex(ValueError, 'do not bind'):
            r.assemble(v2,self.approval,intake_v1,self.audio,NOW)
        # Same names and full count as V2; even relabelling the package and the cue cannot
        # turn a previously timestamped take into a reading of the new approved script.
        intake_v1.update(pack_sha256=r.digest(v2),approval_sha256=r.digest(r.json_bytes(self.approval)))
        with self.assertRaisesRegex(ValueError, 'timestamp|text'):
            r.assemble(v2,self.approval,intake_v1,self.audio,NOW)
        intake_v1['clips'][1]['text_sha256'] = r.digest(p['script_lines'][1]['text'].encode())
        with self.assertRaisesRegex(ValueError, 'timestamp'):
            r.assemble(v2,self.approval,intake_v1,self.audio,NOW)

    def test_provider_fallback_and_swapped_identity_hold(self):
        self.approval['approved_voices']['female']['type'] = 'SPEECHGEN_AUDITION'
        with self.assertRaisesRegex(ValueError, 'original Macedonian voice'):
            r.approved_order(self.raw, self.approval, NOW)
        p = r.load_object(self.raw)
        p['presenters']['female']['identity_id'], p['presenters']['male']['identity_id'] = (
            p['presenters']['male']['identity_id'], p['presenters']['female']['identity_id'])
        with self.assertRaisesRegex(ValueError, 'presenter identity'):
            r.plan_for(r.json_bytes(p), NOW)

    def test_missing_extra_reordered_wrong_voice_hold(self):
        first = self.audio / self.plan['lines'][0]['filename']
        b = first.read_bytes()
        first.unlink()
        with self.assertRaisesRegex(ValueError, 'missing, duplicate or extra'):
            self.mix()
        first.write_bytes(b)
        extra = self.audio / 'extra.wav'
        extra.write_bytes(b)
        with self.assertRaisesRegex(ValueError, 'missing, duplicate or extra'):
            self.mix()
        extra.unlink()
        self.intake['clips'][0], self.intake['clips'][1] = self.intake['clips'][1], self.intake['clips'][0]
        with self.assertRaisesRegex(ValueError, 'order, role or text'):
            self.mix()
        self.intake['clips'][0], self.intake['clips'][1] = self.intake['clips'][1], self.intake['clips'][0]
        self.intake['clips'][0]['voice_id'] = 'fixture-voice-2'
        with self.assertRaisesRegex(ValueError, 'order, role or text'):
            self.mix()

    def test_reused_and_mutated_clip_holds(self):
        first, second = [self.audio / x['filename'] for x in self.plan['lines'][:2]]
        second.write_bytes(first.read_bytes())
        with self.assertRaisesRegex(ValueError, 'changed or reused'):
            self.mix()
        self.intake['clips'][1]['wav_sha256'] = r.digest(second.read_bytes())
        with self.assertRaisesRegex(ValueError, 'changed or reused'):
            self.mix()

    def test_old_clip_timestamp_and_silence_hold(self):
        self.intake['clips'][0]['recorded_at'] = '2026-12-18T06:59:00Z'
        with self.assertRaisesRegex(ValueError, 'Receipt timestamp'):
            self.mix()
        self.intake['clips'][0]['recorded_at'] = '2026-12-18T07:05:00Z'
        (self.audio / self.plan['lines'][0]['filename']).write_bytes(make_wav(0))
        with self.assertRaisesRegex(ValueError, 'silent recording'):
            self.mix()

    def test_invalid_wav_and_missing_consent_hold(self):
        (self.audio / self.plan['lines'][0]['filename']).write_bytes(make_wav(400,rate=24000))
        with self.assertRaisesRegex(ValueError, 'WAV must be mono'):
            self.mix()
        self.approval['approved_voices']['female']['consent_ref'] = ''
        with self.assertRaisesRegex(ValueError, 'consent'):
            r.approved_order(self.raw, self.approval, NOW)

    def test_listening_receipt_binds_actual_bytes_and_only_approves_private_audio(self):
        m = self.mix()
        mixdir = self.dir / 'mix'
        r.save_private(mixdir, m)
        review = r.load_object(m['listening-TEMPLATE.json'])
        with self.assertRaisesRegex(ValueError, 'listening review missing'):
            r.listening_review(mixdir, review, NOW)
        review.update(decision='APPROVE_PRIVATE_AUDIO_ONLY', reviewer_ref='fixture-listener',
                      listened_at=NOW.isoformat(), **{k: True for k in r.CHECKS})
        result = r.listening_review(mixdir, review, NOW)
        self.assertFalse(result['production_video_or_release_approved'])
        self.assertEqual(result['human_gate'], 'PENDING')
        (mixdir / 'captions.vtt').write_bytes(b'incomplete')
        with self.assertRaisesRegex(ValueError, 'output has changed'):
            r.listening_review(mixdir, review, NOW)

    def test_private_destination_never_inside_checkout_or_overwrite(self):
        p = self.dir / 'exists'
        p.mkdir()
        with self.assertRaisesRegex(ValueError, 'new private output'):
            r.save_private(p, {'file': b'x'})
        with self.assertRaisesRegex(ValueError, 'outside the repository'):
            r.save_private(Path(__file__).parent / 'private-do-not-create', {'file': b'x'})

    def test_duplicate_json_keys_rejected(self):
        with self.assertRaisesRegex(ValueError, 'Duplicate JSON key'):
            r.load_object(b'{"one":1,"one":2}')


if __name__ == '__main__':
    unittest.main()
