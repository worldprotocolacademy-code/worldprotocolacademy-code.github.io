# Virtual Sande — WPA Operating Loop R01 / Оперативен циклус R01

**REVIEW CANDIDATE · Human Gate HOLD · 12 December 2026**

## Purpose / Намена

The Smiljanov Synthesis links evidence review, constructive opportunities, correction and measured economic sustainability. Critical evidence stays visible. Engines run locally on an explicit checkout. The protected Virtual Sande workspace reviews a bounded non-confidential summary, not an authenticated live service or financial authority.

- Institutional synthesis R01 and self-correction: existing main after #757.
- Value Loop R01 and First Sale R01: exact candidate blobs from #826 (843dbabd332a4084d8a044268a7bcfd31f5fdcb8).
- Positive Synthesis R02, local Journal Watch adapter, media-validation tools and tests: exact candidate blobs from #836 (f77c5940f3258bb63c2bdc31ff47e2926087c296). No new automatic live-media capture workflow.
- The conductor invokes the existing engines, checks report digests and R02 linkage, and retains full local reports. It separately exports a small summary packet without private ledger data or raw claims. The inherited Value R01 report lacks an exact core hash; the conductor calls both in one run and R02 binds their reports. Digests verify integrity, not truth or independent source authentication.

## Run / Извршување

From the candidate checkout with existing Python dependencies:

```sh
mkdir -p /tmp/wpa-review
python -B scripts/wpa_virtual_sande_operating_loop.py --report /tmp/wpa-review/private-review.json --packet /tmp/wpa-review/operating-packet.json
```

Use new output paths for each run. BLOCKED remains a blocker. Keep the full report private. Optional inputs: --records, --previous-core, --previous-positive, --ledger, --first-sale. Private ledger and first-sale files must be outside the repository. Previous reports are the full individual engine reports, not the combined wrapper.

Review the non-confidential operating-packet.json before selecting it in the configured, authenticated **WPA operating review** mode of Virtual Sande. Select only this file, enter the question and provide existing explicit provider consent. The protected route verifies the signed receipt and strict packet shape; no public corpus search or fallback. The receipt authenticates conversion/transport, not originating engines or truth. The packet is a summary, not the full evidence.

## Self-sustainability / Самоодржливост

Optional local ledger: schema_version=1, currency=EUR, period_start and period_end (closed ISO date interval); integer-cent gross_sales_cents, refunds_cents, payment_fees_cents, direct_cost_cents, fixed_cost_cents, api_cost_cents, tax_reserve_cents, approved_api_budget_cents; evidence_sha256 with sales, costs, api_invoice, budget (SHA-256 strings). Use disjoint categories and the same period. Gross sales before fees and refunds. API costs excluded from other costs. Tax reserve is a cash-planning provision, not a tax determination. Aggregates and evidence digests are owner-reported; no independent authentication. No missing value is treated as zero.

Net sales minus costs and reserves, reported API budget headroom, first-sale readiness and source blockers guide review. Deficit, missing data and exceeded budget retain HOLD. Even a surplus confers no authority to spend, publish, reinvest or activate products. A single period does not establish self-sustaining operation. Education kit scenarios remain assumptions, not actual revenue.

## Release boundary

Reuse the previous engine tests; validate actual combined local run, arithmetic, integrity and protected review contract. Prior draft PRs remain unchanged. Review this combined candidate rather than merging overlapping changes separately. No new deployment, service activation, spending, sales, automatic publication or production configuration change. Roll back by withholding merge, or review dependent changes before reverting the integration. Live protected GPT, source verification, legal/tax/buyer acceptance and financial evidence remain Human Gates.

**Македонски:** моторите за проверка, синтеза, економска пресметка и преглед на првата продажба се поврзани во локален циклус. Системот подготвува наоди и предлози; не се самопрогласува за самоодржлив, не троши и не објавува автоматски. Извештајот за Virtual Sande не содржи приватни финансиски податоци. Човечката одлука останува конечна.
