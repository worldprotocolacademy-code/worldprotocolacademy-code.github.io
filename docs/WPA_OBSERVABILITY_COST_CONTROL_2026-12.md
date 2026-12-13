# WPA Observability Cost Control v1.0 — 2026-12-01

**Status: CANDIDATE_NOT_APPLIED · Human Gate.** This is a read-only planning and validation package, not a deployment. The six source-managed configurations inspected did not declare observability explicitly. Actual account settings, usage, existing exports, retention and other Workers are not inferred from those files.

## December billing basis

Cloudflare Observability uses shared account ingestion and storage allowances. Paid: 50 GB ingestion and 10 GB-month storage per billing cycle included; excess $0.25/GB and $0.10/GB-month respectively. Free: 0.5 GB ingestion/day and included seven-day retention. Legacy Log Explorer is separate ($1/GB, 30 days). Other products, existing storage and taxes are not included in the calculator.

Sources: https://developers.cloudflare.com/observability/pricing/ and https://developers.cloudflare.com/workers/observability/logs/workers-logs/.

Internal early-warning targets (not Cloudflare hard limits): Paid 25 GB ingestion or 7 GB-month storage = review trend; 40 GB or 9 GB-month = investigate immediately. Free 0.25 GB/day warning and 0.4 GB/day review. Do not claim savings until measured. For steady ingestion over a 30-day month with 7-day retention, 7/30 times ingestion is only a planning approximation, not an invoice.

## Safe sequence

1. Cloudflare dashboard → account billing/usage → Observability: record plan, billing cycle, ingestion, storage, current retention, per-dataset volume. Check AI Gateway, Workers, Containers, R2 access logs and separate Log Explorer datasets. Save only sanitized settings/usage (no request bodies, tokens or student data).
2. Workers & Pages → wpa-virtual-sande-v35-1-staging → Settings → Observability. Record the current logs, invocation logs, sampling, traces, persistence and destinations settings. Never switch on a disabled service or log collection. Confirm whether request URLs contain sensitive query values. Use query-string redaction if the account exposes it, with separate acceptance.
3. If already collecting and storing invocation logs, and no consumers depend on them, confirm visibility for synthetic error/denial tests through custom logs, uncaught exceptions, metrics and audit storage. If coverage is inadequate, HOLD rather than reduce logging. Prepare a one-field candidate: invocation_logs true → false. Keep existing custom logging, head sampling, persistence, traces and destinations unchanged. This is not a promise of complete error capture: head sampling can discard errors too.
4. Explicit Human Gate for staging; apply only that setting via dashboard if available. Re-test health, authorized requests, denied requests, controlled failures and source provenance. Compare measured ingestion on equivalent traffic. Restore previous invocation setting if visibility degrades. Do not erase historical logs.
5. Separately approve production for wpa-virtual-sande-v35-1-production after staging acceptance. For wpa-live-room-signaling, also verify room/HTTP/WebSocket failure visibility and external exports. Its canonical path triggers automatic deployment on main; do not merge direct Worker config changes as a shortcut. Virtual Sande certified staging config is also checked by an existing release guard; reconcile source and runtime in a separately recertified deployment before any canonical config change.
6. Keep media approval, commerce intake and student ops disabled scaffolds unchanged. Preserve D1 audit_events, human_approvals, KV audit records and firewall/Access evidence; do not use sampling to remove governance records.
7. AI Gateway: if using a gateway for WPA, inspect current settings and privacy policy. Where supported, use metadata-only logs by setting cf-aig-collect-log-payload: false on relevant requests; retain costs, tokens and status. Do not turn off needed security evidence or introduce paid Logpush exports. Verify actual gateway integration and billing model before changing code. See https://developers.cloudflare.com/ai-gateway/observability/logging/.
8. Do not enable new exports, destinations, tracing products, Workers or paid add-ons. Longer retention is not needed for this cost-control candidate. Keep institutional audit retention separate from diagnostic telemetry.

## Local tool

Python 3.11+; standard library only. No network, no credentials, no external writes.

```sh
python3 scripts/wpa_observability_plan.py
python3 scripts/wpa_observability_plan.py --ingestion-gb 75 --storage-gb-month 17.5
python3 -m unittest discover -s tests -p test_wpa_observability_plan.py
```

The first command inventories the six source configurations and returns HOLD without verified live observations. The example estimates $7 additional Observability cost, not the full Cloudflare bill. A sanitized JSON array can be supplied via --snapshot. For each Worker, use the observed worker name, observed_at timestamp, logs_enabled, persist, invocation_logs, exports_verified_absent, error_coverage_verified, and (production only) staging_accepted. All verification booleans must be backed by evidence from actual inspection. These are not authorization flags: output is a field-level candidate and rollback value, never a PATCH request. Never commit a private account snapshot.

The workflow runs read-only Python checks. No deployment trigger or billing action is added. A full account inventory and live usage comparison remain required; other projects and dashboard-only Workers are outside this repository snapshot.
