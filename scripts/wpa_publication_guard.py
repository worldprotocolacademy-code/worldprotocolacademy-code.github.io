#!/usr/bin/env python3
"""Deterministic publication surface builder and fail-closed drift guard. No deployment."""
import argparse, collections, hashlib, html, json, re, sys
from pathlib import Path
BASE='.github/wpa-publication-guard'
PROJ='data/bibliography-public.json'
BOOKS={'Monograph','Handbook','Textbook','Casebook'}
SERIES={'Working Paper','Protocol Note','Strategic Report'}
TOKEN=re.compile(r'\[\[WPA:([A-Za-z]+)\]\]')
DOI=re.compile(r'10\.\d{4,9}/[^\s<>"\']+',re.I)
# A discovery heuristic, not a semantic proof. Byte-exact build checks cover managed surfaces.
PAT=re.compile(r'(?<![\w./%\-])(?:\d{1,3}|sixteen|fifteen|fourteen|thirteen|twelve|nine|eight|шеснаесет(?:те)?|петнаесет(?:те)?|тринаесет(?:те)?)\s*(?:[- ]\s*)?(?:(?:WPA|public|total|separate|indexed|distinct|academic)\s+){0,3}(?:working\s+papers?|protocol\s+notes?|academic\s+publications?|publications|монографии|академски\s+публикации|публикации|научн[иот]+\s+труд\w*|Zenodo\s+(?:DOI\s+)?(?:records|записи)|series\s+DOI\s+records|papers/contributions|scientific\s+papers|monographs|doctoral\s+dissertations?)\b|\bDOI\s+coverage\s*[:=]?\s*\d+(?:/\d+)?|\b(?:academicTotal|zenodoTotal|wpTotal|pnTotal|total_publications|publications_total|working_papers|protocol_notes|scientific_papers_and_contributions)\b[\"\']?\s*[:=]\s*\d+|\b(?:WP|PN)-001[–-](?:WP-|PN-)?0\d\d',re.I)
EXT={'.html','.htm','.js','.mjs','.cjs','.json','.md','.txt','.yml','.yaml','.py','.xml','.csv','.toml','.cff'}
LEGACY={'wpa-corpus-20260729-v2.js','wpa-pn007-pn008-sync-20260803.js','wpa-bibliography-order-20260803.js','wpa-publications-sync-20260817.js','wpa-home-metrics-sync-20260817.js','wpa-bibliography-final-order-20260817.js','wpa-final-reconciliation-20260826.js','wpa-wp014-runtime-sync-20260914.js','wpa-corpus-sync-20260723.js','wpa-corpus-final-audit-20260723.js','wpa-corpus-20260729.js'}
FIELDS={'id','kind','titleMK','titleEN','doi','isbn','issn','eissn','conceptDoi','publicationYear','indexIncluded','academicIncluded'}
def sha(b):
    return hashlib.sha256(b).hexdigest()
def dump(d):
    return (json.dumps(d, ensure_ascii=False, indent=2) + '\n').encode()
def load(p):
    return json.loads(p.read_text(encoding='utf-8'))
