"""Bounded WPA integrity review. Public DOI metadata only; local authorised text.

No misconduct verdict, corpus-wide clearance, manuscript upload, or publication.
Run outside the public web root and keep reports private.
"""
import argparse
import hashlib
import http.client
import json
import os
import re
import ssl
import time
import unicodedata
from datetime import datetime, timezone
from pathlib import Path
from urllib.parse import quote, urlsplit

VERSION = "2.0.0-rc1"
SCHEMA = "wpa-integrity-review-request/1.0"
MAX_BYTES = 512 * 1024
MAX_RESPONSE = 1024 * 1024
MAX_TOKENS = 80000
MAX_SOURCES = 12
MAX_REFERENCES = 20
WINDOW = 12
MAX_MATCHES = 20
PROVIDERS = {
    "crossref": ("api.crossref.org", "/works/"),
    "datacite": ("api.datacite.org", "/dois/"),
}
RIGHTS = {"WPA_OWNED", "OPEN_LICENCE", "EXPLICIT_PERMISSION",
          "LICENCED_COMPARISON"}
KINDS = {"WPA_CORPUS", "EXTERNAL_SOURCE_SNAPSHOT"}
TOKEN = re.compile(r"[^\W_]+", re.UNICODE)


def now():
    return datetime.now(timezone.utc).isoformat()


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def canonical_doi(value):
    # Deliberately conservative subset. Other valid DOI syntax needs manual review.
    if not isinstance(value, str) or len(value) > 200:
        raise ValueError("DOI requires manual review")
    value = value.strip()
    for prefix in ("https://doi.org/", "http://doi.org/", "doi:"):
        if value.lower().startswith(prefix):
            value = value[len(prefix):].strip()
            break
    if (not re.fullmatch(r"10\.\d{4,9}/[A-Za-z0-9._;()/:\-+]+", value)
            or any(p in ("", ".", "..") for p in value.split("/"))):
        raise ValueError("DOI requires manual review")
    return value.lower()


def norm(text):
    return " ".join(TOKEN.findall(unicodedata.normalize("NFKC", text).casefold()))


def text_tokens(text):
    matches = list(TOKEN.finditer(text))
    if len(matches) > MAX_TOKENS:
        raise ValueError("token limit exceeded")
    return [unicodedata.normalize("NFKC", m.group()).casefold() for m in matches], matches


def read_bounded(path, limit=MAX_BYTES):
    with path.open("rb") as stream:
        raw = stream.read(limit + 1)
    if len(raw) > limit:
        raise ValueError("file limit exceeded")
    return raw


def local_text(root, record):
    if not isinstance(record, dict):
        raise ValueError("invalid file record")
    name = record.get("path")
    digest = record.get("sha256")
    if (not isinstance(name, str) or not re.fullmatch(r"[A-Za-z0-9_.-]+(?:/[A-Za-z0-9_.-]+)*", name)
            or any(p in (".", "..") for p in name.split("/"))
            or not isinstance(digest, str) or not re.fullmatch(r"[a-f0-9]{64}", digest)):
        raise ValueError("invalid local path or SHA-256")
    path = root
    for part in name.split("/"):
        path = path / part
        if path.is_symlink():
            raise ValueError("symbolic links prohibited")
    if not path.is_file() or path.suffix.lower() != ".txt" or not path.resolve().is_relative_to(root):
        raise ValueError("local TXT file required")
    raw = read_bounded(path)
    if sha(raw) != digest:
        raise ValueError("content SHA-256 mismatch")
    return raw.decode("utf-8", errors="strict"), digest


def lookup_url(provider, doi):
    host, prefix = PROVIDERS[provider]
    return "https://" + host + prefix + quote(canonical_doi(doi), safe="/")


def https_metadata(provider, doi):
    """Fixed hosts; TLS checked; no redirects, proxies, cookies or credentials."""
    host, prefix = PROVIDERS[provider]
    path = prefix + quote(canonical_doi(doi), safe="/")
    conn = http.client.HTTPSConnection(host, timeout=7,
                                       context=ssl.create_default_context())
    try:
        conn.request("GET", path, headers={
            "Accept": "application/json",
            "Accept-Encoding": "identity",
            "User-Agent": "WPA-Integrity-Guardian/2.0 (bounded public DOI lookup)",
        })
        response = conn.getresponse()
        if response.status != 200:
            return response.status, b""
        mime = response.getheader("Content-Type", "").split(";")[0].strip().lower()
        if mime != "application/json" and not (
                mime.startswith("application/") and mime.endswith("+json")):
            raise ValueError("unexpected response MIME")
        if response.getheader("Content-Encoding", "identity").lower() != "identity":
            raise ValueError("unexpected response encoding")
        body = response.read(MAX_RESPONSE + 1)
        if len(body) > MAX_RESPONSE:
            raise ValueError("response limit exceeded")
        return 200, body
    finally:
        conn.close()


