(function () {
  'use strict';
  const prefix = '/media/news/production/';
  const outputs = {manifest: 'latest.json', teleprompter: 'teleprompter.md', transcript: 'transcript.md', captions: 'captions.vtt', shorts: 'shorts.json', video_description: 'video-description.md', social_copy: 'social-copy.md'};
  const female = '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442\u043a\u0430';
  const male = '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442';
  function esc(value) {
    return String(value == null ? '' : value).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  }
  function localDate(now) {
    const parts = new Intl.DateTimeFormat('en-GB', {timeZone:'Europe/Skopje',year:'numeric',month:'2-digit',day:'2-digit'}).formatToParts(now);
    const v = Object.fromEntries(parts.map(x => [x.type, x.value]));
    return v.year + '-' + v.month + '-' + v.day;
  }
  function safeDate(day) {
    return typeof day === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(day) && !Number.isNaN(Date.parse(day)) && new Date(day).toISOString().slice(0,10) === day;
  }
  function classify(status, pack, today) {
    const bad = message => { throw new Error(message); };
    if (status.schema !== 'wpa-news-web-production-status/1.0' || pack.schema !== 'wpa-news-daily-production-pack/1.0') bad('Invalid schema');
    if (!safeDate(status.product_date) || status.product_date > today) bad('Invalid edition date');
    for (const key of ['product_date','generated_at','programme_id','word_count','runtime_estimate_minutes']) {
      if (status[key] !== pack[key]) bad('Manifest/status mismatch: ' + key);
    }
    if (!/(?:Z|[+-]\d{2}:\d{2})$/.test(status.generated_at || '') || !Number.isFinite(Date.parse(status.generated_at)) || localDate(new Date(status.generated_at)) !== status.product_date) bad('Invalid generation timestamp');
    if (status.programme_id !== 'WPA-NEWS-DAILY-v1' || status.release_state !== 'PENDING_HUMAN_GATE') bad('Invalid release state');
    for (const item of [status, pack]) {
      if (item.boundaries?.automatic_external_publication !== false || item.boundaries?.human_gate_required !== true) bad('Human Gate boundary drift');
    }
    if (status.presenters?.female !== female || status.presenters?.male !== male || pack.presenters?.female?.public_alias !== female || pack.presenters?.male?.public_alias !== male) bad('Presenter identity drift');
    if (!Array.isArray(pack.script_lines) || !Array.isArray(pack.shorts) || pack.shorts.length > 3) bad('Incomplete edition');
    const reports = pack.script_lines.filter(x => x.kind === 'source_report');
    const sources = new Set(reports.map(x => x.source_url));
    if (!sources.size || sources.has(undefined) || sources.has('') || status.source_count !== sources.size || !Number.isFinite(status.runtime_estimate_minutes) || !Number.isInteger(status.word_count) || status.word_count <= 0) bad('Invalid source or script statistics');
    for (const [key, file] of Object.entries(outputs)) {
      if (status.outputs?.[key] !== prefix + file) bad('Unexpected output route');
    }
    const hashes = status.integrity?.files;
    if (status.integrity && (status.integrity.algorithm !== 'sha256' || !hashes || Object.keys(hashes).length !== Object.keys(outputs).length || !Object.values(outputs).every(file => /^[a-f0-9]{64}$/.test(hashes[file] || '')))) bad('Invalid integrity manifest');
    const state = status.product_date === today ? (hashes ? 'current' : 'unverified') : 'archive';
    return {state, hashes, lead:reports[0], sourceCount:sources.size, shortCount:pack.shorts.length};
  }
  async function readBytes(url) {
    const response = await fetch(url, {cache:'no-store', credentials:'same-origin', redirect:'error'});
    if (!response.ok) throw new Error('HTTP ' + response.status + ': ' + url);
    return new Uint8Array(await response.arrayBuffer());
  }
  async function digest(bytes) {
    const hash = await crypto.subtle.digest('SHA-256', bytes);
    return Array.from(new Uint8Array(hash), v => v.toString(16).padStart(2,'0')).join('');
  }
  async function verifyOutputs(hashes, manifestBytes, read = readBytes, sha = digest) {
    await Promise.all(Object.values(outputs).map(async file => {
      const bytes = file === 'latest.json' ? manifestBytes : await read(prefix + file);
      if (await sha(bytes) !== hashes[file]) throw new Error('Output integrity mismatch: ' + file);
    }));
  }
  function editorialLink(pack, lead) {
    if (!lead || lead.editorial_placeholder) return '';
    const review = pack.editorial_review;
    if (review?.product_date !== pack.product_date || !Array.isArray(review.items)) return '';
    const rows = review.items.filter(x => x.disposition === 'KEEP' && x.source_url === lead.source_url);
    if (rows.length !== 1) return '';
    try {
      const link = new URL(rows[0].evidence_url);
      if (link.protocol !== 'https:' || link.username || link.password) return '';
      return '<p><a href="' + esc(link.href) + '" rel="noopener noreferrer">Извор за главната вест</a></p>';
    } catch { return ''; }
  }
  function render(status, pack, view) {
    const labels = {current:'\u0414\u0415\u041d\u0415\u0428\u0415\u041d \u041f\u0410\u041a\u0415\u0422 \u00b7 HUMAN GATE',archive:'\u0410\u0420\u0425\u0418\u0412\u0421\u041a\u0418 \u041f\u0410\u041a\u0415\u0422',unverified:'\u041d\u0415\u041f\u041e\u0422\u0412\u0420\u0414\u0415\u041d \u041f\u0410\u041a\u0415\u0422'};
    const notices = {current:'Потврден е интегритетот на денешниот пакет. Фактите, јазикот и уредничкото одобрување се одделна проверка.',archive:'\u041e\u0432\u0430 \u043d\u0435 \u0435 \u0434\u0435\u043d\u0435\u0448\u043d\u043e \u0438\u0437\u0434\u0430\u043d\u0438\u0435. \u041f\u0440\u0438\u043a\u0430\u0436\u0430\u043d \u0435 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u043e\u0442 \u0434\u043e\u0441\u0442\u0430\u043f\u0435\u043d \u043f\u0430\u043a\u0435\u0442.',unverified:'\u041d\u0435\u043c\u0430 \u0446\u0435\u043b\u043e\u0441\u043d\u0430 \u043f\u043e\u0442\u0432\u0440\u0434\u0430 \u043d\u0430 \u0438\u043d\u0442\u0435\u0433\u0440\u0438\u0442\u0435\u0442\u043e\u0442.'};
    const names = {manifest:'Provenance manifest',teleprompter:'Teleprompter',transcript:'Transcript',captions:'Captions',shorts:view.shortCount+' Shorts',video_description:'Video description',social_copy:'Social copy'};
    return '<div class="live-state '+(view.state==='current'?'':'pending')+'"><span class="live-badge">'+labels[view.state]+'</span><h2>'+esc(pack.title)+' \u00b7 '+esc(status.product_date)+'</h2><p><strong>'+notices[view.state]+'</strong></p><p>Human Gate: PENDING \u00b7 '+esc(status.runtime_estimate_minutes)+' min \u00b7 '+esc(status.word_count)+' words \u00b7 '+view.sourceCount+' sources</p><p>'+esc(view.lead.text)+'</p>'+editorialLink(pack,view.lead)+'<p class="muted">\u041d\u0430\u0446\u0440\u0442 \u0437\u0430 \u0443\u0440\u0435\u0434\u043d\u0438\u0447\u043a\u0430 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430; \u043d\u0435 \u0435 \u043e\u0431\u0458\u0430\u0432\u0435\u043d\u043e \u0432\u0438\u0434\u0435\u043e. \u041f\u043e\u0442\u0440\u0435\u0431\u043d\u0430 \u0435 \u0458\u0430\u0437\u0438\u0447\u043d\u0430 \u0438 \u0430\u0432\u0442\u043e\u0440\u0441\u043a\u0430 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430.</p><div class="live-links">'+Object.entries(outputs).map(([key,file])=>'<a href="'+prefix+file+'">'+esc(names[key])+'</a>').join('')+'</div></div>';
  }
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = {localDate, classify, verifyOutputs, render, outputs};
    return;
  }
  const root = document.getElementById('latestEdition');
  if (!root) return;
  (async function () {
    try {
      const [statusBytes, manifestBytes] = await Promise.all([readBytes(prefix+'status.json'), readBytes(prefix+'latest.json')]);
      const decoder = new TextDecoder('utf-8', {fatal:true});
      const status = JSON.parse(decoder.decode(statusBytes)), pack = JSON.parse(decoder.decode(manifestBytes));
      const view = classify(status, pack, localDate(new Date()));
      if (view.hashes) await verifyOutputs(view.hashes, manifestBytes);
      root.innerHTML = render(status, pack, view);
    } catch (error) {
      root.textContent = '\u041d\u0435\u043c\u0430 \u043f\u043e\u0442\u0432\u0440\u0434\u0435\u043d \u043f\u0440\u043e\u0434\u0443\u043a\u0446\u0438\u0441\u043a\u0438 \u043f\u0430\u043a\u0435\u0442. \u041e\u0441\u0432\u0435\u0436\u0435\u0442\u0435 \u0458\u0430 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430\u0442\u0430. ('+String(error.message || error).slice(0,180)+')';
    }
  })();
})();
