"""Release gates for WPA NEWS. No network or publishing actions."""
import argparse
import hashlib
import json
import re
from datetime import date, datetime, time, timezone
from pathlib import Path
from urllib.parse import urlsplit
from zoneinfo import ZoneInfo

SKOPJE = ZoneInfo('Europe/Skopje')
DOMAINS = {'protocol', 'diplomacy', 'public_relations', 'security', 'communicology', 'artificial_intelligence'}
OUTPUTS = {'manifest': 'latest.json', 'teleprompter': 'teleprompter.md', 'transcript': 'transcript.md',
           'captions': 'captions.vtt', 'shorts': 'shorts.json', 'video_description': 'video-description.md',
           'social_copy': 'social-copy.md'}


def choose_mode(event, schedule, manual, now):
    if event == 'workflow_dispatch':
        if manual not in {'daily', 'weekly', 'all'}:
            raise ValueError('Invalid production mode')
        return manual
    if event == 'push':
        return 'all'
    if event != 'schedule':
        raise ValueError('Unexpected production event')
    if schedule == '15 5 * * 0':
        return 'weekly'
    if schedule == '15 8 * * *':
        return 'daily'
    target = datetime.combine(now.astimezone(SKOPJE).date(), time(6, 45), SKOPJE).astimezone(timezone.utc)
    return 'daily' if schedule == f'{target.minute} {target.hour} * * *' else 'skip'


def timestamp(value):
    if not isinstance(value, str):
        raise ValueError('Timestamp missing')
    result = datetime.fromisoformat(value.replace('Z', '+00:00'))
    if result.tzinfo is None:
        raise ValueError('Timestamp must include timezone')
    return result


def edition_timing(generated_at, prepared_at=None):
    generated = timestamp(generated_at)
    prepared = timestamp(prepared_at) if prepared_at is not None else generated
    day = generated.astimezone(SKOPJE).date()
    if prepared < generated or prepared.astimezone(SKOPJE).date() != day:
        raise ValueError("Editorial preparation date mismatch")
    target = datetime.combine(day, time(7, 0), SKOPJE)
    return {"target_local": target.isoformat(),
            "prepared_at": prepared.astimezone(timezone.utc).isoformat(),
            "state": "AFTER_TARGET" if prepared > target else "BEFORE_OR_AT_TARGET",
            "late_minutes": max(0, int((prepared-target).total_seconds()/60)),
            "publication_performed": False}


def validate_fresh(pack, now):
    """Freshness at actual preparation, not only at original generation."""
    day = now.astimezone(SKOPJE).date().isoformat()
    validate_pack(pack, day)
    generated = timestamp(pack["generated_at"])
    require(0 <= (now-generated).total_seconds() <= 8*3600,
            "Draft is no longer current for review")
    packet = timestamp(pack["canonical_input"]["packet_generated_at"])
    require(-1800 <= (now-packet).total_seconds() <= 8*3600,
            "Journal Live packet no longer fresh")
    for item in pack["source_items"]:
        published = timestamp(item["published_at"])
        require(-1800 <= (now-published).total_seconds() <= 48*3600,
                "Source item no longer fresh for review")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def valid_source_url(value):
    try:
        parsed = urlsplit(value)
        return parsed.scheme in {'https', 'http'} and bool(parsed.hostname) and not parsed.username and not parsed.password
    except (TypeError, ValueError):
        return False


