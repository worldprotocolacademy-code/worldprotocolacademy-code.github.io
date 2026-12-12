# Virtual Sande public recovery R02 — 12 December 2026

Status: candidate for review, not deployed. Scope: the public widget, existing live endpoint smoke, and focused transport regressions. No protected pilot or production Worker configuration, model, credentials, corpus, quota, or deployment changes.

## Incident
User reported the exact question “Што претставуваат Односите со јавноста?” and a connection error at 15.0 seconds. At base 1db3d728b620468863509bed5e1e129fa3e9975b, public /ask requests used a fixed 15-second client deadline including JSON-body completion. The local public-relations fallback missed the definite noun form “односите”; the previous live test covered itinerary, not this question. The existing server has retrieval plus sequential bounded answer/rescue stages, so 15 seconds can expire before the full response. This does not prove the cause of any individual live backend delay.

## Candidate
- Extend only the public request deadline to a bounded 30 seconds; no retry, provider switch, or additional model call per question. Preserve explicit cancellation and stale-response suppression.
- Recognise definite and indefinite Macedonian forms for basic public-relations definitions. Refuse a generic static definition for complex PR tasks. Keep live retrieval first.
- Mark every local reference answer persistently as local and not live AI/corpus verified, including copied or exported text. Bump the existing widget cache key.
- Test the real reported question through the exact existing public endpoint and require a relevant substantive answer, HTTP 200, correct origin and elapsed time below the new browser budget. This is a live synthetic probe, not a simulated provider check. Existing itinerary probe remains.

## Release acceptance
Existing public/browser/protected regression checks remain. Inspect exact live probe result separately; a local answer is continuity, not recovery of live AI. If the live check fails, inspect the server request trace and retrieval/provider status; do not declare recovery or change deployed Worker bindings. Merge only after Human Gate; verify deployed widget bytes and repeat the real user question. Rollback: revert the isolated candidate, including its cache key, if needed.

No actual provider deployment, paid-tier activation, commercial action, or new public data collection is authorised by this candidate.
