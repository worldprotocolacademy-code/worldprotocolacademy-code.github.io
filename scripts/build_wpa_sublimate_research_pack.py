#!/usr/bin/env python3
"""Offline seven-day WPA evidence-to-research pack. No network, paid API or publication.
Inputs are explicit Daily Brief JSON exports. Output is a NEW directory only.
"""
import argparse
import hashlib
import json
import math
import re
from datetime import date, datetime, timedelta, timezone
from pathlib import Path
from urllib.parse import parse_qsl, urlencode, urlsplit, urlunsplit
from zoneinfo import ZoneInfo

ZONE = ZoneInfo("Europe/Skopje")
LIMIT = 2 * 1024 * 1024
ENDPOINT = "https://wpa-live-production-bridge.worldprotocolacademy.workers.dev/api/v1/live"
QUESTIONS = {
    "protocol": ("Кое протоколарно правило е релевантно и кој извор го потврдува?", "Which protocol rule is relevant, and which source supports it?"),
    "diplomacy": ("Која институционална порака може да се потврди од примарен извор?", "Which institutional message can be corroborated by a primary source?"),
    "public_relations": ("Како да се разликува јавната порака од нејзината интерпретација?", "How can the public message be distinguished from its interpretation?"),
    "security": ("Кои јавни институционални тврдења бараат проверка, без оперативна процена?", "Which public institutional claims require checking, without operational assessment?"),
    "communicology": ("Кои докази се потребни за анализа на тонот, публиката и значењето?", "What evidence is needed to assess tone, audience and meaning?"),
    "artificial_intelligence": ("Кои докази и ограничувања треба да се наведат при анализа на ВИ?", "What evidence and limitations should an analysis of AI identify?")
}
WEIGHTS = (30,25,20,15,10)
FORMATS = (
    ("SU-01","linkedin",(5,5,5,4,5),"Од јавен извор до проверлив истражувачки план.","From a public source to a traceable research plan."),
    ("SU-02","youtube",(5,5,4,4,4),"Како се прави неделен образовен преглед без измислување докази?","How can a weekly learning pack be prepared without inventing evidence?"),
    ("SU-03","linkedin",(5,4,5,4,5),"Зошто автоматски нацрт не е научна публикација?","Why is an automated draft not a scientific publication?"),
    ("SU-04","linkedin",(4,5,4,4,5),"Од дневен преглед до семинарска дискусија со човечка проверка.","From daily briefing to seminar discussion with human review."),
)
def require(ok, message):
    if not ok:
        raise ValueError(message)
def timestamp(s):
    require(isinstance(s,str) and "T" in s, "Missing timestamp")
    t=datetime.fromisoformat(s.replace("Z","+00:00"))
    require(t.tzinfo is not None,"Missing timezone")
    return t.astimezone(timezone.utc)
def label(s, maximum):
    require(isinstance(s,str) and bool(s.strip()) and len(s)<=maximum and not any(ord(c)<32 for c in s),"Invalid reference label")
    return s.strip()
def canonical_url(s):
    require(isinstance(s,str) and 0<len(s)<=2000 and not any(c.isspace() or ord(c)<32 for c in s),"Invalid source URL")
    u=urlsplit(s)
    require(u.scheme=="https" and u.hostname and not u.username and not u.password and u.port in (None,443),"HTTPS reference required")
    require(u.path not in ("","/"),"Article-level reference required")
    require(not any(c in s for c in "<>\\\"'"),"Unsafe source URL")
    # Keep potentially meaningful query parameters; remove only known tracking keys.
    q=[(k,v) for k,v in parse_qsl(u.query,keep_blank_values=True) if not k.lower().startswith("utm_") and k.lower() not in ("fbclid","gclid")]
    return urlunsplit(("https",u.netloc.lower(),u.path,urlencode(q),""))
def numeric(v, minimum=0, maximum=100):
    require(type(v) in (int,float) and math.isfinite(v) and minimum<=v<=maximum,"Invalid score")
    return v