def date_year(record, field):
    try:
        year = record[field]["date-parts"][0][0]
        return year if type(year) is int and 1000 <= year <= 3000 else None
    except (KeyError, TypeError, IndexError):
        return None


def string_value(value):
    return value if isinstance(value, str) else ""


def metadata(provider, raw, doi):
    if not isinstance(raw, bytes) or len(raw) > MAX_RESPONSE:
        raise ValueError("invalid response bytes")
    obj = json.loads(raw)
    if provider == "crossref":
        if obj.get("status") != "ok" or obj.get("message-type") != "work":
            raise ValueError("unexpected Crossref result")
        m = obj["message"]
        titles = m.get("title") or []
        authors = m.get("author") or []
        author = authors[0] if authors else {}
        first = string_value(author.get("family"))
        years = {date_year(m, field) for field in
                 ("published", "published-print", "published-online", "issued")}
        years.discard(None)
        identifier = m.get("DOI")
        title = titles[0] if titles else ""
        # A positive signal is a review lead; its absence is not a retraction check.
        notices = [string_value(u.get("update-type")) for u in m.get("update-to", [])
                   if isinstance(u, dict)]
    else:
        data = obj["data"]
        if data.get("type") != "dois":
            raise ValueError("unexpected DataCite result")
        m = data["attributes"]
        if m.get("state") != "findable" or canonical_doi(data.get("id")) != doi:
            raise ValueError("not a matching public DOI")
        identifier = m.get("doi")
        titles = m.get("titles") or []
        title = titles[0].get("title", "") if titles else ""
        authors = m.get("creators") or []
        first = string_value(authors[0].get("familyName")) if authors else ""
        year = m.get("publicationYear")
        years = {year} if type(year) is int and 1000 <= year <= 3000 else set()
        notices = []
    if (canonical_doi(identifier) != doi or not isinstance(title, str)
            or len(title) > 1000 or not norm(title) or len(first) > 300):
        raise ValueError("DOI mismatch or missing title")
    return {"title": title, "years": sorted(years),
            "first_author_family": first, "update_to_signals": notices[:20]}


def audit_reference(ref, request=None, mode="DISABLED"):
    """Exact metadata fields, never a factual-content or full-text verification."""
    result = {"id": ref["id"], "attempts": [], "status": "NOT_SEARCHED",
              "coverage": "NONE", "transport": mode}
    try:
        doi = canonical_doi(ref.get("doi"))
    except ValueError:
        result["status"] = "MANUAL_IDENTIFIER_REVIEW"
        return result
    result["doi"] = doi
    if ref.get("public_doi_confirmed") is not True or request is None:
        return result
    for provider in PROVIDERS:
        attempt = {"provider": provider, "url": lookup_url(provider, doi), "checked_at": now()}
        result["attempts"].append(attempt)
        try:
            status, body = request(provider, doi)
            attempt["http_status"] = status
            if status == 404:
                attempt["status"] = "NOT_FOUND_IN_THIS_REGISTRY"
                continue
            if status != 200:
                attempt["status"] = "RATE_LIMIT" if status == 429 else "UNAVAILABLE"
                result["status"] = "EXTERNAL_CHECK_INCOMPLETE"
                return result
            attempt["response_sha256"] = sha(body)
            record = metadata(provider, body, doi)
        except (OSError, http.client.HTTPException, ValueError, TypeError, KeyError,
                AttributeError, IndexError, OverflowError, RecursionError):
            attempt["status"] = "FAILED_OR_INVALID_RESPONSE"
            result["status"] = "EXTERNAL_CHECK_INCOMPLETE"
            return result
        attempt["status"] = "METADATA_RETRIEVED"
        result["record"] = record
        result["coverage"] = "BIBLIOGRAPHIC_METADATA_ONLY"
        checks = {}
        title = ref.get("title")
        year = ref.get("year")
        author = ref.get("first_author_family")
        checks["title"] = None if not isinstance(title, str) or not norm(title) else norm(title) == norm(record["title"])
        checks["year"] = None if type(year) is not int or not record["years"] else year in record["years"]
        if author is not None:
            checks["first_author_family"] = None if not isinstance(author, str) or not norm(author) or not norm(record["first_author_family"]) else norm(author) == norm(record["first_author_family"])
        result["checks"] = checks
        if False in checks.values():
            result["status"] = "METADATA_MISMATCH_REVIEW"
        elif None in checks.values() or record["update_to_signals"]:
            result["status"] = "METADATA_INCOMPLETE_REVIEW"
        else:
            result["status"] = "METADATA_MATCH_WITHIN_FIELDS"
        return result
    result["status"] = "NOT_FOUND_IN_CHECKED_REGISTRIES"
    return result


