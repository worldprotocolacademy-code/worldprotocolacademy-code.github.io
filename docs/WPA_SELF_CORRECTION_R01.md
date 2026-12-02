# WPA Self-Correction R01 — controlled extension of existing guards

Status: review candidate, no deployment, no automatic publication or commercial activation.

This engine reuses the existing publication projection generator and immutable-history registry. It adds a bounded offline review of current text surfaces, a conditional adapter for the Symbols factographic register, and an exact draft-copy correction workflow. It does not replace the existing domain-specific checks or infer new facts. The existing site-quality workflow invokes the audit and tests.

## Operation

- Audit: `python scripts/wpa_self_correction.py`
- Prepare candidate copies: `python scripts/wpa_self_correction.py --prepare /path/outside/repository/new-candidate-folder`
- Editable external draft: add `--draft-root /path/to/editable-drafts --draft-plan /path/to/reviewed-plan.json`.
- Each draft plan uses schema_version 1 and edits with path, before_sha256, old, new, expected_occurrences, evidence_ref. Exact-match text only; one edit per file in R01. Evidence references are not independent verification.
- The new output contains before/after copies and a manifest with SHA-256, source, candidate status and audit. Nothing is applied to the repository or original draft. A new candidate folder is required for each run.
- The Symbols adapter uses an isolated copy of known files when its canonical registry and guard are available; absence is explicitly reported. PR #785 remains independent and must be reviewed separately.

## Boundaries

The audit covers an explicit current text target list, the existing canonical projections, and protected archive hashes. It does not scan every project or every line of all uploaded documents. PDF/DOCX, multimedia, semantic fact-checking, external APIs, payment stores, code auto-repair and published journal corrections require separate adapters and evidence gates. Historical PDFs, ISBN/CIP and DOI identities are preserved. The engine never treats a detection, a model suggestion, or an exact-match patch as factual or editorial approval.

Existing validators remain responsible for technical, translation, site and release tests. Candidate output must be reviewed and subjected to the applicable domain tests before a human-approved release. No automated merge, deployment, purchase, message or posting. No new provider calls. Rollback: retain original files; discard the candidate directory or revert the reviewed commit.
