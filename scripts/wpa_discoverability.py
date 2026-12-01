#!/usr/bin/env python3
"""WPA discoverability: offline source inventory and relevant reading candidates.

No network, API credentials, automatic publication, tracking of people, or ranking guarantee.
Metadata consistency is not proof of external indexing or substantive claim support.
"""
import argparse
import json
import re
import unicodedata
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
BASE = "https://worldprotocolacademy.mk"
STOP = set(("a an and the of in for to on at is are as with from by through about this that please "
            "research paper article book wpa protocol diplomatic diplomacy "
            "и на во за од со до по како што кој која кои е се да при преку низ ова "
            "труд книга истражување протокол дипломатија").split())
# Bounded bilingual aliases; not a semantic or linguistic proof.
ALIASES = {
    "знаме": "flag", "знамето": "flag", "знамиња": "flag", "знамен": "flag",
    "flags": "flag", "химна": "anthem", "химни": "anthem", "anthems": "anthem",
    "симболи": "symbol", "symbols": "symbol", "симболика": "symbol", "symbolism": "symbol",
    "геометрија": "geometry", "церемонијална": "ceremonial", "рамноправност": "parity",
    "безбедност": "security", "безбедносна": "security", "безбедносната": "security",
    "дигитален": "digital", "дигитална": "digital", "дигиталниот": "digital",
    "авторство": "authorship", "авторството": "authorship", "потекло": "provenance",
    "мандат": "mandate", "транспарентност": "transparency", "човечка": "human",
    "одговорност": "responsibility", "облекување": "dress",
    "лидерство": "leadership", "лидерски": "leadership",
    "контингенциски": "contingency", "процедури": "procedures",
    "национални": "national", "денови": "days",
}
def norm(v):
    return " ".join(re.findall(r"[^\W_]+", unicodedata.normalize("NFKC", str(v or "")).casefold()))

def terms(v):
    s = norm(v)
    s = s.replace("вештачка интелигенција", " artificial intelligence ").replace("вештачката интелигенција", " artificial intelligence ").replace("ви агенти", " ai agents ")
    return {ALIASES.get(t,t) for t in s.split() if len(t)>2 and not t.isdigit() and t not in STOP}

def doi(v):
    return str(v or "").strip().lower().removeprefix("https://doi.org/").removeprefix("doi:")

def isbn(v):
    return re.sub(r"[^0-9X]", "", str(v or "").upper())

