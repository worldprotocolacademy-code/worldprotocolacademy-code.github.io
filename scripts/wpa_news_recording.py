#!/usr/bin/env python3
"""Local WPA NEWS recording handoff. No speech providers, GitHub writes or publication."""
import argparse
from array import array
from datetime import datetime, timedelta, timezone
from hashlib import sha256
import io
import json
import os
from pathlib import Path
import re
import tempfile
import sys
import wave

from wpa_news_editorial_qc import inspect
from wpa_news_release import SKOPJE, require, timestamp, validate_pack, validate_web

ROLES = {
    'female': ('WPA-PROTOCOLKA-ID-v1.0', 'Дипломатка', 'Протоколка'),
    'male': ('WPA-DIPLOMAT-ID-v1.0', 'Дипломат', 'Дипломат'),
}
RATE, PAUSE_MS = 48000, 250
MAX_CLIP = 120 * RATE
MAX_PACK_AGE = timedelta(hours=8)
MAX_TOTAL = 25 * 60 * RATE
ID = re.compile(r'[a-zA-Z0-9_-]{1,80}\Z')
HEX = re.compile(r'[a-f0-9]{64}\Z')
CHECKS = ('whole_text_in_order', 'correct_speakers', 'pronunciation_and_pauses', 'clean_complete_sound')
SCOPE = 'PRIVATE_DAILY_WPA_NEWS_MK'


def digest(data):
    return sha256(data).hexdigest()


