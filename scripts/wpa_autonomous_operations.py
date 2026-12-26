"""R05 bounded daily operation: actual existing engines, local durable review receipts.
No automatic release, payments, provider calls, source rewriting or authority escalation.
"""
from __future__ import annotations
import argparse
from datetime import datetime, timezone
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import time
from urllib.error import HTTPError, URLError

import wpa_daily_conductor as daily
import wpa_institutional_synthesis as core
import wpa_positive_synthesis as positive
import wpa_value_loop as value
import wpa_self_correction as correction
from wpa_proactive_observations import collect

SCHEMA="wpa-ai-native-operational-cycle/1"
AUTH={**daily.AUTHORITY,"automatic_deployment":False,"automatic_repair_application":False,
      "automatic_issue_closure":False,"automatic_knowledge_ingestion":False}
NAME=re.compile(r"\d{4}-\d{2}-\d{2}-0[12]")
MAX_FILE=32_000_000
MAX_RECORDS=10000

def digest(raw): return hashlib.sha256(raw).hexdigest()
def encode(x): return daily.bytes_json(x)
def read_json(path):
    if path.is_symlink() or not path.is_file() or path.stat().st_size>MAX_FILE: raise ValueError("invalid receipt artifact")
    def pairs(xs):
        result={}
        for k,v in xs:
            if k in result: raise ValueError("duplicate receipt key")
            result[k]=v
        return result
    return json.loads(path.read_bytes(),object_pairs_hook=pairs,parse_constant=lambda _: (_ for _ in ()).throw(ValueError("nonfinite receipt")))

def inventory(folder,exclude=()):
    files={}
    for p in sorted(folder.rglob("*")):
        if p.is_symlink(): raise ValueError("symlink in cycle")
        if p.is_dir(): continue
        if not p.is_file() or p.stat().st_size>MAX_FILE: raise ValueError("nonregular or oversize cycle file")
        name=p.relative_to(folder).as_posix()
        if name not in exclude: files[name]=digest(p.read_bytes())
        if len(files)>MAX_RECORDS: raise ValueError("cycle too large")
    return files

def verify_cycle(path,mode):
    if path.is_symlink() or not path.is_dir(): raise ValueError("invalid cycle location")
    r=read_json(path/"receipt.json")
    if (r["schema"]!=SCHEMA or r["cycle"]!=path.name or r["mode"]!=mode or r["authority"]!=AUTH
        or r["status"] not in ("REVIEW_READY","HOLD") or r["files"]!=inventory(path,("receipt.json",))):
        raise ValueError("cycle integrity or authority failure")
    return r,digest((path/"receipt.json").read_bytes())

def latest(folder,mode):
    dirs=sorted(p for p in folder.iterdir() if NAME.fullmatch(p.name))
    if not dirs: return None,None,None
    # Verify the receipt chain across every retained cycle; full artifact hashes
    # are rechecked for the latest two, not every historical file.
    link=None
    for item in dirs:
        if item.is_symlink() or not item.is_dir(): raise ValueError("invalid history")
        old=read_json(item/"receipt.json")
        if old["schema"]!=SCHEMA or old["mode"]!=mode or old["cycle"]!=item.name or old["authority"]!=AUTH or old["previous"]!=link:
            raise ValueError("historical receipt chain mismatch")
        link={"cycle":item.name,"receipt_sha256":digest((item/"receipt.json").read_bytes())}
    path=dirs[-1];r,sha=verify_cycle(path,mode)
    prior=r["previous"]
    if len(dirs)>1:
        prev=dirs[-2];old,d=verify_cycle(prev,mode)
        if prior!={"cycle":old["cycle"],"receipt_sha256":d}: raise ValueError("cycle chain mismatch")
    elif prior is not None: raise ValueError("previous receipt missing")
    return path,r,sha

def public_intake(fetch=daily.fetch,sleep=time.sleep):
    """Retries only transient transport/HTTP failures. Never use stale cached data."""
    attempts=[]
    for i in range(1,4):
        try:
            raw=fetch()
            if not isinstance(raw,bytes) or len(raw)>daily.MAX_BYTES:
                attempts.append({"attempt":i,"state":"INVALID_RESPONSE"});return b"{}",attempts
            attempts.append({"attempt":i,"state":"RECEIVED","sha256":digest(raw)})
            return raw,attempts
        except HTTPError as e:
            retry=e.code in (408,429,500,502,503,504)
            attempts.append({"attempt":i,"state":"HTTP_ERROR","http_status":e.code,"retryable":retry})
            # Do not bypass an upstream Retry-After with a short automatic retry.
            if not retry or e.code==429 or e.headers and e.headers.get("Retry-After"): break
        except (URLError,TimeoutError,ConnectionError) as e:
            attempts.append({"attempt":i,"state":"TRANSPORT_ERROR","retryable":True})
        except (OSError,ValueError):
            attempts.append({"attempt":i,"state":"INTAKE_REJECTED","retryable":False});break
        if i<3: sleep(2**i)
    return b"{}",attempts

