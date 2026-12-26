"""R03 local product bridges. No external providers, recording or publication."""
import hashlib
import json
import subprocess
from wpa_news_recording import plan_for

ROLES={"female":("WPA-PROTOCOLKA-ID-v1.0","Дипломатка"),"male":("WPA-DIPLOMAT-ID-v1.0","Дипломат")}
SEGMENTS=["open","protocol_clinic","diplomatic_minute","flag_check","security_ceremony","public_image","close"]
BOUNDARY={"human_gate":"PENDING","automatic_publication":False,"automatic_recording":False,"provider_calls":0}

def sha(raw):
    return hashlib.sha256(raw).hexdigest()

def sublimate(root, product, now, snapshot, fixture):
    bundle=root/"workers/wpa-sublimate-engine-v0.3.0"
    manifest=json.loads((bundle/"package-manifest.json").read_bytes())
    if manifest["version"]!="0.3.1": raise ValueError("unexpected engine version")
    for item in manifest["files"]:
        target=bundle/"extracted/wpa-sublimate-engine"/item["path"]
        if not target.resolve().is_relative_to((bundle/"extracted/wpa-sublimate-engine").resolve()) or sha(target.read_bytes())!=item["sha256"]:
            raise ValueError("extracted source integrity mismatch")
    request={"items":product["items"],"generated_at":product["canonical_input"]["packet_generated_at"],
             "as_of":now.isoformat(),"input_sha256":snapshot,"fixture":fixture}
    run=subprocess.run(["node",str(root/"scripts/wpa_sublimate_daily_review.mjs")],
                       input=json.dumps(request,ensure_ascii=False),text=True,capture_output=True,timeout=20,check=True)
    result=json.loads(run.stdout)
    if result["input_sha256"]!=snapshot or result["human_gate"]!="PENDING" or result["automatic_publication"] is not False:
        raise ValueError("Sublimate review boundary")
    return result

def news_plan(raw, now, policy):
    if policy["no_silent_fallback"] is not True or policy["master_language"]!="mk":
        raise ValueError("language policy changed")
    result=plan_for(raw,now)
    return {**result,"voice_status":policy["languages"]["mk"]["voice_status"],
            "audio_status":"HOLD_EXACT_SCRIPT_AND_CONSENTED_VOICES_REQUIRED",
            "other_languages":"HOLD_LANGUAGE_SPECIFIC_SCRIPT_AND_VOICE_QA",**BOUNDARY}

def television(raw, now, product, policy):
    ep=json.loads(raw)
    if ep["schema"]!="wpa-protocol-tv-production-pack/1.0" or ep["programme_id"]!="WPA-PROTOCOL-TV-v1":
        raise ValueError("episode identity mismatch")
    if ep["episode_date"]!=product["product_date"] or ep["canonical_input"]!=product["canonical_input"]:
        raise ValueError("episode source/date mismatch")
    for key,(identity,alias) in ROLES.items():
        if ep["presenters"][key]["identity_id"]!=identity or ep["presenters"][key]["public_alias"]!=alias:
            raise ValueError("identity mismatch")
    if [s["id"] for s in ep["segments"]]!=SEGMENTS or not ep["boundaries"]["final_24_30_minute_script_requires_human_editorial_expansion"] or ep["boundaries"]["automatic_external_publication"] is not False or not ep["boundaries"]["human_gate_required_before_recording_or_release"]:
        raise ValueError("episode boundaries")
    allowed={r["original_url"] for r in product["items"]}
    lines=[]
    for segment in ep["segments"]:
        evidence={x["url"]:x["source"] for x in segment.get("source_map",[])}
        urls=set(evidence)
        if not urls<=allowed: raise ValueError("segment source absent")
        for item in segment["script"]:
            if item["speaker"] not in {r[1] for r in ROLES.values()}: raise ValueError("unknown speaker")
            if item["kind"] not in ("speech","source_report","wpa_analysis"): raise ValueError("unknown line kind")
            if item["kind"] in ("source_report","wpa_analysis") and (item.get("source_url") not in urls or item.get("source")!=evidence[item["source_url"]]):
                raise ValueError("untraceable line")
            if not isinstance(item["text"],str) or not item["text"].strip(): raise ValueError("empty text")
            lines.append({"segment":segment["id"],"speaker":item["speaker"],"text_sha256":sha(item["text"].encode()),"source_url":item.get("source_url")})
    if policy["no_silent_fallback"] is not True: raise ValueError("fallback not permitted")
    return {"schema":"wpa-tv-render-review/1.0","episode_sha256":sha(raw),"language":"mk",
            "voice_status":policy["languages"]["mk"]["voice_status"],"lines":lines,
            "status":"HOLD_AUTHORIAL_EXPANSION_AND_VOICE_RIGHTS","target_minutes":[24,30],
            "current_estimate":ep["current_script_runtime_estimate_minutes"],**BOUNDARY}

def review(stage, root, product, now, snapshot, fixture, put):
    states={}
    try:
        result=sublimate(root,product,now,snapshot,fixture)
        put("sublimate/review.json",result)
        states["sublimate"]={"status":"LOCAL_RULE_BASED_DRAFT","runtime":"PROTECTED_WORKER_NOT_TESTED",
            "discipline_drafts":sum(x["status"]=="DRAFT_HUMAN_GATE" for x in result["results"])}
    except (OSError,ValueError,subprocess.SubprocessError,KeyError,TypeError):
        states["sublimate"]={"status":"HOLD_LOCAL_ENGINE_OR_INPUT","runtime":"PROTECTED_WORKER_NOT_TESTED"}
    for name,rel,fn in (("news_recording","news/review-draft.json",news_plan),("protocol_tv_render","protocol-tv/episode-master.json",television)):
        if not (stage/rel).is_file():
            states[name]={"status":"HOLD_NO_INPUT"};continue
        try:
            policy=json.loads((root/"media/data/language-audio-policy.json").read_bytes())
            raw=(stage/rel).read_bytes()
            result=fn(raw,now,policy) if name=="news_recording" else fn(raw,now,product,policy)
            put(name+"/review-plan.json",result)
            states[name]={"status":result["status"],"voice":"HOLD","render":"HOLD"}
        except (OSError,ValueError,KeyError,TypeError,RuntimeError,AssertionError):
            states[name]={"status":"HOLD_INVALID_INPUT","voice":"HOLD","render":"HOLD"}
    return states
