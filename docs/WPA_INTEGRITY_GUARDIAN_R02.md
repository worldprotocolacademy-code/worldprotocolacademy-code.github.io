# WPA Integrity Guardian R02 · 2.0.0-rc1
Status: isolated review candidate. Not deployed. Parent Guardian remains unchanged in authority and runtime status.

## Purpose
Compare public DOI bibliographic records against a manuscript reference list using official Crossref and DataCite APIs; compare locally supplied, rights-confirmed text against an identified manuscript. Distinguish metadata checks from source-specific textual evidence. No automated plagiarism finding.

## Run locally (Python 3.12+, standard library only)
Keep the manuscript, source files, request and reports OUTSIDE Git, web roots, public artifacts and synced folders. Use UTF-8 TXT extracted by the reviewer from the exact document version; record the original document-to-TXT mapping separately. Input files must be regular relative .txt files without symlinks. Supply SHA-256 for the exact bytes. The JSON request is also hash-bound.

    python scripts/wpa_integrity_guardian.py review /private/review/request.json --out /private/review/report.json

Default is offline. To consent to disclosure of individually confirmed public DOI identifiers ONLY:
    
    python scripts/wpa_integrity_guardian.py review /private/review/request.json --out /private/review/report-network.json --network-public-dois

Never use real unpublished material in CI. No secret, account, payment or provider key is required. Reports are private local files; the CLI refuses to overwrite existing output. Choose private permissions/access control appropriate to your OS; no secure storage guarantee.

Request schema example (replace placeholder digests with SHA-256 of each actual file):
    
    {
      "schema": "wpa-integrity-review-request/1.0",
      "document": {"path": "manuscript.txt", "sha256": "<64 hex characters>"},
      "references": [{
        "id": "R001", "doi": "10.1038/nphys1170",
        "title": "Measured measurement", "year": 2009,
        "first_author_family": "Aspelmeyer", "public_doi_confirmed": true
      }],
      "sources": [{
        "id": "S001", "kind": "EXTERNAL_SOURCE_SNAPSHOT",
        "path": "source.txt", "sha256": "<64 hex characters>",
        "source_url": "https://example.org/public-work",
        "locator": "Example: version 1, page 3",
        "rights_basis": "EXPLICIT_PERMISSION",
        "rights_evidence": "Example only: record actual written permission and scope",
        "comparison_permission_confirmed": false,
        "source_identity_confirmed": false
      }]
    }

Only set the last two fields true when a human has actually verified permission and identity. WPA-owned sources use kind WPA_CORPUS and rights_basis WPA_OWNED. Permission to compare is not permission to publish or ingest. The supplied snapshot is never automatically fetched. Unknown rights block reading the source. Compare text using exact normalized token windows of at least 12 words; reported offsets are zero-based Unicode character ranges in the TXT files, end exclusive. First-occurrence matching is bounded and can miss alternative occurrences. A missing match is not originality, translated similarity or semantic clearance.

## External verification
Crossref: https://www.crossref.org/documentation/retrieve-metadata/rest-api
DataCite: https://support.datacite.org/docs/api-get-doi
Requests go sequentially to fixed TLS endpoints with conservative pacing, bounded response sizes and no redirects. Only fall back to DataCite after Crossref 404. Metadata may be incomplete or wrong; publisher version, author name variants and publication-year conventions need human review. No DOI match proves text attribution. No absence of retraction signals proves that a work is not retracted.
Public acceptance probe (two published example DOIs only, no manuscript):
    
    python scripts/wpa_integrity_guardian.py public-probe

Probe output is timestamped metadata-response evidence, not academic source-content verification. CI must fail if this live probe fails; fixture success cannot substitute for network evidence.

## Independent review handoff
A qualified independent reviewer checks the report, opens the original permitted source via Academic Search Hub or publisher/library access, verifies version, date, page/section, quotation and citations; records own name, conflicts, dated evidence and recommendation. Author can respond to flagged candidates. Human editor decides correction/review/rejection under existing WPA policies. Never infer misconduct from missing identifiers, a high similarity candidate, self-reuse, common/legal language or machine agreement.

## Integration and release
This candidate extends the Guardian registry with a pointer only. Its current_runtime flags are NOT switched on. Existing synthesis loop stays offline. No public upload/UI, external full-text crawler, semantic or cross-language model, commercial similarity database or authenticated reviewer portal in R02. Restricted sources stay external-link/manual mode. No automatic grant, publication, deployment, corpus ingestion or disciplinary action. Future adapters require separate licensing, security, privacy and acceptance review.
Rollback before release: close the draft PR. After an authorised merge, use a reviewed revert. Human Gate: HOLD until actual acceptance and independent academic review.
