#!/usr/bin/env python3
"""WPA institutional synthesis loop. Bounded local inventory, audit and review queue."""
from __future__ import annotations
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys
from collections import defaultdict
from wpa_self_correction import checked_path, read_json, reserve_output, dump
from wpa_proactive_observations import collect as collect_proactive_observations

POLICY = "data/wpa-synthesis-loop-policy.json"
REGISTRY = "data/wpa-module-registry.json"
AUDITOR = "scripts/wpa_self_correction.py"
DENY = ("creates_authority", "canonical_writes", "external_calls", "paid_provider_calls",
        "automatic_publication", "commercial_activation", "automatic_deployment",
        "automatic_doctrine_change", "automatic_knowledge_ingestion")
RANK = {"P0": 0, "P1": 1, "P2": 2, "P3": 3}

def fingerprint(value):
    return hashlib.sha256(dump(value)).hexdigest()

def validate_policy(policy, modules):
    if policy.get("schema_version") != 1 or policy.get("source_registry") != REGISTRY:
        raise ValueError("Unknown synthesis policy")
    if any(policy.get(key) is not False for key in DENY):
        raise ValueError("Authority or automatic external action prohibited")
    domains = {d["id"]: d for d in policy["domains"]}
    if not domains or len(domains) != len(policy["domains"]):
        raise ValueError("Duplicate or empty domain graph")
    owners = {}
    for d in domains.values():
        for mid in d["modules"]:
            if mid in owners:
                raise ValueError("Duplicate module owner")
            owners[mid] = d["id"]
        if any(x not in domains or x == d["id"] for x in d["depends"]):
            raise ValueError("Invalid dependency")
    ids = [m["id"] for m in modules]
    if len(set(ids)) != len(ids):
        raise ValueError("Duplicate canonical module")
    # Validate all edges before traversing; no infinite recursion.
    todo, done = set(domains), set()
    while todo:
        ready = {x for x in todo if set(domains[x]["depends"]) <= done}
        if not ready:
            raise ValueError("Cyclic domain graph")
        todo -= ready
        done |= ready
    return domains, owners, sorted(set(ids) - set(owners)), sorted(set(owners) - set(ids))

def path_record(root, path):
    result = {"path": path, "status": "NOT_SCANNED", "live_verified": False}
    try:
        if not isinstance(path, str):
            raise ValueError("Invalid path")
        # Registry paths are rooted site paths, never arbitrary URLs or shell input.
        rel = path.removeprefix("/")
        if path.endswith("/"):
            rel += "index.html"
        p = checked_path(root, rel)
        if p.stat().st_size > 16_000_000:
            raise ValueError("Outside bounded scan size")
        result.update(status="SOURCE_PRESENT", sha256=hashlib.sha256(p.read_bytes()).hexdigest())
    except (OSError, ValueError):
        result["status"] = "SOURCE_MISSING_OR_UNAVAILABLE"
    return result

def affected(domains, origin):
    if origin not in domains:
        return []
    out = {origin}
    while True:
        more = {name for name, d in domains.items() if out.intersection(d["depends"])}
        if more <= out:
            return sorted(out)
        out |= more

def finding_domain(path, rule):
    if rule.startswith("SYMBOLS-") or "protocol-symbols/" in path:
        return "symbols"
    if path.startswith("journal/"):
        return "journal"
    if path.startswith("media/"):
        return "media"
    if "commerce" in path or "premium-reference" in path:
        return "commerce"
    if "virtual-sande" in path:
        return "virtual_sande"
    if path.startswith("book") or path.startswith("scholar/"):
        return "academic"
    return "technology"