def read_packet(path, start, end, now):
    path=Path(path)
    require(path.is_file() and path.stat().st_size<=LIMIT,"Input must be a bounded JSON file")
    raw=path.read_bytes()
    require(len(raw)<=LIMIT,"Input too large")
    p=json.loads(raw)
    require(isinstance(p,dict) and p.get("product")=="WPA Institute Daily Brief" and p.get("schema_version") in ("1.0","1.2"),"Unsupported daily schema")
    require(p.get("status")=="AUTO_GENERATED_READY_FOR_HUMAN_GATE" and p.get("human_gate",{}).get("state")=="PENDING","Input must be a pending daily review package")
    b=p.get("boundaries",{})
    require(all(b.get(k) is False for k in ("peer_reviewed","official_institutional_position","automatic_external_publication","automatic_doi")) and b.get("human_gate_required_for_consequential_release") is True,"Boundary mismatch")
    d=date.fromisoformat(p["product_date"])
    g=timestamp(p["generated_at"])
    require(start<=d<=end and g.astimezone(ZONE).date()==d and g<=now+timedelta(minutes=30),"Product date outside explicit review period")
    c=p.get("canonical_input",{})
    require(c.get("system")=="WPA Journal Live" and c.get("endpoint")==ENDPOINT and c.get("original_sources_authoritative") is True,"Canonical input mismatch")
    packet=timestamp(c.get("packet_generated_at"))
    require(-0.5<=(g-packet).total_seconds()/3600<=8,"Stale or future input at generation")
    rows=p.get("items")
    require(isinstance(rows,list) and 3<=len(rows)<=10,"Daily item count outside supported range")
    sha=hashlib.sha256(raw).hexdigest()
    out=[]
    for x in rows:
        require(isinstance(x,dict) and x.get("domain") in QUESTIONS,"Unsupported domain")
        published=timestamp(x.get("published_at"))
        require(-0.5<=(g-published).total_seconds()/3600<=48,"Publication date outside historical input window")
        url=canonical_url(x.get("original_url"))
        source=label(x.get("source"),200)
        require(source.lower()!="unknown source","Missing source identity")
        require(not re.search(r"dead|fail|unhealthy|down",str(x.get("source_health_status","")).lower()),"Failed source health")
        numeric(x.get("relevance_score"),65)
        numeric(x.get("source_confidence"),65)
        out.append({"domain":x["domain"],"source":source,"original_url":url,
                    "published_at":published.isoformat(),"daily_product_date":d.isoformat(),
                    "daily_packet_sha256":sha,"item_id":str(x.get("id") or "")[:100],
                    "status":"SOURCE_ATTRIBUTED_CANDIDATE_NOT_INDEPENDENTLY_VERIFIED"})
    require(len({x["original_url"] for x in out})==len(out),"Duplicate article URLs inside daily packet")
    require(len({x["domain"] for x in out})>=2 and len({x["source"].casefold() for x in out})>=2,"Insufficient daily diversity")
    return {"product_date":d.isoformat(),"sha256":sha,"generated_at":g.isoformat(),"packet_generated_at":packet.isoformat(),"items":out}
def campaigns():
    out=[]
    for cid,ch,values,mk,en in FORMATS:
        out.append({"campaign_id":cid,"vertical":"sublimate","channel":ch,"score":sum(a*b for a,b in zip(values,WEIGHTS))/5,
            "score_basis":"EDITORIAL_ESTIMATE_NOT_MEASURED_DEMAND",
            "draft":{"mk":mk,"en":en,"url":"https://worldprotocolacademy.mk/wpa-sublimate-engine.html?"+urlencode({"utm_source":ch,"utm_medium":"organic_social","utm_campaign":"wpa_sublimate_growth_r01","utm_content":cid.lower()})},
            "human_gate":{"source_text_verified":False,"rights_verified":False,"copy_approved":False,"external_publish_approved":False,"payment_approved":False},
            "status":"HUMAN_GATE_HOLD","metrics":{"impressions":None,"clicks":None,"enquiries":None,"paid_orders":None,"net_revenue":None},
            "auto_publish":False,"auto_outreach":False,"paid_spend":0,"commercial_route":{"status":"NO_APPROVED_OFFER","purchase_url":None}})
    return sorted(out,key=lambda x:(-x["score"],x["campaign_id"]))
