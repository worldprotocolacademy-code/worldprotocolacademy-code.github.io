"""Readable estimated captions, not audio-aligned timecodes."""
import re
from html import escape

MAX_LINE = 42
MAX_CPS = 17
TARGET_WPM = 145
GAP_MS = 150


def timestamp(ms):
    h, ms = divmod(ms, 3600000)
    m, ms = divmod(ms, 60000)
    s, ms = divmod(ms, 1000)
    return f'{h:02d}:{m:02d}:{s:02d}.{ms:03d}'


def cue_parts(text, speaker):
    """Wrap only between words. Do not shorten the script or split names."""
    words = re.findall(r'\S+', text)
    prefix = speaker + ': '
    if len(prefix) >= MAX_LINE or any(len(w) > MAX_LINE for w in words):
        raise ValueError('Caption token exceeds readable line width; editorial revision required')
    while words:
        first, second, spoken = prefix, '', []
        while words:
            w = words[0]
            candidate = first + ('' if first.endswith(' ') else ' ') + w
            if len(candidate) > MAX_LINE:
                break
            first = candidate
            spoken.append(words.pop(0))
        # A very long first token belongs on line two, below the speaker label.
        while words:
            w = words[0]
            candidate = second + (' ' if second else '') + w
            if len(candidate) > MAX_LINE:
                break
            second = candidate
            spoken.append(words.pop(0))
        if not spoken:
            raise ValueError('Unable to create readable caption cue')
        visible = [first.rstrip()] + ([second] if second else [])
        yield visible, spoken


def build_cues(lines):
    from math import ceil
    start = 0
    result = []
    for line in lines:
        text = ' '.join(str(line.get('text') or '').split())
        if not text:
            continue
        speaker = str(line.get('speaker') or 'WPA')
        for visible, spoken in cue_parts(text, speaker):
            chars = sum(len(x) for x in visible)
            dur = max(1300, ceil(len(spoken) * 60000 / TARGET_WPM), ceil(chars * 1000 / MAX_CPS))
            result.append({'speaker': speaker, 'start_ms': start, 'end_ms': start + dur, 'lines': visible, 'spoken_text': ' '.join(spoken)})
            start += dur + GAP_MS
    return result


def render_vtt(lines):
    out = ['WEBVTT', '', 'NOTE Estimated text timing; align to approved recorded audio before release.', '']
    for i, cue in enumerate(build_cues(lines), 1):
        out += [str(i), f"{timestamp(cue['start_ms'])} --> {timestamp(cue['end_ms'])}", *[escape(s, quote=False) for s in cue['lines']], '']
    return '\n'.join(out)
