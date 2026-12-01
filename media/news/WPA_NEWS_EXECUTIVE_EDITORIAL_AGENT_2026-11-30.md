# WPA NEWS — Executive Editorial Agent / RC 2026-11-30

**Status: review candidate; not deployed.** Keep PR #773 as the recovery line; PR #740 is historical comparison, not a second simultaneous deployment.

## Mandate and gates
- Journal Live is discovery; original sources remain authoritative for their claims. Preserve Дипломатка and Дипломат and the five disciplines. Use current Europe/Skopje dates. Short editions are acceptable; do not pad.
- Structural integrity is not editorial approval. `audit` checks hashes, date, source/analysis text, raw Latin passages, truncation, repeated analysis, bound reviewer record, synchronized teleprompter/captions/description. It cannot establish factual truth, Macedonian grammar, rights or independent human judgment.
- REVISE: retain artifact for editorial work; HOLD: stale, malformed or unsafe. PREFLIGHT_PASS: candidate for human review only. No AI signs as a human.
- Daily workflow archives draft and report even when editorial review is missing, then refuses to create a public web-pack PR. No external publishing/paid provider calls. Weekly generation unchanged.
- Existing 06:55 ChatGPT review can read the dated draft artifact (if tools permit), open each original source and generate the JSON described below; it remains read-only. No unattended transfer from ChatGPT is claimed.

## Reviewer handoff (current-date artifact only)
Read the draft's web/latest.json (or site/media/news/production/latest.json in live-preview). Use SHA-256 of its exact bytes, available in editorial-report.json. For every source URL provide one KEEP or DROP entry; cite an actual original or authoritative supporting source, mark an official statement versus secondary report, write specific evidence notes, and use complete attributed Macedonian facts and distinct WPA analysis. Do not invent facts. Drop unsupported or duplicate stories. A source verification timestamp must be on the current Skopje date and after the draft generation timestamp. Evidence records are reviewer attestations, not machine proof.

Example (placeholders; do not run this as a real review):
```json
{
  "schema": "wpa-news-editorial-input/1.0",
  "product_date": "YYYY-MM-DD",
  "draft_sha256": "EXACT_SHA256",
  "items": [
    {
      "source_url": "https://example.org/source",
      "disposition": "KEEP",
      "evidence_url": "https://example.org/source",
      "checked_at": "YYYY-MM-DDTHH:MM:SSZ",
      "source_type": "official_statement",
      "evidence_note": "Specific statement and context, checked on original page",
      "facts_mk": "Complete attributed Macedonian fact",
      "analysis_mk": "Separate case-specific Macedonian analysis"
    },
    {
      "source_url": "https://example.org/duplicate",
      "disposition": "DROP",
      "evidence_note": "Duplicate or unsupported story; reason recorded"
    }
  ]
}
```

After authorized code merge, use Actions → WPA Media Programmes Production → Run workflow → mode editorial. Supply exact run ID, artifact name, and JSON. It reads the draft artifact, regenerates consistent outputs and archives a corrected candidate, not a release. The same task can be run locally using:
```sh
python scripts/wpa_news_editorial_qc.py apply --draft /path/to/web/latest.json --review /path/to/review.json --out .wpa-news-corrected
python scripts/materialize_wpa_news_web.py --repo-root . --input-dir .wpa-news-corrected --output-dir .wpa-news-corrected/web
python scripts/wpa_news_editorial_qc.py audit --web .wpa-news-corrected/web --report .wpa-news-corrected/editorial-report.json
```
Owner reviews corrected artifacts; only a separate protected, date-specific release PR and documented Human Gate may update the public web pack. Voice, avatar continuity, timing of recorded captions, visual rights and external video/social delivery are separately pending.

## PP-12 acceptance
Prior head a75b6cba10c5d11059a172225eda9d360ff19ea5: 11 native workflow conclusions success; actual production skipped; preview artifact 15330245621 (2026-11-29), SHA-256 f5f8360c75049523736162299433fe83ccc7ba957e80f01e1bae043aac179ced, seven output hashes match. Independent local editorial tests: 12/12; real preview REVISE (18 distinct flags); next date HOLD. These are not tests of the updated native workflow or actual news accuracy. New commit requires native CI; editorial manual dispatch, actual source review, voice/avatar and release not tested. Rollback: revert this commit on review branch; preserve PR #773 baseline and existing public pack. No change to main or publication authorized by this note.

## Caption readability follow-up
Replaces the 12-second cap on entire speech paragraphs with ordered word-preserving cues, at most two lines of 42 characters each, <=17 visible characters/second and <=145 spoken words/minute, with explicit estimated-timing NOTE. Shared daily/weekly VTT helper; no final audio alignment is claimed. Six new local tests passed. Native CI required for this new head. Retain original presenter identities, no production audio/video or public pack changed.
