import json
from pathlib import Path
from urllib.parse import urlsplit

def calculate_traceability(record):
    score = 0
    if record.get("doi"): score += 25
    if record.get("url"): score += 20
    if record.get("source_database"): score += 15
    if record.get("authors") and record.get("authors") != "Unknown": score += 15
    if record.get("year"): score += 10
    if record.get("abstract"): score += 10
    if record.get("open_access") is not None: score += 5
    if score >= 90: tier = "Fully Traceable"
    elif score >= 70: tier = "Highly Traceable"
    elif score >= 50: tier = "Partially Traceable"
    else: tier = "Weak Traceability"
    return {"traceability_score": min(score, 100), "traceability_tier": tier}

class AuthorityEngine:
    def __init__(self, verified_path="wpa_verified_sources.json", overrides_path="wpa_manual_overrides.json"):
        self.verified = self._load_json(verified_path)
        self.overrides = self._load_json(overrides_path)

    def _load_json(self, path):
        p = Path(path)
        if not p.exists():
            return {}
        return json.loads(p.read_text(encoding="utf-8"))

    def calculate(self, record):
        score = 40
        flags = []
        source_type = record.get("source_type", "")
        if record.get("doi"):
            score += 20
        if record.get("source_verified") is True:
            score += 20
        if "Supplementary" in source_type or "External" in source_type:
            flags.append("external_or_supplementary_manual_review")
        score = min(score, 100)
        tier = "A" if score >= 80 else "B" if score >= 60 else "C"
        return {"authority_score": score, "authority_tier": tier, "flags": flags}

    def rag_gate(self, record):
        trace = calculate_traceability(record)
        auth = self.calculate(record)
        # Metadata presence is not proof. Declarations are untrusted review inputs.
        source_type = str(record.get("source_type") or "").strip().casefold()
        source_db = "".join(c for c in str(record.get("source_database") or "").casefold() if c.isalnum())
        blocked = {"scribd", "googlescholar", "cnki", "elibraryru", "elibrary", "ceeol",
                   "jstor", "projectmuse", "researchgate", "academiaedu", "adscientificindex"}
        external_only = record.get("external_only") is not False or "external" in source_type
        supplementary = "supplementary" in source_type or any(s in source_db for s in blocked)
        source_verified = record.get("source_verified") is True
        manually_approved = record.get("manually_approved") is True
        evidence_url = record.get("evidence_source_url")
        evidence_status = str(record.get("evidence_status") or "").strip().casefold()
        try:
            parsed = urlsplit(evidence_url if isinstance(evidence_url, str) else "")
            evidence_ok = (parsed.scheme == "https" and bool(parsed.hostname)
                           and not parsed.username and not parsed.password
                           and parsed.path not in ("", "/")
                           and evidence_status == "verified"
                           and isinstance(record.get("evidence_locator"), str)
                           and bool(record["evidence_locator"].strip()))
        except ValueError:
            evidence_ok = False
        source_eligible = source_verified and manually_approved
        rights_ok = record.get("rights_reviewed") is True
        reviewer_ok = isinstance(record.get("approved_by"), str) and bool(record["approved_by"].strip())
        candidate_ok = (
            auth["authority_score"] >= 60 and trace["traceability_score"] >= 50
            and source_eligible and evidence_ok and rights_ok and reviewer_ok
            and bool(source_type) and bool(source_db)
            and not external_only and not supplementary
        )
        # This local engine cannot authenticate the reviewer or evidence.
        # Never admit a record automatically to a live RAG index.
        ok = False
        reason = "candidate_requires_independent_human_gate" if candidate_ok else "blocked_by_rag_gate_policy"
        return {
            "rag_include": ok,
            "review_candidate": candidate_ok,
            "rights_reviewed": rights_ok,
            "human_gate": "HOLD",
            "reason": reason,
            "source_eligible": source_eligible,
            "evidence_ok": evidence_ok,
            **trace,
            **auth,
        }
