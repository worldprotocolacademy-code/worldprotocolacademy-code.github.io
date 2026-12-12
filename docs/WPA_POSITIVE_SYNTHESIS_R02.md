# WPA Positive Synthesis R02 — review candidate / Работна верзија

Owner / Сопственик: WPA / Sande Smiljanov. Development mandate: 12 December 2026.
Origin: owner-supplied summer 2026 prototype developed with Kimi, `wpa_positive_platform_v3.1_FINAL.html`, SHA-256 `116597e7181f120998b78a79cbb50758e04cf83f0f809f36f5189e698e3ba696`. Original is not redistributed. Extracted design concepts: positivity and constructive responses (lines 592–666), source and content assessment (1763–1906), scenario cards (170–223), action/impact and learning ideas (851–890, 1020–1059). Demo numbers, platform claims, source trust percentages, payment lists, simulated blockchain/NFT and predictions are not imported as evidence or functionality.

## Doctrine / Доктрина

**Evidence before positivity; critical public-interest information is never suppressed because it is negative.**
**Доказите пред позитивноста; критичните информации од јавен интерес не се потиснуваат затоа што се негативни.**

WPA is an independent digital educational, research and authorial platform in development, test and pilot phase. The adapter is read-only, offline and bounded to registered public-source evidence. It is not an intelligence, surveillance, investigative or operational system. No commercial offers, payments, services, memberships, certification, model/provider calls, automatic posting, deployment, knowledge ingestion or doctrine changes. Human Gate remains separate. No claim of global uniqueness, scientific validation or public platform activation.

## Five connected mechanisms / Пет поврзани механизми

1. Truth & Evidence — check R01 report integrity, current registered source paths, file SHA-256 and exact excerpt presence; hold missing evidence or contested records. Exact evidence linkage is NOT verification of a factual claim, source independence or reviewer identity. No truth percentage or domain-name trust score.
2. Constructive Opportunity — preserve every R01 maintenance finding and derive a bounded proposed next step from its existing priority and state. Preserve critical alerts first for triage. Apply the R03 review policy below for constructive priority. No sentiment score. Operators supply criticality and proposed responses.
3. Predictive Scenario — ordered low/base/high integer assumptions with unit and basis. No probability or forecasting accuracy claim.
4. Institutional Impact — baseline, reported observation, target, direction, delta and target comparison only with linked evidence; missing observations remain null. Evidence linkage is not independent measurement or causality.
5. Adaptive Learning — content fingerprints, new/changed/unchanged/not-observed comparison and evidence-linked proposed lessons. Nothing is automatically closed, promoted, ingested or applied.

