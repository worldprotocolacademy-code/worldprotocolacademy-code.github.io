"""R06: attributed news digest only. Never issue independent findings or publish."""
import argparse
import hashlib
import html
import json
import re
import time
import xml.etree.ElementTree as ET
from collections import Counter
from datetime import datetime, timedelta, timezone
from email.utils import parsedate_to_datetime
from pathlib import Path
from urllib.parse import urlsplit, parse_qsl, urljoin
from concurrent.futures import ThreadPoolExecutor
from urllib.request import Request, build_opener, ProxyHandler
from zoneinfo import ZoneInfo

from wpa_positive_media_validation import (NoRedirect, MAX_BYTES, stamp, valid_url,
                                           reject_duplicate_keys, first_date, dump)

SK = ZoneInfo("Europe/Skopje")
FEEDS = {"Journal Live": "https://wpa-live-production-bridge.worldprotocolacademy.workers.dev/api/v1/live?limit=120",
         "BBC News": "https://feeds.bbci.co.uk/news/world/rss.xml",
         "Телма": "https://telma.com.mk/feed",
         "Алфа ТВ": "https://alfa.mk/feed",
         "Слободен Печат": "https://www.slobodenpecat.mk/feed",
         "Meta.mk": "https://www.meta.mk/feed",
         "Al Jazeera": "https://www.aljazeera.com/xml/rss/all.xml",
         "UN News": "https://news.un.org/feed/subscribe/en/news/all/rss.xml",
         "The Guardian": "https://www.theguardian.com/world/rss"}
# Exact publisher / host pairs. Never infer a publisher from keywords in a headline.
SOURCES = [
    ("Телма", (), ("telma.com.mk",)),
    ("Алфа ТВ", (), ("alfa.mk", "vesti.alfa.mk")),
    ("Слободен Печат", (), ("slobodenpecat.mk",)),
    ("Meta.mk", (), ("meta.mk",)),
    ("BBC News", ("BBC", "BBC News - World", "BBC World"), ("bbc.com", "bbc.co.uk")),
    ("Reuters", ("Reuters World",), ("reuters.com",)),
    ("Associated Press", ("AP", "AP News"), ("apnews.com",)),
    ("DW", ("Deutsche Welle",), ("dw.com",)),
    ("The Guardian", ("Guardian", "The Guardian - World"), ("theguardian.com",)),
    ("The New York Times", ("New York Times - World", "New York Times"), ("nytimes.com",)),
    ("Al Jazeera", ("Al Jazeera English",), ("aljazeera.com",)),
    ("Anadolu Agency", ("Anadolu",), ("aa.com.tr",)),
    ("Middle East Eye", (), ("middleeasteye.net",)),
    ("MFA Germany (Auswärtiges Amt)", (), ("auswaertiges-amt.de",)),
    ("UN News", (), ("news.un.org",)),
    ("France 24", ("France 24 English",), ("france24.com",)),
]
PUBLISHERS = {alias.casefold(): (name, hosts) for name, aliases, hosts in SOURCES
              for alias in (name, *aliases)}


# Only explicit publisher-owned feed variants. Never follow article links.
FEED_VARIANTS = {
    "Телма": {"https://telma.com.mk/feed/"},
    "Алфа ТВ": {"https://alfa.mk/feed/", "https://vesti.alfa.mk/feed", "https://vesti.alfa.mk/feed/"},
    "Слободен Печат": {"https://www.slobodenpecat.mk/feed/", "https://slobodenpecat.mk/feed/"},
    "Meta.mk": {"https://www.meta.mk/feed/", "https://meta.mk/feed", "https://meta.mk/feed/"},
}


def download(channel):
    url = FEEDS[channel]
    opener = build_opener(ProxyHandler({}), NoRedirect())
    headers = {"User-Agent": "WPA-Daily-Aggregator/1.0"}
    if channel == "Journal Live":
        headers["Origin"] = "https://worldprotocolacademy.mk"
    for attempt in range(3):
        req = Request(url, headers=headers)
        try:
            with opener.open(req, timeout=15) as r:
                if r.status != 200 or r.geturl() != url:
                    raise ValueError("unexpected response")
                raw = r.read(MAX_BYTES + 1)
                if not raw or len(raw) > MAX_BYTES:
                    raise ValueError("bad length")
                return raw, url
        except OSError as exc:
            if getattr(exc, "code", 0) in (301, 302, 303, 307, 308) and attempt < 2:
                target = urljoin(url, exc.headers.get("Location", ""))
                if target != url and target in FEED_VARIANTS.get(channel, set()):
                    url = target
                    continue
            if attempt == 2 or getattr(exc, "code", 500) < 500:
                raise
            time.sleep(2 ** attempt)