def validate_pack(pack, expected_date):
    require(pack.get('schema') == 'wpa-news-daily-production-pack/1.0', 'Unexpected manifest schema')
    require(pack.get('programme_id') == 'WPA-NEWS-DAILY-v1', 'Unexpected programme')
    day = date.fromisoformat(pack['product_date']).isoformat()
    generated = timestamp(pack.get('generated_at'))
    require(day == expected_date == generated.astimezone(SKOPJE).date().isoformat(), 'Pack date is not the requested Skopje date')
    if 'edition_timing' in pack:
        timing = pack['edition_timing']
        require(isinstance(timing, dict) and timing == edition_timing(pack['generated_at'], timing.get('prepared_at')),
                'Edition timing metadata mismatch')
    boundaries = pack.get('boundaries', {})
    require(boundaries.get('automatic_external_publication') is False and boundaries.get('human_gate_required') is True,
            'Human Gate boundary drift')
    require(boundaries.get('canonical_presenter_faces_locked') is True and boundaries.get('source_facts_and_wpa_analysis_separated') is True,
            'Identity or editorial boundary drift')
    require(boundaries.get('macedonian_editorial_review_required_before_on_air') is True, 'Editorial review required')
    presenters = pack.get('presenters', {})
    aliases = {presenters.get(k, {}).get('public_alias') for k in ('female', 'male')}
    require(aliases == {'\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442\u043a\u0430', '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442'}, 'Presenter alias drift')
    source_packet = pack.get('canonical_input', {})
    require(source_packet.get('system') == 'WPA Journal Live' and source_packet.get('original_sources_authoritative') is True,
            'Canonical input drift')
    age = (generated - timestamp(source_packet.get('packet_generated_at'))).total_seconds() / 3600
    require(-0.5 <= age <= 8, 'Journal Live packet is stale')
    items = pack.get('source_items') or []
    require(isinstance(items, list) and 1 <= len(items) <= 8, 'No eligible sourced broadcast items')
    sources = {}
    for item in items:
        url = item.get('original_url')
        require(valid_source_url(url) and url not in sources and bool(item.get('source')) and bool(item.get('title')),
                'Invalid or duplicate source')
        item_age = (generated - timestamp(item.get('published_at'))).total_seconds() / 3600
        require(-0.5 <= item_age <= 48, 'Stale source item')
        require(item.get('domain') in DOMAINS and float(item.get('relevance_score', 0)) >= 65
                and float(item.get('source_confidence', 0)) >= 65, 'Source evidence below gate')
        sources[url] = item
    lines = pack.get('script_lines') or []
    require(all(x.get('speaker') in aliases and str(x.get('text') or '').strip() for x in lines), 'Invalid script line')
    reports = [x for x in lines if x.get('kind') == 'source_report']
    analysis = [x for x in lines if x.get('kind') == 'wpa_analysis']
    for group in (reports, analysis):
        require(len(group) == len(sources) and {x.get('source_url') for x in group} == set(sources), 'Source/script mapping mismatch')
        require(all(x.get('source') == sources[x['source_url']]['source'] and x.get('domain') == sources[x['source_url']]['domain'] for x in group),
                'Source attribution mismatch')
    shorts = pack.get('shorts') or []
    require(len(shorts) == min(3, len(sources)) and len({x.get('source_url') for x in shorts}) == len(shorts), 'Short-form coverage mismatch')
    require(all(x.get('source_url') in sources and x.get('human_gate') == 'REQUIRED' and x.get('host') in aliases and x.get('script') for x in shorts),
            'Invalid short-form draft')
    wc = sum(len(re.findall(r'\S+', x['text'])) for x in lines)
    require(wc > 0 and pack.get('word_count') == wc and pack.get('runtime_estimate_minutes') == round(wc / 145, 1), 'Script statistics mismatch')
    return sources


def output_hashes(root):
    files = {}
    for name in OUTPUTS.values():
        data = (Path(root) / name).read_bytes()
        require(bool(data.strip()), 'Empty output: ' + name)
        files[name] = hashlib.sha256(data).hexdigest()
    require((Path(root) / 'captions.vtt').read_text(encoding='utf-8').startswith('WEBVTT\n'), 'Invalid captions header')
    return files


def validate_web(root, expected_date):
    root = Path(root)
    pack = json.loads((root / 'latest.json').read_text(encoding='utf-8'))
    sources = validate_pack(pack, expected_date)
    status = json.loads((root / 'status.json').read_text(encoding='utf-8'))
    for key in ('product_date', 'generated_at', 'programme_id', 'word_count', 'runtime_estimate_minutes'):
        require(status.get(key) == pack.get(key), 'Status/manifest mismatch: ' + key)
    require(status.get('release_state') == 'PENDING_HUMAN_GATE' and status.get('source_count') == len(sources), 'Status boundary or source count drift')
    require(status.get('boundaries', {}).get('automatic_external_publication') is False
            and status.get('boundaries', {}).get('human_gate_required') is True, 'Status release boundary drift')
    require(status.get('outputs') == {key: '/media/news/production/' + name for key, name in OUTPUTS.items()}, 'Output route mismatch')
    require(status.get('integrity') == {'algorithm': 'sha256', 'files': output_hashes(root)}, 'Output integrity mismatch')
    require(json.loads((root / 'shorts.json').read_text(encoding='utf-8')) == pack['shorts'], 'Shorts content mismatch')
    return status


def main():
    parser = argparse.ArgumentParser()
    subs = parser.add_subparsers(dest='command', required=True)
    schedule = subs.add_parser('mode')
    schedule.add_argument('--event', required=True)
    schedule.add_argument('--schedule', default='')
    schedule.add_argument('--manual', default='')
    web = subs.add_parser('verify-web')
    web.add_argument('root', type=Path)
    web.add_argument('--expected-date')
    web.add_argument('--require-fresh', action='store_true', help='Recheck the actual current time, not a historical fixture')
    args = parser.parse_args()
    now = datetime.now(timezone.utc)
    if args.command == 'mode':
        print(choose_mode(args.event, args.schedule, args.manual, now))
    else:
        status = validate_web(args.root, args.expected_date or now.astimezone(SKOPJE).date().isoformat())
        if args.require_fresh:
            if args.expected_date and args.expected_date != now.astimezone(SKOPJE).date().isoformat():
                raise ValueError("Freshness cannot be overridden by a fixture date")
            validate_fresh(json.loads((args.root / 'latest.json').read_bytes()), now)
        print('PASS: verified daily web pack', status['product_date'], status['source_count'], 'sources')


if __name__ == '__main__':
    main()