def counts(d):
    if d.get('schema') != 1 or d.get('generated') is not True or (not re.fullmatch('[a-f0-9]{64}', d.get('sourceSha256', ''))):
        raise ValueError('Invalid public projection header')
    if not isinstance(d.get('records'), list):
        raise ValueError('Missing records')
    ids = set()
    dois = set()
    a = []
    z = []
    for r in d['records']:
        if set(r) - FIELDS:
            raise ValueError('Unexpected/private public field: ' + str(set(r) - FIELDS))
        i = r.get('id', '')
        doi = r.get('doi', '').lower()
        kind = r.get('kind')
        if not re.fullmatch('[A-Za-z0-9][A-Za-z0-9_-]{0,79}', i) or i.lower() in ids:
            raise ValueError('Duplicate/invalid ID ' + i)
        ids.add(i.lower())
        if bool(r.get('indexIncluded')) == bool(r.get('academicIncluded')):
            raise ValueError('Public record must belong to exactly one corpus: ' + i)
        if not r.get('titleMK') or not r.get('titleEN'):
            raise ValueError('Missing title ' + i)
        if doi:
            if not DOI.fullmatch(doi) or doi in dois:
                raise ValueError('Invalid/duplicate DOI ' + i)
            dois.add(doi)
        if r['indexIncluded']:
            if kind not in SERIES or not doi:
                raise ValueError('Invalid series record ' + i)
            z.append(r)
        else:
            if kind in SERIES:
                raise ValueError('Wrong corpus ' + i)
            a.append(r)
    w = [r for r in z if r['kind'] == 'Working Paper']
    n = [r for r in z if r['kind'] == 'Protocol Note']
    s = [r for r in z if r['kind'] == 'Strategic Report']
    b = sum((r['kind'] in BOOKS for r in a))
    di = sum((r['kind'] == 'Dissertation' for r in a))

    def rng(rs, prefix):
        seq = sorted((int(r['id'][len(prefix):]) for r in rs if re.fullmatch(prefix + '\\d+', r['id'])))
        return f'{seq[0]:03d}–{seq[-1]:03d}' if seq and len(seq) == len(rs) and (seq == list(range(seq[0], seq[-1] + 1))) else '—'
    return dict(academic=len(a), books=b, dissertation=di, papers=len(a) - b - di, total=len(z), wp=len(w), pn=len(n), sr=len(s), series=len(w) + len(n), publicTotal=len(a) + len(z), wpRange=rng(w, 'WP-'), pnRange=rng(n, 'PN-'), wpCoverage=f"{sum((bool(r.get('doi')) for r in w))}/{len(w)}", wpIdRange='WP-' + rng(w, 'WP-').replace('–', '–WP-') if rng(w, 'WP-') != '—' else '—', pnIdRange='PN-' + rng(n, 'PN-').replace('–', '–PN-') if rng(n, 'PN-') != '—' else '—')
def render(t, m):

    def sub(x):
        if x[1] not in m:
            raise ValueError('Unknown token ' + x[0])
        return str(m[x[1]])
    return TOKEN.sub(sub, t)
def record_group(r):
    return 'books' if r['kind'] in BOOKS else 'dissertation' if r['kind'] == 'Dissertation' else {'Working Paper': 'wp', 'Protocol Note': 'pn', 'Strategic Report': 'sr'}.get(r['kind'], 'papers')
def identifier_links(r):
    return f"""<a class="bib-link-btn" href="https://doi.org/{html.escape(r['doi'], quote=True)}" target="_blank" rel="noopener">DOI →</a>""" if r.get('doi') else ''
def generic_bib(r):
    e = lambda x: html.escape(str(x or ''), quote=True)
    group = record_group(r)
    typ = {'books': 'monograph', 'dissertation': 'dissertation', 'papers': 'scientific', 'wp': 'working-paper', 'pn': 'protocol-note', 'sr': 'strategic-report'}[group]
    ids = ' · '.join((k.upper() + ' ' + r[k] for k in ('doi', 'isbn', 'issn', 'eissn') if r.get(k)))
    idx = ' '.join((k for k in ('doi', 'isbn', 'issn', 'eissn') if r.get(k))) or 'none'
    return f'''<div class="bib-entry" id="record-{e(r['id'].lower())}" data-type="{typ}" data-doi="{e(r.get('doi'))}" data-index="{idx}" data-search="{e((r['titleMK'] + ' ' + r['titleEN'] + ' ' + ids + ' ' + str(r.get('publicationYear', ''))).lower())}" data-title="{e(r['titleMK'])}" data-year="{e(r.get('publicationYear'))}"><div class="bib-num">{e(r['id'])}</div><div class="bib-mk">{e(r['titleMK'])}</div><div class="bib-en">{e(r['titleEN'])}</div><div class="bib-meta">{e(r.get('publicationYear'))} · {e(r['kind'])} · {e(ids)}</div><div class="bib-links">{identifier_links(r)}</div><div class="bib-entry-tools"><button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button><span class="bib-copy-status" aria-live="polite"></span></div></div>'''