def synthesize(policy, registry, inventory, audit, previous=None, observations=None):
    domains, owners, unassigned, obsolete = validate_policy(policy, registry["modules"])
    tasks = {}
    def add(key, domain, priority, state, explanation, evidence):
        if domain not in domains:
            domain = "governance"
        tid = "WPA-" + fingerprint([key, domain])[:16]
        if tid not in tasks:
            tasks[tid] = {"id": tid, "key": key, "domain": domain, "priority": priority,
                "state": state, "explanation": explanation, "evidence": [],
                "affected_domains": affected(domains, domain),
                "action": "REVIEW_AND_PREPARE_ONLY", "human_gate_required_for_release": True}
        task = tasks[tid]
        for item in evidence:
            if item not in task["evidence"]:
                task["evidence"].append(item)
        if RANK[priority] < RANK[task["priority"]]:
            task["priority"] = priority
            task["state"] = state
        return tid
    for mid in unassigned:
        add("MODULE_UNASSIGNED:"+mid, "governance", "P1", "REVIEW_REQUIRED",
            "New registry entry needs a governed domain assignment.", [{"module":mid}])
    for mid in obsolete:
        add("MODULE_MAPPING_OBSOLETE:"+mid, "governance", "P2", "REVIEW_REQUIRED",
            "Domain assignment has no canonical registry entry; review, do not delete.", [{"module":mid}])
    for item in inventory:
        if item["status"] != "SOURCE_PRESENT":
            add("MISSING_SOURCE:"+str(item["path"]), item.get("domain","governance"),
                "P0" if item.get("mandatory_governance") else "P1", "BLOCKED",
                "Local source unavailable; no live-service failure is inferred.", [item])
    # The child uses state for success and status for errors. Both the
    # process exit and the structured contract must independently pass.
    symbols_report = audit.get("symbols")
    audit_valid = (
        audit.get("engine") == "WPA_SELF_CORRECTION_R01"
        and audit.get("state") == "REVIEW_CANDIDATE"
        and "status" not in audit
        and type(audit.get("audit_returncode")) is int
        and audit["audit_returncode"] == 0
        and not audit.get("protected_failures")
        and isinstance(audit.get("findings"), list)
        and all(type(audit.get(k)) is int and audit[k] > 0 for k in
                ("protected_files_verified", "publication_projections_checked", "active_text_targets"))
        and type(audit.get("repository_candidate_count")) is int
        and audit["repository_candidate_count"] >= 0
        and isinstance(symbols_report, dict)
        and symbols_report.get("status") in
            ("PASS", "CANDIDATES_VERIFIED_IN_COPY", "DEPENDENCY_PENDING")
    )
    if not audit_valid:
        add("EXISTING_AUDIT_BLOCKED", "governance", "P0", "BLOCKED",
            "Existing self-correction audit did not pass; stop candidate release.", 
            [{"source":AUDITOR,"returncode":audit.get("audit_returncode"),"protected_failures":audit.get("protected_failures",[]),"state":audit.get("state"),"status":audit.get("status"),"reason":audit.get("reason"),"symbols":symbols_report}])
    for finding in audit.get("findings",[]) if isinstance(audit.get("findings"), list) else []:
        if not isinstance(finding,dict):
            raise ValueError("Malformed audit finding")
        rule, path = finding.get("rule","UNKNOWN"), finding.get("path","")
        if not isinstance(rule,str) or not isinstance(path,str):
            raise ValueError("Malformed finding identity")
        domain = finding_domain(path,rule)
        # One canonical correction can affect several projections; group them.
        key = rule if rule.startswith("SYMBOLS-") else rule+":"+path
        add(key,domain,"P1","REVIEW_REQUIRED",
            "Observed local inconsistency or scan limitation; evidence review before correction.",[finding])
    if audit.get("repository_candidate_count",0):
        add("CANONICAL_PROJECTION_DRIFT","academic","P1","CANDIDATE_REVIEW",
            "Existing canonical generator detected or prepared projection differences. Review the candidate manifest and rerun domain tests.",
            [{"source":AUDITOR,"candidate_count":audit["repository_candidate_count"]}])
    symbols=symbols_report if isinstance(symbols_report, dict) else {}
    if symbols.get("status") not in ("PASS","CANDIDATES_VERIFIED_IN_COPY"):
        add("SYMBOLS_REGISTER_DEPENDENCY","symbols","P2" if symbols.get("status")=="DEPENDENCY_PENDING" else "P1",
            "DEPENDENCY_PENDING","Factographic register/guard is absent or not verified. Use the reviewed adapter, not unbounded rewriting.",[symbols])
    elif symbols.get("status")=="CANDIDATES_VERIFIED_IN_COPY":
        add("SYMBOLS_PROJECTION_CANDIDATE","symbols","P1","CANDIDATE_REVIEW",
            "Existing factographic guard prepared and rechecked isolated projections.",[symbols])
    for d in domains.values():
        if d["mode"]=="EXTERNAL_ADAPTER_PENDING":
            add("EXTERNAL_ADAPTER:"+d["id"],d["id"],"P2","DEPENDENCY_PENDING",
                "No connected local execution adapter established. Human-provided evidence required.",[])
    if observations is not None:
        for signal in observations['signals']:
            add(signal['key'],signal['domain'],signal['priority'],signal['state'],signal['explanation'],signal['evidence'])
    queue=sorted(tasks.values(),key=lambda t:(RANK[t["priority"]],t["domain"],t["key"]))
    for t in queue:
        t["evidence"].sort(key=fingerprint)
    current={x["id"] for x in queue}
    prior=set()
    if previous is not None:
        if previous.get("algorithm")!=policy["algorithm"] or not isinstance(previous.get("tasks"),list):
            raise ValueError("Incompatible previous report")
        prior={x["id"] for x in previous["tasks"]}
    domain_summary=[]
    for d in domains.values():
        rows=[x for x in inventory if x.get("domain")==d["id"]]
        related=[t["id"] for t in queue if d["id"] in t["affected_domains"]]
        domain_summary.append({"id":d["id"],"name_mk":d["mk"],"mode":d["mode"],
            "registered_modules":sum(owners.get(m["id"])==d["id"] for m in registry["modules"]),
            "local_sources_checked":len(rows),"local_sources_present":sum(x["status"]=="SOURCE_PRESENT" for x in rows),
            "affected_tasks":related,"live_verified":False,
            "state":"REVIEW_REQUIRED" if related else "NO_SELECTED_ISSUE_OBSERVED"})
    output={
        "algorithm":policy["algorithm"],"status":"BLOCKED" if any(t["priority"]=="P0" for t in queue) else "REVIEW_CANDIDATE",
        "authority":"HUMAN_GATE_HOLD","canonical_module_count":len(registry["modules"]),
        "mapped_modules":len(registry["modules"])-len(unassigned),"domain_count":len(domains),
        "protected_files_verified":audit.get("protected_files_verified"),
        "publication_projections_checked":audit.get("publication_projections_checked"),
        "audit_scope_targets":audit.get("active_text_targets"),"inventory":inventory,
        "domains":domain_summary,"tasks":queue,
        "task_counts":{p:sum(t["priority"]==p for t in queue) for p in RANK},
        "comparison":{"baseline_provided":previous is not None,
            "new":sorted(current-prior) if previous is not None else [],
            "persisting":sorted(current&prior),"not_observed_this_cycle":sorted(prior-current),
            "automatically_resolved":[]},
        "existing_audit":audit,"proactive_local_observations":observations,"governance":{k:False for k in DENY},
        "limitations":["Source presence is not service health or deployment.",
            "Only existing validators and selected local signals are executed.",
            "Cross-domain impact is a conservative declared dependency, not proof of a defect in every consumer.",
            "No semantic factual adjudication, automatic document/media/code rewrite or independent external source monitoring.",
            "No automatic closure, doctrine change, release, payment or new provider activation."]}
    output["report_sha256"]=fingerprint(output)
    return output

