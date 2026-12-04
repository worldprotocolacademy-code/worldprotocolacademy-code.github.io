# WPA Watch Engine

Upload contents to `tools/wpa-watch/`. Run the separate workflow file from `.github/workflows/wpa-watch.yml`.

## Stable article identity (ARTICLE_LINK_V1)

Each Watch item uses its validated HTTP(S) article link as its `id`. The RSS/Atom GUID, where available, is retained as `source_item_id` and is not used to select a different article. Missing or unsafe article URLs are omitted; duplicate article identities fail the write gate. The 4 December 2026 candidate migration preserves the former emitted `id` as `legacy_item_id`; it does not infer an original publisher GUID, refetch articles, change source facts, or advance `status.generated`. The feed remains a public-source candidate list, not independently verified news.
