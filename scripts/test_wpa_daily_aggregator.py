import json
import unittest
from wpa_daily_aggregator import build, stamp, render

NOW = stamp("2026-12-12T04:17:00Z")
ROW = dict(title="Fixture & example", source="BBC News", original_url="https://www.bbc.com/news/articles/test",
           published_at="2026-12-11T08:30:00Z")
RSS = b"""<rss><channel><title>BBC News</title><item><title>Fixture &amp; example</title>
<link>https://www.bbc.com/news/articles/test</link><pubDate>Fri, 11 Dec 2026 08:30:00 GMT</pubDate></item></channel></rss>"""


def run(items, rss=None, **kw):
    def reader(name):
        if name == "BBC News":
            if rss is None:
                raise TimeoutError
            return rss
        if name != "Journal Live":
            raise TimeoutError
        return json.dumps(dict({"generated_at": NOW.isoformat(), "items": items}, **kw)).encode()
    return build(NOW, reader)


class TestDaily(unittest.TestCase):
    def test_single(self):
        result = run([ROW])
        self.assertEqual(result["status"], "READY_FOR_HUMAN_GATE")
        self.assertFalse(result["items"][0]["fact_verified"])
        self.assertFalse(result["automatic_publication"])
        self.assertIn("Fixture &amp; example", render(result))
        self.assertTrue(result["partial"])

    def test_direct_fallback(self):
        result = run([], RSS, ok=False)
        self.assertEqual(result["items"][0]["channel"], "BBC News")
        self.assertTrue(result["partial"])

    def test_withdrawal_across_feeds(self):
        self.assertFalse(run([dict(ROW, retracted=True)], RSS)["items"])

    def test_duplicate(self):
        data = run([dict(ROW, original_url=ROW["original_url"]+"?utm_medium=rss")], RSS)
        self.assertEqual(len(data["items"]), 1)
        self.assertEqual(data["exclusions"]["duplicates"], 1)

    def test_no_news(self):
        self.assertEqual(run([])["status"], "NO_ELIGIBLE_ITEMS")
        self.assertEqual(run([], b"bad", demo=True)["status"], "INPUT_UNAVAILABLE")

    def test_bad_metadata(self):
        for change in (dict(title="<bad>"), dict(synthetic=True), dict(retracted=True),
                       dict(status="withdrawn"), dict(source="Reuters"), dict(original_url=""),
                       dict(original_url="https://bbc.com.invalid/news/123"),
                       dict(original_url="https://bbc.com@invalid.example/news/x"),
                       dict(source_health_status="unhealthy"), dict(published_at=None)):
            self.assertFalse(run([dict(ROW, **change)])["items"], change)

    def test_day(self):
        for date, count in (("2026-12-10T23:00:00Z",1), ("2026-12-11T23:00:00Z",0),
                            ("2026-12-10T22:59:59Z",0), ("2026-12-13T00:00:00Z",0)):
            self.assertEqual(len(run([dict(ROW,published_at=date)])["items"]), count)

    def test_no_stale_or_fake_feed(self):
        for meta in (dict(generated_at="2026-12-08T00:00:00Z"),dict(mode="demo"),dict(synthetic=True)):
            self.assertFalse(run([ROW], **meta)["items"])

    def test_no_sentiment_selection(self):
        for label in ("Good news", "ALERT!!!", "Неутрален наслов"):
            self.assertEqual(run([dict(ROW,title=label)])["items"][0]["title"],label)

    def test_atom_macedonian_and_alternate(self):
        def reader(name):
            if name != "Телма":
                raise TimeoutError
            return """<feed xmlns="http://www.w3.org/2005/Atom"><entry>
                <title>Проба</title><link rel="self" href="/wrong"/>
                <link rel="alternate" href="/story"/>
                <published>2026-12-11T09:00:00+01:00</published>
                </entry></feed>""".encode()
        data = build(NOW, reader)
        self.assertEqual(data["items"][0]["original_url"], "https://telma.com.mk/story")
        self.assertEqual(data["inputs"]["Телма"]["selected"], 1)

    def test_query_ids_preserved(self):
        rows = [dict(ROW, title=str(n), original_url=ROW["original_url"]+"?id="+str(n)) for n in (1,2)]
        self.assertEqual(len(run(rows)["items"]), 2)

    def test_missing_original_publication_time(self):
        self.assertFalse(run([], RSS.replace(b"pubDate", b"updated"))["items"])

    def test_unrelated_host(self):
        self.assertFalse(run([], RSS.replace(b"www.bbc.com", b"www.dw.com"))["items"])

    def test_pinned_feed_redirects(self):
        from unittest.mock import patch, MagicMock
        from urllib.error import HTTPError
        from wpa_daily_aggregator import download, FEEDS
        base = FEEDS["Телма"]
        def move(url):
            return HTTPError(base, 301, "move", {"Location":url}, None)
        with patch("wpa_daily_aggregator.build_opener") as factory:
            op = factory.return_value.open
            op.side_effect = move("https://unrelated.example/feed/")
            with self.assertRaises(HTTPError):
                download("Телма")
            self.assertEqual(op.call_count,1)
            reply = MagicMock()
            reply.__enter__.return_value = reply
            reply.status = 200
            reply.geturl.return_value = base+"/"
            reply.read.return_value = b"fixture"
            op.side_effect = [move("/feed/"), reply]
            self.assertEqual(download("Телма"), (b"fixture", base+"/"))
