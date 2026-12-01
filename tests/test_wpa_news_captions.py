import sys
import unittest
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from wpa_news_captions import build_cues, render_vtt, MAX_CPS, MAX_LINE, TARGET_WPM

class CaptionTests(unittest.TestCase):
    def test_long_story_preserved(self):
        text = ' '.join(['Протоколот ја зачувува јасноста на институционалната комуникација.'] * 20)
        cues = build_cues([{'speaker':'Дипломатка','text':text}])
        self.assertEqual(' '.join(c['spoken_text'] for c in cues), text)
        self.assertGreater(len(cues), 10)
        for c in cues:
            self.assertLessEqual(len(c['lines']), 2)
            self.assertTrue(all(len(x) <= MAX_LINE for x in c['lines']))
            duration = (c['end_ms'] - c['start_ms']) / 1000
            self.assertLessEqual(sum(map(len,c['lines'])) / duration, MAX_CPS)
            self.assertLessEqual(len(c['spoken_text'].split()) * 60 / duration, TARGET_WPM)
    def test_monotonic_and_hosts(self):
        cues = build_cues([{'speaker':'Дипломатка','text':'Добро утро.'},{'speaker':'Дипломат','text':'Продолжуваме со вести.'}])
        self.assertEqual([c['speaker'] for c in cues], ['Дипломатка','Дипломат'])
        self.assertGreater(cues[1]['start_ms'], cues[0]['end_ms'])
    def test_escape_and_label(self):
        v = render_vtt([{'speaker':'Дипломат','text':'А & Б <вредност>'}])
        self.assertIn('NOTE Estimated text timing', v)
        self.assertIn('&amp;', v)
        self.assertIn('&lt;вредност&gt;', v)
    def test_fail_long_token(self):
        with self.assertRaises(ValueError):
            build_cues([{'speaker':'Дипломат','text':'x'*43}])
    def test_long_first_token_on_second_line(self):
        cues = build_cues([{'speaker':'Дипломатка','text':'а'*42}])
        self.assertEqual(len(cues[0]['lines']),2)
        self.assertEqual(cues[0]['spoken_text'],'а'*42)
    def test_empty(self):
        self.assertEqual(build_cues([{'text':' '}]),[])

if __name__=='__main__':
    unittest.main()
