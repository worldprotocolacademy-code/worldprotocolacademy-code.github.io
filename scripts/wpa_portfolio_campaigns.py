#!/usr/bin/env python3
"""WPA portfolio campaign planner: public catalogue in, review-only campaign drafts out.
Uses only local source files; no posting, messages, payment, external requests or tracking.
Run: python3 scripts/wpa_portfolio_campaigns.py --output /tmp/wpa-portfolio.json
     python3 scripts/wpa_portfolio_campaigns.py --self-test
"""
import argparse
import json
import re
from pathlib import Path
from urllib.parse import urlencode, urlsplit, urlunsplit
from wpa_discoverability import ROOT, catalog_links, valid_record_destination

CHANNELS = ("linkedin", "facebook", "instagram", "youtube", "tiktok", "x")
BOOKS = {"Monograph", "Handbook", "Textbook", "Casebook"}
# Editorial sequence is a proposal, not a popularity prediction.
# Explicit hooks describe questions, never unverified conclusions.
PRIORITY = {
    "PN-004": (1, "Кому му припаѓа победничкиот кадар?", "Who should be at the centre of the victory frame?", "sports management / sports diplomacy"),
    "AC-006": (2, "Како правилно се истакнуваат државните симболи?", "How should state symbols be displayed?", "event organisers / protocol officers"),
    "AC-027": (3, "Зошто знамето не е декорација?", "Why is a flag more than decoration?", "protocol officers / public communication"),
    "WP-016": (4, "Што ни кажува геометријата на дипломатската средба?", "What can the geometry of a diplomatic encounter tell us?", "diplomacy researchers / visual communication"),
    "WP-001": (5, "Што комуницира кодексот на облекување?", "What does a dress code communicate?", "hospitality / business / protocol professionals"),
    "PN-005": (6, "Каде завршува машинската улога, а започнува човечкиот мандат?", "Where does machine capability end and human mandate begin?", "AI governance / public administration"),
    "WP-002": (7, "Што ако церемонијата не оди според планот?", "What if a ceremony does not go to plan?", "event organisers / protocol officers"),
    "PN-008": (8, "Кој го определува мандатот на ВИ-агентот?", "Who determines the mandate of an AI agent?", "AI governance / digital diplomacy"),
    "AC-003": (9, "Како се подготвува добро организирана конференција?", "How can a conference be organised well?", "conference organisers / public institutions"),
    "AC-025": (10, "Како ВИ го менува дигиталниот протокол?", "How does AI change digital protocol?", "public sector / AI governance"),
}
PRODUCT_CHECKS = {
    "AC-006": {
        "status":"HOLD_UNPUBLISHED_PRODUCT",
        "product_title":"Protocol of State Symbols, Anthems and National Days 2026 (MK/EN)",
        "proposed_price_eur":19,
        "checks":["verify exact purchaser files and author/third-party rights","confirm payment eligibility, payout and applicable tax obligations","approve customer-facing terms and free test checkout","explicit Human Gate for publication"],
        "purchase_url":None
    }
}

def campaign_url(url, channel, rid):
    u=urlsplit(url)
    return urlunsplit((u.scheme,u.netloc,u.path,urlencode({
        "utm_source":channel,"utm_medium":"organic_social",
        "utm_campaign":"wpa_global_reach_001" if rid=="PN-004" else "wpa_portfolio_"+rid.lower().replace("-","_"),
        "utm_content":"pn004_victory_frame" if rid=="PN-004" else "reading_candidate"
    }),u.fragment))

