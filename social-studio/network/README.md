# WPA Global Media Network v0.2.0
Status: draft-only review candidate, not deployed or connected to live platform APIs.

## Integration
Uses the existing Social Command Centre, not a parallel publishing system. Reads the canonical platform registry, Social Bridge and distribution queue, and shows mismatches rather than asserting that stale queue values or registered links prove live delivery. Uses REV7 institutional candidates, which remain pre-publication records. No individual profiles, contacts or scraping. Six-domain policy applies to this module, including Artificial Intelligence; it does not silently rewrite the existing Journal Live five-field taxonomy.

## Use
Open /social-studio/network/ on a same-origin preview. Inspect the channels. Search the REV7 corpus by field and name/country/type. The displayed score is a count of literal keyword matches, not a validated professional index. Enter a public WPA canonical page, title, reviewed factual core and actual language, select channels, generate and export a draft. The factual core is unchanged; format notes are suggestions, not rendered media or translations. Review all variants and use the existing Social Command Centre for the editorial and Human Gate process. The NEWS status is date-checked and always held for separate editorial approval.

## Acceptance
Node tests cover scope, registry reconciliation, candidate labelling, source URL safety, immutable factual core, stale and current NEWS holds and no release authority. Browser verification and platform delivery remain separate gates. This is not a server scheduler, live external discovery engine, CRM, automatic translation or publisher. No secrets or personal data in this public path. No automatic sends, unsolicited messaging, purchased followers, advertising or covert profiling.

## Next bounded release
Authenticate the operator on a protected backend; verify official account ownership, consent and current API policy per platform; create server-side scheduled candidate production with a kill switch, least privilege, audit trail and idempotency. Confirm each adapter by test delivery and explicit Human Gate. Aggregate analytics only after verified connections. No live activation under this PR.

Rollback: revert this PR; no existing publication flow or stored data is modified.

## NEWS connected-vessels handoff (v0.2)
Consumes the exact current corrected NEWS web bundle and editorial-report.json from PR #773 contract, not the old public status alone. Nine named files; checks seven output hashes, same-day Skopje date, report bound to manifest bytes, source/analysis mappings and reviewer evidence text hashes. This checks data consistency, not independent fact verification or reviewer identity. Browser import is local, not an authenticated approval. Generates one deterministic draft plan per registered channel, facts and WPA analysis kept separate, original and evidence URLs preserved; AI is a secondary keyword topic, not a new upstream NEWS taxonomy. Only the Macedonian master is passed; translation and media remain separate.
CLI: node social-studio/network/news-handoff-cli.mjs WEB_DIR EDITORIAL_REPORT /tmp/new-handoff.json
The read-only workflow on main runs after successful trusted-main WPA Media Programmes Production; exact run artifact only, no PR artifacts, reruns canonical Python audit, archives a draft only. The workflow depends on the #773 validator being on main. It can be paused with repository variable WPA_NEWS_SOCIAL_HANDOFF_PAUSED=true. No workflow dispatch/publish or credential write under this PR. Stable daily delivery keys support a future server-side unique ledger but do not enforce persistent deduplication. Corrections use a different revision hash and must be reviewed; no automatic replacement. External delivery, actual analytics, verified platform adapters and browser acceptance with real corrected data remain open.

## Virtual Sande connected-vessels coordination
The canonical module registry and V07 now reference the Global Media Network, Social Command Centre and NEWS. The central orchestration plan and v35.2 route resolver recognise media intents. Only the v35.2 connected-vessels **source candidate** exposes a fixed read-only GET /media-network/plan; no model invocation, external fetch, private data or publication authority is added. The protected v35.1 production and staging entrypoints are unchanged and byte-identical; any future Worker cutover requires its own staging acceptance and protected release. The existing /ask, symbols router and production deployment state are not changed. The Virtual Sande Lab has a local media coordination tab and a human-clicked compose-only question. Global Media Network links back to the Lab. Cloudflare deployment is a separate Human Gate; do not describe the Worker candidate as live until deployed and verified. No automatic social adapter connection or analytics is claimed.

## Durable review ledger (private reference implementation)
Run only in a private operator-controlled environment, outside any web root or public repository. No endpoint, external calls, platform credentials or authority to publish. A persistent SQLite file keeps immutable revision payloads and one pending draft per edition/channel/language. Replays are idempotent; superseding a revision requires the exact current revision hash and marks prior drafts SUPERSEDED in one transaction. Old replays never reactivate drafts. The ledger does not authenticate the input origin: import only a trusted, independently reviewed handoff produced by the validated NEWS pipeline. Do not place it in a public repository or expose it via the browser.
```sh
mkdir -m 700 /private/wpa-review
python social-studio/network/ledger.py --db /private/wpa-review/media.sqlite ingest /private/verified-handoff.json
python social-studio/network/ledger.py --db /private/wpa-review/media.sqlite status
# Correction: add --supersedes EXACT_CURRENT_MANIFEST_SHA256 to ingest.
```
No scheduled persistence is implied by GitHub Actions artifact storage; a real authenticated persistent backend, transactional delivery claims and provider receipts must be separately deployed and verified. Local ledger tests cover restart, idempotency, concurrent duplicate ingestion, correction, tampering and authority boundaries. No real delivery claim, receipt, retry or analytics is recorded.