def audit_package(root,package,audit):
    """Verify isolated before/after bytes and allowlisted targets. No apply."""
    if not package.exists():
        if audit.get("package_created"): raise ValueError("missing declared repair package")
        return {"status":"NO_PACKAGE","candidate_count":0}
    m=read_json(package/"manifest.json")
    if (m["release"]!="HUMAN_GATE_HOLD" or any(m[k] is not False for k in
            ("canonical_writes","commercial_activation","automatic_publication")) or m["schema_version"]!=1):
        raise ValueError("package authority drift")
    cfg=correction.read_json(root,correction.CONFIG)
    allowed=set(cfg["templates"])|set(cfg["json_projections"])|set(correction.SYMBOL_TARGETS)
    expected={"manifest.json"}
    seen=set()
    for row in m["entries"]:
        rel=row["path"]
        if row["group"]!="repository" or row["status"]!="CANDIDATE_NOT_APPLIED" or rel not in allowed or rel in cfg["protected"] or rel in seen:
            raise ValueError("unexpected repair target")
        seen.add(rel)
        for side in ("before","after"):
            name="repository/"+side+"/"+rel;expected.add(name)
            p=correction.checked_path(package,name)
            if digest(p.read_bytes())!=row[side+"_sha256"]: raise ValueError("repair hash mismatch")
        if row["before_sha256"]==row["after_sha256"] or digest(correction.checked_path(root,rel).read_bytes())!=row["before_sha256"]:
            raise ValueError("repair preimage drift")
    if set(inventory(package))!=expected or audit.get("repository_candidate_count")!=len(seen):
        raise ValueError("repair inventory mismatch")
    return {"status":"ISOLATED_CANDIDATES_VERIFIED" if seen else "NO_CHANGES_OBSERVED",
            "candidate_count":len(seen),"package_sha256":digest((package/"manifest.json").read_bytes()),
            "automatically_applied":False}

def run_engines(root,stage,now,previous):
    """Invoke existing canonical correction, institutional and constructive synthesis."""
    policy=correction.read_json(root,core.POLICY)
    registry=correction.read_json(root,core.REGISTRY)
    core.validate_policy(policy,registry["modules"])
    # Audit may report blockers. They remain in the subsequent evidence report.
    package=stage/"repair-candidates"
    audit=core.run_audit(root,package)
    (stage/"source-audit.json").write_bytes(encode(audit))
    repaired=audit_package(root,package,audit)
    (stage/"repair-review.json").write_bytes(encode(repaired))
    old_core=read_json(previous/"institutional-synthesis.json") if previous and (previous/"institutional-synthesis.json").exists() else None
    old_positive=read_json(previous/"positive-synthesis.json") if previous and (previous/"positive-synthesis.json").exists() else None
    if old_core is not None: positive.check_digest(old_core,"WPA_SYNTHESIS_LOOP_R01")
    result=core.synthesize(policy,registry,core.collect_inventory(root,policy,registry),audit,old_core,collect(root,now))
    (stage/"institutional-synthesis.json").write_bytes(encode(result))
    portfolio=value.evaluate(root,result)
    (stage/"value-synthesis.json").write_bytes(encode(portfolio))
    constructive=positive.evaluate(root,result,value=portfolio,previous=old_positive)
    (stage/"positive-synthesis.json").write_bytes(encode(constructive))
    return {"audit":"PASS" if audit.get("audit_returncode")==0 and result["status"]!="BLOCKED" else "HOLD",
            "core":result["status"],"positive":constructive["status"],"value":portfolio["status"],
            "domains":result["domain_count"],"mapped_modules":result["mapped_modules"],
            "candidate_count":repaired["candidate_count"],"tasks":result["tasks"]}

def review_issues(previous,current,cycle):
    """An absent observation is not a resolution. No implicit closure."""
    prior={i["id"]:i for i in previous}
    result=[]
    for key in sorted(set(prior)|set(current)):
        if key in current:
            i=current[key]
            result.append({"id":key,"priority":i["priority"],"review_state":"OPEN_REVIEW_REQUIRED",
                           "finding":i["finding"],"first_seen":prior.get(key,{}).get("first_seen",cycle),
                           "last_seen":cycle,"automatically_closed":False})
        else:
            result.append({**prior[key],"review_state":"NOT_OBSERVED_REVIEW_REQUIRED","automatically_closed":False})
    return sorted(result,key=lambda x:(core.RANK.get(x["priority"],99),x["id"]))