def build(paths, start, end, now):
    require((end-start).days==6,"Explicit period must be seven calendar days")
    require(end<=now.astimezone(ZONE).date(),"Review period cannot end in the future")
    require(1<=len(paths)<=7,"Supply one to seven daily exports")
    packets=sorted((read_packet(p,start,end,now) for p in paths),key=lambda x:x["product_date"])
    require(len({p["product_date"] for p in packets})==len(packets),"Supply only one edition per date")
    refs={}
    for packet in packets:
        for item in packet["items"]:
            u=item["original_url"]
            if u not in refs:
                refs[u]={"original_url":u,"observations":[],"domains":[]}
            refs[u]["observations"].append(item)
            refs[u]["domains"]=sorted(set(refs[u]["domains"]+[item["domain"]]))
    sources=sorted(refs.values(),key=lambda x:x["original_url"])
    present={p["product_date"] for p in packets}
    missing=[(start+timedelta(days=i)).isoformat() for i in range(7) if (start+timedelta(days=i)).isoformat() not in present]
    tasks=[{"domain":d,"question_mk":q[0],"question_en":q[1],
            "source_candidates":[r["original_url"] for r in sources if d in r["domains"]],
            "required":["Read original source","Record precise locator and publication date","Separate fact from interpretation","Document uncertainty and rights","Human review"],"state":"PENDING_HUMAN_REVIEW"}
           for d,q in QUESTIONS.items() if any(d in r["domains"] for r in sources)]
    return {"schema":"wpa-sublimate-research-pack/1.0","period":{"start":start.isoformat(),"end":end.isoformat(),"timezone":"Europe/Skopje","missing_dates":missing,"coverage":"PARTIAL" if missing else "SEVEN_DAILY_EXPORTS_RECEIVED"},
            "status":"HISTORICAL_RESEARCH_PLAN_HUMAN_GATE_HOLD","input_integrity":"SHA256_OF_SUPPLIED_BYTES_NOT_AUTHENTICATED_ORIGIN",
            "input_manifest":[{k:v for k,v in p.items() if k!="items"} for p in packets],
            "unique_article_urls":len(sources),"source_candidates":sources,"learning_tasks":tasks,"campaigns":campaigns(),
            "boundaries":{"verified_findings":False,"complete_news_coverage":False,"peer_reviewed":False,"automatic_external_publication":False,"automatic_doi":False,"sales_active":False,"worker_deployed_by_tool":False,"human_gate":"HOLD"}}
def markdown(pack):
    period=pack["period"]
    out=["# WPA Weekly Research & Learning Pack — R01","",
         "Historical review plan / Историски план за преглед · HUMAN GATE HOLD",
         f"Period: {period['start']} — {period['end']} · Europe/Skopje",
         "Missing daily exports: "+(", ".join(period["missing_dates"]) or "None (not proof of complete news coverage)"),
         f"Unique article URL candidates: {pack['unique_article_urls']}",
         "No independent factual verification; no republished headlines, summaries or scientific conclusions.","","## Educational research questions / Истражувачки прашања"]
    for t in pack["learning_tasks"]:
        out+=["", "### "+t["domain"],t["question_mk"],t["question_en"],"", "Candidate source URLs:"]+["- "+u for u in t["source_candidates"]]+["","Review: "+"; ".join(t["required"])]
    out+=["","## Provenance","See research-pack.json for publication timestamps, source labels and hashes of supplied daily packages.","","No automated publication, commercial offer, intelligence or operational assessment."]
    return "\n".join(out)+"\n"
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--start",required=True,type=date.fromisoformat)
    p.add_argument("--end",required=True,type=date.fromisoformat)
    p.add_argument("--output",required=True,type=Path)
    p.add_argument("inputs",nargs="+",type=Path)
    a=p.parse_args()
    result=build(a.inputs,a.start,a.end,datetime.now(timezone.utc))
    a.output.mkdir(parents=False,exist_ok=False)
    (a.output/"research-pack.json").write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    (a.output/"research-plan.md").write_text(markdown(result),encoding="utf-8")
    print("HUMAN GATE HOLD: "+str(a.output))
if __name__=="__main__":
    main()
