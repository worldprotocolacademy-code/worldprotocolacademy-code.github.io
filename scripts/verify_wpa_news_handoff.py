#!/usr/bin/env python3
"""Read-only semantic and integrity gate before a NEWS social draft handoff."""
import argparse
import json
import subprocess
import sys
import tempfile
from datetime import datetime, timezone
from pathlib import Path
from zoneinfo import ZoneInfo

ROOT = Path(__file__).resolve().parents[1]
WEB_FILES = (
    'latest.json', 'status.json', 'teleprompter.md', 'transcript.md',
    'captions.vtt', 'shorts.json', 'video-description.md', 'social-copy.md',
)

def require(ok, message):
    if not ok:
        raise ValueError(message)

def read_bytes(path):
    require(path.is_file() and not path.is_symlink(), 'Missing or unsafe input: '+path.name)
    require(0 < path.stat().st_size <= 2*1024*1024, 'Invalid input size: '+path.name)
    return path.read_bytes()

def run(*args):
    subprocess.run([sys.executable, *map(str,args)], cwd=ROOT, check=True)

def verify(web, report):
    from generate_wpa_media_programmes import daily_markdown, daily_description, vtt
    from wpa_news_release import validate_web
    web, report = Path(web), Path(report)
    require(web.is_dir() and not web.is_symlink(), 'Invalid web directory')
    require({p.name for p in web.iterdir()} == set(WEB_FILES), 'Expected exactly eight web outputs')
    original = {name: read_bytes(web/name) for name in WEB_FILES}
    report_bytes = read_bytes(report)
    pack = json.loads(original['latest.json'])
    day = datetime.now(timezone.utc).astimezone(ZoneInfo('Europe/Skopje')).date().isoformat()
    validate_web(web, day)
    require(json.loads(report_bytes).get('status')=='PREFLIGHT_PASS', 'Corrected editorial candidate required')
    with tempfile.TemporaryDirectory(prefix='wpa-news-semantic-') as tmp:
        temp=Path(tmp)
        # Re-run the real upstream editorial audit, rather than trusting a supplied report.
        checked=temp/'audit.json'
        run(ROOT/'scripts/wpa_news_editorial_qc.py','audit','--web',web,'--report',checked)
        require(json.loads(checked.read_bytes()) == json.loads(report_bytes), 'Supplied report differs from current independent program audit')
        # Regenerate every derivative from the manifest, including transcript and social copy.
        generated=temp/'input'
        daily=generated/'daily'
        dated=daily/day
        dated.mkdir(parents=True)
        (daily/'latest.json').write_bytes(original['latest.json'])
        for name,body in (
            ('teleprompter.md',daily_markdown(pack)),
            ('captions-draft.vtt',vtt(pack['script_lines'])),
            ('video-description.md',daily_description(pack)),
        ):
            (dated/name).write_text(body,encoding='utf-8')
        reconstructed=temp/'web'
        run(ROOT/'scripts/materialize_wpa_news_web.py','--repo-root',ROOT,'--input-dir',generated,'--output-dir',reconstructed,'--expected-date',day)
        for name in WEB_FILES:
            require((reconstructed/name).read_bytes()==original[name], 'Canonical regeneration mismatch: '+name)
        require(all(read_bytes(web/n)==v for n,v in original.items()) and read_bytes(report)==report_bytes,'Input changed during verification')
    return {'status':'PASS_CANONICAL_RECONSTRUCTION','product_date':day,'web_outputs':len(WEB_FILES),'source_verification':'NOT_PROVEN_BY_PREFLIGHT','human_gate':'PENDING','external_publication':False}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--web',required=True,type=Path)
    p.add_argument('--report',required=True,type=Path)
    args=p.parse_args()
    try:
        print(json.dumps(verify(args.web.resolve(),args.report.absolute()),sort_keys=True))
    except (OSError,ValueError,KeyError,TypeError,AttributeError,subprocess.CalledProcessError) as e:
        raise SystemExit('HOLD: '+str(e))

if __name__=='__main__':main()