def draft_record(r):
    rid=r["id"]
    if not re.fullmatch(r"[A-Za-z0-9_-]{1,80}",rid): raise ValueError("Invalid record ID")
    rank,mk,en,audience=PRIORITY.get(rid,(100,
        "Тема за стручна дискусија: "+r["title_mk"],
        "A topic for professional discussion: "+r["title_en"],
        "researchers / practitioners in protocol, diplomacy and public communication"))
    verified=valid_record_destination(r)
    is_book=r["kind"] in BOOKS
    # Only exact source-matched canonical URLs can be used in an actionable draft.
    links={c:campaign_url(r["url"],c,rid) for c in CHANNELS} if verified else {}
    identifier=("DOI "+r["doi"]) if r.get("doi") else ("ISBN "+r["isbn"] if r.get("isbn") else rid)
    # No inference of open access, publisher permissions, peer review or commercial rights.
    if is_book:
        cta_mk="Погледнете ги библиографските податоци за изданието."
        cta_en="Explore the bibliographic record for this edition."
    else:
        cta_mk="Погледнете го библиографскиот запис и изворот, каде што е достапен."
        cta_en="Explore the bibliographic record and original source, where available."
    post_mk=mk+"\n\n"+r["title_mk"]+"\n"+str(r["year"] or "")+" · "+identifier+"\n"+cta_mk
    post_en=en+"\n\n"+r["title_en"]+"\n"+str(r["year"] or "")+" · "+identifier+"\n"+cta_en
    if verified:
        post_mk+="\n"+r["url"]
        post_en+="\n"+r["url"]
    return {
        "campaign_id":"WPA-GLOBAL-REACH-001" if rid=="PN-004" else "WPA-PORTFOLIO-"+rid,
        "release_route":"REUSE_EXISTING_CAMPAIGN_NOT_NEW_POST" if rid=="PN-004" else "REVIEW_NEW_DRAFT",
        "record_id":rid,"kind":r["kind"],"title_mk":r["title_mk"],"title_en":r["title_en"],
        "year":r["year"],"doi":r["doi"],"isbn":r["isbn"],
        "source_metadata":r["source_metadata"],"priority":rank,"audience_proposal":audience,
        "metadata_status":r["status"],"destination_kind":r["destination_kind"],"issues":r["issues"],"canonical_url":r["url"] if verified else None,
        "status":"HUMAN_REVIEW_PENDING" if verified else "NEEDS_VERIFICATION",
        "external_indexing":"UNVERIFIED","publication_permission":"NOT_CHECKED",
        "copy_basis":"Title and bibliographic identifiers only; no new factual interpretation of full text.",
        "draft":{"mk":post_mk,"en":post_en,"links_by_channel":links,
                 "short_video_plan":{"mk":[mk,"Еден изворно проверен авторски концепт","Прочитајте го библиографскиот запис"],
                                     "en":[en,"One source-verified authorial concept","Explore the bibliographic record"],
                                     "status":"SCRIPT_REQUIRES_SOURCE_REVIEW","third_party_footage":False}},
        "commercial_route":PRODUCT_CHECKS.get(rid,{"status":"NO_APPROVED_OFFER","purchase_url":None}),
        "human_gate":{"source_text_verified":False,"rights_verified":False,
                      "copy_approved":False,"external_publish_approved":False,"payment_approved":False},
        "metrics":{"impressions":None,"clicks":None,"landing_visits":None,"downloads":None,
                   "enquiries":None,"paid_orders":None,"refunds":None,"net_revenue":None},
        "next_step":"Review full source, rights, copy and live destination before publication." if verified else "Resolve source identity/metadata discrepancy; then regenerate and review.",
        "automatic_publishing":False,"automatic_outreach":False,"paid_spend_usd":0
    }

