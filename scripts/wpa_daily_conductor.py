#!/usr/bin/env python3
"""WPA AI-Native R01: bounded daily review-pack conductor, not a release engine."""
import argparse
import hashlib
import json
import re
import tempfile
from datetime import datetime, timezone, timedelta
from pathlib import Path
from types import SimpleNamespace
from urllib.request import Request, build_opener, HTTPRedirectHandler
from urllib.parse import urlsplit
from zoneinfo import ZoneInfo

import generate_wpa_institute_daily as daily
import wpa_source_registry_bridge as registry_bridge
import wpa_r03_review as r03
import wpa_r04_review as r04
import wpa_protocol_talks as talks
import generate_wpa_media_programmes as media
from wpa_news_editorial_qc import inspect
from wpa_news_release import validate_pack

ROOT = Path(__file__).resolve().parents[1]
TZ = ZoneInfo("Europe/Skopje")
MAX_BYTES = 6_000_000
DOMAINS = (*daily.DOMAINS, daily.AI_DOMAIN)
ENDPOINT = daily.API_DEFAULT + "/api/v1/live?limit=120"
AUTHORITY = {"human_gate": "PENDING", "automatic_publication": False,
             "canonical_writes": False, "paid_provider_calls": False,
             "automatic_recording": False, "automatic_commercial_activation": False}
VATICAN = re.compile(r"\b(?:vatican|holy see|santa sede|vaticano|saint siège|papal|pontifical)\b|ватикан|светата столица", re.I)
CEREMONY = re.compile(r"protocol|ceremon|credential|audience|ambassador|diplomat|state visit|протокол|церемон|акредитив|аудиенц|амбасад|дипломат", re.I)
MK = dict(zip(DOMAINS, ("Протокол", "Дипломатија", "Односи со јавноста", "Безбедност", "Комуникологија", "Вештачка интелигенција")))
EN = dict(zip(DOMAINS, ("Protocol", "Diplomacy", "Public Relations", "Security", "Communicology", "Artificial Intelligence")))


def bytes_json(obj):
    return (json.dumps(obj, ensure_ascii=False, sort_keys=True, indent=2, allow_nan=False) + "\n").encode()


def hash_bytes(raw):
    return hashlib.sha256(raw).hexdigest()


def strict_load(raw):
    def pairs(items):
        d = {}
        for k, v in items:
            if k in d:
                raise ValueError("duplicate JSON key")
            d[k] = v
        return d
    if len(raw) > MAX_BYTES:
        raise ValueError("oversize input")
    return json.loads(raw, object_pairs_hook=pairs,
                      parse_constant=lambda _: (_ for _ in ()).throw(ValueError("nonfinite number")))


class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
        raise ValueError("redirect denied")


def fetch():
    req = Request(ENDPOINT, headers={"Accept":"application/json", "Origin":daily.ORIGIN,
                                      "User-Agent":"WPA-AI-Native-R01"})
    with build_opener(NoRedirect()).open(req, timeout=25) as response:
        if response.status != 200:
            raise ValueError("upstream HTTP error")
        return response.read(MAX_BYTES + 1)


def args():
    return SimpleNamespace(api_root=daily.API_DEFAULT, fixture=None, limit=120,
                           max_age_hours=48, max_api_age_hours=8, min_relevance=65,
                           min_confidence=65, max_items=10, min_items=3,
                           min_domains=2, include_ai=True)


def source_candidate(x, now):
    if not isinstance(x, dict):
        return False
    p = daily.dt(x.get("published_at"))
    url = daily.canon(x.get("original_url"))
    if not p or not url or p > now or now-p > timedelta(hours=48):
        return False
    s = urlsplit(url)
    # The URLs are citation data only. Never dereference them in this engine.
    if s.scheme != "https" or not s.hostname or s.port is not None:
        return False
    if not all(isinstance(x.get(k), str) and 0 < len(x[k].strip()) <= 1500
               for k in ("title","source")):
        return False
    if not isinstance(x.get("summary", ""), str) or len(x.get("summary", "")) > 5000:
        return False
    if not isinstance(x.get("signals", []), list) or len(x.get("signals", [])) > 30:
        return False
    if any(not isinstance(t,str) for t in x.get("signals",[])):
        return False
    return True


