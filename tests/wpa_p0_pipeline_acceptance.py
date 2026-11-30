#!/usr/bin/env python3
"""Synthetic cross-language acceptance using the actual NEWS producer, not mocked handoff JSON."""
import copy
import hashlib
import json
import os
import subprocess
import sys
import tempfile
from datetime import datetime, timedelta, timezone
from pathlib import Path
from types import SimpleNamespace
from zoneinfo import ZoneInfo

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
sys.path.insert(0,str(ROOT/'social-studio/network'))
from generate_wpa_media_programmes import build_outputs
from wpa_news_editorial_qc import digest
from wpa_news_release import validate_web
from verify_wpa_news_handoff import verify
from ledger import connect, ingest, status

def run(*args, expect_failure=False):
    result=subprocess.run(list(map(str,args)),cwd=ROOT,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    if (result.returncode!=0) != expect_failure:
        raise AssertionError('Unexpected exit '+str(result.returncode)+'\n'+result.stdout)
    return result.stdout

def dump(path,obj):
    path.write_text(json.dumps(obj,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

def iso(dt):
    return dt.isoformat().replace('+00:00','Z')

def reject(fn):
    try:fn()
    except (ValueError, subprocess.CalledProcessError):return
    raise AssertionError('Unsafe input was accepted')

def main():
    now=datetime.now(timezone.utc)
    day=now.astimezone(ZoneInfo('Europe/Skopje')).date().isoformat()
    def python(script,*args,**kw):return run(sys.executable,ROOT/'scripts'/script,*args,**kw)
    with tempfile.TemporaryDirectory(prefix='wpa-p0-synthetic-') as tmp:
        t=Path(tmp); raw=t/'raw'; fixture=t/'fixture.json'
        titles=[('protocol','Official visit protocol fixture'),('diplomacy','Foreign ministers meet fixture'),('security','Security ceremony fixture')]
        dump(fixture,{'generated_at':iso(now-timedelta(minutes=1)),'items':[
          {'id':str(i),'title':title,'summary':title+'; synthetic non-news test input.','source':'Synthetic source '+str(i),
           'original_url':'https://example.org/synthetic/'+domain,'published_at':iso(now-timedelta(minutes=15+i)),
           'primary_category':domain,'relevance_score':95,'source_confidence':95,'source_health_status':'live','verification_status':'candidate'}
          for i,(domain,title) in enumerate(titles,1)]})
        build_outputs(SimpleNamespace(repo_root=str(ROOT),output_dir=str(raw),mode='daily',fixture=str(fixture),api_root='https://example.org'),now)
        raw_web=t/'raw-web'
        python('materialize_wpa_news_web.py','--repo-root',ROOT,'--input-dir',raw,'--output-dir',raw_web,'--expected-date',day)
        raw_report=t/'raw-report.json'
        python('wpa_news_editorial_qc.py','audit','--web',raw_web,'--report',raw_report,'--report-only')
        assert json.loads(raw_report.read_bytes())['status']=='REVISE'
        reject(lambda:verify(raw_web,raw_report))
        print('PASS: raw candidate blocked')
        raw_manifest=(raw_web/'latest.json').read_bytes()
        pack=json.loads(raw_manifest)
        facts=[
            'Ова е само синтетички пример за проверка на протоколарната постапка, а не вест за вистински настан.',
            'Ова е само синтетички пример за дипломатска комуникација, без тврдење за реална средба или обврска.',
            'Овој синтетички пример служи за тестирање на јавните безбедносни информации, а не за известување за настан.'
        ]
        analyses=[
            'Во оваа вежба проверуваме дали редоследот и институционалната одговорност се јасно разграничени.',
            'Во оваа вежба се проверува разликата меѓу изворното тврдење и дипломатската интерпретација.',
            'Во оваа вежба оценуваме дали изворот останува достапен и дали анализата е одделно означена.'
        ]
        record={'schema':'wpa-news-editorial-input/1.0','product_date':day,'draft_sha256':digest(raw_manifest),
                'items':[{'source_url':s['original_url'],'disposition':'KEEP','evidence_note':'Synthetic test only; no independent source claim.',
                          'checked_at':iso(datetime.now(timezone.utc)),'evidence_url':s['original_url'],'source_type':'secondary_report','facts_mk':facts[i],'analysis_mk':analyses[i]} for i,s in enumerate(pack['source_items'])]}
        def build_review(record,suffix):
            review=t/('review-'+suffix+'.json');corrected=t/('corrected-'+suffix);web=t/('web-'+suffix);report=t/('report-'+suffix+'.json');out=t/('handoff-'+suffix+'.json')
            dump(review,record)
            python('wpa_news_editorial_qc.py','apply','--draft',raw_web/'latest.json','--review',review,'--out',corrected)
            python('materialize_wpa_news_web.py','--repo-root',ROOT,'--input-dir',corrected,'--output-dir',web,'--expected-date',day)
            python('wpa_news_editorial_qc.py','audit','--web',web,'--report',report)
            result=verify(web,report)
            assert result['status']=='PASS_CANONICAL_RECONSTRUCTION' and result['web_outputs']==8
            run('node',ROOT/'social-studio/network/news-handoff-cli.mjs',web,report,out)
            result=json.loads(out.read_bytes())
            assert result['human_gate']=='PENDING' and result['truth_trust']['score'] is None
            assert result['automatic_publication'] is False and result['automatic_messaging'] is False
            assert len(result['stories'])==3 and len(result['channel_drafts'])==10
            for story in result['stories']:
                assert story['facts_mk'] in [x['facts_mk'] for x in record['items']]
                assert story['wpa_analysis_mk'] in [x['analysis_mk'] for x in record['items']]
            assert all(d['state']=='HUMAN_REVIEW_PENDING' and d['revision_sha256']==result['manifest_sha256'] for d in result['channel_drafts'])
            return web,report,result
        web,report,a=build_review(record,'a')
        print('PASS: real generator -> review -> eight canonical outputs -> ten channel drafts')
        dbpath=t/'private.sqlite'
        db=connect(dbpath)
        assert ingest(db,a)['new_drafts']==10
        db.close(); db=connect(dbpath)
        assert ingest(db,a)['result']=='NO_CHANGE'
        assert status(db)['states']=={'REVIEW_PENDING':10}
        print('PASS: restart and replay protection')
        changed=copy.deepcopy(record)
        changed['items'][0]['analysis_mk']+=' Дополнителна реченица за проверка на ревизијата.'
        _,_,b=build_review(changed,'b')
        reject(lambda:ingest(db,b))
        assert ingest(db,b,supersedes=a['manifest_sha256'])['new_drafts']==10
        assert ingest(db,a)['result']=='HISTORICAL_REPLAY_IGNORED'
        assert status(db)['states']=={'REVIEW_PENDING':10,'SUPERSEDED':10}
        assert status(db)['events']==2
        db.close()
        print('PASS: explicit correction and historical replay')
        for name in ('transcript.md','social-copy.md'):
            path=web/name; orig=path.read_bytes(); state=(web/'status.json').read_bytes()
            path.write_bytes(orig+b'\nSYNTHETIC ALTERATION\n')
            s=json.loads(state);s['integrity']['files'][name]=hashlib.sha256(path.read_bytes()).hexdigest();dump(web/'status.json',s)
            # Structural hash gate alone accepts the rehashed derivative.
            validate_web(web,day)
            reject(lambda:verify(web,report))
            path.write_bytes(orig);(web/'status.json').write_bytes(state)
        print('PASS: rehashed divergent transcript and social copy rejected')
        bad=json.loads(report.read_bytes());bad['warnings'].append('SYNTHETIC_REPORT_DRIFT')
        fake=t/'fake-report.json';dump(fake,bad);reject(lambda:verify(web,fake))
        assert verify(web,report)['external_publication'] is False
        print('PASS: altered report rejected; no external release')
    print('P0_END_TO_END_SYNTHETIC_PASS; no live data, platform credentials, delivery or publication')

if __name__=='__main__':main()