def paced_transport():
    previous = None
    stopped = False

    def request(provider, doi):
        nonlocal previous, stopped
        if stopped:
            raise OSError("external requests stopped after rate limit")
        if previous is not None:
            time.sleep(max(0, 1.5 - (time.monotonic() - previous)))
        previous = time.monotonic()
        status, body = https_metadata(provider, doi)
        if status in (403, 429):
            stopped = True
        return status, body
    return request


def source_authorised(record):
    url = record.get("source_url")
    try:
        parsed = urlsplit(url) if isinstance(url, str) else None
        safe_url = parsed and parsed.scheme == "https" and parsed.hostname and not (
            parsed.username or parsed.password or parsed.port not in (None, 443))
    except ValueError:
        safe_url = False
    return bool(
        isinstance(record.get("kind"), str) and record["kind"] in KINDS and safe_url
        and isinstance(record.get("rights_basis"), str) and record["rights_basis"] in RIGHTS
        and record.get("comparison_permission_confirmed") is True
        and isinstance(record.get("rights_evidence"), str)
        and len(record["rights_evidence"].strip()) >= 12
        and isinstance(record.get("locator"), str) and record["locator"].strip()
        and record.get("source_identity_confirmed") is True
    )


def compare_text(doc, source):
    d, dm = text_tokens(doc)
    s, sm = text_tokens(source)
    # Bounded deterministic first-occurrence exact token matching.
    # Offsets are Python Unicode character positions in the supplied TXT files.
    index = {}
    for j in range(max(0, len(s) - WINDOW + 1)):
        index.setdefault(tuple(s[j:j+WINDOW]), j)
    hits = []
    i = 0
    while i + WINDOW <= len(d):
        j = index.get(tuple(d[i:i+WINDOW]))
        if j is None:
            i += 1
            continue
        n = WINDOW
        while i+n < len(d) and j+n < len(s) and d[i+n] == s[j+n]:
            n += 1
        if len(hits) == MAX_MATCHES:
            return hits, True
        hits.append({
            "class": "EXACT_NORMALISED_TOKENS", "tokens": n,
            "document_chars": [dm[i].start(), dm[i+n-1].end()],
            "source_chars": [sm[j].start(), sm[j+n-1].end()],
            "matched_tokens_sha256": sha(" ".join(d[i:i+n]).encode("utf-8")),
            "attribution_status": "UNCLEAR_REQUIRES_HUMAN",
            "false_positive_review": "Check quotation, citation, bibliography, common/legal wording, authorised reuse.",
        })
        i += n
    return hits, False


def audit_source(root, doc, record):
    result = {"id": record["id"], "coverage": "NONE", "status": "RIGHTS_OR_IDENTITY_HOLD"}
    if not source_authorised(record):
        return result  # Never read a source before the declared rights gate.
    result.update(kind=record["kind"], source_url=record["source_url"],
                  locator=record["locator"], rights_basis=record["rights_basis"],
                  rights_evidence=record["rights_evidence"],
                  rights_and_identity="REVIEWER_ATTESTED_NOT_INDEPENDENTLY_VERIFIED")
    try:
        source, digest = local_text(root, record)
        hits, truncated = compare_text(doc, source)
    except (OSError, ValueError):
        result["status"] = "SOURCE_INPUT_INVALID_OR_UNAVAILABLE"
        return result
    result.update(source_sha256=digest, coverage="SUPPLIED_SNAPSHOT_ONLY",
                  status="MATCH_CANDIDATES_REVIEW" if hits else "NO_EXACT_WINDOW_FOUND_IN_SNAPSHOT",
                  matches=hits, results_truncated=truncated)
    return result


