# WPA Positive Synthesis · Protocolometry R04
Внатрешна проверка на тековни јавни тврдења. Критичните записи остануваат во редот за проверка. Одобрение за објавување дава само надлежното лице.

Offline opt-in adapter on R03. Does not change Live, Watch, static briefs, Sublimate Worker, canonical records or scheduled jobs. No automated handoff. Run from repository root with an existing full R01 report and candidate input. Use a new destination outside the checkout.

```sh
python -m unittest discover -s scripts -p 'test_wpa_positive*py'
python scripts/wpa_positive_protocolometry.py --synthesis /tmp/core.json --input /tmp/input.json --as-of 2026-12-12T19:00:00Z --report /tmp/triage.json
```

Omitting the separate review ledger keeps every candidate on hold. Use the true UTC review instant for current evaluation. A blocked result returns 1 even when the report is successfully written. Invalid input returns 1 without a new report. Never reuse an earlier report after an error. Do not use a BLOCKED report as an approved list.

## Editorial contract
Use R03 candidate JSON and its original registered local evidence links. Keep public sources only. Live and Watch discovery pages, editorial queue and REV7 cannot substitute for original reporting. Editorial staff must resolve original, independently produced source material and confirm eligibility under R01. No automatic registration. The ledger is a separate JSON object with policy R04 and decisions array. One decision per reviewed ID. The following Python template uses existing objects row, sources and votes, not actual approvals.

```python
from wpa_positive_protocolometry import binding, fingerprint
# Each source has url (HTTPS), origin (upstream producer ID), role
# (PRIMARY or CORROBORATING), published and captured (ISO with zone).
assert len(sources) == len(row["evidence"])
for source, ref in zip(sources, row["evidence"]):
    source["ref_digest"] = fingerprint(ref)
dossier = dict(sources=sources, institutions=[], correction_ref="case-001",
               correction_state="OPEN")
# Set CLEAR only after a documented correction check. Include every relevant
# REV7 ID. Empty institutions means no institutional comparison is claimed.
key = binding(row, dossier)
# Collect fresh votes on this key before sealing the final ledger.
item = dict(id=row["id"], binding=key, dossier=dossier, votes=votes)
ledger = dict(policy="R04", decisions=[item])
digest = fingerprint(ledger)
```

Use --ledger FILE --ledger-digest HEX. Obtain the canonical digest from a separate trusted custodian. Rebuild and reassess after changes. Supply two to eight distinct pseudonymous reviewer IDs with decision SUPPORT, UNKNOWN or REJECT and a nonempty basis per R03. Reviewers must examine support, source independence, omissions, corrections, timeliness and institutional scope. No identity or signature authentication. Integrity pins cannot detect a dishonest custodian.

## Decision rules and limits
1. Exact registered file, hash and excerpt plus declared primary source. No remote URL validation or automatic truth claim.
2. Whole-row and dossier binding, unanimous votes and R03 numeric, dispute and critical rationale checks.
3. Two or more sources with distinct declared upstream origins, hosts, file hashes and normalized quotations. Conservative screen only. Aliases, common ownership and paraphrased syndication require human checks.
4. Capture age at most 48 hours, publication age at most seven days, publication before or at capture, no future timestamps. These follow the Live discovery windows for current news. Dates are supplied metadata.
5. Correction reference and CLEAR required. Unknown or pending institutional IDs, CORROBORATED and internal WPA rows do not qualify. REV7 is pinned from #837 and unchanged. Even VERIFIED is only contextual. Pilot 20 and D002 remain untouched.

The ten archived seven-row variants and one five-row scope control were replayed without votes. All 24 critical occurrences remained queued and no item was eligible. Repeated variants are not independent. Synthetic tests exercise positive and negative paths. No scientific precision estimate, independent editorial review, live integration or activation.
