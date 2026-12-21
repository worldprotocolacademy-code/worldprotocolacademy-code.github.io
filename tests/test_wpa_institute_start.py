import unittest
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MIRROR = 'en/institute.html'
MK_TEMPLATE = '.github/wpa-publication-guard/templates/institute.html.tpl'
TEMPLATE = '.github/wpa-publication-guard/templates/en/institute.html.tpl'
SHARED = ['/institute/daily/', '/media/news/', '/governance-and-status.html']

class Page(HTMLParser):
    def __init__(self, html):
        super().__init__()
        self.lang = None
        self.headings = []
        self.styles = []
        self.links = []
        self.section_count = 0
        self.capture = False
        self.feed(html)

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == 'html':
            self.lang = attrs.get('lang')
        if attrs.get('id') == 'institute-start-title':
            self.headings.append(tag)
        if tag == 'link' and attrs.get('rel') == 'stylesheet':
            self.styles.append(attrs.get('href'))
        if tag == 'section' and attrs.get('id') == 'institute-start':
            self.section_count += 1
            self.capture = attrs.get('aria-labelledby') == 'institute-start-title'
        if self.capture and tag == 'a':
            self.links.append(attrs.get('href'))

    def handle_endtag(self, tag):
        if tag == 'section':
            self.capture = False

class InstituteStartTest(unittest.TestCase):
    def page(self, path):
        return Page((ROOT / path).read_text(encoding='utf-8'))

    def test_landing_links_and_labels(self):
        for path, lang, journal in [('institute.html','mk','/journal/'), (MK_TEMPLATE,'mk','/journal/'), (MIRROR,'en','/en/journal/'), (TEMPLATE,'en','/en/journal/')]:
            with self.subTest(path=path):
                v = self.page(path)
                self.assertEqual(v.lang, lang)
                self.assertEqual(v.section_count,1)
                self.assertEqual(v.headings,['h2'])
                self.assertIn('/styles/wpa-institute-start.css',v.styles)
                self.assertEqual(v.links,[journal,*SHARED])
                for route in v.links:
                    target = ROOT / route.lstrip('/')
                    self.assertTrue((target / 'index.html' if route.endswith('/') else target).is_file(),route)

    def test_english_template_preserves_entry_on_publish(self):
        def entry(file):
            html = (ROOT / file).read_text(encoding='utf-8')
            return html.split('<section class="wpa-inst-start"',1)[1].split('</section>',1)[0]
        self.assertEqual(entry(MIRROR),entry(TEMPLATE))
        self.assertEqual(entry('institute.html'),entry(MK_TEMPLATE))

    def test_human_gate_is_not_broadcast_status(self):
        for path, disclaimer in [('institute.html','Продукциски нацрт не е емитувана вест.'),
                                  (MIRROR,'A production draft is not a broadcast.')]:
            with self.subTest(path=path):
                self.assertIn(disclaimer,(ROOT / path).read_text(encoding='utf-8'))

if __name__ == '__main__':
    unittest.main()
