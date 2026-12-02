# WPA Sublimate Research & Learning Pack R01
Controlled review candidate · 2026-12-01 · base da1c14403d4d02f56fb5bd2339c8576d8c6becb6

## Mandate and boundaries
Extend the existing Daily Brief with a bounded, offline weekly research planning product. Primary audience: instructors, researchers and postgraduate students. The actual isolated Worker v0.3.0, existing scheduled workflow, live browser generator, production bridge and canonical data remain untouched. No new schedule, network request, paid API, provider, publishing, posting, DOI, commerce or deployment. No claim that current news is independently verified.

## Evidence
- Daily Product documentation v1.2 (2026-10-29) describes dynamic browser generation plus a scheduled Actions archive, 90-day retention, not daily commits to main.
- GitHub Actions run 46450109608 (2026-11-30) completed test and generate jobs including Product Health Gate and archive upload. Artifact wpa-institute-daily-172 (ID 15392912574) was listed unexpired, expiry 2027-02-28. Artifact contents were not independently extracted here. The scheduled run was created at 15:25 UTC despite configured cron 04:17 UTC. Do not claim exact-time execution or a verified 1 December edition.
- Worker source README records prior 8/8 unit tests, pending secret, CORS and authenticated upstream smoke. This candidate does not reverify or deploy Worker.
- User-supplied Journal Live status is not evidence that each candidate is independently verified.

## Usage (Python 3.12, standard library)
Download explicitly selected daily JSON exports from /institute/daily/ or retrieve dated JSON from the existing GitHub Actions archives. Put them in a local directory. Supply exactly one export per date, one to seven files, within an explicitly chosen seven-calendar-day period. Example filenames are illustrative:
```sh
python scripts/build_wpa_sublimate_research_pack.py --start 2026-11-24 --end 2026-11-30 --output ./review-r01 ./daily/2026-11-29.json ./daily/2026-11-30.json
```
The destination must not exist. The tool creates research-pack.json and research-plan.md. It hashes the exact supplied bytes, checks the daily package's claimed status/boundaries, canonical endpoint, historical generation/source windows, minimum scores and source/domain diversity, and rejects unsafe or homepage-only URLs. Only supported schema 1.0/1.2, HTTPS, 3–10 items per daily export, 48-hour item window and 8-hour packet window. This deliberately stricter local profile may reject otherwise valid exports; correct inputs rather than bypass gates. SHA-256 proves byte identity, not original authenticity. No URL reachability check or independent factual verification. Cross-date deduplication is by normalized article URL, not semantic event clustering. Missing days are explicit. No copied headline or summary in output. Student questions are original generic domain prompts, not final findings.

## Synthesis and promotion
Daily Brief -> explicit local inputs -> historical validation -> candidate URL registry + per-domain bilingual learning questions -> Diplomatic Analysis Lab / WPAWS human research -> Product Factory -> Human Gate. Integration is file-level and manual, not a new autonomous orchestration service. Four bilingual promotional drafts are ranked using 30/25/20/15/10 editorial weights, with null performance metrics, no sales or publishing. Reuse the existing portfolio campaign pipeline once the other pending branches are reconciled.

## Internal monetization hypothesis (not a public offer)
- Free Daily Brief and original sample weekly learning plan.
- Original instructor-reviewed weekly or thematic learning pack: illustrative EUR 5–9.
- Monthly original methodological digest with source locators and teaching rubrics: illustrative EUR 15–25; recurring licence only after genuine delivery and rights, privacy, support, consumer, payment and tax review.
- Instructor/institutional collection: illustrative EUR 99–199 per year, only after pilot acceptance and scoped licence.
Do not sell republished feeds, unverified reports, institutional scores, copyrighted third-party news or alleged operational intelligence. Measure completion rate, qualified enquiries, production time, cost per accepted pack and actual net revenue after approved commerce. No guarantee or new spending. Rights and legal gates are mandatory.

## Acceptance and rollback
Run python scripts/test_wpa_sublimate_research_pack.py. Dedicated tests cover synthetic daily exports, deduplication, missing days, malformed or stale inputs, boundary rejection, deterministic output and commercial locks. Actual CI results, real archive intake, user acceptance and public link/render testing remain pending. To roll back, revert the candidate; no production data is altered. PP-12: scope/build candidate complete; functional, evidence, rights/legal and Human Gate pending. Not a finished paid product.
