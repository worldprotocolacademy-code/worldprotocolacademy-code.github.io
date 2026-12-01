# WPA Global Reach — catalogue reconciliation candidate, R02

Source baseline: b1450fbed8a5966d79dd13f287ed1fc6ddea29e1 (PR #783).
Scope: existing public bibliography, existing Scholar records, existing protected PDF pairs. No modification of the original works or their ISBN/DOI source registry.

## Identity and evidence
- AC-009, AC-012, AC-015, AC-018 and AC-021: reconcile known title variants using the exact canonical bibliography card, its title hash, publication year, author, cited PDF paths and identical file hashes matching the existing protected-publication manifest. No fuzzy title match and no new PDF.
- AC-025: existing bibliography DOI 10.5937/IMCSM26144S independently corroborated by the publisher's DOI destination, IMCSM26 Book of Proceedings, 2026, pp. 144–150. Add it to existing p18 HTML and Scholar JSON. Source: https://doi.org/10.5937/IMCSM26144S.
- AC-001–AC-005, AC-007 and STRATEGIC-2026: use exact existing bibliography cards and their existing COBISS, university repository or DOI authority links. Validate identity and edition metadata. These are bibliography-record destinations, not new dedicated Scholar pages and not evidence of external index inclusion.
- AC-022 and AC-023: existing Scholar records assert DOIs absent from the canonical bibliography. External discovery corroborates the identifiers, but direct DOI/publisher retrieval was not successful in this session. Preserve the canonical source until a reviewed migration.
- WP-009: the bibliography records the concept DOI 10.5281/zenodo.20641840; the current Scholar page references the older version DOI 10.5281/zenodo.20641841. Preserve both existing representations, withhold automatic recommendation pending version-specific verification.
- Never infer peer review, legal permission, full-text access, publication approval or external indexing from a metadata match.

## Campaign operation
The existing offline portfolio planner now supports guarded bibliography anchors. Query parameters precede the fragment; one stable UTM campaign per record. No automatic posting, following, messaging, API calls, tracking of individuals or commercial release.

First campaign: PN-004 (reuse WPA-GLOBAL-REACH-001). First potential commercial product: AC-006; existing Gumroad draft price EUR 19, unpublished. The compendium EUR 59 remains unpublished. The former draft has two uploaded packages named WPA_Premium_Digital_Package_2026_v1.3_PROTECTED and WPA_Gumroad_State_Symbols_2026_FINAL_v1.3_PROTECTED. Their names and sizes do not prove buyer-deliverable contents or rights. Inspect the actual files, ensure correct customer package, verify payment and tax eligibility and use a provider-supported test purchase before separate release approval. Do not upload, delete or publish store files in this revision.

## Verification and rollback
Run the existing discoverability CI and portfolio self-test; verify distinct bibliography and Scholar destinations, protected PDF identity, metadata holds, and campaign links. The prior source baseline and all protected PDFs remain intact. No change to existing spending or authorisation settings. Revert this isolated PR if required. Live website accessibility and indexing are separate checks; direct fetch of the public PN-004 page and sitemaps was unavailable at preparation time.