Existing R01 core and governance contract remain unchanged. R02 is a downstream bounded adapter in the same site-quality pipeline; no parallel authority. Optional Value Loop R01 report (#826, separately reviewed) is linked by matching task identifiers and digest; exact core binding is not present in the R01 Value report, and that limitation is explicit. No dependence on merging #826 and no commercial activation.

## Reproduce / Повторување

Python 3, existing repository dependencies. From repository root:

```sh
python -m unittest discover -s scripts -p 'test_wpa_positive_synthesis.py' -v
work=$(mktemp -d)
python scripts/wpa_institutional_synthesis.py --report "$work/r01.json"
python scripts/wpa_positive_synthesis.py --synthesis "$work/r01.json" --report "$work/r02.json"
```

The second command preserves the full R01 output; a compact console summary is not accepted as a full report. The R02 adapter reads that report and derives maintenance opportunities. An explicitly supplied public-source JSON file can be passed as `--input`; use `--previous` for the previous R02 report and `--value` for a separately generated full Value Loop report. Output files must be new and outside the repository. Use only public data, never personal data, private correspondence, private case files, or secrets. Do not publish local reports automatically. Console output contains counts and digest, not candidate text.

Input contract (illustrative template; replace placeholders with actual registered paths, exact hashes and exact text; not a factual record):

```json
{
  "schema_version": 1,
  "candidates": [
    {
      "id": "example-01",
      "domain": "research",
      "claim": "Operator-proposed factual claim",
      "critical": true,
      "review": "UNREVIEWED",
      "evidence": [],
      "response": {
        "action": "Review a proposed constructive response",
        "owner_role": "Editor",
        "expected_outcome": "Document an evidence-based next step"
      },
      "scenario": {"unit": "completed exercises", "low": 1, "base": 3, "high": 5, "basis": "Illustrative assumption only"}
    }
  ]
}
```

Evidence entries: `{"path":"registered/local/path","sha256":"64 lowercase hex characters","excerpt":"exact substring in source"}`. Review values: UNREVIEWED, SUPPORT_RECORDED, DISPUTE_RECORDED, REFUTATION_RECORDED. Records are supplied, never authenticated as reviewer actions. Optional impact: metric, unit, baseline, observed, target, direction (INCREASE or DECREASE), evidence. Optional feedback: lesson, evidence. Missing evidence is held and critical information stays visible. Do not infer facts from the illustrative template.

## PP-12 acceptance and release

- Mandate, user need, scope, evidence and architecture: documented here; owner-authorised development, not a public release.
- Implementation: scripts/wpa_positive_synthesis.py; acceptance tests: scripts/test_wpa_positive_synthesis.py; existing CI runs the R01 and R02 chain.
- Tests cover ranking, critical retention, missing/stale/forged evidence, source-domain spoofing, exact digest, governance drift, no auto release, scenario limits, impact nulls, nonclosure, deduplication, optional Value Loop and deterministic output. Exact-head CI results must be read separately; a test file is not a passed test.
- Software runtime, external feed connection, browser UI, real-world impact evaluation, independent reviewer authentication, calibration and legal/commercial readiness are NOT VERIFIED / outside this candidate. Accessibility: no new UI. No personal profiling, data migration or new external dependency.
- Human Gate: review the exact PR and actual CI before any merge; release requires separate authorisation. Rollback: revert this PR; R01 and its earlier source contract remain unchanged. No automatic activation or publication.

Next gated phases: curated public-source Journal Live/Watch input mapping, prospective independent editorial benchmark (including critical and constructive controls), browser presentation and governed distribution, actual outcome measurement, and comparative originality research. This R02 is a working offline prototype, not a live social network or world-first claim.

## Journal Watch discovery extension — 12 December 2026

Optional `--journal-as-of YYYY-MM-DD` attaches the existing local Journal Watch topics and editorial queue to the R02 review report, with their SHA-256 digests and exact identifier reconciliation. All records are preserved; criticality and constructive relevance are unassessed until editorial review. A snapshot older than two UTC calendar days is marked STALE_HOLD. The age limit is an explicit pilot policy assumption, not a scientific validation threshold. No local snapshot, recent timestamp or title proves factual accuracy or live external connectivity. Stale discovery is held without concealing unrelated maintenance findings. An editor must inspect the original sources and supply evidence-linked candidates to R02; this is discovery, not automatic promotion. Tests cover fresh/stale data, duplicate IDs, future and mismatched snapshots, and the actual repository snapshot. No new network request or publication. Independent editorial validation, comparative originality study and public UI remain separate gates.

## R03 · Проверка на релевантноста / Relevance review

Доказната врска и оценката за поткрепеност се одделни. Критичните предупредувања остануваат видливи. За нив е задолжително образложение пред влез во прегледаната листа. Не се одобрува објавување.

Keep the R02 transport and R01 contract. Use ranking_policy=R03 to distinguish results. First run without a ledger. All records remain visible for triage in candidates, including unsupported critical alerts in critical_review_queue. Only reviewed_order represents eligible items. Within each tier domain and ID determine order. The legacy truth.state reports linkage or dispute only. No inferred semantic verification. All unreviewed items lack constructive priority.

Before review set critical_reason for critical items. Two independent editors must separately examine the original source, context, currency, units, contradictions, critical rationale and proposed response. Record pseudonymous IDs only. An editor should reject unrelated evidence even when the numbers match. Supply a separate local ledger with this shape, replacing the placeholder with relevance.binding from the first pass:

```json
{"policy":"R03","decisions":[{"binding":"<64 lowercase hex>","votes":[
 {"reviewer":"editor-a","decision":"SUPPORT","basis":"Illustrative only, replace with source reasoning"},
 {"reviewer":"editor-b","decision":"UNKNOWN","basis":"Original context unavailable"}
]}]}
```

This example holds. Use --ledger FILE --ledger-digest HEX. The custodian supplies HEX separately using wpa_institutional_synthesis.fingerprint on the parsed ledger, not the raw file. Protect the digest outside candidate intake. This is integrity checking only. It cannot authenticate reviewers, prevent aliasing, establish independence or stop someone controlling both inputs. Never treat a local ledger as publication authority.

Two to eight distinct reviewer IDs must unanimously SUPPORT the entire bound row. REJECT or UNKNOWN, a changed row, missing evidence, dispute, missing critical reason or unmatched numeric token prevents eligibility. A stale binding has no effect. Literal numeric matching is conservative, can reject translations and cannot detect swapped units, time periods, negation or unsupported causality. Impact and learning remain separate reported fields outside this check.

Validation target: 99.99% precision among eligible claims against blinded independent adjudication. Track coverage, critical recall, abstentions, false promotions and uncertainty separately. Empty reviewed_order has undefined precision. Do not count automated tests or repeated variants as independent observations. No measured accuracy or release claim.