def issue_map(manifest,engines):
    result={}
    for name,s in manifest.get("stages",{}).items():
        status=s.get("status","UNKNOWN")
        if any(x in status for x in ("HOLD","FAIL","REVISE","BLOCKED","NOT_SEPARATELY_TESTED")):
            result["daily:"+name]={"priority":"P1","finding":status}
    for t in engines.get("tasks",[]):
        result["core:"+t["id"]]={"priority":t["priority"],"finding":t["explanation"]}
    if engines.get("audit")!="PASS":
        result["system:source-audit"]={"priority":"P0","finding":"Source audit blocked or unavailable; review required."}
    if engines.get("positive")!="REVIEW_CANDIDATE":
        result["system:synthesis"]={"priority":"P1","finding":"Full constructive synthesis blocked or unavailable."}
    if manifest.get("status")!="DRAFT_REVIEW_PACK":
        result["system:daily"]={"priority":"P1","finding":"No fresh daily draft. Never substitute older content."}
    return result

def state_location(root,location,mode):
    root=root.resolve(strict=True)
    if location.is_symlink(): raise ValueError("state symlink")
    location=location.resolve()
    if location.is_relative_to(root) or root.is_relative_to(location):
        raise ValueError("state must be outside source checkout")
    location.mkdir(parents=True,exist_ok=True)
    folder=location/mode
    if folder.is_symlink(): raise ValueError("state mode symlink")
    folder.mkdir(exist_ok=True)
    return folder

def engine_revision(root):
    names=("scripts/wpa_protocol_talks.py","media/data/programmes.json","media/data/presenters.json","scripts/wpa_autonomous_operations.py","scripts/wpa_daily_conductor.py","scripts/wpa_r03_review.py","scripts/wpa_r04_review.py",
           "scripts/wpa_self_correction.py","scripts/wpa_institutional_synthesis.py","scripts/wpa_positive_synthesis.py","scripts/wpa_proactive_observations.py","scripts/wpa_value_loop.py",
           "data/wpa-synthesis-loop-policy.json","data/wpa-self-correction-policy.json","data/wpa-module-registry.json")
    return digest(encode({n:digest(correction.checked_path(root,n).read_bytes()) for n in names}))

def operate(root,location,now,fixture=None,retry_held=False,fetch=daily.fetch,sleep=time.sleep):
    if now.tzinfo is None: raise ValueError("timezone required")
    mode="fixture" if fixture is not None else "public"
    folder=state_location(root,location,mode)
    lock=folder/".cycle.lock"
    # Non-blocking OS lease is released after process death (Linux/POSIX).
    descriptor=os.open(lock,os.O_CREAT|os.O_RDWR|os.O_NOFOLLOW,0o600)
    with os.fdopen(descriptor,"rb+") as lease:
        fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
        previous,last,prev_sha=latest(folder,mode)
        revision=engine_revision(root)
        date=now.astimezone(daily.TZ).date().isoformat()
        if last and last["cycle"][:10]>date: raise ValueError("clock rollback")
        cycle=date+"-01"
        if last and last["cycle"].startswith(date):
            if not retry_held or last["status"]!="HOLD" or last["cycle"].endswith("-02"):
                if revision!=last["engine_revision"] or fixture is not None and digest(fixture)!=last["input_sha256"]:
                    raise ValueError("same-day replay input or engine changed; use separately reviewed state")
                return last
            cycle=date+"-02"
        with tempfile.TemporaryDirectory(dir=folder,prefix=".staging-") as temp:
            stage=Path(temp)/"cycle";stage.mkdir()
            if fixture is None: raw,attempts=public_intake(fetch,sleep)
            else:
                raw=fixture;attempts=[{"attempt":1,"state":"SYNTHETIC_FIXTURE","sha256":digest(raw)}]
            (stage/"intake.json").write_bytes(encode({"mode":mode,"attempts":attempts,"stale_fallback":False}))
            try:
                m=daily.run(raw,now,root,stage/"daily",fixture is not None)
                path=stage/"daily"/(m["date"]+"-"+m["run_id"][:20])
                daily.verify_saved(path,m["run_id"])
            except (OSError,ValueError,KeyError,TypeError,RuntimeError,subprocess.SubprocessError):
                m={"status":"HOLD_DAILY_ENGINE_FAILURE","stages":{}}
            try:
                engines=run_engines(root,stage,now,previous)
            except (OSError,ValueError,KeyError,TypeError,RuntimeError,subprocess.SubprocessError) as exc:
                engines={"audit":"HOLD","core":"HOLD","positive":"HOLD","value":"HOLD","candidate_count":0,"tasks":[],
                         "error_class":type(exc).__name__,"last_completed_artifacts":[n for n in ("source-audit.json","repair-review.json","institutional-synthesis.json","value-synthesis.json") if (stage/n).is_file()]}
            (stage/"engine-receipt.json").write_bytes(encode(engines))
            issues=review_issues(read_json(previous/"issues.json") if previous else [],issue_map(m,engines),cycle)
            (stage/"issues.json").write_bytes(encode(issues))
            status="REVIEW_READY" if m["status"]=="DRAFT_REVIEW_PACK" and engines["audit"]=="PASS" and engines["positive"]=="REVIEW_CANDIDATE" and engines["value"]=="REVIEW_CANDIDATE" and not any(x["priority"]=="P0" for x in issues) else "HOLD"
            result={"schema":SCHEMA,"cycle":cycle,"mode":mode,"generated_at":now.isoformat(),"status":status,
                    "previous":{"cycle":last["cycle"],"receipt_sha256":prev_sha} if last else None,
                    "authority":AUTH,"engine_revision":revision,"input_sha256":digest(raw),"daily_status":m["status"],"engines":{k:v for k,v in engines.items() if k!="tasks"},
                    "open_review_issues":len(issues),"orphan_staging_directories":sum(p.is_dir() and p.name!=Path(temp).name for p in folder.glob(".staging-*")),
                    "files":inventory(stage),"actual_revenue":None,"actual_cost":None,
                    "release_authorized":False}
            (stage/"receipt.json").write_bytes(encode(result))
            destination=folder/cycle
            if destination.exists(): raise ValueError("cycle already exists")
            stage.rename(destination)
            return verify_cycle(destination,mode)[0]

