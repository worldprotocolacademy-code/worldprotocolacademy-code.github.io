# WPA Protocolometry Connector and Portfolio Measurement R01
Controlled review candidate · 1 December 2026 · base da1c14403d4d02f56fb5bd2339c8576d8c6becb6.

## Purpose and scope
Preserve the four scientific pillars and Institute Index R0. Separate connector reachability, Worker response timestamp, actual upstream source timestamps and independent verification. Extend the existing central portfolio planner, not the institutional measurement index. Neither campaign priority nor website analytics is an institutional score. No Worker deployment or data rewrite.

## Evidence
- The supplied page reports Failed to fetch and a safe fallback. Direct public endpoint access was also unavailable from the review session; exact root cause is not proven.
- Repository Worker source buildProtocolometryDigest fetches static public assets with empty fallbacks, then generates a new timestamp. A valid HTTP response may therefore contain stale or missing upstream data. Worker response count is reported metadata only.
- Main's tools/wpa-watch/status.json generated 2026-11-12T19:55:14.503Z, reports 160 items and 47/48 sources; journal/watch/editorial-queue.json generated 2026-11-12T20:16:12.900Z, with 160 queue entries and matching upstream metadata. These are historical repository snapshots, not current verified feeds. No topic total is inferred from queue length.
- Institute Index measurement-chain-status.json updated 2026-09-22: 0/16 passed, 2 in progress, 10 not started, 4 locked; release R0. No change to weights, gates, PSPI, scores, canonical institutional data, REV2/REV7 or D002.

## Candidate implementation
Strict count and timestamp parsing, explicit Worker-reported mode, 24h proposed freshness threshold, no inferred verification, dated same-origin snapshot only if its cross-reference metadata agrees. Unknown or failed values remain unknown; no fake zeros from the UI. Source freshness of a Worker response is always unestablished even if the response timestamp is fresh. Snapshot counts remain separately labelled and historical. Bounded requests, abort and race guards, text-only rendering, JSON export with governance. Existing public health link stays available. No secrets.
The existing scripts/wpa_portfolio_campaigns.py gains optional --include-tools. Seven bilingual tool candidates cover Symbols, WPAWS, Audio Media Engine, Diplomatic Analysis Lab, Institutional Evidence, Sublimate and Protocolometry. Scores use proposed editorial weights 30/25/20/15/10 for value, audience, evidence readiness, reach and efficiency. Default bibliography output and its original suggested waves stay unchanged. No dependency on unmerged PRs #787–791; no claim that their new features are deployed. Tool drafts have no schedule, paid offer, posting permission or measured demand. The earlier branch-specific rankers should be reconciled into this shared registry after acceptance, not run as competing schedules.
Run:
- node --test scripts/test_protocolometry_connector_r01.cjs
- python scripts/wpa_portfolio_campaigns.py --self-test
- python scripts/wpa_portfolio_campaigns.py --include-tools --output /tmp/wpa-portfolio-review.json

## Measurement and monetization hypothesis
Keep the public methodology and correction route accessible. Candidate original teaching products: measurement-literacy workbook (EUR 9–19), original case practicum (EUR 29–59), instructor collection (EUR 99–199/year) only after real teaching acceptance, rights, legal/consumer/tax/payment and support review. Never sell accreditation, rankings, favorable scores, third-party content, or imply external recognition. Separate paid service quality from academic judgments; conflict-of-interest checks and correction rights remain mandatory.
Use aggregate platform data only: visits, completed learning exercises, qualified enquiries, paid orders, refunds and net revenue where actually measured; count definitions and reporting windows must accompany measurements. Unknown = null, not zero. Compare like-for-like windows; no automated promotion, purchases, outreach, ranking, or tracking. Proposals are not forecasts.

## Acceptance
CI tests added for pure helper, historical snapshot, HTML syntax, existing portfolio self-test and all seven tool rows. Runtime, CORS, accessibility, user/browser acceptance, independent source freshness, exact rights/legal/payment checks pending. No automated source refresh or repair of backend. Revert candidate to roll back. R0, all protected data and Worker code untouched. No new subscription, spend, deployment, automatic release or external posting.