# Preserve curated record markup and stable URLs. Canonical removal or identity/DOI edits require a migration rather than silently serving stale links.
# Curated titles are descriptive variants of same record; new/changed canonical title must be reviewed against source metadata.
# Renumber academic display only; never change historical IDs or link targets.
def bib_build(t, d):
    from bs4 import BeautifulSoup
    soup = BeautifulSoup(t, 'html.parser')
    records = {r['id']: r for r in d['records']}
    orig = {e['data-wpa-record']: e for e in soup.select('[data-wpa-record]')}
    for i, e in orig.items():
        if i not in records:
            raise ValueError('Removal of curated record requires reviewed migration: ' + i)
        r = records[i]
        if (e.get('data-doi') or '').lower() != (r.get('doi') or '').lower():
            raise ValueError('Curated DOI changed; review links and citation: ' + i)
        if e.get('data-wpa-title-hash') != sha((r['titleMK'] + '\x00' + r['titleEN']).encode()):
            raise ValueError('Curated title changed; review citation and title: ' + i)
    groups = {'books': 'dissertation', 'dissertation': 'papers-section', 'papers': 'zenodo-working-papers', 'wp': 'protocol-notes', 'pn': 'wpa-strategic-plan-2026', 'sr': 'research-programme'}
    for r in d['records']:
        if r['id'] in orig:
            continue
        node = BeautifulSoup(generic_bib(r), 'html.parser').div
        node['data-wpa-record'] = r['id']
        target = soup.find(id=groups[record_group(r)])
        if not target:
            raise ValueError('Missing record insertion anchor')
        target.insert_before(node)
    j = 0
    for e in soup.select('[data-wpa-record]'):
        if records[e['data-wpa-record']]['academicIncluded']:
            j += 1
            e.select_one('.bib-num').string = f'{j:02d}'
    if len(soup.select('[data-wpa-record]')) != len(records):
        raise ValueError('Bib roster mismatch')
    return str(soup)
# Existing record cards may be rendered by inline JS (working-papers); explicit roster marker is stored in template.
def series_build(t, d, kind):
    from bs4 import BeautifulSoup
    soup = BeautifulSoup(t, 'html.parser')
    records = [r for r in d['records'] if r['kind'] in kind]
    existing = set()
    marker = soup.find('script', id='wpa-curated-series-roster')
    curated = json.loads(marker.string) if marker else []
    for i in curated:
        if i not in {r['id'] for r in records}:
            raise ValueError('Curated series removed; migration required: ' + i)
        existing.add(i)
    for e in soup.select('[data-wpa-series-id]'):
        i = e['data-wpa-series-id']
        existing.add(i)
        r = next((r for r in records if r['id'] == i), None)
        if not r:
            raise ValueError('Curated series removed: ' + i)
        if e.get('data-wpa-doi', '').lower() != r['doi'].lower():
            raise ValueError('Curated series DOI changed: ' + i)
    target = soup.find(id='wpa-canonical-additions')
    for r in records:
        if r['id'] in existing:
            continue
        e = lambda x: html.escape(str(x or ''), quote=True)
        card = f'''<article class="{('paper-card' if marker else 'entry')}" id="canonical-{e(r['id'].lower())}" data-wpa-series-id="{e(r['id'])}"><div class="paper-id">{e(r['id'])}</div><h3>{e(r['titleEN'])}</h3><div>{e(r['titleMK'])}</div><p>{e(r['kind'])} · <a href="https://doi.org/{e(r['doi'])}" rel="noopener" target="_blank">{e(r['doi'])}</a></p></article>'''
        target.append(BeautifulSoup(card, 'html.parser').article)
    return str(soup)