def records(job, field, limit):
    rows = job.get(field, [])
    if not isinstance(rows, list) or len(rows) > limit:
        raise ValueError("invalid or excessive " + field)
    ids = set()
    for row in rows:
        if not isinstance(row, dict):
            raise ValueError("invalid record")
        key = row.get("id")
        if not isinstance(key, str) or not re.fullmatch(r"[A-Za-z0-9_-]{1,64}", key) or key in ids:
            raise ValueError("invalid or duplicate record ID")
        ids.add(key)
    return rows


def review(job_path, network=False):
    root = job_path.resolve().parent
    job_raw = read_bounded(job_path)
    job = json.loads(job_raw)
    if not isinstance(job, dict) or job.get("schema") != SCHEMA:
        raise ValueError("invalid review request")
    refs = records(job, "references", MAX_REFERENCES)
    sources = records(job, "sources", MAX_SOURCES)
    doc, digest = local_text(root, job.get("document"))
    text_tokens(doc)  # Validate bounds even if no source was supplied.
    request = paced_transport() if network else None
    return {
        "schema": "wpa-integrity-review-report/1.0", "engine": VERSION,
        "checked_at": now(), "request_sha256": sha(job_raw),
        "document_sha256": digest, "method": {"exact_window_tokens": WINDOW,
            "max_matches_per_source": MAX_MATCHES, "normalisation": "token-wise NFKC + casefold",
            "offsets": "zero-based Unicode character ranges, end exclusive"},
        "references": [audit_reference(r, request, "LIVE_PUBLIC_METADATA" if network else "DISABLED") for r in refs],
        "sources": [audit_source(root, doc, s) for s in sources],
        "limitations": ["No exhaustive corpus or originality percentage.",
            "No semantic, translated or paraphrase matching.",
            "Metadata is not proof of content, authorial originality or citation correctness.",
            "Snapshot rights and source identity are reviewer attestations; external full-text retrieval is not implemented.",
            "No automated retraction clearance; human review of attribution, chronology and reuse required."],
        "manuscript_transmitted": False, "external_fulltext_adapter": False,
        "plagiarism_verdict": None, "status": "REVIEW_REQUIRED",
        "human_gate": "PENDING", "publication_authorised": False,
    }


def write_private(path, value):
    # Never overwrite a prior report; local storage only.
    fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
    with os.fdopen(fd, "w", encoding="utf-8") as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write("\n")


def public_probe():
    # Fixed published public identifiers; no manuscript, API keys or arbitrary URLs.
    request = paced_transport()
    for provider, doi in (("crossref", "10.1038/nphys1170"),
                          ("datacite", "10.14454/qdd3-ps68")):
        status, body = request(provider, doi)
        if status != 200:
            raise RuntimeError(provider + " live metadata probe HTTP " + str(status))
        record = metadata(provider, body, doi)
        if provider == "crossref" and norm(record["title"]) != "measured measurement":
            raise RuntimeError("Crossref public fixture title mismatch")
        print(json.dumps({"provider": provider, "doi": doi, "http_status": status,
                          "response_sha256": sha(body), "checked_at": now(),
                          "result": "LIVE_PUBLIC_METADATA_SCHEMA_PASS"}))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    scan = sub.add_parser("review")
    scan.add_argument("request", type=Path)
    scan.add_argument("--out", type=Path, required=True)
    scan.add_argument("--network-public-dois", action="store_true",
                      help="Explicit opt-in: send only individually confirmed public DOI identifiers")
    sub.add_parser("public-probe")
    args = parser.parse_args()
    try:
        if args.command == "public-probe":
            public_probe()
        else:
            write_private(args.out, review(args.request, args.network_public_dois))
            print("REVIEW_REQUIRED / HUMAN_GATE_PENDING — private local report created")
    except (OSError, ValueError, RuntimeError, http.client.HTTPException, RecursionError):
        parser.exit(2, "Integrity check blocked or incomplete; inspect local inputs or provider availability.\n")


if __name__ == "__main__":
    main()
