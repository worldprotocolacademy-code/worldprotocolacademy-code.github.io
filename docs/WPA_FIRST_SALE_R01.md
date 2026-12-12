# WPA First Sale — R01 / Прв приход — работна верзија
Date: 12 December 2026. Extension of WPA Value Loop R01 and the existing WPA commerce prelaunch review. No new sales platform or public price change. No authority to publish. Keep the institutional and commercial decisions separate.

## Objective
Finish and sell an existing useful, rights-cleared authorial product before adding new commercial infrastructure. No engagement farming, sale of personal data, pay-to-publish journal, purchased accreditation or paid favourable conclusions. Preserve free source works and the first WPA Journal issue.

## Product sequence
1. State Symbols MK/EN, existing EUR 19 price in commerce config. Use only the version whose exact buyer ZIP, corrections, rights and delivery have been reviewed. The factographic register of 1 December 2026 records 26 dispositions, not proof of application to the buyer PDF. Check the actual current package against every applicable disposition; do not silently rewrite the protected print master. Verify electronic edition metadata, if applicable. A version name such as FINAL or PROTECTED is not evidence.
2. Compendium, existing EUR 59 price. Reconcile advertised contents with the exact delivered edition; do not change the historical 13 WP/4 PN edition description to a larger count without checking the package. Separate standard and founder products and remove duplicate attachments ONLY after retaining a verified backup and owner approval. Do not claim a numbered founder edition or credential unless the relevant entitlement, inventory, terms and delivery are independently reviewed. Free Zenodo source works remain accessible under their own licences.
3. Bilingual educational briefing kit (existing R01). Complete the small usability pilot; independent review and actual cost capture before considering a paid product. Proposed price in R01 is an assumption, not a commitment.
4. Other portfolio sectors remain candidates until actual demand, delivery and cost are established.

## First-sale operator gate
- Confirm seller identity and applicable Macedonian tax/accounting treatment with qualified adviser. Provider readiness is not local legal approval. Gumroad's Merchant of Record role concerns transaction taxes; it does not determine the creator's local income-tax or registration obligations. Official sources: https://gumroad.com/pricing ; https://gumroad.com/help/article/66-gumroads-fees ; https://www.ujp.gov.mk/mk/javnost/soopstenija/pogledni/1295 (checked 12 December 2026).
- Verify seller and support disclosures, licence/third-party rights, consumer/digital delivery and refund terms, privacy and any applicable electronic edition requirements.
- Back up the existing buyer files. Compare exact names, sizes and SHA-256 of approved files with the actual contents received in a provider-supported test purchase. Test checkout, download, opening/extraction, support and refund handling. Do not count a test as revenue.
- Explicit owner approval of exact edition, price, seller, buyer package, and publication. Review HG2 and HG3. Do not modify public commerce configuration or change payment settings until the canonical governance gate is met.
- After approval only: publish one product; verify the live checkout and delivery; use an existing consent-based professional distribution channel. No automatic outreach. Keep the other product held until separately cleared. Unpublish if buyer package, price, terms or delivery are incorrect.

## Private readiness adapter
`scripts/wpa_first_sale.py` checks a locally supplied, fresh, non-personal store snapshot. It reconciles product prices, names and sizes, duplicate files, mixed standard/founder editions and gate records. The tool never fetches or modifies Gumroad. No real account balance, buyer details, sales history or private evidence belongs in the repository. Actual bytes and reviewer identities are not authenticated by the script. Gate records are reported, not verified. The output is always BLOCKED or HUMAN_REVIEW_REQUIRED; never release-authorised.

Run:
```sh
python -m unittest discover -s scripts -p 'test_wpa_first_sale.py' -v
python scripts/wpa_first_sale.py --snapshot /private/store-snapshot.json --report /private/new-report.json
```
Input: schema_version 1, as_of ISO date, provider_can_publish boolean, email_confirmed boolean, products array containing state-symbols-2026 and wpa-compendium-2026. Each product: id, price_cents, currency EUR, published boolean, files (name,size_bytes), approved_delivery (name,size_bytes,sha256), gate_records (keys seller_tax, rights_and_licence, edition_and_corrections, consumer_terms_privacy, buyer_delivery_test, costs_and_support; each state REVIEWED_PASS_RECORDED/FAIL/PENDING and evidence_sha256), cost_scenario null or units,fee_bps,fixed_fee_cents,refund_bps,variable_cost_cents,monthly_fixed_cents. Use empty manifest/records for missing evidence, not placeholder approvals. Hashes are integrity identifiers, not signatures. Keep input/output outside repo, no secrets/PII.

## Financial planning
Gumroad's fee documentation at the above date describes a direct-sale platform fee 10% + USD 0.50, with additional payment-processing costs (credit-card 2.9% + USD 0.30 or applicable PayPal fees); Discover fee 30% inclusive of processing. Confirm actual account terms and currency conversion from transactions. Model conservatively with an illustrative 15% percentage fee reserve, EUR 1 fixed fee reserve, 5% refund reserve, and user-entered labour/support and fixed costs; not quoted actual charges, exchange rates, net profit, income-tax calculation or forecast. Gross target: 10 copies at EUR 19 plus 5 at EUR 59 = EUR 485, before any fees, refunds, taxes or costs. Under illustration, before labour and fixed costs, 10x14.20 + 5x46.20 = EUR 373. Actual demand remains unknown. Track distinct paid orders, gross, net after real fees/refunds, fulfilment issues, actual labour, fixed cost, cash received and date. Zero remains zero; distinguish sales, unpaid balance and payouts. Review every week; stop spending if evidence does not support the next step. No paid advertising before a small direct demand test.

## Research & positive synthesis
Revenue never changes evidence or critical-news priority. Value Loop report remains compatible with #836 R02 review adapter; independent real-feed and editorial evaluation and the academic originality claim are separate, not purchased. Proposed prospective comparison: lock baseline and candidate ranking, test evidence-linked constructive items, critical adverse items, unverified positive hype and disputed items; two independent reviewers, blind condition labels, adjudication, and report retention, evidence accuracy, constructive relevance, selection bias and disagreement. Do not claim that the design is the world's first. Actual external evaluation is NOT TESTED.

## PP-12
Scope, owner, product sequence, input, risk, acceptance and rollback documented. Code and deterministic tests added; read exact CI results. Actual package inspection, buyer test, tax/legal approval, independent review and demand are still required. No new public UI, automatic payment, sensitive data migration, paid provider or live activation. Rollback: revert this candidate; if separately released later, unpublish affected product and preserve transaction/support records. No release by this PR.