def build():
    records=catalog_links()
    if len({r["id"] for r in records})!=len(records): raise ValueError("Duplicate canonical record ID")
    rows=sorted((draft_record(r) for r in records),key=lambda r:(r["priority"],r["record_id"]))
    # No fabricated calendar deadlines or posting dates. Sequence only eligible metadata
    # candidates, and keep launch of each subject to review.
    ready=[r for r in rows if r["status"]=="HUMAN_REVIEW_PENDING"]
    for i,r in enumerate(ready):
        r["suggested_wave"]=1+i//3
    for r in rows:
        r.setdefault("suggested_wave",None)
    return {"schema":"wpa-portfolio-campaigns/1.0","status":"DRAFT_PORTFOLIO_NOT_PUBLISHED",
            "source":"data/bibliography-public.json via wpa_discoverability.catalog_links",
            "total":len(rows),"metadata_review_candidates":len(ready),
            "blocked_for_metadata":len(rows)-len(ready),
            "controls":{"additional_spend_usd":0,"external_calls":False,"automatic_posting":False,
                        "automatic_following":False,"payments_activated":False,"human_gate_required":True},
            "cadence":"Proposed maximum three reviewed campaigns per week; not a schedule.",
            "measurement":"Native aggregate analytics / actual paid orders; unknown values remain null.",
            "existing_campaign":"marketing/campaigns/WPA_GLOBAL_REACH_001_PN004.json",
            "campaigns":rows}

def self_test():
    data=build(); rows=data["campaigns"]
    assert len(rows)==len(catalog_links())
    assert len({r["record_id"] for r in rows})==len(rows)
    assert rows[0]["record_id"]=="PN-004"
    assert rows[0]["campaign_id"]=="WPA-GLOBAL-REACH-001"
    assert rows[0]["release_route"]=="REUSE_EXISTING_CAMPAIGN_NOT_NEW_POST"
    assert sum(r["suggested_wave"]==1 for r in rows)<=3
    for r in rows:
        assert not r["automatic_publishing"] and not r["automatic_outreach"] and r["paid_spend_usd"]==0
        assert all(v is False for v in r["human_gate"].values())
        assert all(v is None for v in r["metrics"].values())
        assert r["commercial_route"]["purchase_url"] is None
        assert r["title_mk"] in r["draft"]["mk"] and r["title_en"] in r["draft"]["en"]
        if r["status"]=="NEEDS_VERIFICATION":
            assert r["suggested_wave"] is None and r["canonical_url"] is None and not r["draft"]["links_by_channel"]
        else:
            assert valid_record_destination({"id":r["record_id"],"url":r["canonical_url"],"status":r["metadata_status"]}) and len(r["draft"]["links_by_channel"])==len(CHANNELS)
            for c,u in r["draft"]["links_by_channel"].items():
                target=urlsplit(r["canonical_url"]); actual=urlsplit(u)
                assert (actual.scheme,actual.netloc,actual.path,actual.fragment)==(target.scheme,target.netloc,target.path,target.fragment) and "utm_source="+c in actual.query
    assert all(sum(r["suggested_wave"]==i for r in rows)<=3 for i in range(1,len(rows)+1))
    assert next(r for r in rows if r["record_id"]=="AC-006")["commercial_route"]["status"]=="HOLD_UNPUBLISHED_PRODUCT"
    assert next(r for r in rows if r["record_id"]=="WP-009")["status"]=="NEEDS_VERIFICATION"
    print("PASS portfolio coverage, unique IDs, source holds, bilingual copy, UTM links, cadence, unknown metrics and payment/publication gates")
    print(json.dumps({k:data[k] for k in ("total","metadata_review_candidates","blocked_for_metadata")},ensure_ascii=False))


