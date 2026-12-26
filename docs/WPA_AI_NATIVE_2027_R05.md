# WPA AI-NATIVE 2027 R05 — bounded autonomous operations and self-correction
Review-only stack over R04 #895, exact base 5cd62dab89826bf7a3cc3f1cb0a76e9f4fbd0dcb (11/11 native CI passed). Human Gate HOLD; no merge, production deployment, provider, payment, commercial activation, external publication, or canonical changes.

## Actual operational cycle
1. Read the existing allowlisted Journal Live endpoint; at most three attempts for transient transport/selected HTTP errors; rate limits, Retry-After and permanent failures stop. No stale fallback. A fixture never calls the network.
2. Call the actual daily conductor R01–R04 and validate its manifest. Prepare the existing Institute Daily Brief, Journal candidates, Vatican pilot, Sublimate, NEWS, Protocol TV, Virtual Sande evidence handoff, operating review and portfolio when their source gates pass.
3. Execute the existing WPA self-correction engine in bounded isolated output outside the repository. It protects canonical history; only allowlisted projections may have candidate before/after files. Verify actual hashes, exact preimages and complete package inventory; never apply or promote changes.
4. Invoke existing Institutional Synthesis with actual repository inventory, audit and local proactive observations at the cycle clock. Feed the full report to Value Loop and Positive Synthesis (not a compact placeholder). Keep prior report digests and unresolved issues; disappearance from observation is NOT resolution. Failures produce HOLD, not invented success.
5. Store append-only cycle receipt, file hashes, mode, time, engine revision, prior receipt hash, issue queue and authority. Same-day replay returns the exact intact receipt; changed fixture or engine requires separate reviewed state. A held day may be retried once explicitly (two attempts maximum), separate from three transient intake attempts. POSIX lock blocks concurrent cycles; crash-staging is not reused.
6. Public vs fixture histories are separate. Actual revenue/cost stay null; R04's separate private operator receipt intake can measure reported amounts without depositing private receipts in scheduled/public artifacts. Full economic sustainability, real audiences, audiovisual rendering, external runtime health and actual operator approvals are unproven.

## Persistence after owner approval only
Existing CI schedule remains constrained to main AND owner-controlled WPA_AI_NATIVE_REVIEW_ENABLED=true. No setting was changed. Read-only GitHub artifact lookup restores the latest available main public review history. Every retained receipt link is checked, and full files of latest two cycles are checked. A compact export copies those two complete cycles plus older receipt headers (does not delete local originals). Scheduled artifacts retain 30 days; archive expiration or absence of previous retained history cannot prove continuity; manual backup/retention remains necessary. The future scheduled GitHub restore path is source-configured, not exercised on production. Local multi-day export/restore is tested. No real source request is needed in PR CI.

## Reproduce
Linux/POSIX Python 3.12, Node 22, existing repository dependencies.
```sh
node workers/wpa-sublimate-engine-v0.3.0/extract-bundle.mjs
python -m unittest discover -s tests -p test_wpa_autonomous_operations.py -v
python tests/wpa_r05_fixture.py > /tmp/wpa-r05-fixture.json
python scripts/wpa_autonomous_operations.py --state-dir /tmp/wpa-r05-review --fixture /tmp/wpa-r05-fixture.json --fixture-time 2026-12-27T06:00:00+00:00 --require-audit
```
That last full source audit runs on the complete checkout in PR CI; the data is clearly synthetic. Unit tests exercise the real conductor, correction candidate packaging, persisted receipt logic, failure paths and mocked core status; do not mistake unit fixtures for the full repository audit. Run public mode manually only under applicable authorization using a directory outside the checkout; on failure read its HOLD receipt, not a previous day's product. No arbitrary autonomous code rewriting, provider activation, or external release.

## Gates still open
R03 #894 source CI passed except Practical Protocol SAFE live base diagnostic (wpa-performance.js live vs draft hash mismatch); no override in R05. Authentic public source ingestion, real protected multimodal and Sublimate services, native voice rights and rendered media, real income/economic validation, full 17-paper journal evidence and owner-approved release remain separate. R05 creates review products; it does not make these external dependencies fully autonomous.
