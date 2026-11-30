#!/usr/bin/env python3
"""Bounded six-field production: public-source inputs are data, never commands."""
import argparse
import hashlib
import json
import math
import re
import tempfile
import unicodedata
import urllib.request
from datetime import datetime, timezone
from pathlib import Path
from urllib.parse import urlsplit
from zoneinfo import ZoneInfo
from generate_wpa_institute_daily import canon, sports, truth_trust_pending

ROOT=Path(__file__).resolve().parents[1]
ENDPOINT='https://wpa-live-production-bridge.worldprotocolacademy.workers.dev/api/v1/live?limit=120'
IDS=('protocol','diplomacy','public_relations','security','communicology','artificial_intelligence')
FLAGS=('automatic_publication','automatic_messaging','automatic_provider_calls','automatic_rule_promotion','creates_authority')
MAX_BYTES=4*1024*1024

def require(ok,msg):
    if not ok: raise ValueError(msg)

def canonical(value):
    return json.dumps(value,ensure_ascii=False,sort_keys=True,separators=(',',':'),allow_nan=False)

def digest(value):
    return hashlib.sha256(canonical(value).encode()).hexdigest()

def read_json(path):
    with Path(path).open('rb') as f: raw=f.read(MAX_BYTES+1)
    require(len(raw)<=MAX_BYTES,'Input too large')
    return json.loads(raw)

def load_policy():
    p=read_json(ROOT/'data/wpa-proactive-production-policy.json')
    t=read_json(ROOT/'data/social/network-policy.json')
    require(p.get('schema')=='wpa-proactive-production/1.0' and p.get('version')=='1.0.0' and p.get('mode')=='DETERMINISTIC_SOURCE_BOUND_DRAFTS' and p.get('source_endpoint')==ENDPOINT and all(p.get(k) is False for k in FLAGS) and p.get('human_gate')=='PENDING' and p.get('source_text_is_data') is True,'P0 production policy drift')
    require(set(p['fields'])==set(IDS) and [x['id'] for x in t['topics']]==list(IDS),'Six-field taxonomy drift')
    require(all(p.get(k)==v for k,v in {'max_feed_age_hours':8,'max_item_age_hours':48,'min_relevance':65,'min_confidence':65,'max_sources_per_field':2}.items()),'Unapproved limits')
    for x in p['fields'].values():
        require(all(isinstance(x.get(k),str) and x[k] for k in ('mk','product','angle','exercise','route')) and x['route'].startswith('/') and not x['route'].startswith('//') and len(x['questions'])==3 and all(isinstance(y,str) and y for y in x['questions']),'Invalid field template')
    return p,t,truth_trust_pending()

class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self,*args,**kwargs):
        raise ValueError('Canonical feed redirect refused')

def fetch():
    req=urllib.request.Request(ENDPOINT,headers={'Accept':'application/json','User-Agent':'WPA-Proactive-Production/1.0'},method='GET')
    with urllib.request.build_opener(NoRedirect()).open(req,timeout=30) as response:
        require(response.geturl()==ENDPOINT and response.status==200,'Unexpected feed response')
        raw=response.read(MAX_BYTES+1)
    require(len(raw)<=MAX_BYTES,'Feed too large')
    return json.loads(raw)

def stamp(v):
    require(isinstance(v,str) and re.search(r'(Z|[+-]\d{2}:\d{2})$',v),'Timezone-qualified date required')
    x=datetime.fromisoformat(v.replace('Z','+00:00'))
    require(x.tzinfo is not None,'Timezone required')
    return x

def norm(v):
    return ' '+re.sub(r'[^\w]+',' ',unicodedata.normalize('NFKC',v).casefold()).replace('_',' ').strip()+' '

def text(v,maxlen):
    require(isinstance(v,str),'Invalid text')
    s=' '.join(v.split())
    require(0<len(s)<=maxlen and not any(unicodedata.category(c) in ('Cc','Cf') for c in s),'Invalid text length or control character')
    return s

def safe_url(v):
    require(isinstance(v,str) and len(v)<=1800 and not any(c.isspace() or c in '<>"\\' for c in v),'Invalid URL')
    u=urlsplit(v)
    require(u.scheme=='https' and u.hostname and not u.username and not u.password and u.port in (None,443) and '.' in u.hostname,'HTTPS public link required')
    require(not re.search(r'(^|\.)localhost$|^127\.|^10\.|^192\.168\.|^169\.254\.|^172\.(1[6-9]|2[0-9]|3[01])\.',u.hostname,re.I),'Local URL refused')
    return canon(v)

