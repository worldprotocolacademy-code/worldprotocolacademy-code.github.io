# WPA Academic Search Hub R01 — controlled bibliographic workspace
Base da1c14403d4d02f56fb5bd2339c8576d8c6becb6 · 2026-12-01 · RESCUE/FINISH candidate.

## Mandate, need and scope
Researchers, lecturers and postgraduate students need traceable candidate bibliographies, not fabricated citations or automatic scholarly evaluation. Preserve 37 external discovery links and staging label. The 33 separately configured Python connectors (7 marked harvestable) do not imply working retrieval. Exact Core 10 filter, honest status, storage-failure handling, no search URL as citation. No automatic API calls, crawling, publication or RAG ingestion.

## Changes and acceptance
- Session-only manual evidence ledger with single-record user-supplied Crossref JSON import, conservative DOI syntax, HTTPS candidate URL validation, 100-record bound, DOI/exact URL duplicate check, add/edit/remove, JSON export and restore, Markdown bibliography draft. Import strips asserted approval flags; does not authenticate records. Not semantic deduplication, DOI resolution or formal APA validation. Export before reload. Existing analytics script unchanged; no confidential information.
- --query and --full now fail explicitly instead of simulating successful retrieval. --test remains a synthetic staging exercise; no live database migration.
- RAG gate retains legacy numeric thresholds but always returns rag_include=false. Explicit source review, verified evidence status, evidence locator, rights review and named reviewer declarations can create a review_candidate only. None is authenticated by code; no automatic live index insertion. The positive CI fixture tests candidate eligibility, not ingestion; negative fixtures test rejection.
- Acceptance criteria: Core 10, valid local candidates, malformed inputs fail, DOI/URL duplicates rejected, JSON roundtrip, false approval flags reset, safe rendering, legacy restricted-source and staging contracts preserved. Run node --test tools/academic-search-hub/evidence-ledger-r01.test.cjs and existing Academic Search Hub CI. Browser keyboard, responsiveness, file-picker/download, real source availability, source-specific API terms/rates, authenticated reviewer/evidence and RAG integration remain separate acceptance requirements.

## Connected vessels
Academic Search -> candidate bibliography export -> manual original-source review -> Research Output Builder -> WPAWS -> Product Factory -> Human Gate. This is a manual file-level route, not automated integration. No protected data, Worker, publication metadata or secrets changed.

## Central promotion and commercial hypothesis
The data-only campaign fragment marketing/campaigns/WPA_ACADEMIC_SEARCH_R01.json follows the proposed registry schema of PR #792. Consolidate it into that registry after integration review; it is not an active campaign or an additional ranking engine. Four educational use cases: source discovery, DOI review, duplicate review and bibliography export. Focus on instructor pilots and approved LinkedIn/YouTube educational demos. Free external discovery and ledger; potential original source-verification workbook EUR 9–19, instructor practicum EUR 29–59, future institutional workspace EUR 99–199/year after actual features, teaching acceptance, rights, privacy, consumer, tax/payment and support review. No sale of public metadata, third-party texts, favorable scores or accreditation. All prices are internal hypotheses, not offers or forecasts. No automatic posting, outreach or spending; unknown metrics remain unknown.

## Packaging and Human Gate
Candidate code, tests, policy, documentation and campaign input. Roll back by reverting candidate; export session records before navigation. PP-01–07 scope/build, PP-08–10 integrated tests and independent source/rights review pending, PP-11 candidate files, PP-12 HUMAN GATE HOLD. No new paid services, deployment, sales or external promotion.
