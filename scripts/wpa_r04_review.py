"""Daily source-bound product accounting and offline operator-measurement intake.
No network, scraping, payments, publication, or autonomous decisions.
"""
import argparse
from datetime import date, datetime, timezone
import hashlib
import json
from pathlib import Path
from zoneinfo import ZoneInfo
import re
import subprocess
from wpa_value_loop import evaluate as portfolio
from wpa_positive_synthesis import evaluate as positive
from wpa_self_correction import reserve_output

AUTH={"human_gate":"PENDING","automatic_publication":False,"commercial_activation":False,"provider_calls":0}
PRODUCTS={"publishing","journal","education","media","ai","sonic","protocolometry","events","factory","funding"}
IDENT=re.compile(r"[A-Za-z0-9_-]{1,80}")
HEX=re.compile(r"[0-9a-f]{64}")
MAX=8_000_000
TZ=ZoneInfo("Europe/Skopje")
def sha(x): return hashlib.sha256(x).hexdigest()
def pairs(xs):
    d={}
    for k,v in xs:
        if k in d: raise ValueError("duplicate JSON key")
        d[k]=v
    return d
def load(raw):
    if len(raw)>MAX: raise ValueError("oversize JSON")
    return json.loads(raw,object_pairs_hook=pairs,parse_constant=lambda _: (_ for _ in ()).throw(ValueError("nonfinite JSON")))
def fields(obj,required,optional=()):
    if not isinstance(obj,dict) or not set(required)<=set(obj) or set(obj)-set(required)-set(optional):
        raise ValueError("unexpected or missing fields")
def identifier(v):
    if not isinstance(v,str) or not IDENT.fullmatch(v): raise ValueError("invalid record ID")
    return v
def count(v):
    if type(v) is not int or not 0<=v<=100_000_000: raise ValueError("invalid nonnegative integer")
    return v
def day(v):
    d=date.fromisoformat(v)
    if d.isoformat()!=v: raise ValueError("invalid day")
    return d
def timestamp(v):
    if not isinstance(v,str) or "T" not in v: raise ValueError("invalid timestamp")
    d=datetime.fromisoformat(v.replace("Z","+00:00"))
    if d.tzinfo is None: raise ValueError("timezone required")
    return d
def read_bounded(path):
    if path.is_symlink() or not path.is_file() or path.stat().st_size>MAX: raise ValueError("invalid local file")
    return path.read_bytes()
def receipt(folder,ref):
    fields(ref,("file","sha256"))
    if not isinstance(ref["file"],str) or not re.fullmatch(r"[A-Za-z0-9_-]{1,80}\.[A-Za-z0-9]{1,8}",ref["file"]) or not isinstance(ref["sha256"],str) or not HEX.fullmatch(ref["sha256"]):
        raise ValueError("invalid receipt reference")
    file=folder/ref["file"]
    if not file.resolve().is_relative_to(folder.resolve()) or sha(read_bounded(file))!=ref["sha256"]:
        raise ValueError("receipt hash mismatch")
    return ref["sha256"]
def limited(v,n):
    if not isinstance(v,list) or len(v)>n: raise ValueError("invalid bounded list")
    return v

def measurements(raw, folder, now, root):
    """Operator-reported aggregate measurements; hash linkage is not accounting verification."""
    p=load(raw)
    fields(p,("schema","period_start","period_end","currency","finance","social","fixture"))
    if p["schema"]!="wpa-r04-operator-evidence/1" or p["currency"]!="EUR" or type(p["fixture"]) is not bool: raise ValueError("invalid schema/currency")
    start,end=day(p["period_start"]),day(p["period_end"])
    if start>end or end>=now.astimezone(TZ).date() or (end-start).days>92: raise ValueError("period must be closed and <=93 days")
    ids,receipts=set(),set()
    result={k:{"revenue_cents":None,"cost_cents":None,"reported_demand_count":None,"net_recorded_cents":None} for k in sorted(PRODUCTS)}
    for row in limited(p["finance"],300):
        fields(row,("id","product","kind","amount","receipt"))
        rid=identifier(row["id"])
        if rid in ids or row["product"] not in PRODUCTS or row["kind"] not in ("revenue_cents","cost_cents","reported_demand_count"):
            raise ValueError("duplicate or invalid financial row")
        digest=receipt(folder,row["receipt"])
        if digest in receipts: raise ValueError("receipt reused; reconcile separately")
        ids.add(rid);receipts.add(digest)
        field=row["kind"]; group=result[row["product"]]
        group[field]=(group[field] or 0)+count(row["amount"])
    for group in result.values():
        if group["revenue_cents"] is not None and group["cost_cents"] is not None:
            group["net_recorded_cents"]=group["revenue_cents"]-group["cost_cents"]
    rows=[]
    urls=set()
    required=("id","channel","format","url","published","checked","publication_receipt","metrics_receipt")
    extra=("impressions","views","ctr","hold","baseCtr","baseHold","comparable","correction")
    for row in limited(p["social"],100):
        fields(row,required,extra)
        rid=identifier(row["id"])
        if rid in ids or row["url"] in urls: raise ValueError("duplicate post")
        if timestamp(row["published"])>timestamp(row["checked"]) or timestamp(row["checked"])>now or not start<=timestamp(row["checked"]).astimezone(TZ).date()<=end:
            raise ValueError("invalid evidence dates")
        pub=receipt(folder,row["publication_receipt"]);metric=receipt(folder,row["metrics_receipt"])
        if pub==metric or pub in receipts or metric in receipts: raise ValueError("distinct unreused receipts required")
        receipts.update((pub,metric))
        for key in ("impressions","views"):
            if key in row: count(row[key])
        for key in ("ctr","hold","baseCtr","baseHold"):
            if key in row and (type(row[key]) not in (int,float) or not 0<=row[key]<=100): raise ValueError("invalid percentage")
        for key in ("comparable","correction"):
            if key in row and type(row[key]) is not bool: raise ValueError("invalid boolean")
        ids.add(rid);urls.add(row["url"])
        record={k:row[k] for k in (*required,*extra) if k in row and k not in ("id","publication_receipt","metrics_receipt")}
        record.update(confirmed=True,proof=pub,source=metric,demo=p["fixture"])
        # The R01 demo guard is correct for presentation, but test fixtures deliberately exercise
        # its logic in a clearly labelled isolated report (never real or independently verified).
        if p["fixture"]: record["demo"]=False
        rows.append({"id":rid,"record":record})
    proc=subprocess.run(["node",str(root/"scripts/wpa_r04_radar.mjs")],
        input=json.dumps({"as_of":now.isoformat(),"rows":rows}),text=True,capture_output=True,timeout=15,check=True)
    social=load(proc.stdout.encode())
    return {"schema":"wpa-r04-measurement-review/1","basis":"SYNTHETIC_FIXTURE" if p["fixture"] else "OPERATOR_REPORTED_HASH_LINKED_NOT_INDEPENDENTLY_VERIFIED",
            "period":[p["period_start"],p["period_end"]],"currency":"EUR","input_sha256":sha(raw),
            "products":result,"social":social,"independent_verification":False,"coverage_complete":False,
            "net_definition":"Recorded receipts less recorded costs only; not profit, tax, cash position or financial sustainability.",
            "receipt_hashes":sorted(receipts|{x["record"][k] for x in rows for k in ("proof","source")}),**AUTH}

