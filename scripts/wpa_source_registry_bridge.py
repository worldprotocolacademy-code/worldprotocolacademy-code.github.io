"""WPA R02 source-origin reconciliation. No fetching, activation or corroboration claims."""
import hashlib
import re
import unicodedata
from collections import defaultdict
from datetime import date
from urllib.parse import urlsplit

DOMAINS = {"protocol", "diplomacy", "public_relations", "security", "communicology", "artificial_intelligence"}
OVERLAY = "data/wpa-ai-native/vatican-sources-r02.json"
CATALOG = "media/data/source-catalog.json"

def origin_path(url):
    if not isinstance(url,str) or any(c.isspace() for c in url) or "\\" in url:
        return None
    try:
        u = urlsplit(url)
        if u.scheme != "https" or not u.hostname or u.username is not None or u.password is not None or u.port is not None:
            return None
        # Encoded delimiters, dot segments and query/fragment are not allowed to broaden match.
        if "%" in u.path or any(p in (".","..") for p in u.path.split("/")):
            return None
        return u.hostname.rstrip(".").lower(), u.path.rstrip("/") or "/"
    except ValueError:
        return None

def match_path(actual, declared):
    return actual == declared or declared == "/" or actual.startswith(declared + "/")

def title_key(value):
    return " ".join(re.findall(r"\w+", unicodedata.normalize("NFKC",str(value)).casefold()))

def load_sources(root, loader):
    catalog = loader((root/CATALOG).read_bytes())
    overlay = loader((root/OVERLAY).read_bytes())
    if set(catalog["scope_lock"]) != DOMAINS or overlay["automatic_source_activation"] is not False or overlay["automatic_publication"] is not False:
        raise ValueError("catalog discipline or authority drift")
    rows=[]
    seen=set()
    invalid=[]
    for source, entries in (("canonical_catalog",catalog["sources"]),("vatican_review_overlay",overlay["source_candidates"])):
        for entry in entries:
            sid=entry["id"]
            if not isinstance(sid,str) or sid in seen: raise ValueError("duplicate or invalid source ID")
            seen.add(sid)
            location=origin_path(entry.get("official_url"))
            if not location:
                invalid.append(sid)
                continue
            domains=entry.get("wpa_domains",[])
            if not isinstance(domains,list):raise ValueError("invalid scope")
            if source=="vatican_review_overlay" and entry.get("feed_activation") is not False:
                raise ValueError("overlay activation")
            rows.append({"id":sid,"host":location[0],"path":location[1],
                         "declared_status":entry.get("status","UNKNOWN"),
                         "domain_scope":sorted(DOMAINS.intersection(domains)), "registry":source})
    return rows, invalid, overlay

def reconcile(items, sources):
    groups=defaultdict(list)
    for item in items:
        key=title_key(item["title"])
        if len(key)>=24: groups[key].append(item["original_url"])
    results=[]
    for item in items:
        p=origin_path(item["original_url"])
        candidates=[x for x in sources if p and p[0]==x["host"] and match_path(p[1],x["path"])]
        if candidates:
            length=max(len(x["path"]) for x in candidates)
            candidates=[x for x in candidates if len(x["path"])==length]
        matches=[{**x,"domain_in_declared_scope":item["domain"] in x["domain_scope"]} for x in sorted(candidates,key=lambda r:r["id"])]
        coll=sorted(set(groups.get(title_key(item["title"]),[])))
        status="NO_EXACT_REGISTRY_ORIGIN" if not matches else ("AMBIGUOUS_REGISTRY_ORIGIN" if len(matches)>1 else ("ORIGIN_SCOPE_MATCH" if matches[0]["domain_in_declared_scope"] else "ORIGIN_DOMAIN_MISMATCH"))
        results.append({"original_url":item["original_url"],"status":status,"matches":matches,
                        "title_collision_urls":coll if len(coll)>1 else [],
                        "independent_corroboration":"NOT_ESTABLISHED",
                        "article_verified":False,
                        "human_gate":"PENDING"})
    return results

def archived_cases(overlay, now):
    reviewed=date.fromisoformat(overlay["reviewed_date"])
    if reviewed>now.date():raise ValueError("future source review")
    cases=[]
    for c in overlay["archival_cases"]:
        when=date.fromisoformat(c["date"])
        if when>reviewed or c["fresh_news_eligible"] is not False or c["human_gate"]!="PENDING":
            raise ValueError("archive boundary drift")
        if not all(origin_path(u) and origin_path(u)[0]=="press.vatican.va" for u in c["source_urls"]):
            raise ValueError("unexpected archival source")
        cases.append({**c,"source_reviewed_date":overlay["reviewed_date"],"classification":"ARCHIVE_ONLY"})
    return cases
