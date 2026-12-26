# WPA AI-NATIVE 2027 R04 — constructive synthesis, Social Radar and Value Loop
Review stack over R03 #894, exact source head 0834f010720316e51a7e7c1a560b344c7f2e9390. Human Gate HOLD. Neither R03 nor R04 is merged into main or deployed. R03 had 15/16 completed CI passes and one **LIVE_NOT_VERIFIED**: the Practical Protocol SAFE Release base diagnostic compared R02 draft source against public wpa-performance.js, which served different bytes (both normal and cache-busting path). Source validation passed. The audit is retained, not silenced or interpreted as a deployment authorization.

## What's implemented
- Eight previously absent, exact #846 candidate files: Positive Synthesis R02 and Value Loop R01, their specifications, tests, portfolio and existing bilingual educational briefing pilot. No claims of uniqueness or independent validation. Ten portfolio sectors with actual revenue, cost and verified demand **null**. Three illustrative scenario calculations, not approved offers or forecast. The historical evidence-first positive synthesis algorithm preserves negative/critical information and unresolved tasks, checks exact source excerpts and hashes, and separates candidate action, scenario, impact and learning from authority. It consumes a full existing institutional synthesis report, not a fabricated substitute.
- Daily conductor now produces `r04/operating-review.json` (file hashes, bytes, explicit review tasks, blockers first), `r04/value-portfolio.json` (when registry sources validate), and `r04/measurement-intake.json` (missing evidence HOLD). All are included in the manifest. Draft output is not audience value or publication, and inventory is not an independent factual check. Full constructive synthesis requires separately supplied core report; it is not simulated in the daily stage.
- Existing Social Radar R01 evaluated locally through its actual JS function, with manual Threads channel and explicit Threads post URL validation. No account connection, automatic posting, scraping, paid provider, Hype, or promotion. A separate private operator-measurement CLI links actual supplied local evidence file hashes to reported aggregate amounts and metrics. Closed period, EUR integer cents, duplicate records and receipts blocked; absent amounts remain null, explicit measured zero remains zero. No PII in schema; never put receipts in the repository. A hash proves local bytes, not accuracy, rights, independent verification, accounting completeness or real demand. Recorded net is not profit or sustainability. Review output is separate from checkout and cannot overwrite existing output.

## Local reproduction
```sh
node workers/wpa-sublimate-engine-v0.3.0/extract-bundle.mjs
python -m unittest discover -s tests -p test_wpa_r04_review.py -v
python -m unittest discover -s tests -p test_wpa_daily_conductor.py -v
python -m unittest discover -s scripts -p test_wpa_value_loop.py -v
python -m unittest discover -s scripts -p test_wpa_positive_synthesis.py -v
node --test social-studio/planner/model.test.mjs social-studio/planner/radar.test.mjs
```

Private operator review (place evidence and receipts outside checkout):
```sh
python scripts/wpa_r04_review.py --evidence /private/operator/period.json --output /private/operator/new-review.json
python scripts/wpa_r04_review.py --core /private/core.json --candidates /private/candidates.json --output /private/new-synthesis.json
```

Evidence input shape (empty illustrative template, NOT a real measurement):
```json
{"schema":"wpa-r04-operator-evidence/1","period_start":"2026-12-01","period_end":"2026-12-25","currency":"EUR","fixture":true,"finance":[],"social":[]}
```
Finance row fields: id, product (portfolio ID), kind (revenue_cents, cost_cents or reported_demand_count), amount (integer), receipt {file,sha256}. Separate receipt per aggregate row. Social fields: id, channel, format, url, published, checked, publication_receipt, metrics_receipt; optional impressions, views, ctr, hold, baseCtr, baseHold, comparable and correction. Receipts named simple files adjacent to the JSON, no path traversal or symlink; local SHA-256 must match. Publication/metrics are operator-reported even after linkage. No Hype eligibility is inferred. Set fixture false only for actual supplied evidence; human approval remains distinct.
 
## Evidence and open gates
Local: 13 new R04 integration tests; 4 existing Value Loop and 15 existing Positive Synthesis tests; 21 Social Radar/planner tests (53 relevant tests). R03 source regression retained. No real operator receipts provided. No actual cost/revenue/audience measurement, no paid service, no autonomous external publication or live activation. Prior R03 production hash mismatch remains a release blocker, not bypassed.
