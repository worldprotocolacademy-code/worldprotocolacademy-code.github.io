# WPA Ecosystem Rescue 2026 — intake candidate R01

**Candidate only.** Base `df2a50535bc5587805749344718f7185091eb6f9`. No merge, Worker deployment, external publication, voice activation or human approval.

## What changed

- The Global Aggregator, Journal Live client and Daily Brief now use a shared browser article URL policy. Python Daily Brief mirrors this contract for the tested cases. Exact official links are kept for reading and provenance; campaign fragments/parameters are removed only for grouping. For the observed DW aliases, `maca` is ignored only on the two exact DW hosts. Different hosts, paths, language parameters and case-sensitive item IDs remain distinct. Matching one source record never means the article is independently verified. The validator for WPA Watch's exact, unmodified links remains unchanged.
- The aggregator shows catalogue match status separately from the intake candidate, refuses ambiguous roots, and records the visible aliases in a technical duplicate group. It does not activate new sources.
- The active Daily Brief browser/CLI support all six disciplinary labels. Selection still excludes stale, weak or off-topic items. Zero coverage is explicit, not substituted with filler. Source diversity counts source host groups, not display aliases and not independent corroborations. Python writes the dated archive without replacing the live HTML entry point.
- Journal Live exposes the separate PR/Communicology/AI filters alongside its legacy combined communication option. Frontend protection does not change the upstream Worker or its data.

## Evidence

The 18 December intake snapshots referenced in the user request show the reported DW aliases and catalogue-versus-availability distinction. A fresh public API read at `2026-12-18T18:24:30.993Z` returned 120 rows (57 diplomacy, 55 security, 8 communication). Three exact article groups had a second alias after canonical comparison. Replay of that unmodified packet through the Python Daily Brief produced 10 selected candidates across 4/6 disciplines (Protocol 0; PR 0), 5 source hosts and a PENDING Human Gate. No results were committed as current news.

Locally: 31 Node tests across intake, media offline, media scope and NEWS web plus 4 separate WPA Watch identity tests; Python deterministic self-test; parse/check and live public packet replay. Five of the Node tests explicitly exercise URL negatives, source catalogue boundaries, Journal HTTP response behaviour, browser-entry-script/Python parity and stale packet closing. Daily and Journal entry script tests use a simulated DOM. A separate real Chromium check passed Media offline reload, no stale data in the shell and online reconnection with mocked upstream. The media generator self-test uses six distinct synthetic source hosts and passes with the same source-host diversity rule. GitHub checks and deployed runtime are separate.

## Not released / remaining

No live Worker hash, source write or provider credentials were changed. The previous integration manifest in the repository is historical and does not establish today's deployed source. Do not run recovery/deploy workflows as part of this PR. Worker-side fixes require independent exact-version capture and an explicitly approved deployment. The upstream WPA Watch main freshness hold must be closed on its own exact tested branch; this candidate neither weakens that gate nor makes branch data look deployed. The Sublimate, Media programmes and Virtual Sande candidates are separate review units. The user retains the Human Gate.