def synthetic(x):
    return (any(x.get(k) for k in ("demo", "synthetic", "demo_mode", "demoMode", "mock", "is_demo"))
            or str(x.get("mode", "")).strip().lower() in ("demo", "mock", "test", "synthetic")
            or str(x.get("verification_note", "")).strip().upper().startswith("DEMO"))


def parse(channel, raw, now):
    s = raw.decode("utf-8-sig")
    if channel != "Journal Live":
        if re.search(r"<!DOCTYPE|<!ENTITY", s, re.I):
            raise ValueError("unsupported declarations")
        root = ET.fromstring(s)
        def tag(node):
            return node.tag.rsplit("}", 1)[-1].lower()
        def value(node, *names):
            return next(("".join(c.itertext()).strip() for k in names for c in node
                         if tag(c) == k and "".join(c.itertext()).strip()), "")
        parent = next((c for c in root if tag(c) == "channel"), None) if tag(root) == "rss" else root
        if parent is None or tag(parent) not in ("feed", "channel", "rdf"):
            raise ValueError("invalid channel")
        if channel == "BBC News" and not value(parent, "title").startswith("BBC"):
            raise ValueError("invalid channel")
        items = []
        for entry in parent:
            if tag(entry) not in ("entry", "item"):
                continue
            link = next(((c.get("href") or c.text or "").strip() for c in entry
                         if tag(c) == "link" and c.get("rel", "alternate") == "alternate"
                         and (c.get("href") or c.text)), "")
            try:
                url = urljoin(FEEDS[channel], link) if link and not link.startswith("#") else ""
            except ValueError:
                url = ""
            items.append(dict(source=channel, title=value(entry, "title"), original_url=url,
                              rss_date=value(entry, "pubdate", "published", "date")))
        return items
    packet = json.loads(s, object_pairs_hook=reject_duplicate_keys)
    if synthetic(packet) or packet.get("ok") is False:
        raise ValueError("invalid packet")
    generated = stamp(packet["generated_at"])
    if generated > now:
        raise ValueError("future packet")
    if now - generated > timedelta(hours=24):
        raise ValueError("stale packet")
    return packet["items"]


def candidate(item, channel, day, now):
    if not isinstance(item, dict) or synthetic(item):
        return "invalid"
    if re.search("withdraw|retract|disput|refut|unhealthy|down|dead|fail|correction|blocked",
                 " ".join(str(item.get(k, "")) for k in ("verification_status", "source_health_status", "status")), re.I):
        return "review"
    if any(item.get(k) for k in ("retracted", "withdrawn", "correction", "review_hold")):
        return "review"
    title = item.get("title")
    if not isinstance(title, str) or not title.strip() or len(title) > 300 or re.search(
            r"[<>\x00-\x1f\u202a-\u202e\u2066-\u2069]", title):
        return "title"
    if re.match(r"^(correction|withdrawn|retraction|исправка|демо|demo)\b", title.strip(), re.I):
        return "review"
    pair = PUBLISHERS.get(str(item.get("source", "")).strip().casefold())
    url = valid_url(item.get("original_url"))
    if not pair or not url or chr(92) in url:
        return "attribution"
    name, hosts = pair
    u = urlsplit(url)
    host = u.hostname.removeprefix("www.")
    if host not in hosts or not u.path.strip("/") or u.path.rstrip("/") in ("/news", "/world", "/news/world"):
        return "attribution"
    if name == "BBC News" and not u.path.startswith(("/news/", "/sport/")):
        return "attribution"
    if channel != "Journal Live":
        if url.split("#")[0] == FEEDS[channel]:
            return "attribution"
        try:
            dt = stamp(item["rss_date"])
        except ValueError:
            dt = parsedate_to_datetime(item["rss_date"])
        if dt.tzinfo is None:
            return "date"
    else:
        dt = first_date(item)
    if not dt or dt > now or dt.astimezone(SK).date() != day:
        return "outside_day_or_missing_date"
    return dict(source=name, title=title.strip(), original_url=url, published_at=dt.astimezone(SK).isoformat(),
                channel=channel, record_sha256=hashlib.sha256(dump(item)).hexdigest(),
                attribution="SINGLE_SOURCE_REPORT", fact_verified=False, release_authorised=False)


def link_key(u):
    # Preserve article identifiers in query-only permalinks.
    params = tuple(sorted((k, v) for k, v in parse_qsl(u.query, keep_blank_values=True)
                          if not re.match(r"^(utm_|fbclid$|gclid$|at_)", k, re.I)))
    return u.path.rstrip("/"), params