def registry_summary(root):
    result = {}
    for name, path, field in (
        ("aggregator_catalog","media/data/source-catalog.json","sources"),
        ("rss_historical","data/wpa-rss-source-registry-v1.json","records"),
        ("institutional","data/institutional-knowledge/source-registry.json","entries"),
        ("functional","data/wpa-institute-functional-registry.json","operational_sections"),
        ("connected_vessels","data/wpa-connected-vessels-system.json","vessels")):
        try:
            raw = (root/path).read_bytes()
            obj = strict_load(raw)
            rows = obj[field]
            if not isinstance(rows,list) or not all(isinstance(x,dict) for x in rows):
                raise ValueError("registry entries malformed")
            result[name] = {"path":path,"sha256":hash_bytes(raw),"records":len(rows),
                            "declared_active":sum(x.get("active") is True for x in rows),
                            "status":"INVENTORIED_NOT_LIVE_VERIFIED"}
            if name=="aggregator_catalog":
                result[name]["six_discipline_scope_matches"]=set(obj.get("scope_lock",[]))==set(DOMAINS)
                result[name]["declared_source_status_counts"]={k:sum(x.get("status")==k for x in rows) for k in sorted({str(x.get("status")) for x in rows})}
                result[name]["vatican_named_entries"]=sum(bool(VATICAN.search(str(x.get("name",""))+" "+str(x.get("official_url","")))) for x in rows)
        except (OSError, ValueError, KeyError, TypeError):
            result[name] = {"path":path,"status":"HOLD_REGISTRY_MISSING_OR_INVALID"}
    return result


def evidence_row(x):
    return {k:x[k] for k in ("title","source","original_url","published_at","domain",
                             "verification_status","source_family","score")}


def pilot(rows):
    matches = [x for x in rows if VATICAN.search(x["title"]+" "+x["source"]) and CEREMONY.search(x["title"])]
    return {"title_mk":"Ватикански протокол", "title_en":"Vatican Protocol",
            "reference":"WPA-WP-011 (existing work; current manuscript not inspected)",
            "status":"CANDIDATE_NEEDS_VERIFICATION" if matches else "HOLD_NO_MATCHING_FRESH_EVIDENCE",
            "research_question_mk":"Како јавните документи го поткрепуваат дипломатскиот и церемонијалниот протокол на Светата столица?",
            "research_question_en":"How do public documents support the diplomatic and ceremonial protocol of the Holy See?",
            "source_candidates":matches, "machine_finding":"Keyword match only; not a verified event or V-PSPI measurement.",
            "next_step":"Провери оригинални документи, датум, контекст и права; спореди со канонскиот WPA-WP-011.",
            **AUTHORITY}


def verify_saved(path, expected_identity):
    try:
        m = strict_load((path/"manifest.json").read_bytes())
        if m["run_id"] != expected_identity or any(m["authority"].get(k)!=v for k,v in AUTHORITY.items()):
            raise ValueError("manifest mismatch")
        files = m["files"]
        if set(files) != {str(x.relative_to(path)) for x in path.rglob("*") if x.is_file() and x.name!="manifest.json"}:
            raise ValueError("file inventory mismatch")
        for rel, sha in files.items():
            f = path/rel
            if not f.resolve().is_relative_to(path.resolve()) or hash_bytes(f.read_bytes())!=sha:
                raise ValueError("file integrity mismatch")
    except (OSError, ValueError, KeyError, TypeError):
        raise ValueError("existing pack integrity failed; preserve prior pack and review")
    return m