def daily(stage,root,states,rows,fixture,put):
    """Always generate actual source-pack inventory, not assumed success or commercial metrics."""
    inventory=[]
    for path in sorted(stage.rglob("*")):
        if path.is_file():
            data=path.read_bytes()
            inventory.append({"path":str(path.relative_to(stage)),"bytes":len(data),"sha256":sha(data)})
    tasks=[]
    for key,val in sorted(states.items()):
        status=val["status"]
        held=any(word in status for word in ("HOLD","FAIL","REVISE","NOT_SEPARATELY_TESTED"))
        if key in ("social_radar","value_loop"): continue
        tasks.append({"stage":key,"status":status,"priority":"VERIFY_FIRST" if held else "REVIEW",
                      "next_step_mk":"Провери ја пречката и приложи доказ." if held else "Уреднички преглед на конкретниот производ.",
                      "next_step_en":"Investigate the blocker and attach evidence." if held else "Editorial review of the specific product.",
                      "automatically_closed":False})
    tasks.sort(key=lambda t:(t["priority"]!="VERIFY_FIRST",t["stage"]))
    put("r04/operating-review.json",{"schema":"wpa-r04-operating-review/1","fixture":fixture,
        "inventory":inventory,"selected_source_candidates":len(rows),"tasks":tasks,
        "measurement_scope":"File presence, byte count and hashes only; no claim of real use or independent verification.",**AUTH})
    try:
        v=portfolio(root)
        put("r04/value-portfolio.json",v)
        state={"status":"PORTFOLIO_REVIEW_"+v["status"],"candidate_sectors":len(v["products"]),
               "actual_revenue":None,"actual_cost":None,"paid_provider_requests":0}
    except (OSError,ValueError,KeyError,TypeError):
        state={"status":"HOLD_PORTFOLIO_SOURCE_MISSING","actual_revenue":None,"actual_cost":None,"paid_provider_requests":0}
    put("r04/measurement-intake.json",{"status":"HOLD_NO_OPERATOR_EVIDENCE","schema_required":"wpa-r04-operator-evidence/1",
        "actual_revenue":None,"actual_cost":None,"actual_social_metrics":None,"next":"Run private operator evidence review outside the checkout; do not commit receipts.",**AUTH})
    return {"value_loop":state,"positive_synthesis":{"status":"OPERATING_REVIEW_ONLY","full_core_report":"REQUIRED_FOR_CONSTRUCTIVE_SYNTHESIS"},
            "social_radar":{"status":"HOLD_NO_VERIFIED_METRICS_INPUT","review_adapter":"LOCAL_OPERATOR_INTAKE_AVAILABLE"}}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    parser.add_argument("--evidence",type=Path)
    parser.add_argument("--core",type=Path)
    parser.add_argument("--candidates",type=Path)
    parser.add_argument("--previous",type=Path)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    root=args.root.resolve(strict=True)
    output=reserve_output(root,args.output)
    if not args.core and not args.evidence: parser.error("provide private evidence or existing synthesis report")
    if not args.core and (args.candidates or args.previous): parser.error("core is required")
    report={"schema":"wpa-r04-private-review/1",**AUTH}
    if args.evidence:
        path=args.evidence
        if path.resolve().is_relative_to(root): raise ValueError("keep evidence outside checkout")
        report["measurements"]=measurements(read_bounded(path),path.parent,datetime.now(timezone.utc),root)
    if args.core:
        for path in (args.core,args.candidates,args.previous):
            if path and path.resolve().is_relative_to(root): raise ValueError("keep operator reports outside checkout")
        core=load(read_bounded(args.core))
        val=portfolio(root,core)
        report["portfolio"]=val
        report["synthesis"]=positive(root,core,load(read_bounded(args.candidates)) if args.candidates else None,val,load(read_bounded(args.previous)) if args.previous else None)
    with output.open("xb") as f: f.write((json.dumps(report,ensure_ascii=False,indent=2,sort_keys=True,allow_nan=False)+"\n").encode())
    print("Review written; Human Gate PENDING; no commercial or publication authority.")

if __name__=="__main__":
    main()