# All series records not originally in the inline tool become available for citations; static cards remain unique.
# Escaped because legacy card renderer uses HTML interpolation.
# Keep existing static source cards and the generic new-record cards; selector includes the full series.
# Keep legacy structured metrics consumers compatible without separately authored counts.
def generated_files(root, d):
    from bs4 import BeautifulSoup
    m = counts(d)
    cfg = load(root / BASE / 'config.json')
    out = {}
    orig = BeautifulSoup((root / BASE / 'templates/working-papers/index.html.tpl').read_text(encoding='utf-8'), 'html.parser')
    existing = set(json.loads(orig.find('script', id='wpa-curated-series-roster').string))
    extra = []
    for r in d['records']:
        if r['kind'] not in {'Working Paper', 'Protocol Note'} or r['id'] in existing:
            continue
        e = lambda x: html.escape(str(x), quote=True)
        pid = r['id'][3:] if r['kind'] == 'Working Paper' else r['id']
        extra.append(dict(id=pid, kind='PN' if r['kind'] == 'Protocol Note' else 'WP', mk=e(r['titleMK']), en=e(r['titleEN']), type=e(r['kind']), meta='Canonical bibliographic record', desc='See the original DOI record for source metadata.', doi=e(r['doi']), anchor=r['id'].lower().replace('-', '')))
    m['seriesToolAdditions'] = 'papers.push(...' + json.dumps(extra, ensure_ascii=False).replace('<', '\\u003c') + '); papers.sort((a,b)=>String(a.id).localeCompare(String(b.id)));'
    for rel in cfg['templates']:
        t = (root / BASE / 'templates' / (rel + '.tpl')).read_text(encoding='utf-8')
        v = render(t, m)
        if rel == 'bibliography/index.html':
            v = bib_build(v, d)
        if rel == 'working-papers/index.html':
            v = series_build(v, d, SERIES)
            v = v.replace("wps.map(card).join('')", "wps.filter(p=>!document.getElementById(anchor(p)) || $('papersGrid').contains(document.getElementById(anchor(p)))).filter(p=>!document.getElementById('canonical-wp-'+p.id)).map(card).join('')").replace("pns.map(card).join('')", "pns.filter(p=>!document.getElementById(anchor(p)) || $('papersGrid').contains(document.getElementById(anchor(p)))).filter(p=>!document.getElementById('canonical-'+p.id.toLowerCase())).map(card).join('')")
        if rel == 'protocol-notes/index.html':
            v = series_build(v, d, {'Protocol Note'})
        if TOKEN.search(v):
            raise ValueError('Unresolved token in ' + rel)
        out[rel] = v.encode()
    for rel in cfg['json_projections']:
        x = load(root / BASE / 'templates' / (rel + '.tpl'))
        if 'academic_publications' in x:
            a = x['academic_publications']
            a.update(total=m['academic'], monographs_and_handbooks=m['books'], doctoral_dissertations=m['dissertation'], scientific_papers_and_contributions=m['papers'], canonical_source='/data/bibliography-public.json', counting_rule=f"{m['books']} + {m['dissertation']} + {m['papers']} = {m['academic']} academic publications")
            z = x['zenodo_doi_corpus']
            z.update(total_records=m['total'], working_papers=m['wp'], protocol_notes=m['pn'], global_strategic_plans=m['sr'], canonical_source='/data/bibliography-public.json', counting_rule=f"{m['wp']} Working Papers + {m['pn']} Protocol Notes + {m['sr']} Global Strategic Plans = {m['total']} public Zenodo records; separate academic corpus")
        else:
            a = x['academic_corpus']
            a.update(total_publications=m['academic'], monographs_and_manuals=m['books'], dissertation=m['dissertation'], papers_and_contributions=m['papers'], equation=f"{m['books']} + {m['dissertation']} + {m['papers']} = {m['academic']}", canonical_source='/data/bibliography-public.json')
            z = x['zenodo_corpus']
            z.update(total_records=m['total'], working_papers=m['wp'], protocol_notes=m['pn'], global_strategic_plans=m['sr'], equation=f"{m['wp']} + {m['pn']} + {m['sr']} = {m['total']}", rule='Zenodo records remain separate from academic publications.', canonical_source='/data/bibliography-public.json')
        x['publication_projection_source_sha256'] = d['sourceSha256']
        out[rel] = dump(x)
    return out