def number(v):
    require(isinstance(v,(int,float)) and not isinstance(v,bool) and math.isfinite(v) and 0<=v<=100,'Invalid score')
    return float(v)

def classify(row,title,summary,taxonomy):
    s=norm(title+' '+summary)
    matches={t['id']:[term for term in t['terms'] if norm(term) in s] for t in taxonomy['topics']}
    primary=str(row.get('primary_category','')).strip().lower().replace(' ','_')
    if primary in ('ai','artificial_intelligence') or matches['artificial_intelligence']: selected='artificial_intelligence'
    elif primary in IDS: selected=primary
    else:
        selected=max(IDS,key=lambda d:len(matches[d]))
        if not matches[selected]:return None,[]
    return selected,[d for d in IDS if d==selected or matches[d]]

def select(packet,p,t,now):
    require(isinstance(packet,dict) and isinstance(packet.get('items'),list) and len(packet['items'])<=120,'Invalid feed')
    age=(now-stamp(packet.get('generated_at'))).total_seconds()/3600
    require(-0.5<=age<=8,'Stale or future feed')
    by={}; rejected=0
    for row in packet['items']:
        try:
            require(isinstance(row,dict),'Invalid item')
            title=text(row.get('title'),350); source=text(row.get('source'),150)
            summary=row.get('summary') or ''
            require(isinstance(summary,str) and len(summary)<=16000,'Invalid source note')
            published=stamp(row.get('published_at'))
            require(-0.5<=(now-published).total_seconds()/3600<=48,'Stale item')
            require(str(row.get('source_health_status','')).casefold() in ('live','healthy','ok','active','available'),'Source health not confirmed')
            r,c=number(row.get('relevance_score')),number(row.get('source_confidence'))
            require(r>=65 and c>=65 and not sports(row),'Selection gate')
            url=safe_url(row.get('original_url'))
            field,topics=classify(row,title,summary,t)
            require(field in IDS,'Outside WPA fields')
            # Retain metadata and a short excerpt only, with explicit unverified status.
            cleaned=''.join(ch for ch in ' '.join(summary.split()) if unicodedata.category(ch) not in ('Cc','Cf'))
            excerpt=' '.join(cleaned.split()[:20])[:360]
            x={'title':title,'source':source,'original_url':url,'published_at':published.astimezone(timezone.utc).isoformat(),'feed_excerpt':excerpt,'feed_summary_sha256':hashlib.sha256(summary.encode()).hexdigest(),'source_claim_status':'FEED_REPORTED_NOT_INDEPENDENTLY_VERIFIED','source_rights_status':'UNASSESSED','upstream_primary_category':str(row.get('primary_category',''))[:80],'field':field,'topic_candidates':topics,'relevance_score':r,'source_confidence':c}
            key=(r+c,published.timestamp(),digest(x))
            if url not in by or key>by[url][0]:by[url]=(key,x)
        except (ValueError,TypeError,KeyError,OverflowError):
            rejected+=1
    rows=[v[1] for v in sorted(by.values(),key=lambda v:v[0],reverse=True)]
    chosen={}
    for d in IDS:
        distinct=[];sources=set()
        for x in rows:
            if x['field']==d and x['source'].casefold() not in sources:
                distinct.append(x);sources.add(x['source'].casefold())
            if len(distinct)==2:break
        chosen[d]=distinct
    return chosen,rejected

def md_text(s):
    # HTML and Markdown metacharacters in feed data cannot create active markup.
    return ''.join('&#'+str(ord(c))+';' if c in '&<>[]()*_#!|\\'+chr(96) else c for c in str(s))

def markdown(p):
    out=['# WPA Institute · '+p['field_mk']+' · '+p['product_date'],'','DRAFT · HUMAN REVIEW PENDING · '+p['revision_sha256'],'','## '+p['product_type'],'','### Изворни сигнали — непотврдени','']
    for s in p['sources']:
        out+=['- '+md_text(s['source'])+' — '+md_text(s['title'])+' ('+s['published_at']+')','  - Оригинален извор: '+md_text(s['original_url']),'  - Краток извадок од feed, непотврден: '+md_text(s['feed_excerpt'] or 'Нема извадок.')]
    out+=['','### WPA аналитичка рамка — предлог, не наод','',p['analytical_frame'],'','### Истражувачки прашања','']
    out+=['- '+q for q in p['research_questions']]
    out+=['','### Образовна задача','',p['learning_exercise'],'','### Медиумски нацрт','',p['media_draft'],'','### Ограничувања','']
    out+=['- '+q for q in p['limitations']]
    out+=['','Human Gate: PENDING. Изворите, правата, јазикот и содржината бараат независна проверка. Нема автоматска објава.','']
    return '\n'.join(out)