def collect_inventory(root,policy,registry):
    domains, owners, _, _=validate_policy(policy,registry["modules"])
    inventory=[]
    for module in sorted(registry["modules"],key=lambda x:x["id"]):
        r=path_record(root,module["path"])
        r.update(module=module["id"],domain=owners.get(module["id"],"governance"),
                 declared_status=module.get("status"),declared_status_is_live_evidence=False)
        inventory.append(r)
    for d in domains.values():
        for rel in sorted(set(d["anchors"])):
            r=path_record(root,rel)
            r.update(domain=d["id"],mandatory_governance=rel in policy["governance_sources"])
            inventory.append(r)
    return sorted(inventory,key=lambda x:(x.get("domain",""),str(x["path"]),x.get("module","")))

def reject_duplicate_keys(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError("Duplicate audit JSON key: " + key)
        result[key] = value
    return result

def run_audit(root,prepare):
    command=[sys.executable,"-B",str(checked_path(root,AUDITOR)),"--root",str(root)]
    if prepare is not None:
        command += ["--prepare",str(prepare)]
    result=subprocess.run(command,cwd=root,capture_output=True,text=True,timeout=180)
    try:
        report=json.loads(result.stdout, object_pairs_hook=reject_duplicate_keys)
        if not isinstance(report,dict):
            raise ValueError("Audit response is not an object")
    except (ValueError,TypeError):
        report={"status":"BLOCKED","reason":"Existing audit returned invalid structured output"}
    # A child must not supply the parent-owned process result.
    if "audit_returncode" in report:
        report={"status":"BLOCKED","reason":"Child supplied reserved audit_returncode"}
    report["audit_returncode"]=result.returncode
    return report

def main(argv=None):
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--prepare",type=Path,help="Separate new candidate directory for existing self-correction engine")
    p.add_argument("--previous",type=Path,help="Previous local synthesis report; compare without automatic closure")
    p.add_argument("--report",type=Path,help="New report path outside repository")
    a=p.parse_args(argv)
    try:
        root=a.root.resolve(strict=True)
        policy=read_json(root,POLICY); registry=read_json(root,REGISTRY)
        inventory=collect_inventory(root,policy,registry)
        previous=json.loads(a.previous.read_text(encoding="utf-8")) if a.previous else None
        # No preparation if governance or graph source dependencies are missing.
        validate_policy(policy,registry["modules"])
        if a.prepare and any(x.get("mandatory_governance") and x["status"]!="SOURCE_PRESENT" for x in inventory):
            raise ValueError("Cannot prepare with missing governance sources")
        prepare=reserve_output(root,a.prepare) if a.prepare else None
        report_path=reserve_output(root,a.report) if a.report else None
        if prepare and report_path and report_path.is_relative_to(prepare):
            raise ValueError("Report and candidate package must have independent output paths")
        audit=run_audit(root,prepare)
        observations=collect_proactive_observations(root)
        report=synthesize(policy,registry,inventory,audit,previous,observations)
        if report_path:
            with report_path.open("xb") as f: f.write(dump(report))
        # Compact machine-readable summary in CI; detailed local report optional.
        print(dump({k:report[k] for k in ("algorithm","status","authority","canonical_module_count","mapped_modules","domain_count","protected_files_verified","publication_projections_checked","audit_scope_targets","task_counts","tasks","comparison","proactive_local_observations","report_sha256","limitations")}).decode(),end="")
        return int(report["status"]=="BLOCKED")
    except (OSError,ValueError,KeyError,TypeError,subprocess.SubprocessError) as exc:
        print(dump({"status":"BLOCKED","reason":str(exc)}).decode(),end="")
        return 1

if __name__=="__main__":
    raise SystemExit(main())
