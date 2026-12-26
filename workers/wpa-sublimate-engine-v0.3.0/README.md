# WPA Sublimate Engine v0.3.1 review candidate

This directory contains the isolated source candidate for the WPA Sublimate Engine.

## Status

- **Code package:** LOCAL REVIEW CANDIDATE
- **Local unit tests:** 14/14 PASS
- **JavaScript syntax checks:** PASS
- **Existing `wpa-live-production-bridge`:** UNCHANGED
- **D1 migrations:** NONE
- **Automatic AI calls:** NONE
- **Production deployment:** PENDING Cloudflare secret configuration and one authorised deployment decision and an authenticated runtime smoke test

## Architecture

The engine is intentionally isolated from the current production bridge. It reads the bounded public response from:

`https://wpa-live-production-bridge.worldprotocolacademy.workers.dev/api/v1/live`

It does not assume an unverified D1 schema and does not write to the production database.

## Intake changes

- The input is still Journal Live, read-only. Missing, over-eight-hour, or implausibly future-dated envelope timestamps fail closed.
- Records without an original public web link or explicit publication timestamp do not enter the draft. A fetch timestamp is not a publication timestamp.
- Equivalent DW campaign links and standard tracking variants are collapsed for display, keeping the representative original URL, alias count and source names. No cross-publisher matching or independent confirmation is implied.
- The existing five lenses remain alongside the new `artificial_intelligence` lens and template. Human Gate remains pending and no provider, payment, voice or publishing action is enabled.
- Direct requests to the public isolated Worker health URL returned HTTP 404 during the audit. The live Journal Live upstream read succeeded. Neither observation substitutes for a deployment check.
- PR #791 concerns a separate weekly research pack. This candidate does not apply, close or replace that PR.

## Package files

- `wpa-sublimate-engine-v0.3.0.tar.gz.b64` — Base64-encoded source archive (legacy filename, see manifest for actual runtime version)
- `source-review-v0.3.1.patch` — reviewable diff against the v0.3.0 extracted source
- `extract-bundle.mjs` — deterministic local extractor
- `package-manifest.json` — checksums, file inventory and validation status

After extraction, the archive contains:

- `package.json`
- `wrangler.toml.example`
- `src/index.js`
- `src/errors.js`
- `src/security.js`
- `src/filter.js`
- `src/scoring.js`
- `src/intake.js`
- `src/snapshot.js`
- `src/templates.js`
- `src/output.js`
- `test/*.test.js`
- `openapi/sublimate-v1.yaml`
- `docs/deployment-checklist.md`
- internal source `README.md`

## Extract and verify

```bash
node extract-bundle.mjs
cd extracted/wpa-sublimate-engine
npm test
npm run check
```

The extractor verifies the SHA-256 checksum before writing the archive.

## Security boundaries

- Bearer token is required for document generation.
- CORS is restricted to configured WPA origins.
- No secrets, Cloudflare account identifiers or API tokens are stored in this repository.
- PDF returns HTTP 501 until a real renderer is configured.
- HTML output escapes active markup.
- Dataset provenance is labelled `upstream_live_window`; it is not represented as a complete D1 snapshot.
- No Zenodo DOI or invented current-production record count is included.

## Deployment rule

Deploy this package as a **new Worker** named `wpa-sublimate-engine`. Do not paste it into `wpa-live-production-bridge` and do not alter the existing production Worker until the isolated Worker passes the smoke checklist.