def produce(packet,now=None):
    now=now or datetime.now(timezone.utc)
    policy,taxonomy,quality=load_policy()
    selected,rejected=select(packet,policy,taxonomy,now)
    day=now.astimezone(ZoneInfo('Europe/Skopje')).date().isoformat()
    products=[];coverage={}
    for d in IDS:
        sources=selected[d]
        if not sources:
            coverage[d]='NO_ELIGIBLE_SOURCE'
            continue
        f=policy['fields'][d]
        x={'schema':'wpa-proactive-product/1.0','edition_key':'WPA-PROACTIVE:'+day+':'+d,'product_date':day,'field':d,'field_mk':f['mk'],'product_type':f['product']+' candidate','sources':sources,'analytical_frame':f['angle'],'research_questions':f['questions'],'learning_exercise':f['exercise'],'media_draft':'WPA Institute: истражувачки преглед за '+f['mk']+'. Изворите, контекстот и правата бараат проверка. Ова е уреднички нацрт, не потврдена вест.','research_route':f['route'],'media_route':'/social-studio/network/','quality':quality,'state':'HUMAN_REVIEW_PENDING','automatic_publication':False,'automatic_messaging':False,'provider_calls':0,'limitations':['Изворниот сигнал не е независно проверен факт.','Селекциските оценки не се Truth & Trust оценки.','Рамката и вежбата се шаблонски, не рецензирана научна анализа.','Не се претпоставуваат права за повторна употреба.'],'policy_sha256':digest(policy)}
        x['revision_sha256']=digest(x)
        products.append(x);coverage[d]='DRAFT_PREPARED'
    m={'schema':'wpa-proactive-production-run/1.0','product_date':day,'canonical_source':ENDPOINT,'packet_sha256':digest(packet),'policy_sha256':digest(policy),'coverage':coverage,'rejected_items':rejected,'products':[{'field':p['field'],'edition_key':p['edition_key'],'revision_sha256':p['revision_sha256']} for p in products],'state':'REVIEW_PENDING' if products else 'HOLD_NO_ELIGIBLE_SOURCE','source_verification':'NOT_INDEPENDENTLY_VERIFIED','human_gate':'PENDING','provider_calls':0,'automatic_publication':False,'automatic_messaging':False,'runtime_24_7_verified':False}
    m['run_revision_sha256']=digest(m)
    return m,products

def write_bundle(out,m,products):
    out=Path(out).absolute()
    require(out.parent.is_dir() and not out.resolve().is_relative_to(ROOT) and not out.exists() and not out.is_symlink(),'Use a new private output directory outside repository')
    tmp=Path(tempfile.mkdtemp(prefix='.wpa-proactive-',dir=out.parent))
    try:
        def write(name,body):
            with (tmp/name).open('x',encoding='utf-8') as f:f.write(body)
        write('manifest.json',json.dumps(m,ensure_ascii=False,indent=2)+'\n')
        for p in products:
            write(p['field']+'.json',json.dumps(p,ensure_ascii=False,indent=2)+'\n')
            write(p['field']+'.md',markdown(p))
        hashes={x.name:hashlib.sha256(x.read_bytes()).hexdigest() for x in sorted(tmp.iterdir())}
        write('SHA256SUMS',''.join(h+'  '+n+'\n' for n,h in hashes.items()))
        require(not out.exists(),'Output exists')
        tmp.rename(out)
    finally:
        if tmp.exists():
            for x in tmp.iterdir():x.unlink()
            tmp.rmdir()

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--fixture',type=Path);p.add_argument('--output',type=Path,required=True)
    a=p.parse_args()
    try:
        m,products=produce(read_json(a.fixture) if a.fixture else fetch())
        write_bundle(a.output,m,products)
        print(json.dumps({'state':m['state'],'product_date':m['product_date'],'coverage':m['coverage'],'products':len(products),'provider_calls':0,'human_gate':'PENDING'},ensure_ascii=False))
        if not products:raise SystemExit(2)
    except (ValueError,TypeError,KeyError,OSError,RuntimeError) as e:
        raise SystemExit('HOLD: '+str(e))

if __name__=='__main__':main()
