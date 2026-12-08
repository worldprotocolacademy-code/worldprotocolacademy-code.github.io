"""Static English catalogue generation and fail-closed bilingual roster checks."""
import collections
import html
import re
from bs4 import BeautifulSoup

START = '<!-- WPA-EN-CURATED -->'
END = '<!-- /WPA-EN-CURATED -->'
IDENTIFIERS = ('doi', 'isbn', 'issn', 'eissn')


def english_title(record):
    return record['titleEN'].removeprefix('Descriptive English translation: ')


def visible_text(node):
    return ' '.join(node.get_text(' ', strip=True).split())


def validate_roster(markup, data, language):
    soup = BeautifulSoup(markup, 'html.parser')
    records = {r['id']: r for r in data['records']}
    entries = soup.select('.bib-entry')
    actual = collections.Counter(e.get('data-wpa-record', '') for e in entries)
    expected = collections.Counter(records.keys())
    if actual != expected:
        raise ValueError(f'{language} bibliography roster mismatch: missing={dict(expected-actual)}, unexpected/duplicate={dict(actual-expected)}')
    anchors = set()
    for entry in entries:
        r = records[entry['data-wpa-record']]
        label = f'{language} {r["id"]}'
        anchor = entry.get('id')
        if not anchor or anchor in anchors:
            raise ValueError(label + ': missing or duplicate record anchor')
        anchors.add(anchor)
        if any(p.has_attr('hidden') or p.get('aria-hidden') == 'true' or p.name in ('template', 'script') for p in [entry, *entry.parents] if getattr(p, 'attrs', None) is not None):
            raise ValueError(label + ': hidden record')
        if entry.get('data-doi', '').lower() != r.get('doi', '').lower() or entry.get('data-year') != str(r.get('publicationYear', '')):
            raise ValueError(label + ': DOI/year mismatch')
        text = visible_text(entry)
        for k in IDENTIFIERS:
            if r.get(k) and r[k].lower() not in text.lower():
                raise ValueError(label + ': missing visible ' + k.upper())
        title = entry.select_one('.bib-en' if language == 'EN' else '.bib-mk')
        if title is None or not visible_text(title):
            raise ValueError(label + ': missing visible title')
        if language == 'EN' and ' '.join(english_title(r).split()) not in visible_text(title):
            raise ValueError(label + ': English title mismatch')
    return set(actual)


def generic_english(r, number):
    e = lambda value: html.escape(str(value or ''), quote=True)
    identifier_text = ' | '.join(k.upper() + ' ' + e(r[k]) for k in IDENTIFIERS if r.get(k))
    meta = ' | '.join(x for x in (e(r.get('publicationYear')), e(r['kind']), identifier_text) if x)
    idx = ' '.join(k for k in IDENTIFIERS if r.get(k)) or 'none'
    title = e(r['titleEN'])
    return (f'<article class="bib-entry card" id="record-{e(r["id"].lower())}" data-wpa-record="{e(r["id"])}" '
            f'data-doi="{e(r.get("doi"))}" data-year="{e(r.get("publicationYear"))}" data-title="{title}" data-index="{idx}">'
            f'<div class="bib-num">{e(number)}</div><h3 class="bib-en">{title}</h3>'
            f'<p class="bib-meta">{meta}</p></article>')


def build_english(template, data):
    if template.count(START) != 1 or template.count(END) != 1:
        raise ValueError('Missing or duplicate EN curated boundaries')
    before, rest = template.split(START)
    block, after = rest.split(END)
    curated = {}
    for raw in block.strip().splitlines():
        soup = BeautifulSoup(raw, 'html.parser')
        nodes = soup.select('.bib-entry')
        if len(nodes) != 1:
            raise ValueError('Invalid EN curated card')
        key = nodes[0].get('data-wpa-record')
        if not key or key in curated:
            raise ValueError('Missing or duplicate EN curated ID')
        curated[key] = raw
    if set(curated) - {r['id'] for r in data['records']}:
        raise ValueError('Removed EN curated record requires migration')
    academic = []
    series = []
    for r in data['records']:
        target = academic if r['academicIncluded'] else series
        number = f'{len(academic)+1:02d}' if r['academicIncluded'] else r['id']
        card = curated.get(r['id']) or generic_english(r, number)
        if r['id'] in curated and r['academicIncluded']:
            card, changed = re.subn(r'(<div class="bib-num">)[^<]*(</div>)', lambda m: m[1]+number+m[2], card)
            if changed != 1:
                raise ValueError('Invalid EN curated display number: ' + r['id'])
        target.append(card)
    body = ('\n<section class="wrap section" aria-label="Academic bibliography"><h2>Academic publications</h2>\n'
            + '\n'.join(academic) + '\n</section>\n<section class="wrap section" aria-label="Separate Zenodo corpus"><h2>Separate Zenodo corpus</h2>\n'
            + '\n'.join(series) + '\n</section>\n')
    output = before + body + after
    validate_roster(output, data, 'EN')
    return output
