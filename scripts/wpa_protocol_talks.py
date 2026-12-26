"""Protocol Talks: a local evidence-bound editorial preparation motor, never a recording service."""
from datetime import datetime, timedelta
import hashlib
import json
from urllib.parse import urlsplit

PROGRAMME_ID = "WPA-PROTOCOL-TALKS-v1"
ROLES = {
    "protokolka": ("WPA-PROTOCOLKA-ID-v1.0", "Дипломатка"),
    "diplomat": ("WPA-DIPLOMAT-ID-v1.0", "Дипломат"),
}
AUTHORITY = {
    "human_gate": "PENDING", "automatic_publication": False,
    "automatic_recording": False, "automatic_guest_contact": False,
    "automatic_commercial_activation": False, "provider_calls": 0,
}
def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, ensure_ascii=False,
                                    separators=(",", ":")).encode()).hexdigest()

def date(value):
    try:
        t = datetime.fromisoformat(value.replace("Z", "+00:00"))
        return t if t.tzinfo else None
    except (AttributeError, ValueError, TypeError):
        return None

def source_ok(row, now):
    try:
        url = urlsplit(row["original_url"])
        published = date(row["published_at"])
        return (row["domain"] in ("protocol", "diplomacy") and
                url.scheme == "https" and bool(url.hostname) and not url.username and not url.password
                and published is not None and now-timedelta(hours=48) <= published <= now
                and bool(row["title"].strip()) and bool(row["source"].strip()))
    except (ValueError, KeyError, TypeError, AttributeError):
        return False

def prepare(rows, now, snapshot, fixture, programmes, presenters):
    cfg=programmes["programmes"]["wpa_protocol_talks"]
    if cfg["programme_id"] != PROGRAMME_ID or cfg["human_gate"] != "REQUIRED_BEFORE_RECORDING_OR_EXTERNAL_PUBLICATION":
        raise ValueError("programme authority changed")
    if presenters["policy"]["fictional_characters_only"] is not True or presenters["policy"]["human_gate_required"] is not True:
        raise ValueError("presenter authority changed")
    hosts=[]
    for k,(identity,alias) in ROLES.items():
        c=presenters["characters"][k]
        if (c["identity_id"],c["public_program_alias"]) != (identity,alias):
            raise ValueError("presenter identity drift")
        hosts.append({"identity_id":identity,"alias":alias,"fictional_ai":True})
    selected=[]; seen=set()
    # Preserve the Daily Brief ranking; no new retrieval and no title duplication.
    for row in rows:
        if not source_ok(row,now) or row["original_url"] in seen: continue
        seen.add(row["original_url"])
        selected.append({k:row[k] for k in ("title","original_url","source","published_at","domain","verification_status")})
        if len(selected)==3: break
    base={"schema":"wpa-protocol-talks-review/1","programme_id":PROGRAMME_ID,
          "title":"WPA Protocol Talks","language":"mk","input_sha256":snapshot,
          "input_kind":"SYNTHETIC_FIXTURE_NOT_NEWS" if fixture else "SOURCE_ATTRIBUTED_CANDIDATES_NOT_VERIFIED",
          "as_of":now.isoformat(),"presenters":hosts,"guest_mode":"HOSTS_ONLY",
          "guest_status":"HOLD_NO_CONSENT_OR_INVITATION","source_candidates":selected,
          "actual_runtime_minutes":None,"actual_revenue":None,"actual_cost":None,
          **AUTHORITY}
    if not selected:
        return {**base,"status":"HOLD_NO_RELEVANT_SOURCE","rundown":[],"next_steps":["Побарај релевантен извор преку Daily Brief; не повторувај стара епизода."]}
    # Questions only: external headlines are evidence candidates, not spoken assertions.
    rundown=[
        {"segment":"open","speaker":"Дипломатка","text":"Добредојдовте во WPA Protocol Talks. Ова е уреднички нацрт со два виртуелни водители."},
        {"segment":"research_question","speaker":"Дипломат","text":"Кој протоколарен принцип е релевантен за темата и кои факти треба да се проверат?","candidate_index":0},
    ]
    for i,row in enumerate(selected):
        rundown.extend([
            {"segment":"source_check","speaker":"Дипломатка","candidate_index":i,"text":"Што навистина потврдува оригиналниот извор? Кои се неговите ограничувања?"},
            {"segment":"discussion","speaker":"Дипломат","candidate_index":i,"text":"Како би се применил протоколот во институционалната практика? Кои алтернативни толкувања се можни?"},
        ])
    rundown.append({"segment":"close","speaker":"Дипломатка","text":"Заклучокот и практичните препораки се внесуваат по проверка на изворите и авторско одобрување."})
    review={**base,"status":"HOLD_SOURCE_AND_AUTHORIAL_REVIEW","rundown":rundown,
            "pilot_topic_candidate":selected[0]["title"],
            "guest_questions":["Кој дел од протоколот е најчесто погрешно разбран?","Кој практичен пример можете да го споделите со дозвола?","Кои извори би ги препорачале?"],
            "clips":[{"candidate_index":i,"status":"HOLD_SCRIPT_AND_RIGHTS","format":"вертикален краток извадок"} for i in range(len(selected))],
            "next_steps":["Провери оригинални извори и право за употреба.","Авторски прошири ја дискусијата; не измислувај изјави или гости.","Human Gate за точен текст, јазик, глас, визуелни права и согласност.","Одделна дозвола за снимање и објавување."]}
    return {**review,"review_sha256":digest(review)}