def run(raw, now, root, output, fixture=False, weekly=False):
    if now.tzinfo is None:
        raise ValueError("aware time required")
    day=now.astimezone(TZ).date().isoformat()
    week=weekly or now.astimezone(TZ).weekday()==6
    snapshot=hash_bytes(raw)
    # Exact replay is deterministic for the same timestamp, input, mode and code versions.
    engine_paths=("scripts/wpa_protocol_talks.py","scripts/wpa_r03_review.py","scripts/wpa_sublimate_daily_review.mjs","scripts/wpa_news_recording.py",
                  "media/data/language-audio-policy.json","workers/wpa-sublimate-engine-v0.3.0/wpa-sublimate-engine-v0.3.0.tar.gz.b64","workers/wpa-sublimate-engine-v0.3.0/extract-bundle.mjs",
                  "scripts/wpa_daily_conductor.py","scripts/wpa_source_registry_bridge.py",registry_bridge.OVERLAY,"scripts/generate_wpa_institute_daily.py",
                  "scripts/generate_wpa_media_programmes.py","scripts/wpa_news_editorial_qc.py",
                  "scripts/wpa_news_release.py","media/data/programmes.json","media/data/presenters.json",
                  "media/data/audio-identity.json","tools/data/daily-protocol-minute-30-days.json",
                  "media/data/source-catalog.json","data/wpa-rss-source-registry-v1.json","data/institutional-knowledge/source-registry.json",
                  "data/wpa-institute-functional-registry.json","data/wpa-connected-vessels-system.json")
    engine_paths+=("workers/wpa-sublimate-engine-v0.3.0/package-manifest.json",
                  "scripts/wpa_r04_review.py","scripts/wpa_r04_radar.mjs","scripts/wpa_value_loop.py",
                  "scripts/wpa_positive_synthesis.py","scripts/wpa_institutional_synthesis.py","scripts/wpa_self_correction.py",
                  "scripts/wpa_proactive_observations.py","social-studio/planner/radar.mjs","data/wpa-value-loop-r01.json",
                  "data/wpa-synthesis-loop-policy.json","data/wpa-human-gate-policy.json","data/wpa-end-to-end-institutional-state-machine.json",
                  "scripts/wpa-commerce-config.js","products/wpa-protocol-briefing-kit/R01.md")
    engine_paths+=("data/bibliography-public.json","journal/index.html","wpa-protocol-stress-test.html",
                  "media/news/index.html","virtual-sande-ai.html","audio-media-engine.html","protocolometry-center.html",
                  "opc2027/index.html","tools/product-factory.html","tools/eu-application-factory.html")
    engine_paths+=tuple(str(p.relative_to(root)) for p in sorted((root/"workers/wpa-sublimate-engine-v0.3.0/extracted/wpa-sublimate-engine").rglob("*")) if p.is_file())
    engines={p:hash_bytes((root/p).read_bytes()) if (root/p).is_file() else None for p in engine_paths}
    identity=hash_bytes(bytes_json([snapshot, now.isoformat(), fixture, week, engines]))
    output.mkdir(parents=True,exist_ok=True)
    dest=output/(day+"-"+identity[:20])
    if dest.exists():
        return verify_saved(dest,identity)
    with tempfile.TemporaryDirectory(dir=output,prefix=".staging-") as tmp:
        stage=Path(tmp)/"pack"
        stage.mkdir()
        def put(name,obj):
            p=stage/name
            p.parent.mkdir(parents=True,exist_ok=True)
            p.write_bytes(bytes_json(obj) if not isinstance(obj,str) else obj.encode())
        states={}
        rows=[]
        registries=registry_summary(root)
        put("source-registry-audit.json",registries)
        try:
            packet=strict_load(raw)
            if not isinstance(packet,dict) or not isinstance(packet.get("items"),list) or len(packet["items"])>120:
                raise ValueError("invalid packet shape")
            g=daily.dt(packet.get("generated_at"))
            if not g or g>now or now-g>timedelta(hours=8):
                raise ValueError("invalid, stale or future packet")
            valid=[x for x in packet["items"] if source_candidate(x,now)]
            a=args()
            product=daily.product(packet,daily.build({**packet,"items":valid},a,now),a,now)
            if set(product["automation"]["domain_counts"])!=set(DOMAINS):
                raise ValueError("discipline coverage schema mismatch")
            rows=[evidence_row(x) for x in product["items"]]
            if len({daily.canon(x["original_url"]) for x in rows})!=len(rows):
                raise ValueError("duplicate evidence identity")
            put("daily-brief/product.json",product)
            put("daily-brief/brief.md",daily.md(product))
            put("daily-brief/brief.html",daily.page(product))
            states["journal_live"]={"status":"ATTRIBUTED_PACKET_ACCEPTED","input_count":len(packet["items"]),"shape_valid":len(valid),
                                    "eligible_unique":product["automation"]["eligible_items"],"selected":len(rows)}
            states["daily_brief"]={"status":"DRAFT_HUMAN_GATE","coverage":product["automation"]["domain_counts"],"missing_disciplines":[d for d in DOMAINS if not product["automation"]["domain_counts"][d]]}
            try:
                context=media.load_context(root)
                pack=media.build_daily_pack(product,*context,now)
                validate_pack(pack,day)
                qc=inspect(pack,day)
                put("news/editorial-qc.json",qc)
                # A rejected script is retained as an explicitly non-release diagnostic.
                put("news/review-draft.json",pack)
                put("news/teleprompter-draft.md",media.daily_markdown(pack))
                put("news/captions-draft.vtt",media.vtt(pack["script_lines"]))
                states["news"]={"status":"REVIEW_ONLY_"+qc["status"],"voice":"HOLD","render":"HOLD"}
            except (ValueError, OSError, KeyError, TypeError, RuntimeError, AssertionError):
                states["news"]={"status":"HOLD_GENERATOR_OR_VALIDATION_FAILURE","voice":"HOLD","render":"HOLD"}
            if week:
                try:
                    context=media.load_context(root)
                    ep=media.build_weekly_pack(product,*context,now)
                    b=ep["boundaries"]
                    if b["automatic_external_publication"] is not False or b["human_gate_required_before_recording_or_release"] is not True or b["final_24_30_minute_script_requires_human_editorial_expansion"] is not True:
                        raise ValueError("TV boundary")
                    put("protocol-tv/episode-master.json",ep)
                    put("protocol-tv/episode-master.md",media.weekly_markdown(ep))
                    put("protocol-tv/captions-skeleton.vtt",media.vtt([x for seg in ep["segments"] for x in seg["script"]]))
                    states["protocol_tv"]={"status":"DRAFT_HUMAN_AUTHORIAL_EXPANSION","voice":"HOLD","render":"HOLD"}
                except (ValueError, OSError, KeyError, TypeError, RuntimeError, AssertionError):
                    states["protocol_tv"]={"status":"HOLD_GENERATOR_OR_VALIDATION_FAILURE"}
            else:
                states["protocol_tv"]={"status":"NOT_DUE_SUNDAY"}
        except (ValueError, OSError, KeyError, TypeError, RuntimeError, AssertionError):
            states["journal_live"]={"status":"HOLD_INVALID_STALE_OR_INSUFFICIENT_EVIDENCE"}
            states["daily_brief"]={"status":"HOLD"}
            states["news"]={"status":"HOLD_UPSTREAM"}
            states["protocol_tv"]={"status":"HOLD_UPSTREAM"}
        try:
            source_map, invalid_roots, overlay=registry_bridge.load_sources(root,strict_load)
            reconciliation=registry_bridge.reconcile(rows,source_map)
            archival=registry_bridge.archived_cases(overlay,now)
            put("source-origin-reconciliation.json",{"items":reconciliation,"unmatchable_registry_roots":invalid_roots,
                "scope":"Exact HTTPS host/path reconciliation only; no activation or article verification.",**AUTHORITY})
            put("vatican/archival-research.json",{"items":archival,"status":"ARCHIVE_ONLY",**AUTHORITY})
            states["source_reconciliation"]={"status":"REVIEW_ONLY","matched":sum(x["status"]=="ORIGIN_SCOPE_MATCH" for x in reconciliation),
                "needs_review":sum(x["status"]!="ORIGIN_SCOPE_MATCH" or x["title_collision_urls"]!=[] for x in reconciliation),
                "archival_cases":len(archival)}
        except (OSError, ValueError, KeyError, TypeError):
            reconciliation=[]
            states["source_reconciliation"]={"status":"HOLD_REGISTRY_OR_ARCHIVE_INVALID"}
        evidence_by_url={x["original_url"]:x for x in reconciliation}
        if rows:
            cards=[{**x,"discipline_mk":MK[x["domain"]],"discipline_en":EN[x["domain"]],"source_origin":evidence_by_url.get(x["original_url"],{"status":"HOLD_NO_RECONCILIATION","article_verified":False}),
                    "machine_finding":"source-attributed candidate; no independent verification",
                    "next_step_mk":"Провери оригинален извор и одобри авторска интерпретација.",
                    "next_step_en":"Verify the original source and review authorial interpretation."} for x in rows]
            put("journal/editorial-candidates.json",{"items":cards,**AUTHORITY})
            put("virtual-sande/evidence-handoff.json",{"schema":"wpa-evidence-handoff/1.0","items":cards,
                  "scope":"Reference packet only; no automatic ingestion, voice or multimodal inference.",
                  "input_sha256":snapshot,**AUTHORITY})
        put("vatican/pilot.json",pilot(rows))
        states.update({
            "global_aggregator":{"status":"JOURNAL_LIVE_INPUT_ONLY_NOT_SEPARATELY_TESTED","catalog":registries["aggregator_catalog"]},
            "journal":{"status":"DRAFT_CANDIDATES" if rows else "HOLD_UPSTREAM"},
            "virtual_sande":{"status":"EVIDENCE_HANDOFF_ONLY" if rows else "HOLD_UPSTREAM","live_adapter":"NOT_TESTED"},
            "sublimate":{"status":"HOLD_AUTHENTICATED_RUNTIME_NOT_VERIFIED","next":"Review #863; test protected endpoint separately."},
            "social_radar":{"status":"HOLD_NO_VERIFIED_METRICS_INPUT","next":"Use existing R01 operator evidence; no scraping or auto-promotion."},
            "value_loop":{"status":"HOLD_NO_VERIFIED_COST_OR_REVENUE","paid_provider_requests":0,
                          "note":"No invented income; compute/hosting and operator time costs not measured."}
        })
        if rows:
            states.update(r03.review(stage,root,product,now,snapshot,fixture,put))
        # The existing R05 review queue and R04 inventory carry Protocol Talks.
        try:
            if not rows:
                states["protocol_talks"]={"status":"HOLD_UPSTREAM","recording":"HOLD","provider_calls":0}
            else:
                plan=talks.prepare(rows,now,snapshot,fixture,
                    strict_load((root/"media/data/programmes.json").read_bytes()),
                    strict_load((root/"media/data/presenters.json").read_bytes()))
                put("protocol-talks/review-plan.json",plan)
                states["protocol_talks"]={"status":plan["status"],"candidate_count":len(plan["source_candidates"]),
                    "guest":plan["guest_status"],"recording":"HOLD","provider_calls":0}
        except (OSError,ValueError,TypeError,KeyError,AssertionError):
            states["protocol_talks"]={"status":"HOLD_INVALID_INPUT","recording":"HOLD","provider_calls":0}
        states.update(r04.daily(stage,root,states,rows,fixture,put))
        put("agent-queue.json",{"tasks":[{"agent":k,"result":v,"decision_authority":"HUMAN_GATE_ONLY"} for k,v in states.items()],
              "proactive_rule":"Failed or missing evidence becomes a review task; never fabricate a product.",**AUTHORITY})
        manifest={"schema":"wpa-ai-native-conductor/1.1","run_id":identity,"date":day,"generated_at":now.isoformat(),
                  "input_kind":"SYNTHETIC_FIXTURE_NOT_NEWS" if fixture else "PUBLIC_JOURNAL_LIVE_UNVERIFIED_ATTRIBUTION",
                  "input_sha256":snapshot,"source_endpoint":None if fixture else ENDPOINT,"engine_sha256":engines,
                  "status":"DRAFT_REVIEW_PACK" if rows else "HOLD_NO_DAILY_PRODUCT","authority":AUTHORITY,"stages":states,
                  "files":{str(p.relative_to(stage)):hash_bytes(p.read_bytes()) for p in sorted(stage.rglob("*")) if p.is_file()}}
        put("manifest.json",manifest)
        stage.rename(dest)
    return verify_saved(dest,identity)


def main():
    p=argparse.ArgumentParser()
    p.add_argument("--fixture",type=Path)
    p.add_argument("--fixture-time", help="ISO timestamp; only with fixture")
    p.add_argument("--weekly-preview",action="store_true")
    opts=p.parse_args()
    if opts.fixture_time and not opts.fixture:
        p.error("fixture time requires fixture")
    now=datetime.fromisoformat(opts.fixture_time) if opts.fixture_time else datetime.now(timezone.utc)
    try:
        if opts.fixture:
            with opts.fixture.open("rb") as f: raw=f.read(MAX_BYTES+1)
        else: raw=fetch()
    except (OSError,ValueError):
        # The empty input is an explicit HOLD receipt rather than stale substitution.
        raw=b'{}'
    manifest=run(raw,now,ROOT,ROOT/".wpa-ai-native-review",bool(opts.fixture),opts.weekly_preview)
    print(json.dumps(manifest,ensure_ascii=False,indent=2))
    return 0 if manifest["status"]=="DRAFT_REVIEW_PACK" else 2

if __name__=="__main__":
    raise SystemExit(main())
