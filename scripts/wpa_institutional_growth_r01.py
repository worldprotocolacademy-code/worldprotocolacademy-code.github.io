#!/usr/bin/env python3
"""Offline review-only campaign extension for the existing WPA portfolio.
No external requests, file mutation, canonical patches, outreach, sales or posting.
Run: python scripts/wpa_institutional_growth_r01.py > /tmp/wpa-institutional-growth.json
"""
import json
from urllib.parse import urlencode

WEIGHTS = (30, 25, 20, 15, 10)
BASE = "https://worldprotocolacademy.mk"
CAMPAIGNS = (
    ("GI-01", "linkedin", "/wpa-global-institutional-evidence-programme.html",
     "instructors and researchers", (5,5,5,4,5),
     "Како разликуваме доказ од институционално самопретставување?",
     "How do we distinguish evidence from institutional self-description?"),
    ("GI-02", "youtube", "/wpa-global-institutions-master-list.html",
     "students and research-methods instructors", (5,5,4,4,4),
     "Одобрена поправка не е применета поправка: лекција за научна проверливост.",
     "An approved correction is not an applied correction: a lesson in research traceability."),
    ("GI-03", "linkedin", "/master-list-verification.html",
     "academic researchers", (5,5,4,4,5),
     "Зошто NE — недостиг на доказ — не значи нула?",
     "Why does NE — Not Evidenced — not mean zero?"),
    ("GI-04", "linkedin", "/wpa-global-institutions-master-list.html",
     "academic and professional education", (5,4,5,4,4),
     "Која е разликата меѓу запис, различна институција и проверен доказ?",
     "What is the difference between a record, a distinct institution and verified evidence?"),
    ("GI-05", "youtube", "/wpa-global-institutional-evidence-programme.html",
     "methodology and governance educators", (5,4,4,4,5),
     "Од извор до наод: методолошки практикум со хипотетички примери.",
     "From source to finding: a methodology practicum with fictional examples."),
)
def build():
    rows=[]
    for cid, channel, path, audience, scores, mk, en in CAMPAIGNS:
        url=BASE+path+"?"+urlencode({"utm_source":channel,"utm_medium":"organic_social","utm_campaign":"wpa_institutional_evidence_r01","utm_content":cid.lower()})
        rows.append({"campaign_id":cid,"vertical":"institutional_evidence","audience_proposal":audience,"channel":channel,
            "score":sum(s*w for s,w in zip(scores,WEIGHTS))/5,
            "score_basis":"EDITORIAL_ESTIMATE_NOT_MEASURED_DEMAND",
            "draft":{"mk":mk,"en":en,"url":url},
            "status":"HUMAN_GATE_HOLD","human_gate":{"source_text_verified":False,"rights_verified":False,"copy_approved":False,"external_publish_approved":False,"payment_approved":False},
            "metrics":{"impressions":None,"clicks":None,"landing_visits":None,"enquiries":None,"paid_orders":None,"refunds":None,"net_revenue":None},
            "commercial_route":{"status":"NO_APPROVED_OFFER","purchase_url":None},"paid_spend":0,"auto_publish":False,"auto_outreach":False,
            "canonical_mutation":False,"ranking_release":False})
    return {"schema":"wpa-institutional-growth/1.0","status":"DRAFT_ONLY","weights":list(WEIGHTS),"campaigns":sorted(rows,key=lambda r:(-r["score"],r["campaign_id"]))}
if __name__=="__main__":
    print(json.dumps(build(),ensure_ascii=False,indent=2))