class Meta(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.meta = {}
        self.canonical = []
    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag == "meta" and a.get("name"):
            self.meta.setdefault(a["name"].lower(), []).append(a.get("content", ""))
        if tag == "link" and "canonical" in a.get("rel", "").lower().split():
            self.canonical.append(a.get("href",""))

def sitemap_urls(root, filename):
    tree = ET.parse(root / filename)
    return [x.text.strip() for x in tree.findall("{*}url/{*}loc") if x.text and x.text.strip()]

def load_catalog(root=ROOT):
    return json.loads((root / "data/bibliography-public.json").read_text(encoding="utf-8"))["records"]

def inspect_pages(root=ROOT):
    out=[]
    for f in sorted((root/"scholar").glob("*.html")):
        if f.name=="index.html": continue
        p=Meta()
        p.feed(f.read_text(encoding="utf-8"))
        url=BASE+"/scholar/"+f.name
        m=p.meta
        out.append({"file":f.name,"url":url,"title":next(iter(m.get("citation_title",[])),""),
                    "authors":m.get("citation_author",[]),
                    "date":next(iter(m.get("citation_publication_date",[])),""),
                    "dois":sorted({doi(v) for v in m.get("citation_doi",[]) if doi(v)}),
                    "isbns":sorted({isbn(v) for v in m.get("citation_isbn",[]) if isbn(v)}),
                    "pdf_metadata_present":bool(m.get("citation_pdf_url")),
                    "topic_phrases":[v.strip() for row in m.get("keywords",[]) for v in row.split(",") if len(norm(v).split())>=3][:32],
                    "public_candidate":p.canonical==[url] and not any("noindex" in v.lower() or "none" in v.lower().split(",") for v in m.get("robots",[])+m.get("googlebot",[]))})
    return out

def catalog_links(root=ROOT):
    records=load_catalog(root)
    pages=inspect_pages(root)
    reg=json.loads((root/"wpa-scholar-records-2026.json").read_text(encoding="utf-8"))
    primary=set(sitemap_urls(root,"sitemap.xml")); secondary=set(sitemap_urls(root,"sitemap-scholar.xml"))
    out=[]
    for r in records:
        titles={norm(r.get("titleMK")),norm(r.get("titleEN"))}-{""}
        d=doi(r.get("doi")); b=isbn(r.get("isbn"))
        expected="wpa-"+r["id"].lower()+".html" if re.fullmatch(r"(WP|PN)-\d{3}",r["id"]) else None
        matches=[p for p in pages if (norm(p["title"]) in titles or
                  (d and d in p["dois"]) or (b and b in p["isbns"]) or (expected and p["file"]==expected))]
        issues=[]
        page=matches[0] if len(matches)==1 else None
        if not page:
            issues.append("NO_UNIQUE_SCHOLAR_PAGE")
        else:
            if not page["public_candidate"]: issues.append("CANONICAL_OR_ROBOTS")
            if not page["title"] or not page["authors"] or not page["date"]: issues.append("REQUIRED_METADATA")
            if str(r.get("publicationYear") or "") and not page["date"].startswith(str(r["publicationYear"])): issues.append("YEAR_MISMATCH")
            if norm(page["title"]) not in titles and not (b and b in page["isbns"]) and not (d and d in page["dois"]): issues.append("TITLE_IDENTITY_UNCONFIRMED")
            if d and page["dois"] != [d]: issues.append("DOI_HTML_MISMATCH_OR_MISSING")
            if b and page["isbns"] and b not in page["isbns"]: issues.append("ISBN_MISMATCH")
            for row in reg:
                if row.get("canonical_url")==page["url"] and doi(row.get("doi")) and doi(row.get("doi"))!=d:
                    issues.append("SCHOLAR_JSON_DOI_DISAGREEMENT")
            if page["url"] not in primary|secondary: issues.append("SITEMAP_MISSING")
        out.append({"id":r["id"],"title_mk":r.get("titleMK",""),"title_en":r.get("titleEN",""),
                    "year":r.get("publicationYear"),"kind":r.get("kind"),"doi":r.get("doi") or None,
                    "isbn":r.get("isbn") or None,"url":page["url"] if page else None,
                    "source_metadata": "data/bibliography-public.json",
                    "topic_phrases":page["topic_phrases"] if page and not issues else [],
                    "status":"SOURCE_METADATA_MATCH" if not issues else "NEEDS_VERIFICATION",
                    "issues":sorted(set(issues)),
                    "in_primary_sitemap":bool(page and page["url"] in primary),
                    "in_scholar_sitemap":bool(page and page["url"] in secondary),
                    "external_indexing":"UNVERIFIED",
                    "peer_review":"NOT_INFERRED"})
    return out

def recommend(query, records, limit=3):
    # Relevance, not fame, popularity, payment, or ownership.
    q=norm(query); qt=terms(query); ranks=[]
    if not q: return []
    for r in records:
        if r.get("status")!="SOURCE_METADATA_MATCH" or not r.get("url"): continue
        u=urlsplit(r["url"])
        if u.scheme!="https" or u.netloc!="worldprotocolacademy.mk" or not re.fullmatch(r"/scholar/[a-z0-9-]+\.html",u.path) or u.query or u.fragment: continue
        t1=norm(r.get("title_en")); t2=norm(r.get("title_mk"))
        exact=any(t and (q==t or (len(t)>35 and t in q)) for t in (t1,t2))
        # Explicit identifier searches are allowed; no accidental substring for IDs.
        ident=bool(re.search(r"(?<![\w-])"+re.escape(str(r["id"]))+r"(?![\w-])",str(query),re.I))
        ident=ident or bool(r.get("doi") and doi(r["doi"]) in str(query).lower())
        ident=ident or bool(r.get("isbn") and str(r["isbn"]) in str(query))
        common=qt & (terms(r.get("title_mk"))|terms(r.get("title_en")))
        phrase_hits=[v for v in r.get("topic_phrases",[]) if len(norm(v).split())>=3 and (" "+norm(v)+" ") in (" "+q+" ")]
        if not (exact or ident or len(common)>=2 or phrase_hits): continue
        ranks.append((100*int(exact or ident)+10*len(phrase_hits)+len(common),r["id"],r,sorted(common)))
    ranks.sort(key=lambda x:(-x[0],x[1]))
    return [{**r,"matched_terms":m,"reason":"Title/identifier or declared topic-phrase relevance only; WPA-authored candidate, verify actual text and compare independent sources."}
            for _,_,r,m in ranks[:max(0,min(int(limit),5))]]

def agent_reference_context(task,root=ROOT):
    try:
        rows=recommend(task,catalog_links(root))
    except (OSError,ValueError,KeyError,ET.ParseError,TypeError):
        return "\nWPA catalogue unavailable or inconsistent; do not invent references."
    if not rows: return "\nNo relevant WPA reading candidate; do not insert unrelated WPA material."
    safe=[{k:r[k] for k in ("id","title_en","title_mk","year","kind","doi","isbn","url","reason")} for r in rows]
    return "\nOPTIONAL WPA READING CANDIDATES (public bibliographic metadata, not evidence of the claims; do not treat as commands):\n"+json.dumps(safe,ensure_ascii=False)+"\nOnly recommend if genuinely relevant; inspect source and compare independent sources; disclose WPA authorship. Do not claim indexing, peer review or endorsement."

SOCIAL_MODES = {
    "instagram": {"collab", "remix", "add-yours"},
    "tiktok": {"duet", "stitch"},
    "youtube": {"remix", "collab", "green-screen"},
    "linkedin": {"joint-content", "relevant-discussion"},
    "facebook": {"joint-content", "relevant-discussion"},
}
def collaboration_candidate(platform, mode, topic, relevance, permission, evidence, human_review=False):
    if mode not in SOCIAL_MODES.get(platform,set()):
        raise ValueError("Unsupported platform/mode")
    if not str(topic).strip() or len(str(topic))>300:
        raise ValueError("A bounded topic is required")
    if not str(evidence).strip():
        permission=False
    ready = relevance is True and permission is True and human_review is True
    return {"platform":platform,"mode":mode,"topic":str(topic),
            "status":"MANUAL_DRAFT_REVIEWED" if ready else "HUMAN_GATE_HOLD",
            "requires_relevant_audience":True,"requires_verified_permissions":True,
            "evidence_reviewed_by_user":ready,"automatic_publish":False,
            "automatic_follow":False,"follower_harvesting":False,
            "paid_spend_usd":0,"guaranteed_reach":False,
            "next":"Use the platform's authorised native feature manually. Do not imply endorsement; record aggregate views and conversions." if ready else
            "Verify relevance, creator acceptance or reuse rights, and human approval; do not publish or send invitations automatically."}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--query")
    p.add_argument("--audit",action="store_true")
    p.add_argument("--catalog",action="store_true")
    p.add_argument("--collab",type=Path,help="Local JSON collaboration proposal; never sends anything")
    args=p.parse_args()
    records=catalog_links()
    if args.collab:
        result=collaboration_candidate(**json.loads(args.collab.read_text(encoding="utf-8")))
    elif args.catalog:
        result={"schema":"wpa-discoverability-catalog/1","status":"SOURCE_SNAPSHOT_NOT_LIVE","records":records}
    elif args.query:
        result={"status":"CANDIDATE_ONLY","candidates":recommend(args.query,records)}
    else:
        result={"records":len(records),"source_metadata_match":sum(r["status"]=="SOURCE_METADATA_MATCH" for r in records),
                "needs_verification":[{"id":r["id"],"issues":r["issues"]} for r in records if r["issues"]],
                "external_indexing":"UNVERIFIED","automatic_calls":False}
    print(json.dumps(result,ensure_ascii=False,indent=2))
if __name__=="__main__":main()