def build(now, reader=download):
    if not now.tzinfo:
        raise ValueError("timezone required")
    day = now.astimezone(SK).date() - timedelta(days=1)
    audit, rows, counts = {}, [], Counter()
    withdrawn = set()
    # Parallel requests only to the fixed feed list. No article fetch or proxy.
    pending = {}
    if reader is download:
        with ThreadPoolExecutor(max_workers=5) as pool:
            pending = {name: pool.submit(download, name) for name in FEEDS}
    for channel in FEEDS:
        try:
            raw, endpoint = pending[channel].result() if pending else (reader(channel), FEEDS[channel])
            # The API stamps responses during its GET. Compare against receipt, not request start.
            received = datetime.now(timezone.utc) if reader is download else now
            items = parse(channel, raw, received)
            if not isinstance(items, list) or len(items) > 1000:
                raise ValueError("invalid item count")
            audit[channel] = dict(endpoint=endpoint, state="OK" if items else "EMPTY", count=len(items),
                                  sha256=hashlib.sha256(raw).hexdigest())
        except (OSError, ValueError, TypeError, AttributeError, KeyError, ET.ParseError, OverflowError, RecursionError) as exc:
            reason = str(exc) if str(exc) in {"future packet", "stale packet", "invalid packet",
                      "unexpected response", "bad length", "invalid channel", "invalid item count",
                      "Timestamp required", "Timezone required"} else type(exc).__name__
            audit[channel] = dict(state="UNAVAILABLE", reason=reason, http_status=getattr(exc,"code",None))
            continue
        for item in items:
            try:
                row = candidate(item, channel, day, now)
            except (ValueError, TypeError, AttributeError, KeyError, OverflowError, IndexError):
                row = "invalid"
            if isinstance(row, str):
                counts[row] += 1
                if row == "review" and valid_url(item.get("original_url")):
                    url = urlsplit(item["original_url"])
                    withdrawn.add((url.hostname.removeprefix("www."), link_key(url)))
            else:
                rows.append(row)
    selected, seen, titles = [], set(), set()
    for row in sorted(rows, key=lambda r: (stamp(r["published_at"]), r["channel"] != "Journal Live",
                                            r["original_url"]), reverse=True):
        u = urlsplit(row["original_url"])
        if (u.hostname.removeprefix("www."), link_key(u)) in withdrawn:
            counts["review"] += 1
            continue
        key = (row["source"], link_key(u))
        headline = (row["source"], " ".join(row["title"].casefold().split()))
        if key in seen or headline in titles:
            counts["duplicates"] += 1
            continue
        seen.add(key)
        titles.add(headline)
        selected.append(row)
    retained = Counter(r["channel"] for r in selected)
    for channel, detail in audit.items():
        detail["selected"] = retained[channel]
        detail.setdefault("endpoint", FEEDS[channel])
    status = "READY_FOR_HUMAN_GATE" if selected else "NO_ELIGIBLE_ITEMS"
    if all(a["state"] == "UNAVAILABLE" for a in audit.values()):
        status = "INPUT_UNAVAILABLE"
    return dict(version="R06", date=day.isoformat(), generated_at=now.isoformat(), status=status,
                partial=any(a["state"] != "OK" for a in audit.values()), inputs=audit,
                exclusions=dict(counts), items=selected, automatic_publication=False, human_gate="PENDING")


def render(report):
    esc = html.escape
    lines = ['<!doctype html><html lang="mk"><meta charset="utf-8"><title>WPA · Дневен преглед</title>',
             '<meta name="viewport" content="width=device-width,initial-scale=1">',
             '<style>body{max-width:46rem;margin:3rem auto;padding:0 1rem;font:18px/1.55 system-ui;color:#17304a}a{color:#075b79}article{border-top:1px solid #bccad6;padding:1rem 0}small{color:#526372}</style>',
             '<h1>WPA · Дневен преглед</h1>', report["date"]+' · Europe/Skopje · За уреднички преглед',
             '<p>Насловите се од наведените извори. WPA не ги потврдила настаните независно.</p>']
    if report["partial"]:
        lines.append('<p>Дел од изворите се недостапни или без записи. Опфатот е ограничен.</p>')
    if not report["items"]:
        lines.append('<p>Нема ставки за прикажување од достапните податоци.</p>')
    for r in report["items"]:
        lines.append('<article><strong>'+esc(r["source"])+'</strong> · '+esc(r["published_at"])+
                     '<br><a rel="noreferrer" href="'+esc(r["original_url"])+'">'+esc(r["title"])+'</a></article>')
    return "\n".join(lines + ["</html>"])


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out", type=Path, required=True)
    folder = p.parse_args().out
    folder.mkdir(parents=True, exist_ok=False)
    report = build(datetime.now(timezone.utc))
    (folder / "daily.json").write_bytes(dump(report))
    (folder / "index.html").write_text(render(report), encoding="utf-8")
    print(report["date"], report["status"], len(report["items"]), report["inputs"])
    raise SystemExit(int(report["status"] == "INPUT_UNAVAILABLE"))