def json_bytes(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')


def no_duplicates(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, f'Duplicate JSON key: {key}')
        result[key] = value
    return result


def load_object(data):
    require(len(data) <= 2_000_000, 'Oversize JSON')
    obj = json.loads(data, object_pairs_hook=no_duplicates)
    require(isinstance(obj, dict), 'Expected a JSON object')
    return obj


def today(now):
    return now.astimezone(SKOPJE).date().isoformat()


def edition_time(value, day, now, earlier):
    when = timestamp(value)
    require(earlier <= when <= now + timedelta(seconds=30)
            and when.astimezone(SKOPJE).date().isoformat() == day,
            'Receipt timestamp does not match the current edition')
    return when


def pronunciation_sheet(lines):
    """Flag review candidates, without rewriting a syllable of the approved text."""
    rows = []
    for row in lines:
        words = re.findall(r'[^\W_]+(?:[.\-–:/,][^\W_]+)*%?', row['text'])
        flags = []
        for i, word in enumerate(words):
            if (any(c.isdigit() for c in word) or
                    (word.isalpha() and len(word) >= 2 and word.isupper()) or
                    (i > 0 and word[0].isupper())):
                if word not in flags:
                    flags.append(word)
        rows.append({'line_id': row['line_id'], 'role': row['role'],
                     'suggested_terms': flags, 'status': 'NOT_LISTENED'})
    return {'mode': 'HUMAN_LISTENING_ONLY', 'not_for_speech': True,
            'check_mk': 'Провери имиња, места, кратенки, бројки и паузи. Провери ги и редовите без предложени зборови.',
            'rows': rows}


def plan_for(raw, now):
    pack = load_object(raw)
    day = today(now)
    validate_pack(pack, day)
    generated = timestamp(pack['generated_at'])
    age = now - generated
    require(-timedelta(seconds=30) <= age <= MAX_PACK_AGE, 'HOLD: stale or future daily pack')
    snapshot_age = now - timestamp(pack['canonical_input']['packet_generated_at'])
    require(-timedelta(seconds=30) <= snapshot_age <= MAX_PACK_AGE,
            'HOLD: daily source snapshot is stale or future-dated')
    presenters = pack['presenters']
    for key, (character_id, alias, _) in ROLES.items():
        role = presenters[key]
        require(role.get('identity_id') == character_id and role.get('public_alias') == alias,
                'HOLD: presenter identity or role changed')
    script = pack['script_lines']
    require(2 <= len(script) <= 90, 'HOLD: unsupported script length')
    by_alias = {values[1]: role for role, values in ROLES.items()}
    lines = []
    for i, line in enumerate(script, 1):
        role = by_alias[line['speaker']]
        text = line['text']
        require(isinstance(text, str) and 1 <= len(text) <= 2400
                and not any(c in text for c in ('\n', '\r', '\x00', '-->')),
                'HOLD: invalid teleprompter text')
        require(line.get('kind') in ('speech', 'source_report', 'wpa_analysis'), 'HOLD: unknown line kind')
        lines.append({
            'line_id': f'L{i:03}', 'role': role, 'identity_id': ROLES[role][0],
            'private_label': ROLES[role][2], 'text': text, 'text_sha256': digest(text.encode('utf-8')),
            'kind': line['kind'], 'source_url': line.get('source_url'),
            'filename': f'L{i:03}-{role}.wav',
        })
    require({x['role'] for x in lines} == set(ROLES), 'HOLD: both presenters must have lines')
    editorial = inspect(pack, day)
    return {
        'schema': 'wpa-news-recording-plan/1.0', 'edition_date': day,
        'pack_sha256': digest(raw), 'source_packet_generated_at': pack['canonical_input']['packet_generated_at'],
        'language': 'mk', 'scope': SCOPE, 'status': 'PLAN_ONLY_NOT_AUTHORISED_TO_RECORD',
        'editorial_preflight': editorial['status'], 'editorial_issues': editorial['issues'],
        'automatic_external_publication': False, 'human_gate': 'PENDING',
        'lines': lines,
        'first_frame_mk': 'Виртуелни презентери · Уредувачка одговорност: WPA Media',
        'first_frame_is_spoken': False,
        'pronunciation_review': pronunciation_sheet(lines),
    }


def approved_order(raw, approval, now):
    pack = load_object(raw)
    plan = plan_for(raw, now)
    require(plan['editorial_preflight'] == 'PREFLIGHT_PASS', 'HOLD: this script did not pass editorial preflight')
    day = plan['edition_date']
    require(approval.get('schema') == 'wpa-news-recording-approval/1.0'
            and approval.get('decision') == 'APPROVE_EXACT_SCRIPT_FOR_PRIVATE_RECORDING'
            and approval.get('scope') == SCOPE and approval.get('language') == 'mk'
            and approval.get('edition_date') == day and approval.get('pack_sha256') == plan['pack_sha256']
            and isinstance(approval.get('editor_ref'), str) and ID.fullmatch(approval['editor_ref']),
            'HOLD: missing approval for these exact script bytes and scope')
    last_editorial = max(timestamp(x['checked_at']) for x in pack['editorial_review']['items'] if x['disposition'] == 'KEEP')
    approved_at = edition_time(approval.get('approved_at'), day, now, last_editorial)
    voices = approval.get('approved_voices')
    require(isinstance(voices, dict) and set(voices) == set(ROLES), 'HOLD: two separately approved voices required')
    ids, rights = set(), set()
    for role, v in voices.items():
        require(isinstance(v, dict) and v.get('identity_id') == ROLES[role][0]
                and v.get('type') == 'CONSENTED_HUMAN_RECORDING' and v.get('locale') == 'mk-MK'
                and v.get('rights_scope') == SCOPE
                and all(isinstance(v.get(k), str) and ID.fullmatch(v[k]) for k in ('voice_id', 'consent_ref'))
                and v['voice_id'] not in ids and v['consent_ref'] not in rights,
                'HOLD: original Macedonian voice or separate consent evidence missing')
        ids.add(v['voice_id'])
        rights.add(v['consent_ref'])
    plan['status'] = 'APPROVAL_RECORDED_PRIVATE_ONLY'
    return plan, approved_at


def read_wav(folder, item):
    require(not item.is_symlink(), 'HOLD: linked recording not permitted')
    p = folder / item
    require(p.is_file() and 44 < p.stat().st_size <= MAX_CLIP * 2 + 65536, 'HOLD: missing or oversize WAV')
    raw = p.read_bytes()
    try:
        with wave.open(io.BytesIO(raw), 'rb') as w:
            n = w.getnframes()
            require((w.getnchannels(), w.getsampwidth(), w.getframerate(), w.getcomptype()) ==
                    (1, 2, RATE, 'NONE'), 'HOLD: WAV must be mono, PCM 16-bit, 48 kHz')
            require(RATE // 5 <= n <= MAX_CLIP, 'HOLD: clip duration outside limits')
            pcm = w.readframes(n)
            require(len(pcm) == n * 2, 'HOLD: WAV is truncated')
    except (wave.Error, EOFError) as e:
        raise ValueError('HOLD: invalid WAV') from e
    samples = array('h')
    samples.frombytes(pcm)
    if sys.byteorder != 'little':
        samples.byteswap()
    require(any(abs(s) >= 32 for s in samples), 'HOLD: silent recording')
    return raw, pcm, n


def stamp_frame(frames):
    ms = frames * 1000 // RATE
    h, rem = divmod(ms, 3_600_000)
    m, rem = divmod(rem, 60_000)
    s, ms = divmod(rem, 1000)
    return f'{h:02}:{m:02}:{s:02}.{ms:03}'


def assemble(raw, approval, receipt, folder, now):
    plan, approved_at = approved_order(raw, approval, now)
    require(receipt.get('schema') == 'wpa-news-recording-intake/1.0'
            and receipt.get('scope') == SCOPE and receipt.get('language') == 'mk'
            and receipt.get('edition_date') == plan['edition_date']
            and receipt.get('pack_sha256') == plan['pack_sha256']
            and receipt.get('approval_sha256') == digest(json_bytes(approval)),
            'HOLD: recordings do not bind to the approved edition')
    rows = receipt.get('clips')
    actual = list(folder.glob('*.wav'))
    require(isinstance(rows, list) and len(rows) == len(plan['lines']) and
            {x.name for x in actual} == {x['filename'] for x in plan['lines']},
            'HOLD: missing, duplicate or extra recordings')
    blob, captions, line_records, used = io.BytesIO(), ['WEBVTT', ''], [], set()
    cursor = 0
    pad = PAUSE_MS * RATE // 1000
    with wave.open(blob, 'wb') as out:
        out.setparams((1, 2, RATE, 0, 'NONE', 'not compressed'))
        for i, (wanted, row) in enumerate(zip(plan['lines'], rows)):
            require(isinstance(row, dict) and all(row.get(k) == wanted[k] for k in
                    ('line_id', 'role', 'text_sha256', 'filename'))
                    and row.get('voice_id') == approval['approved_voices'][wanted['role']]['voice_id']
                    and row.get('text_match_attested') is True,
                    'HOLD: recording order, role or text attestation mismatch')
            edition_time(row.get('recorded_at'), plan['edition_date'], now, approved_at)
            clip, pcm, frames = read_wav(folder, next(x for x in actual if x.name == wanted['filename']))
            h = digest(clip)
            pcm_h = digest(pcm)
            require(row.get('wav_sha256') == h and pcm_h not in used, 'HOLD: changed or reused recording')
            used.add(pcm_h)
            start, end = cursor, cursor + frames
            require(end <= MAX_TOTAL, 'HOLD: audio master exceeds limit')
            out.writeframesraw(pcm)
            text = wanted['text'].replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')
            captions.extend([wanted['line_id'], f'{stamp_frame(start)} --> {stamp_frame(end)}',
                             wanted['private_label'] + ': ' + text, ''])
            line_records.append({
                'line_id': wanted['line_id'], 'role': wanted['role'], 'text_sha256': wanted['text_sha256'],
                'clip_sha256': h, 'start_frame': start, 'end_frame': end,
            })
            cursor = end
            if i < len(rows) - 1:
                out.writeframesraw(bytes(2 * pad))
                cursor += pad
    outputs = {'daily-brief.wav': blob.getvalue(), 'captions.vtt': ('\n'.join(captions) + '\n').encode('utf-8')}
    manifest = {
        'schema': 'wpa-news-private-audio-mix/1.0', 'edition_date': plan['edition_date'],
        'pack_sha256': plan['pack_sha256'], 'approval_sha256': digest(json_bytes(approval)),
        'intake_sha256': digest(json_bytes(receipt)),
        'mixed_at': now.isoformat(), 'status': 'PRIVATE_MIX_AWAITING_LISTENING_REVIEW',
        'scope': SCOPE, 'speech_content_machine_verified': False,
        'language': 'mk', 'pause_ms': PAUSE_MS, 'sample_rate': RATE, 'frames': cursor,
        'automatic_external_publication': False, 'human_gate': 'PENDING',
        'ordered_lines': line_records, 'outputs': {k: digest(v) for k, v in outputs.items()},
    }
    return {**outputs, 'mix-manifest.json': json_bytes(manifest),
            'listening-TEMPLATE.json': json_bytes({'schema': 'wpa-news-listening-review/1.0', 'scope': SCOPE,
                'decision': None, 'mix_manifest_sha256': digest(json_bytes(manifest)), 'reviewer_ref': None,
                'listened_at': None, **{k: False for k in CHECKS}})}


def listening_review(directory, receipt, now):
    raw = (directory / 'mix-manifest.json').read_bytes()
    manifest = load_object(raw)
    day = today(now)
    require(manifest.get('schema') == 'wpa-news-private-audio-mix/1.0'
            and manifest.get('status') == 'PRIVATE_MIX_AWAITING_LISTENING_REVIEW'
            and manifest.get('human_gate') == 'PENDING' and manifest.get('automatic_external_publication') is False
            and manifest.get('scope') == SCOPE and manifest.get('edition_date') == day,
            'HOLD: invalid or archival mix')
    require(receipt.get('schema') == 'wpa-news-listening-review/1.0'
            and receipt.get('decision') == 'APPROVE_PRIVATE_AUDIO_ONLY'
            and receipt.get('scope') == SCOPE and receipt.get('mix_manifest_sha256') == digest(raw)
            and isinstance(receipt.get('reviewer_ref'), str) and ID.fullmatch(receipt['reviewer_ref'])
            and all(receipt.get(k) is True for k in CHECKS), 'HOLD: exact mix listening review missing')
    edition_time(receipt.get('listened_at'), day, now, timestamp(manifest['mixed_at']))
    hashes = manifest.get('outputs', {})
    require(set(hashes) == {'daily-brief.wav', 'captions.vtt'}, 'HOLD: unexpected outputs')
    for name, h in hashes.items():
        p = directory / name
        require(not p.is_symlink() and p.stat().st_size <= MAX_TOTAL * 2 + 65536 and
                isinstance(h, str) and HEX.fullmatch(h) and digest(p.read_bytes()) == h, 'HOLD: mix output has changed')
    return {
        'schema': 'wpa-news-audio-review-status/1.0', 'edition_date': day, 'scope': SCOPE,
        'status': 'PRIVATE_LISTENING_APPROVAL_RECORDED', 'mix_manifest_sha256': digest(raw),
        'listening_receipt_sha256': digest(json_bytes(receipt)),
        'production_video_or_release_approved': False, 'automatic_external_publication': False,
        'human_gate': 'PENDING',
    }


def save_private(destination, outputs):
    destination = destination.resolve()
    checkout = Path(__file__).resolve().parent.parent
    require(not destination.is_relative_to(checkout) and not destination.exists(),
            'Use a new private output directory outside the repository')
    require(destination.parent.is_dir(), 'Private output parent must exist')
    with tempfile.TemporaryDirectory(dir=destination.parent) as scratch:
        stage = Path(scratch) / 'result'
        stage.mkdir(mode=0o700)
        for name, data in outputs.items():
            with open(stage / name, 'xb', opener=lambda path, flags: os.open(path, flags, 0o600)) as f:
                f.write(data)
        require(not destination.exists(), 'Output directory already exists')
        stage.rename(destination)


def approval_template(plan):
    return {
        'schema': 'wpa-news-recording-approval/1.0', 'decision': None,
        'scope': SCOPE, 'language': 'mk', 'edition_date': plan['edition_date'],
        'pack_sha256': plan['pack_sha256'], 'editor_ref': None, 'approved_at': None,
        'approved_voices': {
            role: {'identity_id': value[0], 'type': None, 'locale': 'mk-MK',
                   'rights_scope': SCOPE, 'voice_id': None, 'consent_ref': None}
            for role, value in ROLES.items()
        },
    }


def intake_template(raw, approval, folder, now):
    plan, _ = approved_order(raw, approval, now)
    actual = {x.name: x for x in folder.glob('*.wav')}
    require(set(actual) == {x['filename'] for x in plan['lines']}, 'HOLD: missing or extra recordings')
    rows = []
    for wanted in plan['lines']:
        b, _, _ = read_wav(folder, actual[wanted['filename']])
        rows.append({**{k: wanted[k] for k in ('line_id', 'role', 'text_sha256', 'filename')},
                     'voice_id': approval['approved_voices'][wanted['role']]['voice_id'],
                     'wav_sha256': digest(b), 'recorded_at': None, 'text_match_attested': False})
    return {
        'schema': 'wpa-news-recording-intake/1.0', 'scope': SCOPE, 'language': 'mk',
        'edition_date': plan['edition_date'], 'pack_sha256': plan['pack_sha256'],
        'approval_sha256': digest(json_bytes(approval)), 'clips': rows,
    }


def read_checked_web(directory, now):
    checked = validate_web(directory, today(now))
    raw = (directory / 'latest.json').read_bytes()
    require(checked['integrity']['files']['latest.json'] == digest(raw), 'HOLD: validated web manifest changed during read')
    return raw


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    for name in ('plan', 'authorise', 'intake-template', 'assemble', 'listening-review'):
        cmd = commands.add_parser(name)
        cmd.add_argument('--out', required=True, type=Path)
        if name != 'listening-review':
            cmd.add_argument('--web', required=True, type=Path)
        if name in ('authorise', 'intake-template', 'assemble'):
            cmd.add_argument('--approval', required=True, type=Path)
        if name in ('intake-template', 'assemble'):
            cmd.add_argument('--recordings', required=True, type=Path)
        if name == 'assemble':
            cmd.add_argument('--intake', required=True, type=Path)
        if name == 'listening-review':
            cmd.add_argument('--mix', required=True, type=Path)
            cmd.add_argument('--receipt', required=True, type=Path)
    a = parser.parse_args()
    now = datetime.now(timezone.utc)
    try:
        raw = read_checked_web(a.web, now) if a.command != 'listening-review' else None
        if a.command == 'plan':
            plan = plan_for(raw, now)
            outputs = {'recording-plan.json': json_bytes(plan), 'approval-TEMPLATE.json': json_bytes(approval_template(plan))}
        if a.command == 'authorise':
            approval = load_object(a.approval.read_bytes())
            order, _ = approved_order(raw, approval, now)
            order['approval_sha256'] = digest(json_bytes(approval))
            outputs = {'recording-order.json': json_bytes(order)}
        if a.command == 'intake-template':
            outputs = {'intake-TEMPLATE.json': json_bytes(intake_template(raw, load_object(a.approval.read_bytes()), a.recordings, now))}
        if a.command == 'assemble':
            outputs = assemble(raw, load_object(a.approval.read_bytes()),
                               load_object(a.intake.read_bytes()), a.recordings, now)
        if a.command == 'listening-review':
            outputs = {'private-audio-review.json': json_bytes(listening_review(a.mix, load_object(a.receipt.read_bytes()), now))}
        save_private(a.out, outputs)
    except (OSError, ValueError, KeyError, TypeError) as exc:
        parser.exit(2, 'WPA NEWS HOLD: ' + str(exc) + '\n')
    print('WPA NEWS private stage saved; no publication authority.')


if __name__ == '__main__':
    main()