def export_history(root,location,archive):
    """Copy two latest complete public cycles and historical receipts only.
    Does not delete or rewrite local history. Per-run artifacts retain prior full cycles
    subject to the separately configured artifact retention period.
    """
    folder=state_location(root,location,"public")
    path,last,_=latest(folder,"public")
    if path is None: raise ValueError("no public history")
    archive=correction.reserve_output(root,archive,location)
    dirs=sorted(p for p in folder.iterdir() if NAME.fullmatch(p.name))
    with tempfile.TemporaryDirectory(dir=archive.parent,prefix=".history-") as t:
        out=Path(t)/"history";out.mkdir()
        for p in dirs[:-2]:
            dest=out/p.name;dest.mkdir()
            shutil.copyfile(p/"receipt.json",dest/"receipt.json")
        for p in dirs[-2:]:
            verify_cycle(p,"public")
            shutil.copytree(p,out/p.name)
        latest(out,"public")
        if archive.exists(): raise ValueError("archive already exists")
        out.rename(archive)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    parser.add_argument("--state-dir",type=Path,required=True)
    parser.add_argument("--fixture",type=Path)
    parser.add_argument("--fixture-time")
    parser.add_argument("--retry-held",action="store_true")
    parser.add_argument("--archive-dir",type=Path,help="New outside-checkout compact public history export")
    parser.add_argument("--require-audit",action="store_true",help="CI: fail if actual source audit or full synthesis unavailable")
    args=parser.parse_args()
    if args.archive_dir and args.fixture: parser.error("fixture state is never exported as public history")
    if args.fixture_time and not args.fixture: parser.error("explicit time only for fixture")
    now=datetime.fromisoformat(args.fixture_time) if args.fixture_time else datetime.now(timezone.utc)
    if args.fixture:
        with args.fixture.open("rb") as f: raw=f.read(daily.MAX_BYTES+1)
        if len(raw)>daily.MAX_BYTES: parser.error("fixture too large")
    else: raw=None
    result=operate(args.root.resolve(strict=True),args.state_dir,now,raw,args.retry_held)
    if args.archive_dir: export_history(args.root.resolve(strict=True),args.state_dir,args.archive_dir)
    print(json.dumps({k:v for k,v in result.items() if k!="files"},ensure_ascii=False,indent=2))
    if args.require_audit:
        return 0 if result["engines"]["audit"]=="PASS" and result["engines"]["positive"]=="REVIEW_CANDIDATE" else 2
    return 0 if result["status"]=="REVIEW_READY" else 2

if __name__=="__main__": raise SystemExit(main())
