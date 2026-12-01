# RAG GATE POLICY

Do not automatically include weak-traceability records in Virtual Sande / RAG.

Legacy minimum screening criteria for human review (not admission):
- authority_score >= 60;
- traceability_score >= 50;
- source identity and permissions are explicitly reviewed; open access alone is insufficient;
- no fabricated metadata exists;
- no external-only source is treated as harvested.

Scribd, Google Scholar, CNKI, eLIBRARY, CEEOL, JSTOR, Project MUSE, ResearchGate, Academia.edu and AD Scientific Index must not enter RAG automatically.

## R01 stricter local gate
The legacy numeric thresholds remain necessary but are never sufficient. The staging evaluator always returns `rag_include=false`. A review candidate requires explicit source verification and human-approval declarations, a named reviewer, explicit record-level verified evidence status, a concrete HTTPS evidence URL and locator, a rights-review declaration, and non-external/non-supplementary classification. These are untrusted declarations until independently checked. No automatic or live RAG ingestion. Open access is not permission or scholarly authority. Search links are not citations. Existing SQLite rows are historical; no migration or admission is performed.
