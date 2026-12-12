# WPA R06 · first Makedon World News intake

Source registry reviewed at makedonworldnews-cmyk/global-rss-aggregator commit d1938dad14b7a3c43f2fb5ff5e3d3f85c4d08a0b. Selected exact endpoints from feeds.json. No embedded UI, donation, third-party proxy, article body, third-party archive or remote registry execution. BBC World was already present. Four Macedonian publishers and three international publishers are additional candidates.

Reuses R05 daily schedule, last completed Europe/Skopje day and single-source attribution rules. Direct feeds use RSS or Atom with original publication dates. A concurrent bounded intake reads only the fixed endpoints. Per-channel row counts are after global deduplication. No source count represents independent corroboration. Zero selections may reflect a missing publication date, no item from the target day, a duplicate, a source hold or a host mismatch. Review each source before expanding. No guaranteed coverage or automatic publication. R04 review rules remain separate.

Run python -m unittest discover -s scripts -p 'test_wpa_daily_aggregator.py' before reviewing the draft artifact. Production requires separate human approval.
