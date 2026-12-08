<!DOCTYPE html>
<html lang="en">
<head>
<script defer src="/scripts/wpa-analytics.js?v=20260909-2"></script>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Scientific Papers | World Protocol Academy</title>
  <meta name="description" content="Explore scientific papers by Sande Smiljanov, Ph.D., plus WPA Working Papers and WPA Protocol Notes with Zenodo DOI records, in protocol, diplomacy, security and institutional communication." />
  <meta name="keywords" content="World Protocol Academy papers, Sande Smiljanov papers, protocol papers, diplomacy papers, security papers, state protocol research" />
  <meta name="author" content="Sande Smiljanov, Ph.D." />

  <meta property="og:title" content="Scientific Papers | World Protocol Academy" />
  <meta property="og:description" content="Scientific papers, WPA Working Papers and WPA Protocol Notes in protocol, diplomacy, security and institutional communication." />
  <meta property="og:type" content="website" />
  <meta property="og:url" content="https://worldprotocolacademy.mk/papers.html" />
  <meta property="og:image" content="logo.png" />

  <link rel="icon" href="logo.png" type="image/png" />
  <link rel="canonical" href="https://worldprotocolacademy.mk/papers.html" />
  <link rel="manifest" href="manifest.json" />

  <style>
    :root{
      --bg:#f6f2eb;
      --surface:#ffffff;
      --surface-2:#fbf8f3;
      --text:#1d2430;
      --muted:#5a6577;
      --line:#ddd3c3;
      --gold:#9a7728;
      --gold-dark:#7b5f1f;
      --navy:#162947;
      --navy-2:#22385c;
      --shadow:0 10px 30px rgba(20,31,52,.08);
      --radius:18px;
      --max:1220px;
    }

    *{box-sizing:border-box}
    html{scroll-behavior:smooth}
    body{
      margin:0;
      font-family:Arial, Helvetica, sans-serif;
      background:var(--bg);
      color:var(--text);
      line-height:1.6;
    }

    a{text-decoration:none;color:inherit}
    img{max-width:100%;display:block}

    .container{
      width:min(var(--max), calc(100% - 32px));
      margin:0 auto;
    }

    .topbar{
      background:var(--navy);
      color:#eef3fb;
      font-size:14px;
      padding:10px 0;
    }

    .topbar-inner{
      display:flex;
      justify-content:space-between;
      gap:18px;
      align-items:center;
      flex-wrap:wrap;
    }

    .topbar strong{color:#f4d697}

    header{
      position:sticky;
      top:0;
      z-index:1000;
      background:rgba(255,255,255,.95);
      backdrop-filter:blur(10px);
      border-bottom:1px solid rgba(0,0,0,.06);
    }

    .nav{
      display:flex;
      justify-content:space-between;
      align-items:center;
      gap:24px;
      padding:14px 0;
    }

    .brand{
      display:flex;
      align-items:center;
      gap:14px;
      min-width:0;
    }

    .brand img{
      width:56px;
      height:56px;
      object-fit:contain;
      padding:6px;
      border-radius:12px;
      background:#fff;
      box-shadow:var(--shadow);
    }

    .brand-text h1{
      margin:0;
      font-size:20px;
      line-height:1.1;
      color:var(--navy);
      letter-spacing:.2px;
    }

    .brand-text p{
      margin:4px 0 0;
      font-size:13px;
      color:var(--muted);
    }

    nav ul{
      list-style:none;
      margin:0;
      padding:0;
      display:flex;
      flex-wrap:wrap;
      gap:16px;
      align-items:center;
      justify-content:flex-end;
    }

    nav a{
      color:var(--navy);
      font-size:14px;
      font-weight:700;
    }

    nav a:hover{color:var(--gold-dark)}

    .btn{
      display:inline-flex;
      align-items:center;
      justify-content:center;
      gap:8px;
      border-radius:999px;
      padding:14px 22px;
      font-weight:800;
      transition:.2s ease;
      border:1px solid transparent;
    }

    .btn-primary{
      background:var(--gold);
      color:#fff;
      box-shadow:var(--shadow);
    }

    .btn-primary:hover{
      background:var(--gold-dark);
      transform:translateY(-1px);
    }

    .btn-secondary{
      background:#fff;
      color:var(--navy);
      border-color:var(--line);
    }

    .btn-secondary:hover{
      border-color:var(--gold);
      color:var(--gold-dark);
    }

    .hero{
      background:
        linear-gradient(135deg, rgba(22,41,71,.96), rgba(34,56,92,.92)),
        radial-gradient(circle at top right, rgba(255,255,255,.08), transparent 38%);
      color:#fff;
      padding:86px 0 72px;
      overflow:hidden;
    }

    .hero-grid{
      display:grid;
      grid-template-columns:1.15fr .85fr;
      gap:38px;
      align-items:center;
    }

    .eyebrow{
      display:inline-block;
      padding:8px 14px;
      border-radius:999px;
      background:rgba(255,255,255,.06);
      border:1px solid rgba(255,255,255,.16);
      color:#f7dca8;
      font-size:13px;
      letter-spacing:.3px;
      margin-bottom:18px;
    }

    .hero h2{
      margin:0 0 16px;
      font-size:clamp(34px, 4vw, 56px);
      line-height:1.08;
      letter-spacing:-.9px;
    }

    .hero p{
      margin:0 0 26px;
      color:rgba(255,255,255,.88);
      font-size:18px;
      max-width:760px;
    }

    .hero-actions{
      display:flex;
      flex-wrap:wrap;
      gap:14px;
      margin-bottom:18px;
    }

    .hero-note{
      font-size:14px;
      color:rgba(255,255,255,.75);
      max-width:760px;
    }

    .hero-card{
      background:rgba(255,255,255,.08);
      border:1px solid rgba(255,255,255,.15);
      border-radius:24px;
      padding:24px;
      box-shadow:var(--shadow);
    }

    .hero-card h3{
      margin:0 0 14px;
      font-size:24px;
      color:#fff;
    }

    .hero-list{
      list-style:none;
      padding:0;
      margin:0;
      display:grid;
      gap:12px;
    }

    .hero-list li{
      padding:12px 14px;
      border-radius:14px;
      background:rgba(255,255,255,.06);
      font-size:15px;
    }

    section{padding:82px 0}

    .accent-section{
      background:var(--surface-2);
      border-top:1px solid rgba(0,0,0,.04);
      border-bottom:1px solid rgba(0,0,0,.04);
    }

    .section-header{
      max-width:860px;
      margin-bottom:34px;
    }

    .label{
      display:inline-block;
      color:var(--gold-dark);
      font-weight:800;
      font-size:13px;
      text-transform:uppercase;
      letter-spacing:.35px;
      margin-bottom:10px;
    }

    .section-header h3{
      margin:0 0 12px;
      color:var(--navy);
      font-size:clamp(28px, 3vw, 42px);
      line-height:1.12;
    }

    .section-header p{
      margin:0;
      color:var(--muted);
      font-size:17px;
    }

    .stats-grid{
      display:grid;
      grid-template-columns:repeat(4, 1fr);
      gap:20px;
      margin-top:26px;
    }

    .stat-card{
      background:var(--surface);
      border:1px solid rgba(0,0,0,.06);
      border-radius:var(--radius);
      padding:22px;
      box-shadow:var(--shadow);
    }

    .stat-card strong{
      display:block;
      font-size:28px;
      color:var(--navy);
      line-height:1;
      margin-bottom:8px;
    }

    .stat-card span{
      color:var(--muted);
      font-size:14px;
    }

    .grid-3{
      display:grid;
      grid-template-columns:repeat(3, 1fr);
      gap:22px;
    }

    .card{
      background:var(--surface);
      border:1px solid rgba(0,0,0,.06);
      border-radius:var(--radius);
      padding:24px;
      box-shadow:var(--shadow);
      height:100%;
      display:flex;
      flex-direction:column;
    }

    .small-kicker{
      display:block;
      color:var(--gold-dark);
      font-weight:800;
      font-size:12px;
      text-transform:uppercase;
      letter-spacing:.28px;
      margin-bottom:10px;
    }

    .paper-title{
      margin:0 0 10px;
      color:var(--navy);
      font-size:21px;
      line-height:1.2;
    }

    .paper-summary{
      margin:0 0 16px;
      color:var(--muted);
      font-size:15px;
    }

    .paper-tags{
      display:flex;
      flex-wrap:wrap;
      gap:8px;
      margin:0 0 18px;
    }

    .tag{
      display:inline-flex;
      align-items:center;
      padding:7px 11px;
      border-radius:999px;
      background:var(--surface-2);
      border:1px solid var(--line);
      color:var(--navy);
      font-size:12px;
      font-weight:800;
    }

    .paper-actions{
      margin-top:auto;
      display:flex;
      gap:10px;
      flex-wrap:wrap;
    }

    .note-card{
      background:linear-gradient(180deg, #fff, #fbfaf7);
      border:1px solid rgba(0,0,0,.06);
      border-radius:20px;
      padding:24px;
      box-shadow:var(--shadow);
    }

    .note-card h4{
      margin:0 0 10px;
      color:var(--navy);
      font-size:24px;
      line-height:1.15;
    }

    .note-card p{
      margin:0 0 12px;
      color:var(--muted);
      font-size:15px;
    }

    .note-list{
      margin:0;
      padding-left:18px;
      color:var(--muted);
    }

    .note-list li{margin-bottom:8px}

    .cta-band{
      background:linear-gradient(135deg, var(--gold), #b78a2a);
      color:#fff;
      border-radius:28px;
      padding:34px;
      box-shadow:var(--shadow);
    }

    .cta-band h3{
      margin:0 0 12px;
      font-size:32px;
      line-height:1.1;
    }

    .cta-band p{
      margin:0 0 18px;
      color:rgba(255,255,255,.9);
      max-width:820px;
    }

    .footer{
      background:#0f1b30;
      color:#d7ddeb;
      padding:48px 0 28px;
      margin-top:40px;
    }

    .footer-grid{
      display:grid;
      grid-template-columns:1.2fr .9fr .9fr;
      gap:24px;
      margin-bottom:24px;
    }

    .footer h4{
      margin:0 0 12px;
      color:#fff;
      font-size:18px;
    }

    .footer p,
    .footer li,
    .footer a{
      color:#d7ddeb;
      font-size:14px;
    }

    .footer ul{
      list-style:none;
      margin:0;
      padding:0;
      display:grid;
      gap:8px;
    }

    .footer-bottom{
      border-top:1px solid rgba(255,255,255,.1);
      padding-top:18px;
      font-size:13px;
      color:#b9c3d6;
    }

    .disclaimer{
      margin-top:10px;
      color:#7a8597;
      font-size:13px;
    }

    .wpa2-bot-wrap {
      position: fixed;
      right: 20px;
      bottom: 20px;
      z-index: 99999;
      font-family: Arial, Helvetica, sans-serif;
    }

    .wpa2-bot-toggle {
      width: 62px;
      height: 62px;
      border: none;
      border-radius: 50%;
      cursor: pointer;
      font-size: 26px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.22);
      background: #b9974d;
      color: #13263f;
    }

    .wpa2-bot-panel {
      width: 380px;
      max-width: calc(100vw - 24px);
      height: 580px;
      max-height: 78vh;
      background: #ffffff;
      border-radius: 18px;
      box-shadow: 0 16px 40px rgba(0,0,0,0.22);
      overflow: hidden;
      display: none;
      flex-direction: column;
      margin-bottom: 12px;
      border: 1px solid rgba(0,0,0,0.08);
    }

    .wpa2-bot-panel.open { display: flex; }

    .wpa2-bot-header {
      background: linear-gradient(135deg, #17324f, #0e2238);
      color: #ffffff;
      padding: 14px 16px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
    }

    .wpa2-bot-title { font-weight:700; font-size:15px; line-height:1.2; }
    .wpa2-bot-subtitle { font-size:12px; opacity:.88; margin-top:2px; }
    .wpa2-bot-close { background:transparent; border:none; color:#fff; font-size:22px; cursor:pointer; }

    .wpa2-bot-toolbar {
      display:flex;
      gap:8px;
      padding:10px 12px;
      border-bottom:1px solid #e8e8e8;
      background:#fafafa;
      align-items:center;
      flex-wrap:wrap;
    }

    .wpa2-bot-toolbar select,
    .wpa2-bot-toolbar button {
      border:1px solid #d8d8d8;
      background:#fff;
      border-radius:10px;
      padding:8px 10px;
      font-size:13px;
    }

    .wpa2-bot-toolbar button { cursor:pointer; }
    .wpa2-bot-toolbar button:disabled,
    .wpa2-bot-send:disabled { opacity:.65; cursor:not-allowed; }

    .wpa2-bot-status {
      margin-left:auto;
      font-size:11px;
      color:#6a6a6a;
      white-space:nowrap;
    }

    .wpa2-bot-messages {
      flex:1;
      overflow-y:auto;
      padding:14px 12px;
      background:#f7f8fa;
    }

    .wpa2-bot-msg { margin-bottom:12px; display:flex; }
    .wpa2-bot-msg.user { justify-content:flex-end; }

    .wpa2-bot-bubble {
      max-width:88%;
      padding:10px 12px;
      border-radius:14px;
      line-height:1.55;
      font-size:14px;
      white-space:pre-wrap;
      word-wrap:break-word;
    }

    .wpa2-bot-msg.bot .wpa2-bot-bubble {
      background:#ffffff;
      color:#1d1d1d;
      border:1px solid #e4e4e4;
    }

    .wpa2-bot-msg.user .wpa2-bot-bubble {
      background:#17324f;
      color:#ffffff;
    }

    .wpa2-bot-meta {
      margin-top:6px;
      font-size:11px;
      line-height:1.4;
      color:#6b7280;
    }

    .wpa2-bot-footer {
      border-top:1px solid #e8e8e8;
      padding:10px;
      background:#ffffff;
    }

    .wpa2-bot-input-row { display:flex; gap:8px; }
    .wpa2-bot-input {
      flex:1;
      border:1px solid #d6d6d6;
      border-radius:12px;
      padding:10px 12px;
      font-size:14px;
      outline:none;
    }
    .wpa2-bot-input:disabled { background:#f4f4f4; }
    .wpa2-bot-send {
      border:none;
      border-radius:12px;
      background:#b9974d;
      color:#13263f;
      font-weight:700;
      padding:0 16px;
      cursor:pointer;
    }

    .wpa2-bot-note {
      font-size:11px;
      color:#6d6d6d;
      margin-top:8px;
      line-height:1.4;
    }

    @media (max-width: 1100px){
      .hero-grid,
      .stats-grid,
      .footer-grid { grid-template-columns:repeat(2, 1fr); }
      .grid-3 { grid-template-columns:repeat(2, 1fr); }
    }

    @media (max-width: 760px){
      .nav { flex-direction:column; align-items:flex-start; }
      nav ul { justify-content:flex-start; gap:12px 16px; }
      .hero { padding:64px 0 56px; }
      .hero-grid,
      .grid-3,
      .stats-grid,
      .footer-grid { grid-template-columns:1fr; }
      .cta-band { padding:24px; }
      .cta-band h3 { font-size:28px; }
      .wpa2-bot-wrap { right:12px; bottom:12px; }
      .wpa2-bot-panel { width:min(96vw, 380px); height:72vh; }
      .wpa2-bot-status { margin-left:0; width:100%; }
    }
  </style>

  <script type="application/ld+json">
  {
    "@context":"https://schema.org",
    "@type":"CollectionPage",
    "name":"Scientific Papers | World Protocol Academy",
    "url":"https://worldprotocolacademy.mk/papers.html",
    "description":"Scientific papers, WPA Working Papers and WPA Protocol Notes by Sande Smiljanov, Ph.D. in protocol, diplomacy, security and related fields.",
    "publisher": {
      "@type":"EducationalOrganization",
      "name":"World Protocol Academy"
    },
    "author": {
      "@type":"Person",
      "name":"Sande Smiljanov"
    }
  }
  </script>
<script defer src="/scripts/wpa-performance.js?v=20260909-3"></script>
</head>
<body>
  <div class="topbar">
    <div class="container topbar-inner">
      <div><strong>World Protocol Academy</strong> — scientific papers, protocol research and founder-led academic work.</div>
      <div>[[WPA:papers]] scientific papers/contributions · [[WPA:academic]] academic publications • [[WPA:wp]] WPA Working Papers • [[WPA:pn]] Protocol Notes • [[WPA:total]] separate Zenodo records • Authorised PDF access</div>
    </div>
  </div>

  <header>
    <div class="container nav">
      <a href="index.html#top" class="brand">
        <picture class="wpa-picture"><source srcset="logo.webp" type="image/webp"><img src="logo.png" alt="World Protocol Academy logo" onerror="this.style.display='none';" decoding="async" loading="eager" fetchpriority="high" width="512" height="512"></picture>
        <div class="brand-text">
          <h1>World Protocol Academy</h1>
          <p>Scientific Papers • Protocol • Diplomacy • Security • Institutional Communication</p>
        </div>
      </a>

      <nav aria-label="Primary Navigation">
        <ul>
          <li><a href="index.html">Home</a></li>
          <li><a href="programmes.html">Programmes</a></li>
          <li><a href="index.html#ai">AI</a></li>
          <li><a href="index.html#publications">Books</a></li>
          <li><a href="papers.html">Papers</a></li>
          <li><a href="index.html#founder">Founder</a></li>
        </ul>
      </nav>
    </div>
  </header>

  <main id="top">
    <section class="hero">
      <div class="container hero-grid">
        <div>
          <span class="eyebrow">Scientific Papers • Conference Publications • Open PDF Access</span>
          <h2>The research archive behind World Protocol Academy.</h2>
          <p>
            This page provides access to the [[WPA:papers]] scientific papers and contributions in the [[WPA:academic]]-publication academic corpus of Sande Smiljanov, Ph.D.,
            together with the WPA Working Papers and WPA Protocol Notes DOI records, focused on protocol, diplomacy, security, state protocol, institutional communication and related professional fields.
          </p>

          <div class="hero-actions">
            <a href="#papers-list" class="btn btn-primary">Browse Papers</a>
            <a href="index.html#ai" class="btn btn-secondary">Ask Virtual Sande</a>
          </div>

          <div class="hero-note">
            The structure below follows the newer, standardised paper inventory aligned to the current R2 organisation.
            If needed, titles and summaries can be refined further paper by paper.
          </div>
        </div>

        <aside class="hero-card">
          <h3>Paper Collection Snapshot</h3>
          <ul class="hero-list">
            <li><strong>[[WPA:papers]] papers/contributions</strong> in the [[WPA:academic]]-publication academic corpus</li>
            <li><strong>[[WPA:wp]] WPA Working Papers</strong> with Zenodo DOI records</li>
            <li><strong>[[WPA:pn]] WPA Protocol Notes</strong> with Zenodo DOI records</li>
            <li><strong>[[WPA:total]] separate WPA Zenodo records</strong>: [[WPA:wp]] Working Papers + [[WPA:pn]] Protocol Notes + [[WPA:sr]] Global Strategic Plan; not added to the [[WPA:academic]] academic publications</li>
            <li><strong>Main fields:</strong> protocol, diplomacy, security, state protocol, leadership, institutional practice</li>
            <li><strong>Use case:</strong> open reading, research reference and AI-supported learning</li>
            <li><strong>Founder-led:</strong> directly connected to the intellectual base of WPA</li>
          </ul>
        </aside>
      </div>
    </section>

    <section>
      <div class="container">
        <div class="section-header">
          <span class="label">Collection Overview</span>
          <h3>A structured public-facing research layer.</h3>
          <p>
            This section gives visitors, institutions, students and professionals a direct route into the published research archive
            behind World Protocol Academy.
          </p>
        </div>

        <div class="stats-grid">
          <article class="stat-card"><strong>[[WPA:academic]]</strong><span>Academic publications ([[WPA:books]] books/handbooks + [[WPA:dissertation]] doctorate + [[WPA:papers]] papers/contributions)</span></article>
          <article class="stat-card"><strong>[[WPA:papers]]</strong><span>Scientific papers and contributions</span></article>
          <article class="stat-card"><strong>[[WPA:wp]]</strong><span>WPA Working Papers · Zenodo DOI</span></article>
          <article class="stat-card"><strong>[[WPA:pn]]</strong><span>WPA Protocol Notes · Zenodo DOI</span></article>
        </div>
      </div>
    </section>

    <section id="papers-list" class="accent-section">
      <div class="container">
        <div class="section-header">
          <span class="label">Paper Archive</span>
          <h3>Academic papers and contributions · [[WPA:papers]] indexed records.</h3>
          <p>
            Local PDF links below resolve to the authorised files in <strong>papers/</strong>. Recent publications may instead link to their publisher or Zenodo; absence of a PDF in the GitHub directory does not mean the paper is missing from the bibliography.
          </p>
        </div>

        <div class="grid-3">
          <!-- Legacy duplicate PDF previously mislabelled P16 was retired; canonical P16 is the separate Protocol and Leadership Characteristics study. -->
          <article class="card">
            <span class="small-kicker">P01</span>
            <h4 class="paper-title">Unintentional Mistakes in the Field of Protocol</h4>
            <p class="paper-summary">A protocol-focused paper on mistakes, symbolism, representation and the practical consequences of protocol failure.</p>
            <div class="paper-tags"><span class="tag">Protocol</span><span class="tag">Mistakes</span><span class="tag">Case Insight</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p01-unintentional-mistakes-protocol.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P02</span>
            <h4 class="paper-title">Protocol within the Ministry of Internal Affairs</h4>
            <p class="paper-summary">A paper dealing with protocol logic, institutional application and the public-sector dimensions of protocol order.</p>
            <div class="paper-tags"><span class="tag">State Protocol</span><span class="tag">Institutional Practice</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p02-protocol-mvr.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P03</span>
            <h4 class="paper-title">UBK: Historical Overview</h4>
            <p class="paper-summary">A historical and institutional paper linked to state structures, development, continuity and administrative context.</p>
            <div class="paper-tags"><span class="tag">History</span><span class="tag">Security Context</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p03-ubk-history.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P04</span>
            <h4 class="paper-title">Leadership and Protocol</h4>
            <p class="paper-summary">An exploration of protocol through the prism of leadership, responsibility, conduct and institutional representation.</p>
            <div class="paper-tags"><span class="tag">Leadership</span><span class="tag">Protocol</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p04-leadership-protocol.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P05</span>
            <h4 class="paper-title">Planning and Organising Conferences</h4>
            <p class="paper-summary">A practical paper on structured planning, conference logic, organisation and public-event protocol.</p>
            <div class="paper-tags"><span class="tag">Conferences</span><span class="tag">Planning</span><span class="tag">Events</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p05-planning-conference.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P06</span>
            <h4 class="paper-title">Protocol and Security</h4>
            <p class="paper-summary">A focused contribution on the connection between protocol order, safety awareness and sensitive professional environments.</p>
            <div class="paper-tags"><span class="tag">Security</span><span class="tag">Protocol</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p06-protocol-security.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P07</span>
            <h4 class="paper-title">Protocol and Policy</h4>
            <p class="paper-summary">A paper connecting protocol standards, institutional rules and policy-sensitive professional behaviour.</p>
            <div class="paper-tags"><span class="tag">Policy</span><span class="tag">Institutional Order</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p07-protocol-policy.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P08</span>
            <h4 class="paper-title">Protocol, Defence and Diplomacy</h4>
            <p class="paper-summary">A research contribution at the intersection of defence diplomacy, institutional coordination and protocol practice.</p>
            <div class="paper-tags"><span class="tag">Defence Diplomacy</span><span class="tag">Protocol</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p08-protocol-defense-diplomacy.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P09</span>
            <h4 class="paper-title">Protocol and Traditions</h4>
            <p class="paper-summary">A paper on continuity, symbolic order, tradition and the layered cultural logic of protocol practice.</p>
            <div class="paper-tags"><span class="tag">Tradition</span><span class="tag">Protocol Culture</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p09-protocol-traditions.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P10</span>
            <h4 class="paper-title">Protocol in the Russo-Ukrainian Context</h4>
            <p class="paper-summary">A paper connecting protocol logic with contemporary geopolitical context and diplomatic sensitivity.</p>
            <div class="paper-tags"><span class="tag">Geopolitics</span><span class="tag">Diplomacy</span><span class="tag">Protocol</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p10-protocol-russo-ukraine.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P11</span>
            <h4 class="paper-title">Official Apostolic Visit of Pope Francis to RDC (2021)</h4>
            <p class="paper-summary">A protocol and visit-analysis paper focusing on the official apostolic visit of Pope Francis and related ceremonial context.</p>
            <div class="paper-tags"><span class="tag">Official Visit</span><span class="tag">Ceremonial</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p11-pope-francis-rdc-2021.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P12</span>
            <h4 class="paper-title">West Balkans Migration</h4>
            <p class="paper-summary">A contribution dealing with regional dynamics, migration-related context and wider security or policy implications.</p>
            <div class="paper-tags"><span class="tag">Migration</span><span class="tag">West Balkans</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p12-west-balkans-migration.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P13</span>
            <h4 class="paper-title">State Protocol in North Macedonia</h4>
            <p class="paper-summary">A direct state-protocol paper relevant to institutional order, public representation and protocol structure in North Macedonia.</p>
            <div class="paper-tags"><span class="tag">State Protocol</span><span class="tag">North Macedonia</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p13-drzaven-protokol-mk.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P14</span>
            <h4 class="paper-title">Corona Virus Handling — “Namaste”</h4>
            <p class="paper-summary">A timely paper on conduct, communication and etiquette adaptation in pandemic conditions.</p>
            <div class="paper-tags"><span class="tag">Pandemic</span><span class="tag">Etiquette</span><span class="tag">Communication</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p14-corona-namaste-full.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P15</span>
            <h4 class="paper-title">A Unique State Protocol</h4>
            <p class="paper-summary">A paper engaging state-protocol identity, particular institutional models and protocol distinctiveness.</p>
            <div class="paper-tags"><span class="tag">State Protocol</span><span class="tag">Comparative View</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p15-edinstven-drzaven-protokol.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P16</span>
            <h4 class="paper-title">Protocol and Leadership Characteristics</h4>
            <p class="paper-summary">A paper connecting protocol culture, responsible conduct and the leadership profile of protocol-sensitive professionals.</p>
            <div class="paper-tags"><span class="tag">Leadership</span><span class="tag">Protocol Culture</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p16-protokol-liderski-karakteristiki.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P17</span>
            <h4 class="paper-title">Protocol and Public Relations: 'A' and 'Ω' of a Well-Organized Activity</h4>
            <p class="paper-summary">A paper on the synergy between protocol order and public relations as two complementary and inseparable pillars of every well-organised activity.</p>
            <div class="paper-tags"><span class="tag">Protocol</span><span class="tag">Public Relations</span><span class="tag">Organisation</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p17-protocol-public-relations.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P18</span>
            <h4 class="paper-title">Digital Protocol in the Age of Artificial Intelligence</h4>
            <p class="paper-summary">A conceptual and empirical analysis of digital protocol as a strategic management challenge for the public sector, identifying five operational domains and deriving seven evidence-based strategic recommendations. Published at IMCSM26, Belgrade, 2026.</p>
            <div class="paper-tags"><span class="tag">Digital Protocol</span><span class="tag">Artificial Intelligence</span><span class="tag">Public Sector</span><span class="tag">2026</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p18-digital-protocol-ai-public-sector.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">P19</span>
            <h4 class="paper-title">Military Protocol, Defence Diplomacy and Military Diplomacy — Three Faces of One System</h4>
            <p class="paper-summary">An analysis of military protocol, defence diplomacy and military diplomacy as three functionally interconnected instruments of state security policy, with a ten-principle framework for protocol-diplomatic excellence. Published in ШТИТ / Shield, No. 200, June 2026.</p>
            <div class="paper-tags"><span class="tag">Military Protocol</span><span class="tag">Defence Diplomacy</span><span class="tag">Security Policy</span><span class="tag">2026</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="papers/p19-military-protocol-defence-diplomacy-military-diplomacy.pdf" target="_blank" rel="noopener">Open PDF</a></div>
          </article><article class="card"><span class="small-kicker">P20</span><h4 class="paper-title">The Flag Is Not Decoration: Wrong Flag Display as a Protocol Breach and Security Communication Failure</h4><p class="paper-summary">Security Horizons, XI(3), 177–194 (2026). Flag display, institutional responsibility and security communication.</p><div class="paper-actions"><a class="btn btn-secondary" href="/papers/p20-the-flag-is-not-decoration-security-horizons-2026.pdf">Open PDF</a> · <a href="/scholar/p20.html">Scholar record</a> · <a href="https://doi.org/10.5281/zenodo.22305077">DOI</a></div></article>

          <article class="card" id="academic-p21">
            <span class="small-kicker">P21 · Academic publication No. 28 · 2026</span>
            <h4 class="paper-title" lang="mk">Институционалниот протокол и дипломатската симболика: од СФРЈ до постмодерната македонска дипломатска практика</h4>
            <p class="paper-summary">Descriptive English title: Institutional Protocol and Diplomatic Symbolism: From SFRY to Postmodern Macedonian Diplomatic Practice. <em>Безбедност / Security, LXVII</em>(11), 170–178.</p>
            <p class="paper-summary"><strong>APA 7:</strong> Smiljanov, S. (2026). Институционалниот протокол и дипломатската симболика: од СФРЈ до постмодерната македонска дипломатска практика [Institutional protocol and diplomatic symbolism: From SFRY to postmodern Macedonian diplomatic practice]. <em>Безбедност / Security, LXVII</em>(11), 170–178.</p>
            <div class="paper-actions" aria-label="P21 publication formats"><a class="btn btn-secondary" href="/papers/p21-institucionalniot-protokol-diplomatskata-simbolika-bezbednost-2026.pdf" target="_blank" rel="noopener">📄 PDF · корици + труд</a><a class="btn btn-secondary" href="/scholar/p21.html#apa7">📋 APA 7 / Scholar</a><a class="btn btn-secondary" href="/scholar/p21.txt">📝 TXT</a><a class="btn btn-secondary" href="/scholar/p21.bib">📚 BibTeX</a><a class="btn btn-secondary" href="/scholar/p21.ris">🗂 RIS</a><a class="btn btn-secondary" href="https://github.com/worldprotocolacademy-code/worldprotocolacademy-code.github.io/blob/main/docs/publications/p21-institucionalniot-protokol-diplomatskata-simbolika-bezbednost-2026.md" target="_blank" rel="noopener">📂 GitHub /papers/ record</a></div>
            <p class="paper-summary"><strong>PDF:</strong> Fourteen-page journal excerpt: front cover, publisher/editorial pages, contents, the author's complete nine-page article (170–178) and back cover. Shared within the author-confirmed scope of the journal secretary's written permission of 18 November 2026; the publisher retains its other rights. The separate publication <strong>P20</strong> now uses the correctly numbered file <code>p20-the-flag-is-not-decoration-security-horizons-2026.pdf</code>.</p>
          </article>
          <article class="card" id="academic-p22"><span class="small-kicker">P22 · 2026</span><h4 class="paper-title">Defence Diplomacy Models of the Five Permanent Members of the UN Security Council Through the Prism of Protocol: A Comparative Analysis</h4><p class="paper-summary" lang="mk">Модели на одбранбената дипломатија на петте постојани членки на Советот за безбедност на ОН низ призмата на протоколот: компаративна анализа (описен превод)</p><p class="paper-summary">SeCMan 2026 · Belgrade, 14–15 September 2026 · pp. 99–106 · ISBN 978-86-80698-17-5 (proceedings) · DOI 10.70995/conf2026.08. Scientific paper; Review paper. DOI resolution and PDF republication rights not yet verified. Publisher-hosted proceedings link supplied by the author; independent access not yet verified. WPA does not republish the PDF.</p><div class="paper-actions"><a href="https://en.bekmen.rs/wp-content/uploads/2026/12/ZBORNIK-2026.pdf" rel="noopener noreferrer" target="_blank">PDF · Publisher proceedings (pp. 99–106)</a> · <a href="/scholar/p22.html">Scholar record</a> · <a href="/scholar/p22.txt">TXT</a> · <a href="/scholar/p22.bib">BibTeX</a> · <a href="/scholar/p22.ris">RIS</a> · <a href="https://doi.org/10.70995/conf2026.08">DOI (as printed)</a></div></article>
        </div>
      </div>
    </section>

    <section class="accent-section" id="wpa-working-papers">
      <div class="container">
        <div class="section-header">
          <span class="label">WPA Working Papers · Zenodo DOI</span>
          <h3>[[WPA:wp]] WPA Working Papers — public Zenodo DOI records.</h3>
          <p>
            Published as <strong>WPA Working Papers</strong> with versioned Zenodo DOI identifiers. The new WP-016 (R27) is an <em>interim evidence snapshot</em>, not a peer-reviewed publication.
            Not presented as formal peer-reviewed journal articles — listed here as a separate category.
            The [[WPA:wp]] records are indexed in the canonical Working Papers register; this page retains curated publication cards. The authoritative full-text files are hosted by Zenodo.
          </p>
        </div>

        <div class="grid-3">
          <article class="card">
            <span class="small-kicker">WP-001 · Thematic Working Paper</span>
            <h4 class="paper-title">Dress Code — In Diplomatic, Business and Military Protocol</h4>
            <p class="paper-summary">Seven jurisdictions and four multilateral frameworks. Historical reconstruction, six-tier formality typology, military protocol, and the Macedonian doctrinal claim of national costume as supreme festive code. 58 pages.</p>
            <div class="paper-tags"><span class="tag">Dress Code</span><span class="tag">Diplomatic Protocol</span><span class="tag">Military</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20383554" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-002 · Thematic Working Paper</span>
            <h4 class="paper-title">Plan B in Protocol — Contingency Procedures in Diplomatic Practice</h4>
            <p class="paper-summary">Contingency planning, ceremonial equivalence, silent transition, pre-authorisation, and crisis-protocol management as a second-order protocol framework protecting ceremonial continuity. 65 pages.</p>
            <div class="paper-tags"><span class="tag">Contingency</span><span class="tag">Crisis Protocol</span><span class="tag">Ceremonial</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20385777" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-003 · Flagship Case Study</span>
            <h4 class="paper-title">Beijing Summit 2026 — Comprehensive Protocol Analysis of President Trump's State Visit to the PRC</h4>
            <p class="paper-summary">Full standalone case study including protocol moments, WPA doctrinal principles, SOP standards, delegation composition, ceremonial space, media framing, and medium-power lessons. 81 pages.</p>
            <div class="paper-tags"><span class="tag">Beijing 2026</span><span class="tag">State Visit</span><span class="tag">Case Study</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20386152" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-004 · Comparative Companion Paper</span>
            <h4 class="paper-title">Visits to China: Trump vs Putin — Protocol-Diplomatic 360° Comparative Analysis</h4>
            <p class="paper-summary">Comparative analysis of Trump and Putin visits to the PRC, using reception protocols, ceremonial locations, delegation composition, rhetorical framing, and micro-protocol signs. Companion to WP-003. 89 pages.</p>
            <div class="paper-tags"><span class="tag">Comparative</span><span class="tag">China</span><span class="tag">Diplomacy</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20386692" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-005 · Empirical Case Study</span>
            <h4 class="paper-title">An Empirical Protocol Analysis of the State Visit of President Aleksandar Vučić to the PRC (24–28 May 2026)</h4>
            <p class="paper-summary">Introduces the WPA Protocol Soft Power Index (PSPI). Examines ceremonial choices, strategic signalling, technological diplomacy, public diplomacy, and counterfactual protocol alternatives. Bilingual MK/EN.</p>
            <div class="paper-tags"><span class="tag">PSPI</span><span class="tag">Empirical</span><span class="tag">Soft Power</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20434477" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-006 · Ceremonial Diplomacy Case Study</span>
            <h4 class="paper-title">The State Visit of King Charles III to the United States of America (2026): An Anatomy of Ceremonial Diplomacy and Soft Power</h4>
            <p class="paper-summary">Analyses how ceremonial diplomacy, royal symbolism, presidential protocol, military honours, gift exchange, commemorative rites, and media framing operate as instruments of soft power and sovereign communication. Bilingual MK/EN. 48 pages.</p>
            <div class="paper-tags"><span class="tag">Royal Protocol</span><span class="tag">Ceremonial Diplomacy</span><span class="tag">Soft Power</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20528224" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-007 · China / PRC Protocol Case Study</span>
            <h4 class="paper-title">The Beijing Convergence: Western Leaders' State and Official Visits to the People's Republic of China (2025–2026)</h4>
            <p class="paper-summary">A protocol analysis through the WPA Protocol Soft Power Index, focusing on reception rank, venue selection, ceremonial density, delegation architecture, media choreography and symbolic sequencing. Bilingual EN/MK.</p>
            <div class="paper-tags"><span class="tag">Beijing Convergence</span><span class="tag">PSPI</span><span class="tag">China</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20597429" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-008 · Regional Summit Case Study</span>
            <h4 class="paper-title">The EU-Western Balkans Summit in Tivat, Montenegro (5 June 2026)</h4>
            <p class="paper-summary">A protocol case study of enlargement diplomacy, gradual integration, regional security, candidate-country hosting, multilateral choreography and the protocol geometry of enlargement. Bilingual EN/MK.</p>
            <div class="paper-tags"><span class="tag">EU-Western Balkans</span><span class="tag">Summit Protocol</span><span class="tag">Regional Security</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20599172" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-009 · DPRK / PRC Visual Statecraft Case Study</span>
            <h4 class="paper-title">The Pyongyang Reception: Protocol, Ceremony and Visual Statecraft in Xi Jinping's Visit to the DPRK</h4>
            <p class="paper-summary">A protocol and diplomatic communication analysis of the Pyongyang reception connected to Xi Jinping’s visit to the DPRK, examining ceremonial sequencing, reception architecture, visual statecraft, symbolic hospitality and public communication. Version 1.0.</p>
            <div class="paper-tags"><span class="tag">Pyongyang</span><span class="tag">Visual Statecraft</span><span class="tag">DPRK</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20641841" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-010 · Thematic Bilateral Case Study</span>
            <h4 class="paper-title">A Protocol Anatomy of a Thematic Bilateral: Modi, Macron and Bharat Innovates 2026 — Nice, 14 June 2026</h4>
            <p class="paper-summary">A protocol and diplomatic-communication analysis of the Modi–Macron engagement in Nice, France, connected with Bharat Innovates 2026 and the wider India–France strategic partnership. The paper examines protocol-thematic congruence, register economy, diaspora reception, cultural diplomacy, public diplomacy, visual statecraft and media choreography.</p>
            <div class="paper-tags"><span class="tag">India–France</span><span class="tag">Thematic Bilateral</span><span class="tag">Visual Statecraft</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20706913" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WP-011 · Vatican / Holy See Protocol Case Study</span>
            <h4 class="paper-title">The Vatican Protocol: Sacred Space, Ceremonial Hierarchy and Diplomatic Liturgy in Papal State Visits and Audiences</h4>
            <p class="paper-summary">A bilingual Macedonian-English working paper examining Vatican protocol through a dual-perspective case study involving North Macedonia as both host and guest. It develops a protocol-oriented analytical framework based on sacred space, ceremonial hierarchy, diplomatic liturgy and the proposed exploratory Vatican Protocol Symbolic Presence Index (V-PSPI).</p>
            <div class="paper-tags"><span class="tag">Holy See</span><span class="tag">V-PSPI</span><span class="tag">Sacred Space</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20800187" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card" data-wpa-wp="012">
            <span class="small-kicker">WP-012 · NATO Summit / Protocolometric Case Study</span>
            <h4 class="paper-title">Ankara 2026: The Sealed Stage — Protocol, Documentary Sovereignty and Visibility Gatekeeping at the 36th NATO Summit</h4>
            <p class="paper-summary">Bilingual MK/EN · v2.5 Final Deposit Lock / QA-Audited Edition · Evidence Ladder+ · PSPI+ · Host Lens Sovereignty · Protocol Afterlife.</p>
            <div class="paper-tags"><span class="tag">NATO Summit</span><span class="tag">PSPI+</span><span class="tag">Sealed Stage</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.21299485" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card" id="wpa-wp-013">
            <span class="small-kicker">WP-013 · Published Zenodo working paper</span>
            <h4 class="paper-title">Bridges, Not Barriers: A Protocol Analysis of the Official Visit of President Droupadi Murmu to North Macedonia</h4>
            <p class="paper-summary">Version v14 · Bilingual Macedonian/English · 29 pages. DOI 10.5281/zenodo.21514266.</p>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.21514266" target="_blank" rel="noopener">🔗 Zenodo DOI and files</a><a href="/bibliography/#wp-013">Bibliography</a></div>
          </article>
          <article class="card" id="wpa-wp-014">
            <span class="small-kicker">WP-014 · Published Zenodo working paper</span>
            <h4 class="paper-title">New Delhi 2026: The Two-Tier Stage? A Prospective Protocol Study of Membership, Partnership and Absence at the 18th BRICS Summit</h4>
            <p class="paper-summary">Version v1.2 · Bilingual MK/EN · 91 pages. DOI 10.5281/zenodo.22749104.</p>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.22749104" target="_blank" rel="noopener">🔗 Zenodo DOI and files</a><a href="/scholar/wpa-wp-014.html">Scholar</a></div>
          </article>
          <article class="card" id="wpa-wp-015">
            <span class="small-kicker">WP-015 · Published Zenodo working paper</span>
            <h4 class="paper-title">Washington 2026: The Returned Threshold? A Protocol Study of Reciprocity, Threshold Honour and Documentary Valediction in the State Visit of President Xi Jinping to the United States</h4>
            <p class="paper-summary">Version v1.0-E5 · 36 pages. DOI 10.5281/zenodo.22992210.</p>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.22992210" target="_blank" rel="noopener">🔗 Zenodo DOI and files</a><a href="/scholar/wpa-wp-015.html">Scholar</a></div>
          </article>
          <article class="card" id="wpa-wp-016" data-latest-doi="10.5281/zenodo.24446404">
            <span class="small-kicker">WP-016 · NEW · 22 November 2026 · R27</span>
            <h4 class="paper-title">The Visible Mandate: Protocol Geometry, Ceremonial Parity and Documentary Signalling in the Shenzhen Encounters, 18–19 November 2026</h4>
            <p class="paper-summary" lang="mk">Видливиот мандат: Протоколарна геометрија, церемонијална рамноправност и документарно сигнализирање при средбите во Шенжен, 18–19 ноември 2026 година</p>
            <p class="paper-summary">Bilingual MK/EN, 22 pages. <em>Interim Evidence Snapshot</em>; not peer-reviewed. PDF is hosted at the published Zenodo record and is not duplicated in the GitHub <code>papers/</code> folder.</p>
            <p class="paper-summary"><strong>APA 7:</strong> Smiljanov, S. (2026). <em>The visible mandate: Protocol geometry, ceremonial parity and documentary signalling in the Shenzhen encounters, 18–19 November 2026</em> (WPA Working Paper No. 016, Version R27—Interim Evidence Snapshot). World Protocol Academy. <a href="https://doi.org/10.5281/zenodo.24446404" target="_blank" rel="noopener">https://doi.org/10.5281/zenodo.24446404</a>.</p>
            <div class="paper-actions" aria-label="WP-016 publication and citation formats"><a class="btn btn-secondary" href="https://zenodo.org/records/24446404/files/WPA_WP016_R27_INTERIM_EVIDENCE_SNAPSHOT_O12_MUSK_PROVENANCE_ALIGNED_2026-11-22.pdf?download=1" target="_blank" rel="noopener">📄 PDF · Zenodo</a><a class="btn btn-secondary" href="/scholar/wpa-wp-016.html">📋 APA 7 / Scholar</a><a class="btn btn-secondary" href="/scholar/wpa-wp-016.txt">📝 TXT</a><a class="btn btn-secondary" href="/scholar/wpa-wp-016.bib">📚 BibTeX</a><a class="btn btn-secondary" href="/scholar/wpa-wp-016.ris">🗂 RIS</a><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.24446404" target="_blank" rel="noopener">🔗 DOI</a></div>
          </article>
        </div>

        <div style="margin-top:22px;display:flex;gap:12px;flex-wrap:wrap;">
          <a href="https://worldprotocolacademy.mk/working-papers/" class="btn btn-primary" target="_blank" rel="noopener">Full WPA Working Papers DOI Index →</a>
          <a href="https://worldprotocolacademy.mk/bibliography/" class="btn btn-secondary" target="_blank" rel="noopener">Official Bibliography →</a>
        </div>
      </div>
    </section>

    <section id="wpa-protocol-notes">
      <div class="container">
        <div class="section-header">
          <span class="label">WPA Protocol Notes · Zenodo DOI</span>
          <h3>[[WPA:pn]] WPA Protocol Notes — publicly indexed on Zenodo.</h3>
          <p>
            WPA Protocol Notes are a separate WPA series of short, source-disciplined, citation-ready analytical records for concrete protocol, ceremonial and diplomatic-procedural events.
            They are not merged into the Working Papers series.
          </p>
          <p><strong>Current indexed series:</strong> [[WPA:pnIdRange]] are published as public Zenodo DOI records. Two representative Protocol Notes are listed here; see <a href="/working-papers/#protocol-notes">the complete canonical DOI index</a> for the complete series. The Zenodo corpus remains separate from the academic-publication count.</p>
        </div>

        <div class="grid-3">
          <article class="card">
            <span class="small-kicker">WPA-PN-001 · Applied Protocolometry Record</span>
            <h4 class="paper-title">Protocol Note: 52nd G7 Leaders' Summit — Évian-les-Bains, French Republic, 15–17 June 2026</h4>
            <p class="paper-summary">A bilingual protocol note documenting and analysing the 52nd G7 Leaders' Summit through protocolometry, visual statecraft and applied diplomatic-protocol observation.</p>
            <div class="paper-tags"><span class="tag">Protocol Note</span><span class="tag">G7 Summit</span><span class="tag">Protocolometry</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20727210" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>

          <article class="card">
            <span class="small-kicker">WPA-PN-002 · Applied Protocolometry Record</span>
            <h4 class="paper-title">Negative Public Diplomatic Register and Digital Protocol-Diplomatic Demarche — Trump–Meloni Dispute after the 52nd G7 Summit</h4>
            <p class="paper-summary">A bilingual protocol note analysing the Trump–Meloni dispute after the G7 Summit through the negative public diplomatic register, digital protocol-diplomatic demarche, visual and proxemic verification, and Protocol Impact Assessment.</p>
            <div class="paper-tags"><span class="tag">Protocol Note</span><span class="tag">Digital Demarche</span><span class="tag">PIA</span></div>
            <div class="paper-actions"><a class="btn btn-secondary" href="https://doi.org/10.5281/zenodo.20777938" target="_blank" rel="noopener">→ Zenodo DOI</a></div>
          </article>
        </div>

        <div style="margin-top:22px;display:flex;gap:12px;flex-wrap:wrap;">
          <a href="https://doi.org/10.5281/zenodo.20727210" class="btn btn-secondary" target="_blank" rel="noopener">PN-001 DOI →</a>
          <a href="https://doi.org/10.5281/zenodo.20777938" class="btn btn-secondary" target="_blank" rel="noopener">PN-002 DOI →</a>
          <a href="https://worldprotocolacademy.mk/bibliography/" class="btn btn-primary" target="_blank" rel="noopener">Official Bibliography →</a>
        </div>
      </div>
    </section>

    <section>
      <div class="container">
        <div class="cta-band">
          <h3>Research, books, AI and institutional learning in one ecosystem.</h3>
          <p>
            World Protocol Academy is building a connected architecture where books, scientific papers, institutional knowledge and AI-supported learning reinforce one another.
            The papers archive is one of the core pillars of that structure.
          </p>
          <div class="hero-actions">
            <a href="index.html#publications" class="btn btn-secondary">Explore Books</a>
            <a href="index.html#ai" class="btn btn-secondary">Ask Virtual Sande</a>
          </div>
        </div>
      </div>
    </section>

</main>

  <footer class="footer">
    <div class="container">
      <div class="footer-grid">
        <div>
          <h4>World Protocol Academy</h4>
          <p>
            Independent digital educational, research and authorial platform focused on protocol, diplomacy, security,
            institutional communication, multilateral professional readiness and AI-assisted learning.
          </p>
          <p class="disclaimer">
            WPA is an independent digital educational, research and authorial platform. It is not a university, governmental institution, accreditation body, registered academy or degree-granting institution.
          </p>
        </div>

        <div>
          <h4>Research & Learning</h4>
          <ul>
            <li><a href="index.html#publications">Books</a></li>
            <li><a href="papers.html">Papers</a></li>
            <li><a href="https://worldprotocolacademy.mk/working-papers/">Working Papers</a></li>
            <li><a href="https://doi.org/10.5281/zenodo.20727210">Protocol Notes</a></li>
            <li><a href="index.html#ai">AI Assistant</a></li>
            <li><a href="programmes.html">Programmes</a></li>
          </ul>
        </div>

        <div>
          <h4>Useful Pages</h4>
          <ul>
            <li><a href="privacy.html">Privacy</a></li>
            <li><a href="analytics-guide.html">Analytics Guide</a></li>
            <li><a href="monetization-checklist.html">Monetization Checklist</a></li>
            <li><a href="promotion-playbook.html">Promotion Playbook</a></li>
          </ul>
        </div>
      </div>

      <p style="font-size:12px;color:#9aa6ba;margin:10px 0 16px;">Последно ажурирано: 15 јули 2026 · Last updated: 15 July 2026</p>

      <div class="footer-bottom">
        <div>worldprotocolacademy@gmail.com</div>
        <div>© <span id="year"></span> World Protocol Academy. All rights reserved.</div>
      </div>
    </div>
  </footer>

  <div class="wpa2-bot-wrap">
    <div class="wpa2-bot-panel" id="wpa2BotPanel">
      <div class="wpa2-bot-header">
        <div>
          <div class="wpa2-bot-title">Virtual Sande AI</div>
          <div class="wpa2-bot-subtitle">World Protocol Academy</div>
        </div>
        <button class="wpa2-bot-close" id="wpa2BotClose" aria-label="Close">×</button>
      </div>

      <div class="wpa2-bot-toolbar">
        <select id="wpa2BotLang" aria-label="Language">
          <option value="mk">Македонски</option>
          <option value="en">English</option>
          <option value="de">Deutsch</option>
          <option value="fr">Français</option>
          <option value="it">Italiano</option>
          <option value="es">Español</option>
          <option value="sq">Shqip</option>
          <option value="tr">Türkçe</option>
          <option value="hr">Hrvatski</option>
          <option value="bs">Bosanski</option>
          <option value="sl">Slovenščina</option>
        </select>
        <button type="button" id="wpa2BotClear">Исчисти</button>
        <div class="wpa2-bot-status" id="wpa2BotStatus"></div>
      </div>

      <div class="wpa2-bot-messages" id="wpa2BotMessages"></div>

      <div class="wpa2-bot-footer">
        <div class="wpa2-bot-input-row">
          <input type="text" id="wpa2BotInput" class="wpa2-bot-input" placeholder="Напишете прашање..." maxlength="700" />
          <button type="button" class="wpa2-bot-send" id="wpa2BotSend">Испрати</button>
        </div>
        <div class="wpa2-bot-note" id="wpa2BotNote">Прашајте за протокол, дипломатија, државен протокол, етикеција и меѓународни односи.</div>
      </div>
    </div>

    <button class="wpa2-bot-toggle" id="wpa2BotToggle" aria-label="Open AI bot">🤖</button>
  </div>

  <script>
    document.getElementById('year').textContent = new Date().getFullYear();
  </script>

  <script>
    (function () {
      const API_URL = "https://wpa-virtual-sande-v35-1-production.worldprotocolacademy.workers.dev/ask";
      const STORAGE_LANG = "wpa2-bot-lang";
      const STORAGE_CHAT = "wpa2-bot-history-v1";
      const MAX_HISTORY_ITEMS = 6;

      const panel = document.getElementById("wpa2BotPanel");
      const toggle = document.getElementById("wpa2BotToggle");
      const closeBtn = document.getElementById("wpa2BotClose");
      const clearBtn = document.getElementById("wpa2BotClear");
      const messagesEl = document.getElementById("wpa2BotMessages");
      const inputEl = document.getElementById("wpa2BotInput");
      const sendBtn = document.getElementById("wpa2BotSend");
      const langEl = document.getElementById("wpa2BotLang");
      const noteEl = document.getElementById("wpa2BotNote");
      const statusEl = document.getElementById("wpa2BotStatus");

      let isBusy = false;
      let conversation = [];

      const UI_TEXT = {
        mk: {
          welcome: "Добредојдовте. Јас сум Virtual Sande AI. Поставете прашање за протокол, дипломатија, државен протокол, етикеција или меѓународни односи.",
          placeholder: "Напишете прашање...",
          send: "Испрати",
          clear: "Исчисти",
          note: "Прашајте за протокол, дипломатија, државен протокол, етикеција и меѓународни односи.",
          typing: "Virtual Sande пишува...",
          error: "Привремена грешка. Обидете се повторно.",
          network: "Проблем со конекцијата.",
          cleared: "Разговорот е исчистен."
        },
        en: {
          welcome: "Welcome. I am Virtual Sande AI. Ask a question about protocol, diplomacy, state protocol, etiquette, or international relations.",
          placeholder: "Type your question...",
          send: "Send",
          clear: "Clear",
          note: "Ask about protocol, diplomacy, state protocol, etiquette, and international relations.",
          typing: "Virtual Sande is typing...",
          error: "Temporary error. Please try again.",
          network: "Network problem.",
          cleared: "The conversation has been cleared."
        },
        de: {
          welcome: "Willkommen. Ich bin Virtual Sande AI. Stellen Sie eine Frage zu Protokoll, Diplomatie, Staatsprotokoll, Etikette oder internationalen Beziehungen.",
          placeholder: "Schreiben Sie Ihre Frage...",
          send: "Senden",
          clear: "Löschen",
          note: "Fragen Sie zu Protokoll, Diplomatie, Staatsprotokoll, Etikette und internationalen Beziehungen.",
          typing: "Virtual Sande schreibt...",
          error: "Vorübergehender Fehler. Bitte versuchen Sie es erneut.",
          network: "Netzwerkproblem.",
          cleared: "Das Gespräch wurde gelöscht."
        },
        fr: {
          welcome: "Bienvenue. Je suis Virtual Sande AI. Posez une question sur le protocole, la diplomatie, le protocole d'État, l'étiquette ou les relations internationales.",
          placeholder: "Écrivez votre question...",
          send: "Envoyer",
          clear: "Effacer",
          note: "Posez des questions sur le protocole, la diplomatie, le protocole d'État, l'étiquette et les relations internationales.",
          typing: "Virtual Sande écrit...",
          error: "Erreur temporaire. Veuillez réessayer.",
          network: "Problème réseau.",
          cleared: "La conversation a été effacée."
        },
        it: {
          welcome: "Benvenuto. Sono Virtual Sande AI. Fai una domanda su protocollo, diplomazia, protocollo di Stato, etichetta o relazioni internazionali.",
          placeholder: "Scrivi la tua domanda...",
          send: "Invia",
          clear: "Pulisci",
          note: "Fai una domanda su protocollo, diplomazia, protocollo di Stato, etichetta e relazioni internazionali.",
          typing: "Virtual Sande sta scrivendo...",
          error: "Errore temporaneo. Riprova.",
          network: "Problema di rete.",
          cleared: "La conversazione è stata cancellata."
        },
        es: {
          welcome: "Bienvenido. Soy Virtual Sande AI. Haz una pregunta sobre protocolo, diplomacia, protocolo de Estado, etiqueta o relaciones internacionales.",
          placeholder: "Escribe tu pregunta...",
          send: "Enviar",
          clear: "Borrar",
          note: "Pregunta sobre protocolo, diplomacia, protocolo de Estado, etiqueta y relaciones internacionales.",
          typing: "Virtual Sande está escribiendo...",
          error: "Error temporal. Inténtalo de nuevo.",
          network: "Problema de red.",
          cleared: "La conversación ha sido borrada."
        },
        sq: {
          welcome: "Mirë se vini. Unë jam Virtual Sande AI. Bëni një pyetje për protokollin, diplomacinë, protokollin shtetëror, etikën ose marrëdhëniet ndërkombëtare.",
          placeholder: "Shkruani pyetjen tuaj...",
          send: "Dërgo",
          clear: "Pastro",
          note: "Pyesni për protokollin, diplomacinë, protokollin shtetëror, etikën dhe marrëdhëniet ndërkombëtare.",
          typing: "Virtual Sande po shkruan...",
          error: "Gabim i përkohshëm. Provoni përsëri.",
          network: "Problem rrjeti.",
          cleared: "Biseda u pastrua."
        },
        tr: {
          welcome: "Hoş geldiniz. Ben Virtual Sande AI. Protokol, diplomasi, devlet protokolü, görgü veya uluslararası ilişkiler hakkında soru sorun.",
          placeholder: "Sorunuzu yazın...",
          send: "Gönder",
          clear: "Temizle",
          note: "Protokol, diplomasi, devlet protokolü, görgü ve uluslararası ilişkiler hakkında sorun.",
          typing: "Virtual Sande yazıyor...",
          error: "Geçici hata. Lütfen tekrar deneyin.",
          network: "Ağ sorunu.",
          cleared: "Konuşma temizlendi."
        },
        hr: {
          welcome: "Dobro došli. Ja sam Virtual Sande AI. Postavite pitanje o protokolu, diplomaciji, državnom protokolu, bontonu ili međunarodnim odnosima.",
          placeholder: "Upišite svoje pitanje...",
          send: "Pošalji",
          clear: "Obriši",
          note: "Pitajte o protokolu, diplomaciji, državnom protokolu, bontonu i međunarodnim odnosima.",
          typing: "Virtual Sande piše...",
          error: "Privremena greška. Pokušajte ponovno.",
          network: "Problem s mrežom.",
          cleared: "Razgovor je obrisan."
        },
        bs: {
          welcome: "Dobro došli. Ja sam Virtual Sande AI. Postavite pitanje o protokolu, diplomatiji, državnom protokolu, bontonu ili međunarodnim odnosima.",
          placeholder: "Upišite svoje pitanje...",
          send: "Pošalji",
          clear: "Obriši",
          note: "Pitajte o protokolu, diplomatiji, državnom protokolu, bontonu i međunarodnim odnosima.",
          typing: "Virtual Sande piše...",
          error: "Privremena greška. Pokušajte ponovo.",
          network: "Problem s mrežom.",
          cleared: "Razgovor je obrisan."
        },
        sl: {
          welcome: "Dobrodošli. Sem Virtual Sande AI. Zastavite vprašanje o protokolu, diplomaciji, državnem protokolu, bontonu ali mednarodnih odnosih.",
          placeholder: "Vpišite svoje vprašanje...",
          send: "Pošlji",
          clear: "Počisti",
          note: "Vprašajte o protokolu, diplomaciji, državnem protokolu, bontonu in mednarodnih odnosih.",
          typing: "Virtual Sande piše...",
          error: "Začasna napaka. Poskusite znova.",
          network: "Težava z omrežjem.",
          cleared: "Pogovor je bil počiščen."
        }
      };

      function currentLang() { return langEl.value || "mk"; }
      function ui() { return UI_TEXT[currentLang()] || UI_TEXT.mk; }
      function escapeHtml(str) {
        return String(str).replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
      }

      function saveConversation() {
        try { sessionStorage.setItem(STORAGE_CHAT, JSON.stringify(conversation.slice(-MAX_HISTORY_ITEMS))); } catch (_) {}
      }

      function loadConversation() {
        try {
          const raw = sessionStorage.getItem(STORAGE_CHAT);
          const parsed = raw ? JSON.parse(raw) : [];
          if (!Array.isArray(parsed)) return [];
          return parsed
            .filter(item => item && typeof item === "object")
            .map(item => ({
              role: item.role === "assistant" ? "assistant" : "user",
              content: String(item.content || "").trim()
            }))
            .filter(item => item.content)
            .slice(-MAX_HISTORY_ITEMS);
        } catch (_) { return []; }
      }

      function setBusy(state) {
        isBusy = state;
        inputEl.disabled = state;
        sendBtn.disabled = state;
        clearBtn.disabled = state;
        langEl.disabled = state;
      }

      function setStatus(text) { statusEl.textContent = text || ""; }

      function createMessageNode(role, text, metaText) {
        const row = document.createElement("div");
        row.className = "wpa2-bot-msg " + role;
        const bubble = document.createElement("div");
        bubble.className = "wpa2-bot-bubble";
        bubble.innerHTML = escapeHtml(text);
        if (metaText) {
          const meta = document.createElement("div");
          meta.className = "wpa2-bot-meta";
          meta.innerHTML = escapeHtml(metaText);
          bubble.appendChild(meta);
        }
        row.appendChild(bubble);
        return row;
      }

      function appendMessage(role, text, metaText) {
        const node = createMessageNode(role, text, metaText);
        messagesEl.appendChild(node);
        messagesEl.scrollTop = messagesEl.scrollHeight;
        return node;
      }

      function renderConversation() {
        messagesEl.innerHTML = "";
        if (!conversation.length) {
          appendMessage("bot", ui().welcome);
          return;
        }
        for (const item of conversation) appendMessage(item.role === "user" ? "user" : "bot", item.content);
      }

      function applyLanguageTexts() {
        inputEl.placeholder = ui().placeholder;
        sendBtn.textContent = ui().send;
        clearBtn.textContent = ui().clear;
        noteEl.textContent = ui().note;
        localStorage.setItem(STORAGE_LANG, currentLang());
        if (!conversation.length) renderConversation();
      }

      function openBot() { panel.classList.add("open"); inputEl.focus(); }
      function closeBot() { panel.classList.remove("open"); }
      function clearChat() {
        if (isBusy) return;
        conversation = [];
        saveConversation();
        renderConversation();
        inputEl.value = "";
        setStatus(ui().cleared);
        setTimeout(() => {
          if (statusEl.textContent === ui().cleared) setStatus("");
        }, 1800);
      }

      function buildHistoryPayload() {
        return conversation.slice(-MAX_HISTORY_ITEMS).map(item => ({ role: item.role === "assistant" ? "assistant" : "user", content: item.content }));
      }

      function pushConversation(role, content) {
        conversation.push({ role, content: String(content || "").trim() });
        conversation = conversation.filter(x => x.content).slice(-MAX_HISTORY_ITEMS);
        saveConversation();
      }

      function buildMetaFromResponse(data) {
        if (!data || typeof data !== "object") return "";
        const parts = [];
        if (data.mode === "author") parts.push("author mode");
        if (data.mode === "fallback") parts.push("fallback mode");
        if (data.mode === "boundary") parts.push("boundary");
        if (data.followUpUsed) parts.push("follow-up");
        if (data.servedBy) parts.push("served by: " + data.servedBy);
        if (Array.isArray(data.sources) && data.sources.length) parts.push("sources: " + data.sources.join("; "));
        return parts.join(" • ");
      }

      async function askBot() {
        const message = inputEl.value.trim();
        if (!message || isBusy) return;

        appendMessage("user", message);
        pushConversation("user", message);
        inputEl.value = "";
        setBusy(true);
        setStatus(ui().typing);
        const typingNode = appendMessage("bot", ui().typing);

        try {
          const res = await fetch(API_URL, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
              message,
              lang: currentLang(),
              history: buildHistoryPayload()
            })
          });

          let data = null;
          try { data = await res.json(); } catch (_) {}
          typingNode.remove();

          if (data && data.ok && data.answer) {
            const metaText = buildMetaFromResponse(data);
            appendMessage("bot", data.answer, metaText);
            pushConversation("assistant", data.answer);
            setStatus("");
          } else if (data && data.error) {
            appendMessage("bot", data.error);
            pushConversation("assistant", data.error);
            setStatus("");
          } else {
            appendMessage("bot", ui().error);
            pushConversation("assistant", ui().error);
            setStatus("");
          }
        } catch (_) {
          typingNode.remove();
          appendMessage("bot", ui().network);
          pushConversation("assistant", ui().network);
          setStatus("");
        } finally {
          setBusy(false);
          inputEl.focus();
        }
      }

      toggle.addEventListener("click", openBot);
      closeBtn.addEventListener("click", closeBot);
      clearBtn.addEventListener("click", clearChat);
      sendBtn.addEventListener("click", askBot);
      inputEl.addEventListener("keydown", function (e) { if (e.key === "Enter") askBot(); });
      langEl.addEventListener("change", applyLanguageTexts);

      const savedLang = localStorage.getItem(STORAGE_LANG);
      langEl.value = savedLang && UI_TEXT[savedLang] ? savedLang : "mk";
      conversation = loadConversation();
      applyLanguageTexts();
      renderConversation();
    })();
  </script>
</body>
</html>