def tool_campaigns():
    """Use the existing portfolio governance; scores are editorial proposals only."""
    spec=json.loads((ROOT/"data/wpa-portfolio-tool-campaigns-r01.json").read_text(encoding="utf-8"))
    weights=(30,25,20,15,10)
    if spec.get("schema")!="wpa-portfolio-tool-campaigns/1.0" or tuple(spec["weights"])!=weights:
        raise ValueError("Unexpected tool campaign schema")
    rows=[]; ids=set()
    for r in spec["rows"]:
        cid,path,ch=r["id"],r["path"],r["channel"]
        if not re.fullmatch(r"WPA-TOOL-[A-Z]+",cid) or cid in ids or ch not in CHANNELS:
            raise ValueError("Invalid or duplicate tool campaign")
        ids.add(cid)
        if not re.fullmatch(r"/[a-zA-Z0-9/_-]+(?:\.html)?",path) or ".." in path:
            raise ValueError("Invalid local destination")
        target=ROOT/path.lstrip("/")
        if path.endswith("/"):target=target/"index.html"
        if not target.is_file():raise ValueError("Missing local route: "+path)
        scores=r["scores"]
        if len(scores)!=5 or not all(type(n) is int and 0<=n<=5 for n in scores):
            raise ValueError("Invalid campaign scores")
        if not all(isinstance(r[k],str) and r[k].strip() for k in ("mk","en","audience","vertical")):
            raise ValueError("Incomplete campaign")
        url="https://worldprotocolacademy.mk"+path
        link=url+"?"+urlencode({"utm_source":ch,"utm_medium":"organic_social","utm_campaign":"wpa_portfolio_tools_r01","utm_content":cid.lower()})
        rows.append({"campaign_id":cid,"vertical":r["vertical"],"audience_proposal":r["audience"],
            "channel":ch,"canonical_url":url,"destination_basis":"LOCAL_ROUTE_PRESENT_LIVE_UNVERIFIED",
            "score":sum(n*w for n,w in zip(scores,weights))/5,
            "score_basis":"EDITORIAL_ESTIMATE_NOT_MEASURED_DEMAND",
            "status":"HUMAN_GATE_HOLD","draft":{"mk":r["mk"],"en":r["en"],"links_by_channel":{ch:link}},
            "commercial_route":{"status":"NO_APPROVED_OFFER","purchase_url":None},
            "human_gate":{"source_text_verified":False,"rights_verified":False,"copy_approved":False,"external_publish_approved":False,"payment_approved":False},
            "metrics":{"impressions":None,"clicks":None,"landing_visits":None,"downloads":None,"enquiries":None,"paid_orders":None,"refunds":None,"net_revenue":None},
            "automatic_publishing":False,"automatic_outreach":False,"paid_spend_usd":0,"suggested_wave":None})
    return sorted(rows,key=lambda r:(-r["score"],r["campaign_id"]))

def build_with_tools():
    payload=build()
    tools=tool_campaigns()
    if set(r["campaign_id"] for r in tools)&set(r["campaign_id"] for r in payload["campaigns"]):
        raise ValueError("Campaign ID overlap")
    # Preserve the original bibliography sequence; no extra posting waves or schedule.
    payload["tool_campaigns"]=tools
    payload["tool_campaign_count"]=len(tools)
    payload["tool_campaign_policy"]="Review-only tool candidates, separate from bibliography totals and wave proposals; one shared portfolio planner, no activation."
    return payload

def tool_self_test():
    d=build_with_tools()
    rows=d["tool_campaigns"]
    assert len(rows)==7 and d["tool_campaign_count"]==7
    assert rows==tool_campaigns()
    assert rows[0]["campaign_id"]=="WPA-TOOL-PM"
    assert len({r["campaign_id"] for r in rows})==7
    for r in rows:
        assert r["status"]=="HUMAN_GATE_HOLD"
        assert all(v is False for v in r["human_gate"].values())
        assert all(v is None for v in r["metrics"].values())
        assert r["commercial_route"]["purchase_url"] is None
        assert r["suggested_wave"] is None
        assert r["paid_spend_usd"]==0 and not r["automatic_publishing"] and not r["automatic_outreach"]
        assert r["draft"]["mk"] and r["draft"]["en"]
    print("PASS central tool campaign extension: 7 bilingual review-only rows")


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--output",type=Path)
    p.add_argument("--self-test",action="store_true")
    p.add_argument("--include-tools",action="store_true",help="Include review-only tool campaigns alongside the bibliography")
    args=p.parse_args()
    if args.self_test:
        self_test()
        tool_self_test()
        return
    payload=json.dumps(build_with_tools() if args.include_tools else build(),ensure_ascii=False,indent=2)+"\n"
    if args.output:
        with args.output.open("x",encoding="utf-8") as f:f.write(payload)
    else:print(payload,end="")
if __name__=="__main__":main()
