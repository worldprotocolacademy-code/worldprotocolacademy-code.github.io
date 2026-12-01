# WPA Discoverability & Organic Growth — Phase 1

**Status: source candidate, not verified deployed or externally indexed. Zero additional approved spend.**

The commercial funnel begins with useful, discoverable scholarship and original professional content. Canonical bibliography -> metadata audit -> relevant reading candidates -> governed agent recommendations -> organic distribution / optional collaboration -> measured aggregate visits -> paid orders -> net income. Preserve the academic record independently of product sales.

## Actual change boundary

- Main sitemap gains existing P21 and WP-016 canonical pages; robots.txt advertises the already existing Scholar sitemap. Existing search permissions and training/TDM restrictions remain unchanged.
- The offline planner reads the 54-record canonical bibliography (dynamic count), checks actual Scholar HTML metadata and the existing partial Scholar registry, and holds missing/conflicting records. No new DOI, citation, rights or accreditation invented. In particular WP-009 has inconsistent DOI metadata between the source registers; verify its version/concept identity against Zenodo before any correction. A source metadata match is neither verification of the full paper nor confirmation of indexing.
- Existing GPT, Claude, Kimi, Grok and Harvey agent prompts receive up to three genuinely relevant candidates (or an explicit no-match result). Existing provider calls/availability and activation gates are unchanged. This creates no new provider calls and no mandate to invoke paid agents. Human review and independent source comparison remain required. The public ChatGPT/Claude/other services cannot be commanded to recommend WPA.
- Collaboration planner produces a manual proposal only. Require a relevant topic, accepted collaboration invitation or applicable reuse permission, evidence and user review. No mass DMs, follower scraping/transfer, artificial engagement, impersonation or implied endorsement. Native tools include Instagram Collab/Remix/Add Yours, TikTok Duet/Stitch and YouTube Shorts Remix. For LinkedIn/Facebook use genuine professional collaborations/discussions. A creator's audience is not guaranteed reach.

## Run locally or in the new offline CI

```sh
python3 scripts/wpa_discoverability.py --audit
python3 scripts/wpa_discoverability.py --query "protocol geometry ceremonial parity"
python3 scripts/wpa_discoverability.py --catalog > wpa-discoverability-catalog.json
python3 -m unittest discover -s tests -p test_wpa_discoverability.py -v
```

The generated JSON can be loaded into the local monetization dashboard. For collaboration, use `--collab proposal.json` with platform, mode, topic, relevance, permission, evidence and human_review fields; values must describe an actual human check. No network is invoked by this script. Existing agent execution is not authorised merely by generating a candidate.

## Release and measurement

After CI and Human Gate, verify deployed robots.txt and both XML sitemaps. In the free Google Search Console, use the verified domain property, submit the existing Scholar sitemap and inspect the two new URLs; request recrawl only as permitted. Do not misuse Google's Indexing API for scholarly articles. Verify Scholar inclusion by title searches/author profile separately. Do not repeatedly request indexing. Check publisher-written abstract/full-text accessibility, actual PDF availability and rights before asserting eligibility. Preserve licensed source links and distinguish working papers from peer-reviewed publications.

For organic growth, begin with one useful original video on flag placement or official sports ceremonies, one bilingual reading recommendation, and one free/paid path only after product release approval. Test one variable at a time (topic/hook/CTA), use only aggregate UTM-based traffic and orders, compare equivalent time windows. No paid advertising or new subscriptions. Assess clicks, qualified enquiries, paid orders, refunds and actual net revenue; never report a follower count or a click as revenue. Do not publish customer data. No live Search Console/Scholar indexing, new product release, social posting or revenue is claimed by this candidate.

Official references:
- https://scholar.google.com/intl/en-us/scholar/inclusion.html
- https://developers.google.com/search/docs/crawling-indexing/ask-google-to-recrawl
- https://help.openai.com/en/articles/9237897-searching-the-web-with-chatgpt
- https://about.fb.com/news/2023/08/music-and-collabs-on-instagram/
- https://support.tiktok.com/en/using-tiktok/creating-videos/stitch
- https://support.google.com/youtube/answer/10623810
