# WPA Synthesis Loop R01 — bounded institutional maintenance

Review candidate; not deployed. Builds on WPA Continuous Institutional Learning Loop, the existing Human Gate policy, the canonical module registry, WIIE and Self-Correction R01. It does not replace the institutional command chain, create a second doctrine, or give itself authority.

## Cycle and actual scope

1. Inventory the current canonical module registry and explicit portfolio anchors. Record local source presence and hashes, not live status.
2. Reuse the existing self-correction audit, protected-history and canonical projection checks.
3. Consolidate related findings, create deterministic review-task IDs and priorities P0–P3, and propagate review impact over an explicitly declared acyclic domain dependency graph.
4. On explicit local request only, delegate isolated candidate packaging to Self-Correction R01.
5. Compare against a previous report when provided. A previously seen task absent this time is not automatically closed.
6. Human review and domain-specific verification precede release. Repeat via the existing CI event or a local command.

The policy assigns the 37 current module-registry entries across 13 institutional domains. Portfolio anchors supplement the registry for journal, media, commerce and events. Funding is an explicit external-adapter dependency, not a connected grant scanner. Registry drift is reported; source presence is not live-service verification. Domain dependency propagation is conservative triage, not proof that every dependent system is broken.

## Run

- Read-only cycle: `python scripts/wpa_institutional_synthesis.py`
- Save an explicit external report: `python scripts/wpa_institutional_synthesis.py --report /path/outside/repo/new-report.json`
- Compare: add `--previous /path/to/previous-report.json`
- Prepare reversible candidates using R01: add `--prepare /path/outside/repo/new-candidate-folder`.
- Tests: `python -m unittest discover -s scripts -p 'test_wpa_institutional_synthesis.py' -v`.

Existing site-quality CI invokes the cycle on its existing events. No new schedule, credentials, AI API calls, network fetches, automatic commit/merge/deploy, live platform mutation, publishing or commercial activation. A future source-monitoring or scheduled adapter requires separate authorization, rights, budgets, and operational tests. A report hash establishes integrity of that report, not factual certification.

## Acceptance and limits

R01 validates policy and graph, detects missing local sources and module ownership drift, reuses protected-file and projection checks, deduplicates selected findings, creates a bounded maintenance queue and comparison, and can request existing isolated candidate generation. It does not provide independent semantic fact-checking, autonomous research synthesis across new external evidence, PDF/DOCX/media/code auto-repair, deployed worker verification, persistent server-side learning, or guaranteed financial sustainability. These remain separate bounded adapters. PR #785 is a conditional dependency; no inference that it has been merged. Keep archival editions, credentials, payments, personal data and constitutional doctrine outside autonomous writes. No unreviewed ingestion of external data. A change to the algorithm or policy needs review. Rollback by reverting this candidate commit; originals remain intact.

## R01 proactive observations extension — 2026-12-01 (PR #757)
The existing event-driven synthesis now reads six fixed repository JSON paths: Watch status/items, Journal Watch editorial queue/topics, WPA NEWS production status and institutional verification status. Check 8-hour Watch and Journal snapshot age, 36-hour media snapshot age (proposed conservative review limits), numerical Watch source health, queue identity/hold and upstream timestamp, and unresolved institutional verification. For each local observation record source SHA-256, observation clock and exact reason; use the existing domain graph to propagate review tasks. Stale or inconsistent signals remain P1 review work, not grounds to bypass protected publication or to disable all consumers. Do not interpret a repository snapshot as the state of live endpoints. Never infer official verification from missing totals. The existing CI runs the observer automatically on its existing push/pull-request/manual events; no new schedule, no external fetch, no paid model, no persistent task database, no automatic repairs or release. Existing constraints and protected canon unchanged. A scheduled run of this loop would require a separate bounded mandate and runner-cost review. Five fixture tests cover fresh versus stale and unknown timestamps, counts, cross-domain routing, provenance and immutable inputs. Integration is a candidate, with exact-head CI results to be checked. Roll back by reverting this extension; no data migration.