# Store exact line hash + matched phrase, not a blanket file exception.
def scan(root, managed, protected, reviewed=()):
    reviewed_keys = collections.Counter(((x['path'], x['match'], x['lineSha256']) for x in reviewed))
    findings = []
    files = 0
    for f in sorted(root.rglob('*')):
        if not f.is_file() or (f.suffix.lower() not in EXT and f.suffix != '.tpl'):
            continue
        rel = f.relative_to(root).as_posix()
        if rel.startswith('.git/') or (rel.startswith(BASE + '/') and (not rel.endswith('.tpl'))) or rel == 'scripts/wpa_publication_guard.py':
            continue
        files += 1
        for ln, line in enumerate(f.read_text(encoding='utf-8', errors='replace').splitlines(), 1):
            for m in PAT.finditer(line):
                fixture_key = (rel, m[0], sha(line.encode()))
                is_fixture = reviewed_keys[fixture_key] > 0
                if is_fixture:
                    reviewed_keys[fixture_key] -= 1
                findings.append({'path': rel, 'line': ln, 'match': m[0], 'lineSha256': sha(line.encode()), 'class': 'GENERATED' if rel in managed else 'PROTECTED' if rel in protected else 'REVIEWED_FIXTURE' if is_fixture else 'TEMPLATE_REVIEW' if rel.endswith('.tpl') else 'REVIEW'})
    return (files, findings)
# No legacy loader reference in live JS/HTML. Keep old scripts byte-for-byte for provenance only.
# Retired writer scripts must not be called by active Actions.
def check(root, write=False, strict=False, audit=None):
    d = load(root / PROJ)
    m = counts(d)
    out = generated_files(root, d)
    err = []
    cfg = load(root / BASE / 'config.json')
    for rel, b in out.items():
        p = root / rel
        if write:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(b)
        elif not p.is_file() or p.read_bytes() != b:
            err.append('Generated output drift: ' + rel)
    for rel, expected in cfg['protected'].items():
        p = root / rel
        if not p.is_file() or sha(p.read_bytes()) != expected:
            err.append('Protected history/retired source changed: ' + rel)
    for f in root.rglob('*'):
        if f.suffix.lower() not in {'.html', '.js', '.mjs', '.cjs'} or not f.is_file() or f.name in LEGACY:
            continue
        rel = f.relative_to(root).as_posix()
        if rel.startswith(('.git/', BASE + '/')):
            continue
        txt = f.read_text(errors='replace')
        for n in LEGACY:
            if n in txt:
                err.append('Retired runtime reference: ' + rel + ' → ' + n)
    for f in (root / '.github/workflows').glob('*'):
        if f.suffix not in ('.yml', '.yaml'):
            continue
        txt = f.read_text(encoding='utf-8')
        for writer in cfg.get('retiredWriters', []):
            if writer in txt:
                err.append('Retired writer referenced by workflow: ' + str(f.relative_to(root)) + ' -> ' + writer)
    scanned, findings = scan(root, set(out) | {PROJ}, cfg['protected'], cfg.get('reviewedFixtures', []))
    baseline = load(root / BASE / 'review-baseline.json') if (root / BASE / 'review-baseline.json').exists() else []
    key = lambda x: (x['path'], x['match'], x['lineSha256'])
    old = collections.Counter((key(x) for x in baseline))
    new = collections.Counter((key(x) for x in findings if x['class'] in ('REVIEW', 'TEMPLATE_REVIEW')))
    for k, num in (new - old).items():
        err.append(f'Unreviewed publication-count phrase ({num}): {k[0]}: {k[1]}')
    if strict and new:
        err.append(f'{sum(new.values())} unresolved historical/current phrase candidates require manual classification; production gate BLOCKED')
    if audit:
        Path(audit).write_bytes(dump({'scannedTextFiles': scanned, 'counts': m, 'findings': findings, 'errors': err, 'strict': strict}))
    return (m, scanned, findings, err)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1]);p.add_argument('--write',action='store_true');p.add_argument('--strict',action='store_true');p.add_argument('--audit');a=p.parse_args()
 try:
  m,n,f,e=check(a.root,a.write,a.strict,a.audit);print(json.dumps(m,ensure_ascii=False));print(f'Scanned {n} text files; {len(f)} candidate matches; {len(e)} errors');print('\n'.join(e));sys.exit(bool(e))
 except (ValueError,KeyError,TypeError,OSError) as ex:print('BLOCKED:',ex);sys.exit(1)
