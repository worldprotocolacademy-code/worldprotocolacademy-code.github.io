<!DOCTYPE html>

<html lang="mk">
<head>
<script defer="" src="/scripts/wpa-analytics.js?v=20260909-2"></script>
<meta charset="utf-8"/>
<meta content="width=device-width,initial-scale=1.0" name="viewport"/>
<title>WPA-BIB-001 v1.6 Interactive | Официјална библиографија · Official Bibliography</title>
<meta content="WPA-BIB-001 v1.6 Interactive — Официјална библиографија / Official Bibliography на Доц. д-р Санде Смиљанов и World Protocol Academy, со пребарување, филтри, DOI записи и цитирање." name="description"/>
<meta content="WPA Официјална библиографија" property="og:title"/>
<meta content="Официјална библиографија — World Protocol Academy" property="og:description"/>
<meta content="website" property="og:type"/>
<link href="https://worldprotocolacademy.mk/logo.png" rel="icon" type="image/png"/>
<link href="https://worldprotocolacademy.mk/bibliography/" rel="canonical"/>
<link href="https://fonts.googleapis.com" rel="preconnect"/>
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;0,700;1,400;1,600&amp;family=Jost:wght@300;400;500;600;700&amp;family=Playfair+Display:ital,wght@0,700;1,700&amp;display=swap" rel="stylesheet"/>
<style>
:root {
  --navy:   #0d1f3c;
  --navy2:  #162947;
  --gold:   #c9a84c;
  --goldd:  #a8873a;
  --goldl:  #e8d49a;
  --cream:  #f8f4ee;
  --cream2: #f0ead8;
  --white:  #ffffff;
  --text:   #1a1a2e;
  --muted:  #5a6677;
  --line:   #d8cdb8;
  --sh:     0 4px 24px rgba(13,31,60,.10);
  --shm:    0 12px 48px rgba(13,31,60,.16);
  --r:      3px;
  --r2:     8px;
  --max:    900px;
  --fd:     'Cormorant Garamond', Georgia, serif;
  --fp:     'Playfair Display', Georgia, serif;
  --fb:     'Jost', system-ui, sans-serif;
}
*{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth}
body{font-family:var(--fb);background:var(--cream);color:var(--text);line-height:1.65;-webkit-font-smoothing:antialiased}
a{color:inherit;text-decoration:none}

.container{width:min(var(--max),calc(100% - 40px));margin:0 auto}

/* TOPBAR */
.topbar{background:var(--navy);padding:11px 0;border-bottom:1px solid rgba(201,168,76,.2)}
.topbar-inner{display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap}
.back-link{display:inline-flex;align-items:center;gap:8px;color:var(--goldl);font-size:13px;font-weight:500;font-family:var(--fb);transition:opacity .18s}
.back-link:hover{opacity:.78}
.back-link::before{content:'←';font-size:14px}
.topbar-brand{font-family:var(--fp);font-size:15px;color:rgba(255,255,255,.55)}

/* HERO */
.bib-hero{background:linear-gradient(135deg,#060f1e,var(--navy),#162947);padding:64px 0 48px;position:relative;overflow:hidden}
.bib-hero::before{content:'';position:absolute;inset:0;background-image:linear-gradient(rgba(201,168,76,.05) 1px,transparent 1px),linear-gradient(90deg,rgba(201,168,76,.05) 1px,transparent 1px);background-size:80px 80px;pointer-events:none}
.bib-hero-inner{position:relative;z-index:1}
.bib-eyebrow{display:inline-flex;align-items:center;gap:8px;font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1.4px;color:var(--goldl);font-family:var(--fb);margin-bottom:16px;padding:6px 14px;border:1px solid rgba(201,168,76,.3);border-radius:var(--r)}
.bib-hero h1{font-family:var(--fp);font-size:clamp(28px,4vw,44px);font-weight:700;color:var(--white);line-height:1.08;margin-bottom:10px}
.bib-hero h2{font-family:var(--fd);font-size:20px;font-weight:400;color:var(--goldl);margin-bottom:6px}
.bib-hero p{font-size:13.5px;color:rgba(255,255,255,.5);font-family:var(--fb)}

/* COUNTERS */
.counters{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;margin:32px 0}
.counter{padding:18px 14px;background:rgba(255,255,255,.06);border:1px solid rgba(201,168,76,.2);border-radius:var(--r2);text-align:center}
.counter-num{font-family:var(--fp);font-size:38px;font-weight:700;color:var(--goldl);line-height:1}
.counter-label{font-size:11px;color:rgba(255,255,255,.58);font-family:var(--fb);margin-top:4px;line-height:1.4}

/* NOTE */
.bib-note{margin:0 0 32px;padding:12px 16px;background:rgba(201,168,76,.08);border-left:3px solid var(--gold);border-radius:0 var(--r2) var(--r2) 0;font-size:13px;color:rgba(255,255,255,.65);font-family:var(--fb);line-height:1.6}

/* MAIN CONTENT */
.bib-main{padding:60px 0 80px}

/* PART HEADING */
.part-heading{font-family:var(--fp);font-size:26px;font-weight:700;color:var(--navy);padding-bottom:12px;border-bottom:2px solid var(--gold);margin-bottom:24px;margin-top:48px}
.part-heading:first-of-type{margin-top:0}

/* ENTRY */
.bib-entry{background:var(--white);border:1px solid var(--line);border-left:3px solid var(--gold);border-radius:0 var(--r2) var(--r2) 0;padding:20px 22px;margin-bottom:14px;box-shadow:var(--sh);transition:box-shadow .2s,transform .2s}
.bib-entry:hover{box-shadow:var(--shm);transform:translateX(3px)}
.bib-num{font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:.8px;color:var(--goldd);font-family:var(--fb);margin-bottom:6px}
.bib-mk{font-family:var(--fd);font-size:17px;font-weight:600;color:var(--navy);line-height:1.35;margin-bottom:4px}
.bib-en{font-family:var(--fd);font-size:15px;font-style:italic;color:var(--muted);line-height:1.35;margin-bottom:10px}
.bib-meta{font-size:13px;color:var(--muted);line-height:1.7}
.bib-meta strong{color:var(--text);font-weight:600}
.bib-tags{display:flex;flex-wrap:wrap;gap:6px;margin-top:8px}
.bib-tag{display:inline-block;padding:3px 10px;background:var(--navy);color:var(--goldl);font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:.5px;border-radius:2px;font-family:var(--fb)}
.bib-tag.green{background:#1a4d2e;color:#a8e6b0}
.bib-tag.blue{background:#1a2d4d;color:#a8c8e6}
.bib-tag.purple{background:#2d1a4d;color:#c8a8e6}
.bib-link{color:var(--goldd);font-weight:600;font-size:13px;font-family:var(--fb)}
.bib-link:hover{text-decoration:underline}

/* DISSERTATION special */
.bib-entry.diss{border-left-color:#c9a84c;background:linear-gradient(135deg,#fffdf6,var(--white))}

/* FOOTER */
.bib-footer{background:var(--navy);padding:40px 0;margin-top:0}
.bib-footer-inner{display:flex;align-items:center;justify-content:space-between;gap:20px;flex-wrap:wrap}
.bib-footer p{font-size:13px;color:rgba(255,255,255,.45);font-family:var(--fb)}
.bib-footer a{color:var(--goldl);transition:opacity .18s}
.bib-footer a:hover{opacity:.75}
.btn{display:inline-flex;align-items:center;gap:8px;border:1px solid transparent;border-radius:var(--r);padding:12px 22px;font-weight:600;font-family:var(--fb);font-size:13px;letter-spacing:.3px;text-transform:uppercase;transition:all .2s;cursor:pointer}
.btn-gold{background:var(--gold);color:var(--navy);border-color:var(--gold)}
.btn-gold:hover{background:var(--goldd);transform:translateY(-1px);box-shadow:0 6px 24px rgba(201,168,76,.35)}
.btn-ghost{background:transparent;color:rgba(255,255,255,.75);border-color:rgba(255,255,255,.3)}
.btn-ghost:hover{background:rgba(255,255,255,.08);border-color:rgba(255,255,255,.6)}

@media(max-width:640px){
  .counters{grid-template-columns:repeat(2,1fr)}
  .topbar-brand{display:none}
}
@media(max-width:400px){
  .counters{grid-template-columns:1fr 1fr}
}

@media(max-width:480px){
  .bib-footer-inner{flex-direction:column;align-items:flex-start}
}

@media(max-width:500px){
  .profiles-grid{grid-template-columns:1fr!important}
}

/* ── ZENODO WORKING PAPERS VISUAL SUMMARY ── */
.zenodo-graph{background:var(--white);border:1px solid var(--line);border-left:3px solid var(--gold);border-radius:0 var(--r2) var(--r2) 0;padding:26px 24px;margin-bottom:24px;box-shadow:var(--sh)}
.zenodo-graph h3{font-family:var(--fp);font-size:19px;font-weight:700;color:var(--navy);margin-bottom:4px}
.zenodo-graph .zenodo-sub{font-family:var(--fd);font-size:14px;font-style:italic;color:var(--muted);margin-bottom:20px}
.zenodo-stats{display:grid;grid-template-columns:repeat(4,1fr);gap:12px;margin-bottom:24px}
.zenodo-stat{padding:16px 12px;background:var(--cream);border:1px solid var(--line);border-radius:var(--r2);text-align:center}
.zenodo-stat strong{display:block;font-family:var(--fp);font-size:26px;font-weight:700;color:var(--goldd);line-height:1.1;margin-bottom:5px}
.zenodo-stat span{font-size:11px;color:var(--muted);line-height:1.4;display:block}
.zenodo-bars{margin-top:8px}
.zenodo-bars-title{font-size:12px;font-weight:700;text-transform:uppercase;letter-spacing:.8px;color:var(--goldd);font-family:var(--fb);margin-bottom:12px}
.zenodo-bar-segmented{display:flex;width:100%;height:34px;border-radius:6px;overflow:hidden;border:1px solid var(--line);margin-bottom:16px}
.zenodo-seg{display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:700;color:#fff;font-family:var(--fb);white-space:nowrap;overflow:hidden}
.zenodo-seg.seg-thematic{background:linear-gradient(135deg,var(--navy),var(--navy2))}
.zenodo-seg.seg-china{background:linear-gradient(135deg,var(--goldd),var(--gold))}
.zenodo-seg.seg-ceremonial{background:linear-gradient(135deg,#5a6677,#7a8699)}
.zenodo-legend{display:flex;flex-direction:column;gap:10px}
.zenodo-legend-item{display:flex;align-items:flex-start;gap:10px;font-size:13px;color:var(--text);line-height:1.5}
.zenodo-legend-swatch{flex-shrink:0;width:14px;height:14px;border-radius:3px;margin-top:3px}
.zenodo-legend-swatch.sw-thematic{background:var(--navy)}
.zenodo-legend-swatch.sw-china{background:var(--gold)}
.zenodo-legend-swatch.sw-ceremonial{background:#7a8699}
.zenodo-legend-swatch.sw-regional{background:#1f6f78}
.zenodo-seg.seg-regional{background:linear-gradient(135deg,#1f6f78,#329aa6)}
.zenodo-legend-item strong{color:var(--navy);font-weight:700}
.zenodo-legend-item .leg-papers{color:var(--muted);font-size:12px}
.zenodo-doi-line{margin-top:18px;padding-top:14px;border-top:1px solid var(--line);font-size:12.5px;color:var(--muted);font-family:var(--fb)}
.zenodo-doi-line strong{color:var(--goldd);font-weight:700}
@media(max-width:600px){
  .zenodo-stats{grid-template-columns:repeat(2,1fr)}
  .zenodo-seg{font-size:10px}
}

/* ── ZENODO HERO BADGE ── */
.zenodo-hero-badge{display:block;margin:0 0 8px;padding:13px 18px;background:rgba(201,168,76,.1);border:1px solid rgba(201,168,76,.35);border-radius:var(--r2);text-decoration:none;transition:background .18s,border-color .18s}
.zenodo-hero-badge:hover{background:rgba(201,168,76,.16);border-color:rgba(201,168,76,.55);text-decoration:none}
.zenodo-hero-badge strong{display:block;font-family:var(--fb);font-size:13.5px;font-weight:700;color:var(--goldl);line-height:1.3;margin-bottom:3px}
.zenodo-hero-badge span{display:block;font-family:var(--fb);font-size:11.5px;color:rgba(255,255,255,.6);line-height:1.4}

/* ── BIBLIOGRAPHY ENTRY LINK BUTTONS ── */
.bib-links{display:flex;flex-wrap:wrap;gap:8px;margin-top:12px}
.bib-link-btn{display:inline-flex;align-items:center;gap:6px;padding:5px 10px;border:1px solid var(--line);border-radius:3px;background:var(--cream);color:var(--navy);font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:.4px;font-family:var(--fb);text-decoration:none;transition:border-color .18s,background .18s}
.bib-link-btn:hover{border-color:var(--gold);background:rgba(201,168,76,.12);text-decoration:none}
@media(max-width:500px){
  .zenodo-hero-badge strong{font-size:12.5px}
}

/* ── SHARE ROW ── */
.share-row{display:flex;align-items:center;flex-wrap:wrap;gap:8px;margin-top:20px}
.share-label{font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:.9px;color:rgba(255,255,255,.45);font-family:var(--fb);margin-right:4px}
.share-btn{display:inline-flex;align-items:center;gap:5px;padding:5px 12px;border:1px solid rgba(201,168,76,.3);border-radius:3px;color:var(--goldl);font-size:11px;font-weight:600;font-family:var(--fb);text-decoration:none;background:rgba(255,255,255,.04);transition:background .18s,border-color .18s}
.share-btn:hover{background:rgba(201,168,76,.12);border-color:rgba(201,168,76,.6);text-decoration:none}
/* ── JUMP MENU ── */
.jump-menu{display:flex;flex-wrap:wrap;gap:8px;margin:24px 0 0}
.jump-menu-label{font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:.9px;color:rgba(255,255,255,.4);font-family:var(--fb);align-self:center;margin-right:4px}
.jump-link{display:inline-block;padding:5px 13px;border:1px solid rgba(201,168,76,.25);border-radius:20px;color:var(--goldl);font-size:11px;font-weight:600;font-family:var(--fb);text-decoration:none;background:rgba(255,255,255,.03);transition:background .18s,border-color .18s}
.jump-link:hover{background:rgba(201,168,76,.12);border-color:rgba(201,168,76,.55);text-decoration:none}

.zenodo-seg.seg-dprk{background:linear-gradient(135deg,#553344,#8a5a6a)}
.zenodo-legend-swatch.sw-dprk{background:#8a5a6a}
.zenodo-seg.seg-bilateral{background:linear-gradient(135deg,#384c2f,#6f8a4e)}
.zenodo-legend-swatch.sw-bilateral{background:#6f8a4e}
.seg-vatican{background:linear-gradient(135deg,#6e1423,#a83246)}
.sw-vatican{background:#a83246}
.zenodo-seg.seg-nato{background:linear-gradient(135deg,#263f6d,#4b73b8)}
.zenodo-legend-swatch.sw-nato{background:#4b73b8}


/* ============================================================
   WPA RISK-SAFE DEVELOPMENT / TEST PHASE NOTICE — 2026
   Added for transparent platform status and institutional clarity.
   ============================================================ */
body::before{
  content:"WPA • ТЕСТ ФАЗА 2026 • TEST PHASE 2026";
  position:fixed;
  inset:-20%;
  z-index:0;
  pointer-events:none;
  display:flex;
  align-items:center;
  justify-content:center;
  font-family:Georgia,'Times New Roman',serif;
  font-size:clamp(28px,6vw,82px);
  font-weight:700;
  letter-spacing:.18em;
  text-transform:uppercase;
  color:#0d1f3c;
  opacity:.035;
  transform:rotate(-28deg);
  white-space:nowrap;
}
body > *{position:relative;z-index:1}
.wpa-status-ribbon{
  background:linear-gradient(90deg,#0d1f3c,#162947);
  color:#f4e8c1;
  border-top:1px solid rgba(201,168,76,.35);
  border-bottom:1px solid rgba(201,168,76,.35);
  padding:10px 18px;
  text-align:center;
  font-family:system-ui,-apple-system,BlinkMacSystemFont,'Segoe UI',Arial,sans-serif;
  font-size:12px;
  line-height:1.55;
  letter-spacing:.03em;
}
.wpa-status-ribbon strong{color:#e8d49a;font-weight:700;text-transform:uppercase;letter-spacing:.08em}
.wpa-identity-safe-card{
  margin:18px auto;
  max-width:1080px;
  padding:18px 22px;
  border:1px solid rgba(201,168,76,.38);
  border-left:4px solid #c9a84c;
  border-radius:8px;
  background:rgba(255,255,255,.86);
  color:#0d1f3c;
  box-shadow:0 4px 24px rgba(13,31,60,.08);
  font-family:system-ui,-apple-system,BlinkMacSystemFont,'Segoe UI',Arial,sans-serif;
}
.wpa-identity-safe-card .wpa-mk-name{font-family:Georgia,'Times New Roman',serif;font-size:22px;font-weight:700;line-height:1.2;color:#0d1f3c}
.wpa-identity-safe-card .wpa-en-name{font-family:Georgia,'Times New Roman',serif;font-size:18px;font-weight:600;line-height:1.25;color:#a8873a;margin-top:2px}
.wpa-identity-safe-card .wpa-inst-mk{font-size:13.5px;font-weight:700;margin-top:10px;color:#0d1f3c}
.wpa-identity-safe-card .wpa-inst-en{font-size:13px;font-style:italic;color:#5a6677;margin-top:2px}
.wpa-identity-safe-card .wpa-safe-status{font-size:12.5px;line-height:1.65;margin-top:12px;color:#2c2c2c}
.wpa-identity-safe-card .wpa-author-line{font-size:12.5px;line-height:1.6;margin-top:10px;color:#5a4220;font-weight:600}
.wpa-legal-disclaimer{
  margin:18px auto;
  max-width:1080px;
  padding:14px 18px;
  border:1px solid rgba(90,66,32,.18);
  border-left:4px solid #8b1e2c;
  border-radius:6px;
  background:rgba(245,240,224,.92);
  color:#2c2c2c;
  font-size:12.5px;
  line-height:1.65;
  font-family:system-ui,-apple-system,BlinkMacSystemFont,'Segoe UI',Arial,sans-serif;
}


/* ============================================================
   WPA SAFE IDENTITY / TEST PHASE HEADER NOTICE — 2026
   ============================================================ */
.wpa-test-phase-header{
  position:relative;
  z-index:1002;
  background:linear-gradient(135deg,#071326,#0d1f3c,#162947);
  color:#f8f4ee;
  border-bottom:1px solid rgba(201,168,76,.45);
  padding:12px 18px;
  text-align:center;
  font-family:system-ui,-apple-system,BlinkMacSystemFont,'Segoe UI',Arial,sans-serif;
  box-shadow:0 4px 22px rgba(0,0,0,.18);
}
.wpa-test-phase-header strong{
  display:block;
  color:#e8d49a;
  margin-bottom:6px;
  text-transform:uppercase;
}
.wpa-test-phase-header .wpa-name-mk{
  display:block;
  font-size:15px;
  line-height:1.25;
  letter-spacing:.105em;
  font-weight:800;
}
.wpa-test-phase-header .wpa-name-en{
  display:block;
  margin-top:2px;
  font-size:12px;
  line-height:1.25;
  letter-spacing:.12em;
  color:rgba(232,212,154,.92);
  font-weight:700;
}
.wpa-test-phase-header span{
  display:block;
  font-size:11.5px;
  line-height:1.45;
  color:rgba(248,244,238,.78);
}
.wpa-test-phase-header em{
  font-style:normal;
  color:#e8d49a;
}
.wpa-test-phase-header .wpa-status-line{
  margin-top:8px;
  padding:7px 12px;
  border:1px solid rgba(232,212,154,.42);
  background:rgba(201,168,76,.10);
  border-radius:999px;
}
.wpa-test-phase-header .wpa-status-mk,
.wpa-test-phase-header .wpa-status-en{
  display:block;
  color:#f4e8c1;
  font-weight:900;
  text-transform:uppercase;
  letter-spacing:.105em;
  line-height:1.25;
}
.wpa-test-phase-header .wpa-status-mk{font-size:14px}
.wpa-test-phase-header .wpa-status-en{font-size:11.5px;color:rgba(244,232,193,.90);margin-top:2px}
.wpa-test-phase-header .wpa-platform-line{
  margin-top:6px;
  font-size:11px;
  color:rgba(248,244,238,.72);
}
@media(max-width:640px){
  .wpa-test-phase-header{padding:10px 12px}
  .wpa-test-phase-header .wpa-name-mk{font-size:12px;letter-spacing:.06em}
  .wpa-test-phase-header .wpa-name-en{font-size:10px;letter-spacing:.08em}
  .wpa-test-phase-header span{font-size:10.5px}
  .wpa-test-phase-header .wpa-status-mk{font-size:11px;letter-spacing:.06em}
  .wpa-test-phase-header .wpa-status-en{font-size:9.5px;letter-spacing:.06em}
}



/* ============================================================
   WPA BILINGUAL BRAND VISIBILITY FIX + STRONG TEST PHASE — 2026
   This block protects the Macedonian name from being visually hidden
   or replaced by dynamic translation layers.
   ============================================================ */
.wpa-test-phase-header .wpa-name-mk,
.wpa-test-phase-header .wpa-name-en,
.wpa-test-phase-header .wpa-inst-mk,
.wpa-test-phase-header .wpa-inst-en,
.wpa-test-phase-header .wpa-status-mk,
.wpa-test-phase-header .wpa-status-en{
  display:block;
  position:relative;
  z-index:2;
}
.wpa-test-phase-header .wpa-name-mk{
  color:#f5e6b8;
  font-size:13.5px;
  font-weight:900;
  letter-spacing:.11em;
  text-transform:uppercase;
  line-height:1.35;
}
.wpa-test-phase-header .wpa-name-en{
  color:#e8d49a;
  font-size:11.5px;
  font-weight:800;
  letter-spacing:.10em;
  text-transform:uppercase;
  line-height:1.35;
  margin-top:2px;
}
.wpa-test-phase-header .wpa-inst-mk{
  color:rgba(248,244,238,.88);
  font-size:11.7px;
  font-weight:700;
  line-height:1.45;
  margin-top:5px;
}
.wpa-test-phase-header .wpa-inst-en{
  color:rgba(248,244,238,.72);
  font-size:11px;
  font-style:italic;
  line-height:1.45;
}
.wpa-test-phase-header .wpa-platform-line{
  color:rgba(248,244,238,.78);
  font-size:11.4px;
  line-height:1.45;
  margin-top:6px;
}
.wpa-test-phase-header .wpa-status-line{
  margin-top:6px;
  padding-top:6px;
  border-top:1px solid rgba(201,168,76,.22);
}
.wpa-test-phase-header .wpa-status-mk{
  color:#e8d49a;
  font-size:14px;
  font-weight:950;
  letter-spacing:.09em;
  text-transform:uppercase;
  line-height:1.45;
}
.wpa-test-phase-header .wpa-status-en{
  color:#f5e6b8;
  font-size:11.5px;
  font-weight:850;
  letter-spacing:.08em;
  text-transform:uppercase;
  line-height:1.45;
}
.brand-name .wpa-brand-mk,
.brand-name .wpa-brand-en{
  display:block;
  white-space:normal;
}
.brand-name .wpa-brand-mk{
  color:var(--cream,#fbf8ee);
  font-size:1em;
  line-height:1.08;
}
.brand-name .wpa-brand-en{
  color:var(--gold-soft,#e3c878);
  font-size:.82em;
  line-height:1.08;
  margin-top:2px;
}
@media(max-width:640px){
  .wpa-test-phase-header .wpa-name-mk{font-size:11.5px;letter-spacing:.07em}
  .wpa-test-phase-header .wpa-name-en{font-size:10px;letter-spacing:.07em}
  .wpa-test-phase-header .wpa-inst-mk,.wpa-test-phase-header .wpa-inst-en{font-size:10px}
  .wpa-test-phase-header .wpa-status-mk{font-size:11.2px;letter-spacing:.05em}
  .wpa-test-phase-header .wpa-status-en{font-size:9.8px;letter-spacing:.05em}
}



/* ============================================================
   WPA-BIB-001 v1.2 INTERACTIVE LAYER
   Smart search, filters, live result counter, APA copy, print CSS.
   No external libraries. GitHub Pages safe.
   ============================================================ */
.bib-tools{background:var(--white);border:1px solid var(--line);border-left:4px solid var(--gold);border-radius:0 var(--r2) var(--r2) 0;box-shadow:var(--sh);padding:20px 22px;margin:0 0 28px}
.bib-tools-title{font-family:var(--fp);font-size:22px;color:var(--navy);line-height:1.2;margin-bottom:5px}
.bib-tools-sub{font-family:var(--fb);font-size:13px;color:var(--muted);margin-bottom:16px;line-height:1.55}
.bib-tools-grid{display:grid;grid-template-columns:2fr 1fr 1fr 1fr;gap:10px;align-items:end}
.bib-field label{display:block;font-size:10.5px;font-weight:800;text-transform:uppercase;letter-spacing:.75px;color:var(--goldd);margin-bottom:5px;font-family:var(--fb)}
.bib-field input,.bib-field select{width:100%;border:1px solid var(--line);border-radius:6px;background:var(--cream);color:var(--text);font-family:var(--fb);font-size:13px;padding:10px 11px;outline:none}
.bib-field input:focus,.bib-field select:focus{border-color:var(--gold);box-shadow:0 0 0 3px rgba(201,168,76,.16);background:#fff}
.bib-tools-actions{display:flex;flex-wrap:wrap;gap:8px;margin-top:12px;align-items:center}
.bib-mini-btn{border:1px solid var(--line);background:var(--cream);color:var(--navy);border-radius:4px;padding:8px 11px;font-family:var(--fb);font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.4px;cursor:pointer;transition:background .18s,border-color .18s,transform .18s}
.bib-mini-btn:hover{background:rgba(201,168,76,.12);border-color:var(--gold);transform:translateY(-1px)}
.bib-result-count{margin-left:auto;color:var(--muted);font-size:12.5px;font-family:var(--fb)}
.bib-entry[hidden]{display:none!important}
.bib-entry mark{background:#fff2a8;color:inherit;padding:0 .12em;border-radius:2px}
.bib-entry.is-focus{outline:2px solid rgba(201,168,76,.45);outline-offset:4px}
.bib-entry-tools{display:flex;flex-wrap:wrap;gap:7px;margin-top:12px;padding-top:10px;border-top:1px solid rgba(216,205,184,.7)}
.bib-copy-status{font-size:11.5px;color:var(--muted);align-self:center}
#backToTop{position:fixed;right:18px;bottom:18px;z-index:9999;border:none;border-radius:999px;background:var(--navy);color:var(--goldl);width:46px;height:46px;box-shadow:var(--shm);font-size:18px;cursor:pointer;display:none}
#backToTop.show{display:block}
@media(max-width:720px){.bib-tools-grid{grid-template-columns:1fr 1fr}.bib-field.search-field{grid-column:1/-1}.bib-result-count{width:100%;margin-left:0}}
@media(max-width:460px){.bib-tools-grid{grid-template-columns:1fr}}
@media print{
  body{background:#fff;color:#000}.wpa-test-phase-header,.topbar,.share-row,.jump-menu,.bib-tools,.bib-entry-tools,#backToTop,.btn,.bib-links,.zenodo-hero-badge{display:none!important}
  .bib-hero{background:#fff!important;color:#000!important;padding:20px 0}.bib-hero h1,.bib-hero h2,.bib-hero p{color:#000!important}.bib-hero::before,body::before{display:none!important}
  .bib-main{padding:20px 0}.bib-entry,.zenodo-graph{box-shadow:none;break-inside:avoid;page-break-inside:avoid;border-color:#999}.part-heading{break-after:avoid;color:#000;border-bottom:1px solid #000}
  a{color:#000!important;text-decoration:none}.wpa-legal-disclaimer,.bib-footer{background:#fff!important;color:#000!important;border-top:1px solid #999}.bib-footer p{color:#000!important}
}

.bib-pdf-unavailable{opacity:.72;cursor:not-allowed;background:#f4f2ec;color:#595f69;border-style:dashed}.bib-apa7{margin-top:12px;font-size:13px;line-height:1.7}.bib-rights-note{color:var(--muted);font-size:12px;margin-top:7px}
/* ── ACADEMIC EXPORTS · controlled enhancement 2026-08-26 ── */
.bib-export-panel{background:#fff;border:1px solid var(--line);border-left:3px solid var(--gold);border-radius:0 var(--r2) var(--r2) 0;padding:20px 22px;margin:0 0 30px;box-shadow:var(--sh)}
.bib-export-panel h3{font-family:var(--fp);color:var(--navy);font-size:19px;margin-bottom:5px}.bib-export-panel p{color:var(--muted);font-size:13px;margin-bottom:12px}.bib-export-actions{display:flex;gap:8px;flex-wrap:wrap}.bib-export-actions button{background:var(--navy);color:var(--goldl);border:1px solid var(--gold);border-radius:3px;padding:9px 13px;font:700 11px var(--fb);text-transform:uppercase;letter-spacing:.4px;cursor:pointer}

</style>
<!-- WPA-BIB-001 v1.6 Interactive · canonical count synchronized 2026-08-26. -->
<script defer="" src="/scripts/wpa-performance.js?v=20260909-3"></script>
<style>.bib-profile{padding:20px;border:1px solid rgba(201,168,76,.24);border-radius:8px;margin-bottom:16px}</style></head>
<body>
<div aria-label="WPA development and test phase notice" class="wpa-test-phase-header" role="note">
<strong><span class="wpa-name-mk">СВЕТСКА АКАДЕМИЈА ЗА ПРОТОКОЛ</span><span class="wpa-name-en">WORLD PROTOCOL ACADEMY</span></strong>
<span class="wpa-inst-mk">Светска академија за протокол — Институт за протокол, дипломатија, јавна комуникација и безбедносни студии</span>
<span class="wpa-inst-en">World Protocol Academy — Institute for Protocol, Diplomacy, Public Communication &amp; Security Studies</span>
<span class="wpa-platform-line">Независна дигитална образовна, истражувачка и авторска платформа · Independent digital educational, research and authorial platform</span>
<span class="wpa-status-line"><span class="wpa-status-mk">РАЗВОЈНА, ТЕСТ И ПРОБНА ФАЗА — 2026</span><span class="wpa-status-en">DEVELOPMENT, TESTING AND PILOT PHASE — 2026</span></span>
</div>
<!-- TOPBAR WITH BACK LINK -->
<div class="topbar">
<div class="container topbar-inner">
<a class="back-link" href="https://worldprotocolacademy.mk/">Назад кон WPA</a>
<span class="topbar-brand">Светска академија за протокол · World Protocol Academy</span>
</div>
</div>
<!-- HERO -->
<div class="bib-hero">
<div class="container bib-hero-inner">
<div class="bib-eyebrow">◆ Официјална библиографија · Official Bibliography</div>
<h1>Светска академија за протокол<br/><span style="color:var(--goldl)">World Protocol Academy</span><br/><small style="font-size:.42em">Официјална библиографија · Official Bibliography</small></h1>
<h2>Доц. д-р Санде Смиљанов</h2><p style="color:var(--goldl);margin:6px 0 4px">Автор · Истражувач · Основач и директор на WPA</p><p style="color:rgba(255,255,255,.62);margin-bottom:6px">Светска академија за протокол — Институт за протокол, дипломатија, јавна комуникација и безбедносни студии<br/>World Protocol Academy — Institute for Protocol, Diplomacy, Public Communication &amp; Security Studies</p>
<p>Доц. д-р Санде Смиљанов  |  Автор · Истражувач · Основач и директор на WPA</p>
<!-- COUNTERS -->
<!-- SHARE BLOCK -->
<div class="share-row">
<span class="share-label">Сподели ја страницата:</span>
<a class="share-btn" href="https://www.linkedin.com/sharing/share-offsite/?url=https%3A%2F%2Fworldprotocolacademy-code.github.io%2Fbibliography%2F" rel="noopener" target="_blank">LinkedIn</a>
<a class="share-btn" href="mailto:?subject=WPA%20Официјална%20библиографија&amp;body=https%3A%2F%2Fworldprotocolacademy-code.github.io%2Fbibliography%2F">Email</a>
<button class="share-btn" onclick="navigator.clipboard.writeText(window.location.href).then(function(){this.textContent='✓ Копирано'}.bind(this))">Копирај линк</button>
</div>
<!-- ACADEMIC PROFILES -->
<div class="share-row" style="margin-top:10px">
<span class="share-label">Академски профили:</span>
<a class="share-btn" href="https://orcid.org/0009-0008-3219-394X" rel="noopener" target="_blank">ORCID</a>
<a class="share-btn" href="https://scholar.google.com/citations?user=5XDYIA0AAAAJ" rel="noopener" target="_blank">Google Scholar</a>
<a class="share-btn" href="https://www.researchgate.net/profile/Sande-Smiljanov-2" rel="noopener" target="_blank">ResearchGate</a>
</div>
<!-- JUMP MENU -->
<nav aria-label="Скокај на дел" class="jump-menu">
<span class="jump-menu-label">Скокај на:</span>
<a class="jump-link" href="#monographs">Монографии / Monographs</a>
<a class="jump-link" href="#dissertation">Дисертација / Dissertation</a>
<a class="jump-link" href="#papers-section">Трудови / Papers</a>
<a class="jump-link" href="#zenodo-working-papers">Zenodo Working Papers</a>
<a class="jump-link" href="#protocol-notes">Protocol Notes</a>
<a class="jump-link" href="#research-programme">Програма / Programme</a>
<a class="jump-link" href="#academic-profiles">Профили / Profiles</a>
</nav>
<div class="counters">
<div class="counter">
<div class="counter-num">[[WPA:academic]]</div>
<div class="counter-label">Вкупно публикации<br/>Total Publications</div>
</div>
<div class="counter">
<div class="counter-num">[[WPA:books]]</div>
<div class="counter-label">Монографии и прирачници<br/>Monographs &amp; Handbooks</div>
</div>
<div class="counter">
<div class="counter-num">[[WPA:dissertation]]</div>
<div class="counter-label">Докторска дисертација<br/>Doctoral Dissertation</div>
</div>
<div class="counter">
<div class="counter-num">[[WPA:papers]]</div>
<div class="counter-label">Научни трудови и прилози<br/>Scientific Papers &amp; Contributions</div>
</div>
</div>
<div class="bib-note">
<strong>WPA Research Metrics · WPA Истражувачки показатели</strong><br/><br/>
      • [[WPA:academic]] Academic Publications / Академски публикации<br/>
      • [[WPA:wp]] WPA Working Papers (Zenodo DOI)<br/>
      • [[WPA:pn]] WPA Protocol Notes (Zenodo DOI)<br/>
      • [[WPA:sr]] Global Strategic Plan (Zenodo DOI)<br/>
      • [[WPA:series]] WPA Series DOI Records<br/>
      • [[WPA:total]] Total WPA Zenodo Records<br/>
      • [[WPA:books]] Monographs and Handbooks<br/>
      • [[WPA:dissertation]] Doctoral Dissertation<br/>
      • Research Areas: Protocol Studies · Protocolometry · Diplomatic Protocol · Ceremonial Diplomacy · Visual Statecraft · Sacred Diplomacy · Security Studies · Digital Protocol · AI Governance
    </div>
<a class="zenodo-hero-badge" href="https://worldprotocolacademy.mk/working-papers/" rel="noopener" target="_blank">
<strong>◆ [[WPA:total]] WPA Zenodo Records · [[WPA:wp]] Working Papers + [[WPA:pn]] Protocol Notes + [[WPA:sr]] Global Strategic Plan</strong>
<span>Посебен WPA Zenodo корпус · не се бројат во [[WPA:academic]] академски публикации</span>
</a>
</div>
</div>
<section class="bib-main" style="padding:28px 0 0">
<div class="container">
<div aria-label="WPA Bibliography search and filters" class="bib-tools" id="bib-tools" role="search">
<div class="bib-tools-title">Интелигентно пребарување · Smart Search</div>
<div class="bib-tools-sub">Пребарување и филтрирање по македонски/англиски наслов, година, тип, DOI, ISBN, ISSN, COBISS и клучни зборови. Search and filter by MK/EN title, year, type, DOI, ISBN, ISSN, COBISS and keywords.</div>
<div class="bib-tools-grid">
<div class="bib-field search-field">
<label for="bibSearch">Пребарај · Search</label>
<input autocomplete="off" id="bibSearch" placeholder="Пр. Vatican, протокол, DOI, 2026, EBSCO..." type="search"/>
</div>
<div class="bib-field">
<label for="bibType">Тип · Type</label>
<select id="bibType">
<option value="all">Сите типови · All types</option>
<option value="monograph">Монографии · Monographs</option>
<option value="handbook">Прирачници · Handbooks</option>
<option value="dissertation">Дисертација · Dissertation</option>
<option value="scientific">Научни трудови · Scientific papers</option>
<option value="conference">Конференциски трудови · Conference papers</option>
<option value="working-paper">WPA Working Papers</option>
<option value="protocol-note">WPA Protocol Notes</option>
</select>
</div>
<div class="bib-field">
<label for="bibYear">Година · Year</label>
<select id="bibYear">
<option value="all">Сите години · All years</option>
</select>
</div>
<div class="bib-field">
<label for="bibIndex">Индекс · Index</label>
<select id="bibIndex">
<option value="all">Сите · All</option>
<option value="doi">DOI</option>
<option value="isbn">ISBN</option>
<option value="issn">ISSN</option>
<option value="ebsco">EBSCO</option>
<option value="cobiss">COBISS</option>
<option value="zenodo">Zenodo</option>
</select>
</div>
</div>
<div class="bib-tools-actions">
<button class="bib-mini-btn" id="bibReset" type="button">Reset · Ресет</button>
<button class="bib-mini-btn" id="bibPrint" type="button">Print · Печати</button>
<button class="bib-mini-btn" id="bibCopyLink" type="button">Copy page link · Копирај линк</button>
<span class="bib-result-count" id="bibResultCount">Loading records...</span>
</div>
</div>
</div>
</section>
<!-- MAIN BIBLIOGRAPHY CONTENT -->
<main class="bib-main">
<div class="container">
<!-- ═══════════════════════════════════════════
         I. МОНОГРАФИИ И ПРИРАЧНИЦИ
         ═══════════════════════════════════════════ -->
<section class="bib-export-panel" id="academic-exports"><h3>Academic exports · Академски извоз</h3><p>Export the current public bibliography in BibTeX, RIS or CSV. The files are generated locally in the browser from the visible bibliography entries and do not alter the canonical source.</p><div class="bib-export-actions"><button data-bib-export="bib" type="button">Export BibTeX</button><button data-bib-export="ris" type="button">Export RIS</button><button data-bib-export="csv" type="button">Export CSV</button></div></section>
<h2 class="part-heading" id="monographs">I. Монографии и прирачници · Monographs and Handbooks</h2>
<!-- 01 -->
<div class="bib-entry" data-doi="" data-index="isbn cobiss" data-search="01 воспоставување на единствен државен протокол на ниво на република македонија establishing a single state protocol in republic of macedonia 2018 | стручна монографија | скопје: с. смиљанов isbn 978-608-66168-0-9 монографија 1. издание cobiss / library record →" data-title="Воспоставување на единствен државен протокол на ниво на Република Македонија" data-type="monograph" data-wpa-record="AC-001" data-wpa-title-hash="08236a48a8a992995cba096ec30eb278d313cc8039cffae52808ae5b7502c0ca" data-year="2018" id="pub-01">
<div class="bib-num">01</div>
<div class="bib-mk">Воспоставување на единствен државен протокол на ниво на Република Македонија</div>
<div class="bib-en">Establishing a Single State Protocol in Republic of Macedonia</div>
<div class="bib-meta">
<strong>2018</strong>  |  Стручна монографија  |  Скопје: С. Смиљанов<br/>
        ISBN 978-608-66168-0-9
      </div>
<div class="bib-tags"><span class="bib-tag">Монографија</span><span class="bib-tag green">1. издание</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://plus-legacy.cobiss.net/cobiss/mk/mk/bib/105949706" rel="noopener" target="_blank">COBISS / Library record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- 02 -->
<div class="bib-entry" data-doi="" data-index="isbn cobiss" data-search="02 воспоставување на единствен државен протокол на ниво на република македонија establishing a single state protocol in republic of macedonia 2020 | стручна монографија (второ издание) | пелинце: с. смиљанов (битола: киро дандаро) isbn 978-608-66168-2-3 монографија 2. издание cobiss / library record →" data-title="Воспоставување на единствен државен протокол на ниво на Република Македонија" data-type="monograph" data-wpa-record="AC-002" data-wpa-title-hash="08236a48a8a992995cba096ec30eb278d313cc8039cffae52808ae5b7502c0ca" data-year="2020" id="pub-02">
<div class="bib-num">02</div>
<div class="bib-mk">Воспоставување на единствен државен протокол на ниво на Република Македонија</div>
<div class="bib-en">Establishing a Single State Protocol in Republic of Macedonia</div>
<div class="bib-meta">
<strong>2020</strong>  |  Стручна монографија (второ издание)  |  Пелинце: С. Смиљанов (Битола: Киро Дандаро)<br/>
        ISBN 978-608-66168-2-3
      </div>
<div class="bib-tags"><span class="bib-tag">Монографија</span><span class="bib-tag green">2. издание</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://plus-legacy.cobiss.net/cobiss/mk/mk/bib/112449546" rel="noopener" target="_blank">COBISS / Library record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- 03 -->
<div class="bib-entry" data-doi="" data-index="isbn cobiss" data-search="03 прирачник за организирање на конференции и настани во јавна/државна институција: од а до ш — како до совршена конференција? handbook on the organization of conferences and events by a public/state institution: from a to z 2020 | прирачник | пелинце: с. смиљанов (битола: киро дандаро) isbn 978-608-66168-1-6 прирачник cobiss / library record →" data-title="Прирачник за организирање на конференции и настани во јавна/државна институција: од А до Ш — Како до совршена конференција?" data-type="handbook" data-wpa-record="AC-003" data-wpa-title-hash="b7e727f6949afe58dd4b7207cd679f035cc227db7684991433cd3dcffa2285b6" data-year="2020" id="pub-03">
<div class="bib-num">03</div>
<div class="bib-mk">Прирачник за организирање на конференции и настани во јавна/државна институција: од А до Ш — Како до совршена конференција?</div>
<div class="bib-en">Handbook on the Organization of Conferences and Events by a Public/State Institution: from A to Z</div>
<div class="bib-meta">
<strong>2020</strong>  |  Прирачник  |  Пелинце: С. Смиљанов (Битола: Киро Дандаро)<br/>
        ISBN 978-608-66168-1-6
      </div>
<div class="bib-tags"><span class="bib-tag">Прирачник</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://plus-legacy.cobiss.net/cobiss/mk/mk/bib/112303114" rel="noopener" target="_blank">COBISS / Library record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- 04 -->
<div class="bib-entry" data-doi="" data-index="isbn cobiss" data-search="04 дипломатијата, протоколот и безбедноста diplomacy, protocol and safety 2021 | монографија | пелинце: с. смиљанов (скопје: винсент графика) isbn 978-608-66168-3-0 монографија cobiss / library record →" data-title="Дипломатијата, протоколот и безбедноста" data-type="monograph" data-wpa-record="AC-004" data-wpa-title-hash="9f9c7f0baef17a54cab3b4c4d475762720b122dbc13889b6220929c3c1a43fb4" data-year="2021" id="pub-04">
<div class="bib-num">04</div>
<div class="bib-mk">Дипломатијата, протоколот и безбедноста</div>
<div class="bib-en">Diplomacy, Protocol and Safety</div>
<div class="bib-meta">
<strong>2021</strong>  |  Монографија  |  Пелинце: С. Смиљанов (Скопје: Винсент Графика)<br/>
        ISBN 978-608-66168-3-0
      </div>
<div class="bib-tags"><span class="bib-tag">Монографија</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://plus-legacy.cobiss.net/cobiss/mk/mk/bib/55249925" rel="noopener" target="_blank">COBISS / Library record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- 05 -->
<div class="bib-entry" data-doi="" data-index="isbn cobiss" data-search="05 дигитална ера: трансформација, безбедност, протокол, дипломатија, етикеција digital era: transformation, security, protocol, diplomacy, etiquette 2023 | стручна монографија | пелинце: с. смиљанов isbn 978-608-66168-4-7 монографија cobiss / library record →" data-title="Дигитална ера: трансформација, безбедност, протокол, дипломатија, етикеција" data-type="monograph" data-wpa-record="AC-005" data-wpa-title-hash="14c1df57c34ee56fb01904fafafdd17cad810a0b2e8342799f4ca6cdb90d01f3" data-year="2023" id="pub-05">
<div class="bib-num">05</div>
<div class="bib-mk">Дигитална ера: трансформација, безбедност, протокол, дипломатија, етикеција</div>
<div class="bib-en">Digital Era: Transformation, Security, Protocol, Diplomacy, Etiquette</div>
<div class="bib-meta">
<strong>2023</strong>  |  Стручна монографија  |  Пелинце: С. Смиљанов<br/>
        ISBN 978-608-66168-4-7
      </div>
<div class="bib-tags"><span class="bib-tag">Монографија</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://plus-legacy.cobiss.net/cobiss/mk/mk/bib/62525701" rel="noopener" target="_blank">COBISS / Library record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- ═══════════════════════════════════════════
         II. ДОКТОРСКА ДИСЕРТАЦИЈА
         ═══════════════════════════════════════════ -->
<!-- 26 · added to canonical bibliography 2026-08-26 -->
<div class="bib-entry" data-doi="" data-index="isbn cobiss scholar" data-search="26 протокол на државни симболи химни и национални денови protocol of state symbols anthems and national days 2026 isbn 978-608-66168-5-4 cobiss 69316613 95 calendar entries 197 states protocol entities" data-title="Протокол на државни симболи, химни и национални денови" data-type="monograph" data-wpa-record="AC-006" data-wpa-title-hash="7b199af917dc231e36f3e0d3c90df0b45fa85a680b0cbc12b7dbb231faa4a0c3" data-year="2026" id="pub-26">
<div class="bib-num">26</div>
<div class="bib-mk">Протокол на државни симболи, химни и национални денови: 95 календарски записи: 197 држави и протоколарни ентитети</div>
<div class="bib-en">Protocol of State Symbols, Anthems and National Days: 95 Calendar Entries: 197 States and Protocol Entities</div>
<div class="bib-meta"><strong>2026</strong>  |  Печатена книга / Printed book  |  Skopje: S. Smiljanov  |  74 pages · illustrated · 30 cm · first bilingual print edition<br/><strong>ISBN</strong> 978-608-66168-5-4  |  <strong>COBISS.MK-ID</strong> 69316613</div>
<div class="bib-tags"><span class="bib-tag">Monograph</span><span class="bib-tag green">COBISS</span></div>
<div class="bib-links"><a class="bib-link-btn" href="/scholar/book-protocol-state-symbols-2026.html">Scholar record →</a><a class="bib-link-btn" href="https://plus.cobiss.net/cobiss/mk/mk/data/cobib/69316613" rel="noopener" target="_blank">COBISS →</a></div>
</div>
<h2 class="part-heading" id="dissertation">II. Докторска дисертација · Doctoral Dissertation</h2>
<!-- D01 -->
<div class="bib-entry diss" data-doi="" data-index="none" data-search="06 улогата на протоколот и одбранбената дипломатија во остварувањето на безбедноста на република македонија the role of protocol and defence diplomacy in achieving the security of the republic of macedonia 2021 | докторска дисертација | уким, филозофски факултет, скопје repository: repository.ukim.mk | orcid: 0009-0008-3219-394x докторска дисертација уким repository →" data-title="Улогата на протоколот и одбранбената дипломатија во остварувањето на безбедноста на Република Македонија" data-type="dissertation" data-wpa-record="AC-007" data-wpa-title-hash="e422c623d348a8f00657bb251f86619a4139f46f884dbeff4a258aa9a20945df" data-year="2021" id="pub-06">
<div class="bib-num">06</div>
<div class="bib-mk">Улогата на протоколот и одбранбената дипломатија во остварувањето на безбедноста на Република Македонија</div>
<div class="bib-en">The Role of Protocol and Defence Diplomacy in Achieving the Security of the Republic of Macedonia</div>
<div class="bib-meta">
<strong>2021</strong>  |  Докторска дисертација  |  УКИМ, Филозофски факултет, Скопје<br/>
        Repository: <a class="bib-link" href="https://repository.ukim.mk/entities/publication/46ee52d0-a3f6-413b-b49d-3bb2b0d6b136/details" rel="noopener" target="_blank">repository.ukim.mk</a>
         |  ORCID: <a class="bib-link" href="https://orcid.org/0009-0008-3219-394X" rel="noopener" target="_blank">0009-0008-3219-394X</a>
</div>
<div class="bib-tags"><span class="bib-tag">Докторска дисертација</span><span class="bib-tag blue">УКИМ</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://repository.ukim.mk/entities/publication/46ee52d0-a3f6-413b-b49d-3bb2b0d6b136/details" rel="noopener" target="_blank">Repository →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- ═══════════════════════════════════════════
         III. НАУЧНИ ТРУДОВИ И КОНФЕРЕНЦИСКИ ПРИЛОЗИ
         ═══════════════════════════════════════════ -->
<h2 class="part-heading" id="papers-section">III. Научни трудови и конференциски прилози · Scientific Papers and Conference Contributions</h2>
<!-- T07 -->
<div class="bib-entry" data-doi="" data-index="isbn" data-search="07 државниот протокол во република македонија преку организациска интеграција до поголема ефикасност state protocol in the republic of macedonia through organizational integration toward greater efficiency 2014 | конференциски труд | fourth international science conference: contemporary management challenges and organizational sciences | pp. 525–538 isbn 978-608-4729-06-8 конференциски труд pdf →" data-title="Државниот протокол во Република Македонија преку организациска интеграција до поголема ефикасност" data-type="conference" data-wpa-record="AC-008" data-wpa-title-hash="fbeef6edecf83d0d49fd170015cad8e4580534e1e9d87ee222d43eb4a23adc7b" data-year="2014" id="pub-07">
<div class="bib-num">07</div>
<div class="bib-mk">Државниот протокол во Република Македонија преку организациска интеграција до поголема ефикасност</div>
<div class="bib-en">State Protocol in the Republic of Macedonia Through Organizational Integration Toward Greater Efficiency</div>
<div class="bib-meta">
<strong>2014</strong>  |  Конференциски труд  |  Fourth International Science Conference: Contemporary Management Challenges and Organizational Sciences  |  pp. 525–538<br/>
        ISBN 978-608-4729-06-8
      </div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p13-drzaven-protokol-mk.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T08 -->
<div class="bib-entry" data-doi="" data-index="issn" data-search="08 лидерски карактеристики на одговорните лица во протоколот leadership characteristics of responsible persons in protocol 2016 | стручен напис во магазин | штит / shield | pp. 20–21 issn 1857-6710 стручен напис pdf →" data-title="Лидерски карактеристики на одговорните лица во протоколот" data-type="scientific" data-wpa-record="AC-009" data-wpa-title-hash="03ae97f65115b98a084b30fada43fd758a838264900339bd94032dd26f5aa169" data-year="2016" id="pub-08">
<div class="bib-num">08</div>
<div class="bib-mk">Лидерски карактеристики на одговорните лица во протоколот</div>
<div class="bib-en">Leadership Characteristics of Responsible Persons in Protocol</div>
<div class="bib-meta">
<strong>2016</strong>  |  Стручен напис во магазин  |  ШТИТ / SHIELD  |  pp. 20–21<br/>
        ISSN 1857-6710
      </div>
<div class="bib-tags"><span class="bib-tag purple">Стручен напис</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p16-protokol-liderski-karakteristiki.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T09 -->
<div class="bib-entry" data-doi="" data-index="none" data-search="09 протоколот како практична алатка во одбранбената дипломатија protocol as a practical tool in defense diplomacy 2016 | конференциски труд | security concepts and policies — new generation of risks and threats | pp. 311–318 конференциски труд pdf →" data-title="Протоколот како практична алатка во одбранбената дипломатија" data-type="conference" data-wpa-record="AC-010" data-wpa-title-hash="461031e23e3bd6b338e0eb3663118b92812da7a0e64cc363bcbe297dbb0a008d" data-year="2016" id="pub-09">
<div class="bib-num">09</div>
<div class="bib-mk">Протоколот како практична алатка во одбранбената дипломатија</div>
<div class="bib-en">Protocol as a Practical Tool in Defense Diplomacy</div>
<div class="bib-meta">
<strong>2016</strong>  |  Конференциски труд  |  Security Concepts and Policies — New Generation of Risks and Threats  |  pp. 311–318
      </div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p08-protocol-defense-diplomacy.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T10 -->
<div class="bib-entry" data-doi="" data-index="none" data-search="10 конституирање и трансформација на убк низ историјата constitution and transformation of directorate for security and counterintelligence (ubk) through its history 2018 | конференциски труд | ekob 2018 — economy in transformed security environment | pp. 330–342 со / with agim nuhiu конференциски труд pdf →" data-title="Конституирање и трансформација на УБК низ историјата" data-type="conference" data-wpa-record="AC-011" data-wpa-title-hash="f8422e1e9053adc0fbc4230f8d07fec7a5a0a742fda68fc35825771a08101d2f" data-year="2018" id="pub-10">
<div class="bib-num">10</div>
<div class="bib-mk">Конституирање и трансформација на УБК низ историјата</div>
<div class="bib-en">Constitution and Transformation of Directorate for Security and Counterintelligence (UBK) Through Its History</div>
<div class="bib-meta">
<strong>2018</strong>  |  Конференциски труд  |  EKOB 2018 — Economy in Transformed Security Environment  |  pp. 330–342<br/>
        Со / With Agim Nuhiu
      </div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p03-ubk-history.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T11 -->
<div class="bib-entry" data-doi="" data-index="isbn" data-search="11 лидерство и протокол — студија за случај република македонија leadership and protocol — study regarding case republic of macedonia 2018 | конференциски труд | the education at the crossroads — conditions, challenges, solutions and perspectives | pp. 156–159 isbn 978-608-4616-89-4 конференциски труд pdf →" data-title="Лидерство и протокол — студија за случај Република Македонија" data-type="conference" data-wpa-record="AC-012" data-wpa-title-hash="3719fccb0d42cc8424375f0f0aea4cfad2908fec0557aa5887fb98694fa756e5" data-year="2018" id="pub-11">
<div class="bib-num">11</div>
<div class="bib-mk">Лидерство и протокол — студија за случај Република Македонија</div>
<div class="bib-en">Leadership and Protocol — Study Regarding Case Republic of Macedonia</div>
<div class="bib-meta">
<strong>2018</strong>  |  Конференциски труд  |  The Education at the Crossroads — Conditions, Challenges, Solutions and Perspectives  |  pp. 156–159<br/>
        ISBN 978-608-4616-89-4
      </div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p04-leadership-protocol.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T12 -->
<div class="bib-entry" data-doi="" data-index="none" data-search="12 менаџментот и современите практики во организирање и фасилитирање на дводневна планирачка конференција management and contemporary practices in organizing and facilitating a two-day planning conference of an expert team 2018 | конференциски труд | зборник на трудови — актуелни менаџерски практики | pp. 95–100 конференциски труд pdf →" data-title="Менаџментот и современите практики во организирање и фасилитирање на дводневна планирачка конференција" data-type="conference" data-wpa-record="AC-013" data-wpa-title-hash="9cb13bd43b2a8cd4bc364f9e12dafb9172687a003f4510ce30c3f5a0f1791da0" data-year="2018" id="pub-12">
<div class="bib-num">12</div>
<div class="bib-mk">Менаџментот и современите практики во организирање и фасилитирање на дводневна планирачка конференција</div>
<div class="bib-en">Management and Contemporary Practices in Organizing and Facilitating a Two-Day Planning Conference of an Expert Team</div>
<div class="bib-meta">
<strong>2018</strong>  |  Конференциски труд  |  Зборник на трудови — Актуелни менаџерски практики  |  pp. 95–100
      </div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p05-planning-conference.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T13 -->
<div class="bib-entry" data-doi="" data-index="none" data-search="13 единствен државен протокол — потреба и норма за правилно функционирање на државните институции a unified state protocol: necessity and norm for the proper functioning of state institutions 2019 | стручен напис во магазин | штит / shield, no. 67 | pp. 34–35 стручен напис pdf →" data-title="Единствен државен протокол — Потреба и норма за правилно функционирање на државните институции" data-type="scientific" data-wpa-record="AC-014" data-wpa-title-hash="b0e728125b181399ec7a5e715643e624b5712b6d09fe4e3eec5779a2223db94d" data-year="2019" id="pub-13">
<div class="bib-num">13</div>
<div class="bib-mk">Единствен државен протокол — Потреба и норма за правилно функционирање на државните институции</div>
<div class="bib-en">A Unified State Protocol: Necessity and Norm for the Proper Functioning of State Institutions</div>
<div class="bib-meta">
<strong>2019</strong>  |  Стручен напис во магазин  |  ШТИТ / SHIELD, No. 67  |  pp. 34–35
      </div>
<div class="bib-tags"><span class="bib-tag purple">Стручен напис</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p15-edinstven-drzaven-protokol.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T14 -->
<div class="bib-entry" data-doi="" data-index="issn" data-search="14 протокол на министерството за внатрешни работи protocol of the ministry of interior 2019 | научен труд | безбедност / security, lix(1) | pp. 55–68 issn 0351-0220 научен труд pdf →" data-title="Протокол на Министерството за внатрешни работи" data-type="scientific" data-wpa-record="AC-015" data-wpa-title-hash="27e6dc61779d21b121c29e7d86f0479b64ee03ab8fbfee4865720d1765484aa7" data-year="2019" id="pub-14">
<div class="bib-num">14</div>
<div class="bib-mk">Протокол на Министерството за внатрешни работи</div>
<div class="bib-en">Protocol of the Ministry of Interior</div>
<div class="bib-meta">
<strong>2019</strong>  |  Научен труд  |  Безбедност / Security, LIX(1)  |  pp. 55–68<br/>
        ISSN 0351-0220
      </div>
<div class="bib-tags"><span class="bib-tag">Научен труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p02-protocol-mvr.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T15 -->
<div class="bib-entry" data-doi="" data-index="issn" data-search="15 протокол и традиции: e pluribus unum protocol and traditions: e pluribus unum 2019 | научен труд | современа македонска одбрана / contemporary macedonian defence, xix(36) | pp. 93–106 issn 1409-8199 научен труд pdf →" data-title="Протокол и традиции: E pluribus unum" data-type="scientific" data-wpa-record="AC-016" data-wpa-title-hash="619f324c6832d0673ad54d3918a06758b71df9665629589c7f456dffed8e3ca7" data-year="2019" id="pub-15">
<div class="bib-num">15</div>
<div class="bib-mk">Протокол и традиции: E pluribus unum</div>
<div class="bib-en">Protocol and Traditions: E pluribus unum</div>
<div class="bib-meta">
<strong>2019</strong>  |  Научен труд  |  Современа македонска одбрана / Contemporary Macedonian Defence, XIX(36)  |  pp. 93–106<br/>
        ISSN 1409-8199
      </div>
<div class="bib-tags"><span class="bib-tag">Научен труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p09-protocol-traditions.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T16 -->
<div class="bib-entry" data-doi="" data-index="issn ebsco" data-search="16 западно-балканска миграторна рута: предизвик за република северна македонија и безбедноста на урбаните средини west balkans migratory route: challenge for the republic of north macedonia and the security of urban environments 2019 | научен труд | безбедносни дијалози / security dialogues, 10(1–2) | pp. 217–230 issn 1857-7172 | eissn 1857-8055 | ebsco научен труд ebsco pdf →" data-title="Западно-балканска миграторна рута: предизвик за Република Северна Македонија и безбедноста на урбаните средини" data-type="scientific" data-wpa-record="AC-017" data-wpa-title-hash="ce115786c64dd5527bad6b3a265817dacfbd0771fe4e8333c7979d40c2f1eeb1" data-year="2019" id="pub-16">
<div class="bib-num">16</div>
<div class="bib-mk">Западно-балканска миграторна рута: предизвик за Република Северна Македонија и безбедноста на урбаните средини</div>
<div class="bib-en">West Balkans Migratory Route: Challenge for the Republic of North Macedonia and the Security of Urban Environments</div>
<div class="bib-meta">
<strong>2019</strong>  |  Научен труд  |  Безбедносни дијалози / Security Dialogues, 10(1–2)  |  pp. 217–230<br/>
        ISSN 1857-7172  |  eISSN 1857-8055  |  EBSCO
      </div>
<div class="bib-tags"><span class="bib-tag">Научен труд</span><span class="bib-tag green">EBSCO</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p12-west-balkans-migration.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T17 -->
<div class="bib-entry" data-doi="" data-index="issn" data-search="17 (не)намерни грешки во протоколот: прашалник за светската дипломатија (un)intentional mistakes in the field of protocol: a question mark for world diplomacy 2020 | научен труд | безбедност / security, lxi(5) | pp. 56–71 issn 2671-3764 научен труд pdf →" data-title="(Не)намерни грешки во протоколот: Прашалник за светската дипломатија" data-type="scientific" data-wpa-record="AC-018" data-wpa-title-hash="03fb24677ebe184e5654786b9a3940aa01908e5e1c88d25d64213bae1b9793b9" data-year="2020" id="pub-17">
<div class="bib-num">17</div>
<div class="bib-mk">(Не)намерни грешки во протоколот: Прашалник за светската дипломатија</div>
<div class="bib-en">(Un)intentional Mistakes in the Field of Protocol: A Question Mark for World Diplomacy</div>
<div class="bib-meta">
<strong>2020</strong>  |  Научен труд  |  Безбедност / Security, LXI(5)  |  pp. 56–71<br/>
        ISSN 2671-3764
      </div>
<div class="bib-tags"><span class="bib-tag">Научен труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p01-unintentional-mistakes-protocol.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T18 -->
<div class="bib-entry" data-doi="10.47054/RDC212179s" data-index="doi issn" data-search="18 официјална апостолска посета на папата франциско на република северна македонија official apostolic visit of pope francis to republic of north macedonia 2021 | научен труд | religious dialogue and cooperation, ii(2) | pp. 179–188 doi 10.47054/rdc212179s | issn 2671-3594 научен труд doi pdf →" data-title="Официјална апостолска посета на Папата Франциско на Република Северна Македонија" data-type="scientific" data-wpa-record="AC-019" data-wpa-title-hash="ce60726045b48fd11c057d0ca504e0eaac23ed24bc96c4b55a6069a52647e611" data-year="2021" id="pub-18">
<div class="bib-num">18</div>
<div class="bib-mk">Официјална апостолска посета на Папата Франциско на Република Северна Македонија</div>
<div class="bib-en">Official Apostolic Visit of Pope Francis to Republic of North Macedonia</div>
<div class="bib-meta">
<strong>2021</strong>  |  Научен труд  |  Religious Dialogue and Cooperation, II(2)  |  pp. 179–188<br/>
        DOI <a class="bib-link" href="https://doi.org/10.47054/RDC212179s" rel="noopener" target="_blank">10.47054/RDC212179s</a>  |  ISSN 2671-3594
      </div>
<div class="bib-tags"><span class="bib-tag">Научен труд</span><span class="bib-tag green">DOI</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p11-pope-francis-rdc-2021.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T19 -->
<div class="bib-entry" data-doi="10.20544/ICP.3.7.22.P17" data-index="doi" data-search="19 влијанието на протоколот низ призмата на политиката the influence of the protocol through the prism of policy 2022 | конференциски труд | security horizons, iii(7) | pp. 201–208 doi 10.20544/icp.3.7.22.p17 конференциски труд doi pdf →" data-title="Влијанието на протоколот низ призмата на политиката" data-type="conference" data-wpa-record="AC-020" data-wpa-title-hash="fea2ed4b20b6cc33a22a1ff25d14008bb014004819a05db2b79ca4025d279a78" data-year="2022" id="pub-19">
<div class="bib-num">19</div>
<div class="bib-mk">Влијанието на протоколот низ призмата на политиката</div>
<div class="bib-en">The Influence of the Protocol Through the Prism of Policy</div>
<div class="bib-meta">
<strong>2022</strong>  |  Конференциски труд  |  Security Horizons, III(7)  |  pp. 201–208<br/>
        DOI <a class="bib-link" href="https://doi.org/10.20544/ICP.3.7.22.P17" rel="noopener" target="_blank">10.20544/ICP.3.7.22.P17</a>
</div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span><span class="bib-tag green">DOI</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p07-protocol-policy.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T20 -->
<div class="bib-entry" data-doi="" data-index="none" data-search="20 протокол и односи со јавноста: а и ω на добро организирана активност protocol and public relations: a and omega of a well-organized activity 2022 | конференциски труд | international scientific conference | pp. 135–141 конференциски труд pdf →" data-title="Протокол и односи со јавноста: А и Ω на добро организирана активност" data-type="conference" data-wpa-record="AC-021" data-wpa-title-hash="450d3d69801ebea50341965c2f7f2bef9b25fa9b384aa112fc2796194b6d0ae4" data-year="2022" id="pub-20">
<div class="bib-num">20</div>
<div class="bib-mk">Протокол и односи со јавноста: А и Ω на добро организирана активност</div>
<div class="bib-en">Protocol and Public Relations: A and Omega of a Well-Organized Activity</div>
<div class="bib-meta">
<strong>2022</strong>  |  Конференциски труд  |  International Scientific Conference  |  pp. 135–141
      </div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p17-protocol-public-relations.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T21 -->
<div class="bib-entry" data-doi="" data-index="none" data-search="21 аспектите на дипломатскиот протокол низ призмата на руско-украинскиот конфликт the aspects of the diplomatic protocol through the prism of the russo-ukrainian conflict 2022 | конференциски труд | international conference on security and crisis management | pp. 317–324 конференциски труд pdf →" data-title="Аспектите на дипломатскиот протокол низ призмата на руско-украинскиот конфликт" data-type="conference" data-wpa-record="AC-022" data-wpa-title-hash="e11adb4a7be15078e12869692aa2b908eafea5d8ba2ecd06abd1210c34d5c286" data-year="2022" id="pub-21">
<div class="bib-num">21</div>
<div class="bib-mk">Аспектите на дипломатскиот протокол низ призмата на руско-украинскиот конфликт</div>
<div class="bib-en">The Aspects of the Diplomatic Protocol Through the Prism of the Russo-Ukrainian Conflict</div>
<div class="bib-meta">
<strong>2022</strong>  |  Конференциски труд  |  International Conference on Security and Crisis Management  |  pp. 317–324
      </div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p10-protocol-russo-ukraine.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T22 -->
<div class="bib-entry" data-doi="" data-index="issn ebsco" data-search="22 corona virus handling — namaste corona virus handling — namaste 2022 | научен труд | безбедносни дијалози / security dialogues, 13(1) | pp. 155–164 issn 1857-7172 | eissn 1857-8055 | ebsco научен труд ebsco pdf →" data-title="Corona Virus Handling — Namaste" data-type="scientific" data-wpa-record="AC-023" data-wpa-title-hash="7d1570f92322e8479deee47d6d9321cb10dab790735f203756b0db141db1164b" data-year="2022" id="pub-22">
<div class="bib-num">22</div>
<div class="bib-mk">Corona Virus Handling — Namaste</div>
<div class="bib-en">Corona Virus Handling — Namaste</div>
<div class="bib-meta">
<strong>2022</strong>  |  Научен труд  |  Безбедносни дијалози / Security Dialogues, 13(1)  |  pp. 155–164<br/>
        ISSN 1857-7172  |  eISSN 1857-8055  |  EBSCO
      </div>
<div class="bib-tags"><span class="bib-tag">Научен труд</span><span class="bib-tag green">EBSCO</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p14-corona-namaste-full.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T23 -->
<div class="bib-entry" data-doi="10.47054/SD23141213s" data-index="doi issn ebsco" data-search="23 протокол и лична безбедност: корелација, координација и соработка за максимален ефект protocol and personal security: correlation, coordination and cooperation for maximum effect 2023 | научен труд | безбедносни дијалози / security dialogues, 14(1) | pp. 213–223 issn 1857-7172 | eissn 1857-8055 | doi 10.47054/sd23141213s | ebsco научен труд doi ebsco pdf →" data-title="Протокол и лична безбедност: корелација, координација и соработка за максимален ефект" data-type="scientific" data-wpa-record="AC-024" data-wpa-title-hash="ff969a113c33059787a4cd979e73a8d6d4e5f0f2d1f19393d450e45f742d49a5" data-year="2023" id="pub-23">
<div class="bib-num">23</div>
<div class="bib-mk">Протокол и лична безбедност: корелација, координација и соработка за максимален ефект</div>
<div class="bib-en">Protocol and Personal Security: Correlation, Coordination and Cooperation for Maximum Effect</div>
<div class="bib-meta">
<strong>2023</strong>  |  Научен труд  |  Безбедносни дијалози / Security Dialogues, 14(1)  |  pp. 213–223<br/>
        ISSN 1857-7172  |  eISSN 1857-8055  |  DOI <a class="bib-link" href="https://doi.org/10.47054/SD23141213s" rel="noopener" target="_blank">10.47054/SD23141213s</a>  |  EBSCO
      </div>
<div class="bib-tags"><span class="bib-tag">Научен труд</span><span class="bib-tag green">DOI</span><span class="bib-tag green">EBSCO</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p06-protocol-security.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T24 — IMCSM26 (2026) -->
<div class="bib-entry" data-doi="10.5937/IMCSM26144S" data-index="doi" data-search="24 дигитален протокол во ерата на вештачката интелигенција: трансформација, предизвици и стратешки препораки за управување во јавниот сектор digital protocol in the age of artificial intelligence: transformation, challenges and strategic recommendations for public sector management 2026 | конференциски труд (research article) | xxii international may conference on strategic management — imcsm26, belgrade, republic of serbia | volume xxii, issue (1) (2026), pp. 144–150 doi 10.5937/imcsm26144s orcid: 0009-0008-3219-394x конференциски труд doi 2026 pdf →" data-title="Дигитален протокол во ерата на вештачката интелигенција: трансформација, предизвици и стратешки препораки за управување во јавниот сектор" data-type="conference" data-wpa-record="AC-025" data-wpa-title-hash="2190699dd7383bfea1ec77d2e4d1042b18b5ecef6a6a340e53369ab99c687bb6" data-year="2026" id="pub-24">
<div class="bib-num">24</div>
<div class="bib-mk">Дигитален протокол во ерата на вештачката интелигенција: трансформација, предизвици и стратешки препораки за управување во јавниот сектор</div>
<div class="bib-en">Digital Protocol in the Age of Artificial Intelligence: Transformation, Challenges and Strategic Recommendations for Public Sector Management</div>
<div class="bib-meta">
<strong>2026</strong>  |  Конференциски труд (Research Article)  |  XXII International May Conference on Strategic Management — IMCSM26, Belgrade, Republic of Serbia  |  Volume XXII, Issue (1) (2026), pp. 144–150<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5937/IMCSM26144S" rel="noopener" target="_blank">10.5937/IMCSM26144S</a>  |  ORCID: <a class="bib-link" href="https://orcid.org/0009-0008-3219-394X" rel="noopener" target="_blank">0009-0008-3219-394X</a>
</div>
<div class="bib-tags"><span class="bib-tag blue">Конференциски труд</span><span class="bib-tag green">DOI</span><span class="bib-tag green">2026</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p18-digital-protocol-ai-public-sector.pdf" rel="noopener" target="_blank">PDF →</a>
<a class="bib-link-btn" href="https://doi.org/10.5937/IMCSM26144S" rel="noopener" target="_blank">DOI →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- T25 — ШТИТ бр.200 (2026) -->
<div class="bib-entry" data-doi="" data-index="issn" data-search="25 воен протокол, одбранбена дипломатија и воена дипломатија — три лица на еден систем military protocol, defence diplomacy and military diplomacy — three faces of one system 2026 | стручен прилог | штит — магазин на министерството за одбрана на република северна македонија, број 200 (јуни 2026) | стр. 20–21 issn 1857-6710 стручен прилог 2026 pdf →" data-title="Воен протокол, одбранбена дипломатија и воена дипломатија — Три лица на еден систем" data-type="scientific" data-wpa-record="AC-026" data-wpa-title-hash="6d9d0583fa9543c84295a3ecc698762027a9f5d8b46b8336e059c887cb5070ff" data-year="2026" id="pub-25">
<div class="bib-num">25</div>
<div class="bib-mk">Воен протокол, одбранбена дипломатија и воена дипломатија — Три лица на еден систем</div>
<div class="bib-en">Military Protocol, Defence Diplomacy and Military Diplomacy — Three Faces of One System</div>
<div class="bib-meta">
<strong>2026</strong>  |  Стручен прилог  |  ШТИТ — Магазин на Министерството за одбрана на Република Северна Македонија, број 200 (јуни 2026)  |  стр. 20–21<br/>
        ISSN 1857-6710
      </div>
<div class="bib-tags"><span class="bib-tag blue">Стручен прилог</span><span class="bib-tag green">2026</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://worldprotocolacademy.mk/papers/p19-military-protocol-defence-diplomacy-military-diplomacy.pdf" rel="noopener" target="_blank">PDF →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<div class="bib-note" data-wpa-canonical-metrics="20260826" style="color:rgba(255,255,255,.82)"><strong>Current canonical metrics · generated from bibliography-public.json:</strong> [[WPA:academic]] academic publications ([[WPA:books]] monographs/handbooks + [[WPA:dissertation]] doctoral dissertation + [[WPA:papers]] papers/contributions). Separate WPA Zenodo corpus: [[WPA:wp]] Working Papers + [[WPA:pn]] Protocol Notes + [[WPA:sr]] Global Strategic Plan = [[WPA:total]] records.</div>
<!-- ===== Section IV: WPA Working Papers · Zenodo DOI записи ===== -->
<!-- Separate category · Author-Reviewed Final Releases · NOT counted among the academic publications above -->
<!-- DOI links use canonical https://doi.org/ format. A temporary DOI-resolver redirect error is an external service issue, not a malformed link. -->
<div class="bib-entry" data-doi="10.5281/zenodo.22305077" data-index="doi issn" data-search="Знамето не е декорација: погрешното истакнување на знамето како протоколарна повреда и неуспех во безбедносната комуникација The Flag Is Not Decoration: Wrong Flag Display as a Protocol Breach and Security Communication Failure Security Horizons 2026 10.5281/zenodo.22305077" data-title="The Flag Is Not Decoration: Wrong Flag Display as a Protocol Breach and Security Communication Failure" data-type="scientific" data-wpa-record="AC-027" data-wpa-title-hash="bddd4d8db2b6580f6163817fbc02747803a41f688e313c703dbbefd9a49a50f2" data-year="2026" id="pub-27"><div class="bib-num">27</div><div class="bib-mk">Знамето не е декорација: погрешното истакнување на знамето како протоколарна повреда и неуспех во безбедносната комуникација</div><div class="bib-en">The Flag Is Not Decoration: Wrong Flag Display as a Protocol Breach and Security Communication Failure</div><div class="bib-meta"><strong>2026</strong> | Security Horizons, XI(3), pp. 177–194 | ISSN 2671-3624<br/>DOI <a href="https://doi.org/10.5281/zenodo.22305077">10.5281/zenodo.22305077</a></div><div class="bib-tags"><span class="bib-tag blue">Scientific paper</span><span class="bib-tag green">DOI</span></div><div class="bib-links"><a class="bib-link-btn" href="/papers/p20-the-flag-is-not-decoration-security-horizons-2026.pdf">PDF →</a><a class="bib-link-btn" href="/scholar/p20.html">Scholar record →</a><a class="bib-link-btn" href="/scholar/p20.bib">BibTeX →</a><a class="bib-link-btn" href="/scholar/p20.ris">RIS →</a></div><p>Smiljanov, S. (2026). The Flag Is Not Decoration: Wrong Flag Display as a Protocol Breach and Security Communication Failure. Security Horizons, XI(3), 177–194. https://doi.org/10.5281/zenodo.22305077</p></div>
<div class="bib-entry" data-apa="Smiljanov, S. (2026). Институционалниот протокол и дипломатската симболика: од СФРЈ до постмодерната македонска дипломатска практика [Institutional protocol and diplomatic symbolism: From SFRY to postmodern Macedonian diplomatic practice]. Безбедност / Security, LXVII(11), 170–178." data-doi="" data-index="issn" data-search="Институционалниот протокол и дипломатската симболика: од СФРЈ до постмодерната македонска дипломатска практика Institutional Protocol and Diplomatic Symbolism: From SFRY to Postmodern Macedonian Diplomatic Practice Безбедност Security 2026 2671-3764 protocol thread протоколарна нишка" data-title="Институционалниот протокол и дипломатската симболика: од СФРЈ до постмодерната македонска дипломатска практика" data-type="scientific" data-wpa-record="AC-028" data-wpa-title-hash="d13a10988e104d61f81f7046d39e21e836e8bc098036f0d067afc361aa288c29" data-year="2026" id="pub-28"><div class="bib-num">28</div><div class="bib-mk">Институционалниот протокол и дипломатската симболика: од СФРЈ до постмодерната македонска дипломатска практика</div><div class="bib-en">Descriptive English translation: Institutional Protocol and Diplomatic Symbolism: From SFRY to Postmodern Macedonian Diplomatic Practice</div><div class="bib-meta"><strong>2026</strong> | Безбедност / Security, LXVII(11), pp. 170–178 | ISSN 2671-3764<br>UDK 341.75(497.7)“1944/2026” · UDK 341.7:327(497.7)“1944/2026”</br></div><div class="bib-tags"><span class="bib-tag blue">Scientific paper</span><span class="bib-tag">2026</span></div><div aria-label="Publication 28 available formats" class="bib-links" role="group"><a class="bib-link-btn" href="/papers/p21-institucionalniot-protokol-diplomatskata-simbolika-bezbednost-2026.pdf" rel="noopener" target="_blank" title="Целосен труд, девет оригинални страници, 170–178">📄 PDF · целосен труд</a><a class="bib-link-btn" href="/scholar/p21.html">🌐 Scholar HTML</a><a class="bib-link-btn" download="" href="/scholar/p21.txt">📝 TXT</a><a class="bib-link-btn" download="" href="/scholar/p21.bib">📚 BibTeX</a><a class="bib-link-btn" download="" href="/scholar/p21.ris">🗂 RIS</a><a class="bib-link-btn" href="https://mvr.gov.mk/mk-MK/odnosi-so-javnost/spisanie" rel="noopener" target="_blank">🏛 Издавач · списание</a></div><p class="bib-apa7"><strong>APA 7:</strong> Smiljanov, S. (2026). Институционалниот протокол и дипломатската симболика: од СФРЈ до постмодерната македонска дипломатска практика [Institutional protocol and diplomatic symbolism: From SFRY to postmodern Macedonian diplomatic practice]. <em>Безбедност / Security, LXVII</em>(11), 170–178.</p><div class="bib-entry-tools"><button class="bib-mini-btn cite-btn" type="button">📋 Copy APA 7</button><button class="bib-mini-btn link-btn" type="button">🔗 Copy link</button><span aria-live="polite" class="bib-copy-status"></span></div><p class="bib-rights-note">PDF: 14-page journal excerpt containing front/back covers, publisher information, contents and the author’s complete nine-page article (170–178), without other articles. The author confirmed coverage of this excerpt under the journal secretary’s written permission dated 18 November 2026. Publisher’s rights are reserved; this is not a Creative Commons licence.</p></div>
<div class="bib-entry" data-apa="Smiljanov, S. (2026). Defence diplomacy models of the five permanent members of the UN Security Council through the prism of protocol: A comparative analysis. In N. Komazec &amp; M. Mladenovic (Eds.), Proceedings of the 12th International Scientific-Professional Conference Security and Crisis Management – Theory and Practice (SeCMan), 12th International Forum Safety for the Future 2026 (pp. 99–106). Regional Association for Security and Crisis Management (RASEC); S4 GLOSEC Global Security Ltd. https://doi.org/10.70995/conf2026.08" data-doi="10.70995/conf2026.08" data-index="doi isbn scholar conference" data-search="модели на одбранбената дипломатија на петте постојани членки на советот за безбедност на он низ призмата на протоколот: компаративна анализа defence diplomacy models of the five permanent members of the un security council through the prism of protocol: a comparative analysis secman 2026 rasec belgrade defence diplomacy protocol 10.70995/conf2026.08 isbn 978-86-80698-17-5" data-title="Defence Diplomacy Models of the Five Permanent Members of the UN Security Council Through the Prism of Protocol: A Comparative Analysis" data-type="conference" data-wpa-record="AC-029" data-wpa-title-hash="9b474a75c2faf76783c2dbb304816249964ff801c9821f51f997b7cc40f46a17" data-year="2026" id="pub-29"><div class="bib-num">29</div><div class="bib-mk">Модели на одбранбената дипломатија на петте постојани членки на Советот за безбедност на ОН низ призмата на протоколот: компаративна анализа</div><div class="bib-en">Defence Diplomacy Models of the Five Permanent Members of the UN Security Council Through the Prism of Protocol: A Comparative Analysis</div><div class="bib-meta"><strong>2026</strong> | SeCMan 2026, Belgrade, pp. 99–106 | ISBN 978-86-80698-17-5 (proceedings) | DOI 10.70995/conf2026.08</div><div class="bib-tags"><span class="bib-tag blue">Conference paper · Review paper</span><span class="bib-tag">2026</span></div><div aria-label="Publication 29 available formats" class="bib-links" role="group"><a class="bib-link-btn" href="https://en.bekmen.rs/wp-content/uploads/2026/12/ZBORNIK-2026.pdf" rel="noopener noreferrer" target="_blank">PDF · Зборник на издавачот (стр. 99–106)</a><a class="bib-link-btn" href="/scholar/p22.html">Scholar HTML</a><a class="bib-link-btn" download="" href="/scholar/p22.txt">TXT</a><a class="bib-link-btn" download="" href="/scholar/p22.bib">BibTeX</a><a class="bib-link-btn" download="" href="/scholar/p22.ris">RIS</a><a class="bib-link-btn" href="https://doi.org/10.70995/conf2026.08" rel="noopener" target="_blank">DOI (as printed)</a></div><p class="bib-apa7"><strong>APA 7:</strong> Smiljanov, S. (2026). Defence diplomacy models of the five permanent members of the UN Security Council through the prism of protocol: A comparative analysis. In N. Komazec &amp; M. Mladenovic (Eds.), Proceedings of the 12th International Scientific-Professional Conference Security and Crisis Management – Theory and Practice (SeCMan), 12th International Forum Safety for the Future 2026 (pp. 99–106). Regional Association for Security and Crisis Management (RASEC); S4 GLOSEC Global Security Ltd. https://doi.org/10.70995/conf2026.08</p><div class="bib-entry-tools"><button class="bib-mini-btn cite-btn" type="button">Copy APA 7</button><button class="bib-mini-btn link-btn" type="button">Copy link</button><span aria-live="polite" class="bib-copy-status"></span></div><p class="bib-rights-note">PDF: надворешен линк до целиот зборник на издавачот, доставен од авторот; независната достапност не е потврдена. Publisher-hosted proceedings link supplied by the author; independent access not yet verified. WPA does not republish the PDF. DOI resolution and permission to republish remain unverified. Macedonian title is a descriptive translation.</p></div>
<h2 class="part-heading" id="zenodo-working-papers">IV. WPA Working Papers · Zenodo DOI Records</h2>
<div style="margin-bottom:20px;padding:12px 16px;background:rgba(201,168,76,.08);border-left:3px solid var(--gold);border-radius:0 var(--r2) var(--r2) 0;font-size:13px;color:var(--muted);line-height:1.65">
      Следните [[WPA:wp]] working papers се јавно достапни како поединечни Zenodo записи со трајни DOI идентификатори. Тие се издадени како <strong style="color:var(--text)">WPA Working Papers / Author-Reviewed Final Releases</strong> и <strong style="color:var(--text)">не се претставени како формални рецензирани журнални трудови</strong>. Се наведуваат како посебна категорија и не се вклучени во бројката од [[WPA:academic]] академски публикации погоре.  |  <a class="bib-link" href="https://worldprotocolacademy.mk/working-papers/" rel="noopener" target="_blank">Целосен Working Papers DOI индекс →</a>
</div>
<div style="margin-bottom:20px;padding:12px 16px;background:rgba(31,111,120,.07);border-left:3px solid #1f6f78;border-radius:0 var(--r2) var(--r2) 0;font-size:12.5px;color:var(--muted);line-height:1.65">
<strong style="color:var(--text)">Терминолошка напомена · Index terminology:</strong> WPA користи два поврзани, но различни индекси. <strong style="color:var(--text)">PSPI</strong> (WPA Protocol Soft Power Index) е општата протоколометриска рамка применувана низ корпусот за државни посети (на пр. WP-005, WP-007, WP-008, WP-012). <strong style="color:var(--text)">V-PSPI</strong> (Vatican Protocol Symbolic Presence Index) е специфичната, <em>предложена и експлораторна</em> варијанта воведена во WP-011 за ватиканскиот контекст. Двата се концептуални WPA аналитички алатки и не се претставени како статистички валидирани.
</div>
<!-- ===== Zenodo Working Papers · Visual Summary ===== -->
<section aria-labelledby="zenodo-graph-title" class="zenodo-graph">
<h3 id="zenodo-graph-title">Визуелен преглед на WPA Working Papers на Zenodo</h3>
<div class="zenodo-sub">Zenodo Working Papers · Visual Summary</div>
<div class="zenodo-stats">
<div class="zenodo-stat">
<strong>[[WPA:wp]]</strong>
<span>Zenodo DOI записи</span>
</div>
<div class="zenodo-stat">
<strong>[[WPA:wpRange]]</strong>
<span>WPA Working Papers Series</span>
</div>
<div class="zenodo-stat">
<strong>[[WPA:wpCoverage]]</strong>
<span>DOI coverage</span>
</div>
<div class="zenodo-stat">
<strong>Посебна категорија</strong>
<span>Не се бројат во [[WPA:academic]] академски публикации</span>
</div>
</div>
<div class="zenodo-bars">
<div class="zenodo-bars-title">Историски тематски пресек / Historical thematic snapshot (non-exhaustive; not a current census)</div>
<div aria-label="Distribution of WPA Working Papers by type" class="zenodo-bar-segmented">
<div class="zenodo-seg seg-thematic" style="width:15.38%" title="Thematic Working Papers: 2">2</div>
<div class="zenodo-seg seg-china" style="width:30.77%" title="China / PRC Protocol Case-Study Corpus: 4">4</div>
<div class="zenodo-seg seg-ceremonial" style="width:7.69%" title="Ceremonial Diplomacy Case Study: 1">1</div>
<div class="zenodo-seg seg-regional" style="width:7.69%" title="Regional Summit / Enlargement Protocol Case Study: 1">1</div>
<div class="zenodo-seg seg-dprk" style="width:7.69%" title="DPRK / PRC Protocol and Visual Statecraft Case Study: 1">1</div>
<div class="zenodo-seg seg-bilateral" style="width:7.69%" title="Thematic Bilateral / India-France Case Study: 1">1</div>
<div class="zenodo-seg seg-vatican" style="width:7.69%" title="Vatican / Holy See Protocol Case Study: 1">1</div>
<div class="zenodo-seg seg-nato" style="width:7.69%" title="NATO Summit / Protocolometric Case Study: 1">1</div>
<div class="zenodo-seg seg-regional" data-wpa-wp013-segment="1" style="width:7.69%" title="Official Visit / India–North Macedonia Case Study: 1">1</div>
</div>
<div class="zenodo-legend">
<div class="zenodo-legend-item">
<span class="zenodo-legend-swatch sw-thematic"></span>
<span><strong>Thematic Working Papers · 2</strong><br/><span class="leg-papers">WP-001 Dress Code · WP-002 Plan B / Contingency Protocol</span></span>
</div>
<div class="zenodo-legend-item">
<span class="zenodo-legend-swatch sw-china"></span>
<span><strong>China / PRC Protocol Case-Study Corpus · 4</strong><br/><span class="leg-papers">WP-003 Beijing Summit 2026 · WP-004 Trump vs Putin · WP-005 Aleksandar Vučić state visit / PSPI · WP-007 Beijing Convergence</span></span>
</div>
<div class="zenodo-legend-item">
<span class="zenodo-legend-swatch sw-ceremonial"></span>
<span><strong>Ceremonial Diplomacy &amp; Soft Power Case Study · 1</strong><br/><span class="leg-papers">WP-006 King Charles III state visit to USA</span></span>
</div>
<div class="zenodo-legend-item">
<span class="zenodo-legend-swatch sw-regional"></span>
<span><strong>Regional Summit / Enlargement Protocol Case Study · 1</strong><br/><span class="leg-papers">WP-008 EU-Western Balkans Summit in Tivat 2026</span></span>
</div>
<div class="zenodo-legend-item">
<span class="zenodo-legend-swatch sw-dprk"></span>
<span><strong>DPRK / PRC Protocol and Visual Statecraft Case Study · 1</strong><br/><span class="leg-papers">WP-009 Pyongyang Reception / Xi Jinping visit to the DPRK</span></span>
</div>
</div>
<div class="zenodo-legend-item">
<span class="zenodo-legend-swatch sw-bilateral"></span>
<span><strong>Thematic Bilateral / India-France Case Study · 1</strong><br/><span class="leg-papers">WP-010 Modi–Macron Nice engagement / Bharat Innovates 2026</span></span>
</div>
<div class="zenodo-legend-item">
<span class="zenodo-legend-swatch sw-vatican"></span>
<span><strong>Vatican / Holy See Protocol Case Study · 1</strong><br/><span class="leg-papers">WP-011 The Vatican Protocol — Sacred Space, Ceremonial Hierarchy &amp; Diplomatic Liturgy</span></span>
</div>
<div class="zenodo-legend-item">
<span class="zenodo-legend-swatch sw-nato"></span>
<span><strong>NATO Summit / Protocolometric Case Study · 1</strong><br/><span class="leg-papers">WP-012 Ankara 2026 — The Sealed Stage / Documentary Sovereignty / PSPI+</span></span>
</div>
<div class="zenodo-legend-item" data-wpa-wp013-category="1">
<span class="zenodo-legend-swatch sw-regional"></span>
<span><strong>Official Visit / India–North Macedonia Case Study · 1</strong><br/><span class="leg-papers">WP-013 Bridges, Not Barriers — President Droupadi Murmu official visit to North Macedonia</span></span>
</div>
<div class="zenodo-doi-line"><strong>DOI coverage: [[WPA:wpCoverage]]</strong> · WP-016 R27 е авторски одобрен, interim evidence snapshot; не е формално рецензиран. DOI coverage is identifier presence, not independent resolution or peer review.</div>
</div>
</section>
<!-- WP-001 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20383554" data-index="doi zenodo" data-search="wp-001 кодекс на облекување — во дипломатскиот, бизнис и воен протокол dress code — in diplomatic, business and military protocol 2026 | thematic working paper | 58 стр. · author-reviewed final release doi 10.5281/zenodo.20383554 working paper zenodo doi" data-title="Кодекс на облекување — во дипломатскиот, бизнис и воен протокол" data-type="working-paper" data-wpa-record="WP-001" data-wpa-title-hash="334070be8417c4d5d747aa06a5650970e14b072c67c459cda8b14ee3f7255767" data-year="2026" id="wp-001">
<div class="bib-num">WP-001</div>
<div class="bib-mk">Кодекс на облекување — во дипломатскиот, бизнис и воен протокол</div>
<div class="bib-en">Dress Code — In Diplomatic, Business and Military Protocol</div>
<div class="bib-meta">
<strong>2026</strong>  |  Thematic Working Paper  |  58 стр. · Author-Reviewed Final Release<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20383554" rel="noopener" target="_blank">10.5281/zenodo.20383554</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-002 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20385777" data-index="doi zenodo" data-search="wp-002 план б во протоколот — контингенциски процедури во дипломатската пракса plan b in protocol — contingency procedures in diplomatic practice 2026 | thematic working paper | 65 стр. · author-reviewed final release doi 10.5281/zenodo.20385777 working paper zenodo doi" data-title="План Б во протоколот — контингенциски процедури во дипломатската пракса" data-type="working-paper" data-wpa-record="WP-002" data-wpa-title-hash="e4bb2c1c24dfdb807775db1f505e2f5e7575052a4f0a506edad3d5db9ad20cf8" data-year="2026" id="wp-002">
<div class="bib-num">WP-002</div>
<div class="bib-mk">План Б во протоколот — контингенциски процедури во дипломатската пракса</div>
<div class="bib-en">Plan B in Protocol — Contingency Procedures in Diplomatic Practice</div>
<div class="bib-meta">
<strong>2026</strong>  |  Thematic Working Paper  |  65 стр. · Author-Reviewed Final Release<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20385777" rel="noopener" target="_blank">10.5281/zenodo.20385777</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-003 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20386152" data-index="doi zenodo" data-search="wp-003 самит во пекинг 2026 — сеопфатна протоколарна анализа на државната посета на претседателот трамп на нр кина beijing summit 2026 — comprehensive protocol analysis of president trump's state visit to the prc 2026 | flagship case study | 81 стр. · author-reviewed final release doi 10.5281/zenodo.20386152 working paper zenodo doi" data-title="Самит во Пекинг 2026 — сеопфатна протоколарна анализа на државната посета на претседателот Трамп на НР Кина" data-type="working-paper" data-wpa-record="WP-003" data-wpa-title-hash="7103eb1a618683815a22c36cbf60faa17d89b3a21bc9f34c76d9f2768bd46116" data-year="2026" id="wp-003">
<div class="bib-num">WP-003</div>
<div class="bib-mk">Самит во Пекинг 2026 — сеопфатна протоколарна анализа на државната посета на претседателот Трамп на НР Кина</div>
<div class="bib-en">Beijing Summit 2026 — Comprehensive Protocol Analysis of President Trump's State Visit to the PRC</div>
<div class="bib-meta">
<strong>2026</strong>  |  Flagship Case Study  |  81 стр. · Author-Reviewed Final Release<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20386152" rel="noopener" target="_blank">10.5281/zenodo.20386152</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-004 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20386692" data-index="doi zenodo" data-search="wp-004 посетите на кина: трамп vs путин — протоколарно-дипломатска 360° компаративна анализа visits to china: trump vs putin — protocol-diplomatic 360° comparative analysis 2026 | comparative companion paper (to wp-003) | 89 стр. · author-reviewed final release doi 10.5281/zenodo.20386692 working paper zenodo doi" data-title="Посетите на Кина: Трамп vs Путин — протоколарно-дипломатска 360° компаративна анализа" data-type="working-paper" data-wpa-record="WP-004" data-wpa-title-hash="63c9cbafc00a98ad012c02b6b91d7dc0c61f66af6cc46c518428162f7b6f9c36" data-year="2026" id="wp-004">
<div class="bib-num">WP-004</div>
<div class="bib-mk">Посетите на Кина: Трамп vs Путин — протоколарно-дипломатска 360° компаративна анализа</div>
<div class="bib-en">Visits to China: Trump vs Putin — Protocol-Diplomatic 360° Comparative Analysis</div>
<div class="bib-meta">
<strong>2026</strong>  |  Comparative Companion Paper (to WP-003)  |  89 стр. · Author-Reviewed Final Release<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20386692" rel="noopener" target="_blank">10.5281/zenodo.20386692</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-005 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20434477" data-index="doi zenodo" data-search="wp-005 дипломатскиот протокол како инструмент на меѓународната соработка — емпириска протоколарна анализа на државната посета на претседателот александар вучиќ на нр кина (24–28 мај 2026) an empirical protocol analysis of the state visit of president aleksandar vučić to the people's republic of china (24–28 may 2026) 2026 | empirical case study · bilingual mk/en · v1.0 | воведува wpa protocol soft power index (pspi) doi 10.5281/zenodo.20434477 working paper zenodo doi" data-title="Дипломатскиот протокол како инструмент на меѓународната соработка — емпириска протоколарна анализа на државната посета на претседателот Александар Вучиќ на НР Кина (24–28 мај 2026)" data-type="working-paper" data-wpa-record="WP-005" data-wpa-title-hash="7b3a7ed7b1df08964efdf459843e220e9e3930a394abe4c4d0a2aaada0f42c50" data-year="2026" id="wp-005">
<div class="bib-num">WP-005</div>
<div class="bib-mk">Дипломатскиот протокол како инструмент на меѓународната соработка — емпириска протоколарна анализа на државната посета на претседателот Александар Вучиќ на НР Кина (24–28 мај 2026)</div>
<div class="bib-en">An Empirical Protocol Analysis of the State Visit of President Aleksandar Vučić to the People's Republic of China (24–28 May 2026)</div>
<div class="bib-meta">
<strong>2026</strong>  |  Empirical Case Study · Bilingual MK/EN · v1.0  |  воведува WPA Protocol Soft Power Index (PSPI)<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20434477" rel="noopener" target="_blank">10.5281/zenodo.20434477</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-006 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20528224" data-index="doi zenodo" data-search="wp-006 државната посета на кралот чарлс iii на соединетите американски држави — анатомија на церемонијалната дипломатија и меката моќ низ призмата на протоколот the state visit of king charles iii to the united states of america (2026): an anatomy of ceremonial diplomacy and soft power through the prism of protocol 2026 | ceremonial diplomacy case study · bilingual mk/en · v1.3 | 48 стр. · author-reviewed final release doi 10.5281/zenodo.20528224 working paper zenodo doi" data-title="Државната посета на Кралот Чарлс III на Соединетите Американски Држави — анатомија на церемонијалната дипломатија и меката моќ низ призмата на протоколот" data-type="working-paper" data-wpa-record="WP-006" data-wpa-title-hash="9772583bad830d8954f906b4da86ae85ff56edc93e9f8d51c6070f556cb704b8" data-year="2026" id="wp-006">
<div class="bib-num">WP-006</div>
<div class="bib-mk">Државната посета на Кралот Чарлс III на Соединетите Американски Држави — анатомија на церемонијалната дипломатија и меката моќ низ призмата на протоколот</div>
<div class="bib-en">The State Visit of King Charles III to the United States of America (2026): An Anatomy of Ceremonial Diplomacy and Soft Power through the Prism of Protocol</div>
<div class="bib-meta">
<strong>2026</strong>  |  Ceremonial Diplomacy Case Study · Bilingual MK/EN · v1.3  |  48 стр. · Author-Reviewed Final Release<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20528224" rel="noopener" target="_blank">10.5281/zenodo.20528224</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-007 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20597429" data-index="doi zenodo" data-search="wp-007 пекиншка конвергенција: државни и официјални посети на западни лидери на народна република кина (2025–2026) the beijing convergence: western leaders' state and official visits to the people's republic of china (2025–2026): a protocol analysis through the wpa protocol soft power index 2026 | china / prc protocol case-study corpus · bilingual en/mk · v1.0 | author-reviewed final release doi 10.5281/zenodo.20597429 working paper zenodo doi zenodo record →" data-title="Пекиншка конвергенција: државни и официјални посети на западни лидери на Народна Република Кина (2025–2026)" data-type="working-paper" data-wpa-record="WP-007" data-wpa-title-hash="05b37b92560aac40b91565714470cbf6199a4946df9747f4609d6f8a7c14e6bc" data-year="2026" id="wp-007">
<div class="bib-num">WP-007</div>
<div class="bib-mk">Пекиншка конвергенција: државни и официјални посети на западни лидери на Народна Република Кина (2025–2026)</div>
<div class="bib-en">The Beijing Convergence: Western Leaders' State and Official Visits to the People's Republic of China (2025–2026): A Protocol Analysis through the WPA Protocol Soft Power Index</div>
<div class="bib-meta">
<strong>2026</strong>  |  China / PRC Protocol Case-Study Corpus · Bilingual EN/MK · v1.0  |  Author-Reviewed Final Release<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20597429" rel="noopener" target="_blank">10.5281/zenodo.20597429</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.20597429" rel="noopener" target="_blank">Zenodo record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-008 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20599172" data-index="doi zenodo" data-search="wp-008 самитот еу — западен балкан во тиват, црна гора (5 јуни 2026): протоколарна архитектура на проширувањето, постепената интеграција и регионалната безбедност the eu-western balkans summit in tivat, montenegro (5 june 2026): protocol architecture of enlargement, gradual integration and regional security 2026 | regional summit / enlargement protocol case study · bilingual en/mk · v1.0 | author-reviewed final release doi 10.5281/zenodo.20599172 working paper zenodo doi zenodo record →" data-title="Самитот ЕУ — Западен Балкан во Тиват, Црна Гора (5 јуни 2026): протоколарна архитектура на проширувањето, постепената интеграција и регионалната безбедност" data-type="working-paper" data-wpa-record="WP-008" data-wpa-title-hash="3b81982abac61ce8d3c9778e82cd6904672f45e65a8f1293dfc2338c8927b39f" data-year="2026" id="wp-008">
<div class="bib-num">WP-008</div>
<div class="bib-mk">Самитот ЕУ — Западен Балкан во Тиват, Црна Гора (5 јуни 2026): протоколарна архитектура на проширувањето, постепената интеграција и регионалната безбедност</div>
<div class="bib-en">The EU-Western Balkans Summit in Tivat, Montenegro (5 June 2026): Protocol Architecture of Enlargement, Gradual Integration and Regional Security</div>
<div class="bib-meta">
<strong>2026</strong>  |  Regional Summit / Enlargement Protocol Case Study · Bilingual EN/MK · v1.0  |  Author-Reviewed Final Release<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20599172" rel="noopener" target="_blank">10.5281/zenodo.20599172</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.20599172" rel="noopener" target="_blank">Zenodo record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-009 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20641840" data-index="doi zenodo" data-search="wp-009 приемот во пјонгјанг: протокол, церемонија и визуелна државност во посетата на си џинпинг во днр кореја the pyongyang reception: protocol, ceremony and visual statecraft in xi jinping's visit to the dprk 2026 | dprk / prc protocol and visual statecraft case study · english with macedonian abstract · v1.1 | author-reviewed release concept doi 10.5281/zenodo.20641840 prior v1.0 version doi 10.5281/zenodo.20641841 working paper zenodo doi zenodo record →" data-title="Приемот во Пјонгјанг: протокол, церемонија и визуелна државност во посетата на Си Џинпинг во ДНР Кореја" data-type="working-paper" data-wpa-record="WP-009" data-wpa-title-hash="802d14e573affc186cd1ad260a83124719ede54a1a5843b8fcbb44e313c84fd0" data-year="2026" id="wp-009">
<div class="bib-num">WP-009</div>
<div class="bib-mk">Приемот во Пјонгјанг: протокол, церемонија и визуелна државност во посетата на Си Џинпинг во ДНР Кореја</div>
<div class="bib-en">The Pyongyang Reception: Protocol, Ceremony and Visual Statecraft in Xi Jinping's Visit to the DPRK</div>
<div class="bib-meta">
<strong>2026</strong>  |  DPRK / PRC Protocol and Visual Statecraft Case Study · English with Macedonian abstract · v1.1  |  Author-Reviewed Release<br/>
        Concept DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20641840" rel="noopener" target="_blank">10.5281/zenodo.20641840</a> · latest-version resolver<br/>
<span style="font-size:12px;color:var(--muted)">Prior v1.0 version DOI: 10.5281/zenodo.20641841. The v1.1 version-specific DOI is not asserted here until captured from the live Zenodo record.</span>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.20641840" rel="noopener" target="_blank">Latest Zenodo version →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-010 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20706913" data-index="doi zenodo" data-search="wp-010 протоколарна анатомија на тематска билатерала: моди, макрон и bharat innovates 2026 — ница, 14 јуни 2026 a protocol anatomy of a thematic bilateral: modi, macron and bharat innovates 2026 — nice, 14 june 2026 2026 | india–france strategic partnership case study · english with macedonian abstract · v1.0 | author-reviewed final release doi 10.5281/zenodo.20706913 working paper zenodo doi zenodo record →" data-title="Протоколарна анатомија на тематска билатерала: Моди, Макрон и Bharat Innovates 2026 — Ница, 14 јуни 2026" data-type="working-paper" data-wpa-record="WP-010" data-wpa-title-hash="3f8cf8c1145d7486ae554f53bc3ba259938c6e289e59e035f9776358399e2fab" data-year="2026" id="wp-010">
<div class="bib-num">WP-010</div>
<div class="bib-mk">Протоколарна анатомија на тематска билатерала: Моди, Макрон и Bharat Innovates 2026 — Ница, 14 јуни 2026</div>
<div class="bib-en">A Protocol Anatomy of a Thematic Bilateral: Modi, Macron and Bharat Innovates 2026 — Nice, 14 June 2026</div>
<div class="bib-meta">
<strong>2026</strong>  |  India–France Strategic Partnership Case Study · English with Macedonian abstract · v1.0  |  Author-Reviewed Final Release<br/>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20706913" rel="noopener" target="_blank">10.5281/zenodo.20706913</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.20706913" rel="noopener" target="_blank">Zenodo record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-011 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20800187" data-index="doi zenodo" data-search="wp-011 ватикански протокол: свет простор, церемонијална хиерархија и дипломатска литургија — во папските државни посети и аудиенции the vatican protocol: sacred space, ceremonial hierarchy and diplomatic liturgy in papal state visits and audiences 2026 | vatican / holy see protocol case study · bilingual mk/en · v2.5 final zenodo edition | воведува vatican protocol symbolic presence index (v-pspi) doi 10.5281/zenodo.20800187 working paper zenodo doi v-pspi sacred space zenodo record →" data-title="Ватикански протокол: Свет простор, церемонијална хиерархија и дипломатска литургија — во папските државни посети и аудиенции" data-type="working-paper" data-wpa-record="WP-011" data-wpa-title-hash="c9380609b5ce2afc496f7bc70ca1c76725fb679bb13ea341ff0bbcc073656d6a" data-year="2026" id="wp-011">
<div class="bib-num">WP-011</div>
<div class="bib-mk">Ватикански протокол: Свет простор, церемонијална хиерархија и дипломатска литургија — во папските државни посети и аудиенции</div>
<div class="bib-en">The Vatican Protocol: Sacred Space, Ceremonial Hierarchy and Diplomatic Liturgy in Papal State Visits and Audiences</div>
<div class="bib-meta">
<strong>2026</strong>  |  Vatican / Holy See Protocol Case Study · Bilingual MK/EN · v2.5 Final Zenodo Edition  |  воведува Vatican Protocol Symbolic Presence Index (V-PSPI)<br/>
DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20800187" rel="noopener" target="_blank">10.5281/zenodo.20800187</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span><span class="bib-tag blue">V-PSPI</span><span class="bib-tag">Sacred Space</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.20800187" rel="noopener" target="_blank">Zenodo record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-012 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21299485" data-index="doi zenodo" data-search="wp-012 анкара 2026 запечатената сцена протокол документарен суверенитет вратарство на видливоста 36 самит на нато ankara 2026 the sealed stage protocol documentary sovereignty visibility gatekeeping 36th nato summit 2026 nato summit protocolometric case study bilingual mk/en v2.5 final deposit lock qa audited edition doi 10.5281/zenodo.21299485 working paper zenodo doi evidence ladder pspi host lens sovereignty protocol afterlife north macedonia" data-title="Анкара 2026: Запечатената сцена — протокол, документарен суверенитет и вратарство на видливоста на 36. Самит на НАТО" data-type="working-paper" data-wpa-record="WP-012" data-wpa-title-hash="6aa9773b300d655527c199f6f77d0964b5f354c44e64f161aa9c2288c4d5749d" data-year="2026" id="wp-012">
<div class="bib-num">WP-012</div>
<div class="bib-mk">Анкара 2026: Запечатената сцена — протокол, документарен суверенитет и вратарство на видливоста на 36. Самит на НАТО</div>
<div class="bib-en">Ankara 2026: The Sealed Stage — Protocol, Documentary Sovereignty and Visibility Gatekeeping at the 36th NATO Summit</div>
<div class="bib-meta">
<strong>2026</strong>  |  NATO Summit / Protocolometric Case Study · Bilingual MK/EN · v2.5 Final Deposit Lock / QA-Audited Edition  |  Evidence Ladder+ · PSPI+ · Host Lens Sovereignty · Protocol Afterlife<br/>
DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21299485" rel="noopener" target="_blank">10.5281/zenodo.21299485</a>
</div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span><span class="bib-tag blue">PSPI+</span><span class="bib-tag">Sealed Stage</span></div>
<div class="bib-links">
<a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.21299485" rel="noopener" target="_blank">Zenodo record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WP-013 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21514266" data-index="doi zenodo" data-search="wp-013 мостови наместо бариери bridges not barriers droupadi murmu india north macedonia 2026 doi 10.5281/zenodo.21514266" data-title="Мостови наместо бариери: Протоколна анализа на официјалната посета на претседателката на Република Индија, Друпади Мурму, на Република Северна Македонија" data-type="working-paper" data-wpa-record="WP-013" data-wpa-title-hash="1b5d9387273829e11c306802f5a90e158a09ab0bbc844b8b591378e84555cb9d" data-year="2026" id="wp-013">
<div class="bib-num">WP-013</div>
<div class="bib-mk">Мостови наместо бариери: Протоколна анализа на официјалната посета на претседателката на Република Индија, Друпади Мурму, на Република Северна Македонија</div>
<div class="bib-en">Bridges, Not Barriers: A Protocol Analysis of the Official Visit of the President of the Republic of India, Droupadi Murmu, to the Republic of North Macedonia</div>
<div class="bib-meta"><strong>2026</strong> · WPA Working Paper No. 013 · Version v14 · Bilingual MK/EN · 29 pages<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21514266" rel="noopener" target="_blank">10.5281/zenodo.21514266</a></div>
<div class="bib-tags"><span class="bib-tag purple">Working Paper</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links"><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.21514266" rel="noopener" target="_blank">Zenodo record →</a></div>
</div>
<!-- WP-014 -->
<div class="bib-entry" data-doi="10.5281/zenodo.22749104" data-index="doi zenodo brics protocol-fidelity evidence-provenance" data-search="wp-014 new delhi 2026 brics two-tier stage prospective protocol membership partnership absence protocol fidelity selective permeability status-access decoupling 10.5281/zenodo.22749104" data-title="New Delhi 2026: The Two-Tier Stage? A Prospective Protocol Study of Membership, Partnership and Absence at the 18th BRICS Summit" data-type="working-paper" data-wpa-record="WP-014" data-wpa-title-hash="b788a1786685c3be3d4d5f554b44d1a9d5acaa56e5d0386f36837e1a4fca3528" data-year="2026" id="wp-014">
<div class="bib-num">WP-014</div>
<div class="bib-mk">Њу Делхи 2026: Двостепената сцена? Проспективна протоколарна студија за членството, партнерството и отсуството на 18. Самит на БРИКС</div>
<div class="bib-en">New Delhi 2026: The Two-Tier Stage? A Prospective Protocol Study of Membership, Partnership and Absence at the 18th BRICS Summit</div>
<div class="bib-meta"><strong>2026</strong>  |  WPA Working Paper No. 014 · Version v1.2 · Bilingual MK/EN · 91 pages · Published 14 September 2026 · FINAL LOCK<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.22749104" rel="noopener" target="_blank">10.5281/zenodo.22749104</a></div>
<div class="bib-tags"><span class="bib-tag">Working Paper</span><span class="bib-tag green">Zenodo DOI</span><span class="bib-tag blue">BRICS</span><span class="bib-tag purple">Protocol Fidelity</span><span class="bib-tag">Evidence Provenance</span></div>
<div class="bib-links"><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.22749104" rel="noopener" target="_blank">Zenodo record →</a><a class="bib-link-btn" href="/scholar/wpa-wp-014.html">Scholar record →</a></div>
<div class="bib-entry-tools"><button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button><button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button><span aria-live="polite" class="bib-copy-status"></span></div>
</div>
<!-- WP-015 -->
<div class="bib-entry" data-doi="10.5281/zenodo.22992210" data-index="doi zenodo washington reciprocity threshold honour documentary valediction state visit" data-search="wp-015 washington 2026 returned threshold protocol study reciprocity threshold honour documentary valediction state visit xi jinping united states 10.5281/zenodo.22992210" data-title="Washington 2026: The Returned Threshold? A Protocol Study of Reciprocity, Threshold Honour and Documentary Valediction in the State Visit of President Xi Jinping to the United States" data-type="working-paper" data-wpa-record="WP-015" data-wpa-title-hash="fa42bbe4a4c67fdbb4d21ee7e592280ae5d6bbf85a2f82c02d31575b90d51865" data-year="2026" id="wp-015">
<div class="bib-num">WP-015</div>
<div class="bib-mk">Вашингтон 2026: Вратениот праг? Протоколарна студија за реципроцитетот, почеста на прагот и документарната завршница во државната посета на претседателот Си Џинпинг на Соединетите Американски Држави</div>
<div class="bib-en">Washington 2026: The Returned Threshold? A Protocol Study of Reciprocity, Threshold Honour and Documentary Valediction in the State Visit of President Xi Jinping to the United States</div>
<div class="bib-meta"><strong>2026</strong>  |  WPA Working Paper No. 015 · Version v1.0-E5 · 36 pages · Published 27 September 2026<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.22992210" rel="noopener" target="_blank">10.5281/zenodo.22992210</a> · Concept DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.22992209" rel="noopener" target="_blank">10.5281/zenodo.22992209</a></div>
<div class="bib-tags"><span class="bib-tag">Working Paper</span><span class="bib-tag green">Zenodo DOI</span><span class="bib-tag blue">State Visit</span><span class="bib-tag purple">Reciprocity</span></div>
<div class="bib-links"><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.22992210" rel="noopener" target="_blank">Zenodo record →</a><a class="bib-link-btn" href="/scholar/wpa-wp-015.html">Scholar record →</a></div>
<div class="bib-entry-tools"><button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button><button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button><span aria-live="polite" class="bib-copy-status"></span></div>
</div>
<!-- WP-016 · published 22 November 2026 · separate Zenodo corpus -->
<div class="bib-entry" data-apa="Smiljanov, S. (2026). The visible mandate: Protocol geometry, ceremonial parity and documentary signalling in the Shenzhen encounters, 18–19 November 2026 (WPA Working Paper No. 016, Version R27—Interim Evidence Snapshot). World Protocol Academy. https://doi.org/10.5281/zenodo.24446404" data-doi="10.5281/zenodo.24446404" data-index="doi zenodo scholar working paper 016" data-search="wp-016 видливиот мандат the visible mandate shenzhen protocol geometry ceremonial parity documentary signalling smiljanov 10.5281/zenodo.24446404" data-title="The Visible Mandate: Protocol Geometry, Ceremonial Parity and Documentary Signalling in the Shenzhen Encounters, 18–19 November 2026" data-type="working-paper" data-wpa-record="WP-016" data-wpa-title-hash="1cf1dfa3c19a485c79254c33e7fe7f1b751de27ea38756e3c24810988f14318d" data-year="2026" id="wp-016">
<div class="bib-num">WP-016</div><div class="bib-mk">Видливиот мандат: Протоколарна геометрија, церемонијална рамноправност и документарно сигнализирање при средбите во Шенжен, 18–19 ноември 2026 година</div><div class="bib-en">The Visible Mandate: Protocol Geometry, Ceremonial Parity and Documentary Signalling in the Shenzhen Encounters, 18–19 November 2026</div>
<div class="bib-meta"><strong>2026</strong> · WPA Working Paper No. 016 · R27 — Interim Evidence Snapshot · MK/EN · 22 pages · Published 22 November 2026 · Not peer-reviewed<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.24446404" rel="noopener" target="_blank">10.5281/zenodo.24446404</a> · All-versions DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.24446403" rel="noopener" target="_blank">10.5281/zenodo.24446403</a></div>
<div class="bib-tags"><span class="bib-tag">Working Paper</span><span class="bib-tag green">Zenodo DOI</span><span class="bib-tag blue">Ceremonial Parity</span><span class="bib-tag purple">Documentary Signalling</span><span class="bib-tag">Interim · Not peer-reviewed</span></div>
<div aria-label="WP-016 downloadable formats" class="bib-links wp016-format-links" role="group"><a aria-label="WP-016 PDF on Zenodo" class="bib-link-btn" href="https://zenodo.org/records/24446404/files/WPA_WP016_R27_INTERIM_EVIDENCE_SNAPSHOT_O12_MUSK_PROVENANCE_ALIGNED_2026-11-22.pdf?download=1" rel="noopener" target="_blank">📄 PDF · Zenodo</a><a class="bib-link-btn" href="/scholar/wpa-wp-016.html">🌐 Scholar HTML</a><a class="bib-link-btn" href="/scholar/wpa-wp-016.txt" title="Metadata and APA 7 in TXT">📝 TXT</a><a class="bib-link-btn" download="" href="/scholar/wpa-wp-016.bib">📚 BibTeX</a><a class="bib-link-btn" download="" href="/scholar/wpa-wp-016.ris">🗂 RIS</a><a class="bib-link-btn" href="https://zenodo.org/records/24446404/files/WPA_WP016_R27_PUBLIC_RIGHTS_AND_PROVENANCE_NOTE.txt?download=1" rel="noopener" target="_blank">📃 Rights TXT · Zenodo</a><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.24446404" rel="noopener" target="_blank">🔗 DOI</a></div><p class="bib-apa7" lang="en"><strong>APA 7:</strong> Smiljanov, S. (2026). <em>The visible mandate: Protocol geometry, ceremonial parity and documentary signalling in the Shenzhen encounters, 18–19 November 2026</em> (WPA Working Paper No. 016, Version R27—Interim Evidence Snapshot). World Protocol Academy. <a href="https://doi.org/10.5281/zenodo.24446404">https://doi.org/10.5281/zenodo.24446404</a></p><div class="bib-entry-tools"><button class="bib-mini-btn cite-btn" type="button">📋 Copy APA 7</button><button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button><span aria-live="polite" class="bib-copy-status"></span></div></div>
<!-- Publications in preparation -->
<div style="margin-top:32px;padding:20px 24px;border:1px solid var(--line);border-radius:var(--r2);background:var(--cream2);display:flex;align-items:flex-start;gap:14px">
<div style="flex-shrink:0;margin-top:2px">
<div style="width:32px;height:32px;border-radius:50%;background:var(--navy);display:flex;align-items:center;justify-content:center">
<svg fill="none" height="14" stroke="var(--goldl)" stroke-linecap="round" stroke-width="2" viewbox="0 0 24 24" width="14"><circle cx="12" cy="12" r="10"></circle><line x1="12" x2="12" y1="8" y2="12"></line><line x1="12" x2="12.01" y1="16" y2="16"></line></svg>
</div>
</div>
<div>
<div style="font-size:10.5px;font-weight:700;text-transform:uppercase;letter-spacing:.8px;color:var(--goldd);font-family:var(--fb);margin-bottom:6px">Публикации во подготовка</div>
<p style="font-size:14px;color:var(--muted);line-height:1.7">Наведените [[WPA:wp]] WPA Working Papers (Zenodo) се веќе објавени и наведени во дел IV погоре. Во рамките на WPA во подготовка се уште дополнителни книги и научни трудови, кои ќе бидат вклучени во официјалната библиографија по нивното финализирање и објавување.</p>
</div>
</div>
<!-- ═══════════════════════════════════════════
         V. WPA PROTOCOL NOTES SERIES · Zenodo DOI
         (distinct WPA series — NOT merged into Working Papers)
         ═══════════════════════════════════════════ -->
<h2 class="part-heading" id="protocol-notes">V. WPA Protocol Notes Series · Zenodo DOI Records</h2>
<div style="margin-bottom:20px;padding:12px 16px;background:rgba(201,168,76,.08);border-left:3px solid var(--gold);border-radius:0 var(--r2) var(--r2) 0;font-size:13px;color:var(--muted);line-height:1.65">
      WPA Protocol Notes се кратки, применети протоколометриски записи посветени на конкретни дипломатски настани. Тие сочинуваат <strong style="color:var(--text)">посебна WPA серија</strong>, одделна од WPA Working Papers, издадени како Author-Reviewed Final Releases со трајни Zenodo DOI идентификатори, и не се вклучени во бројката од [[WPA:academic]] академски публикации погоре.  |  <a class="bib-link" href="https://worldprotocolacademy.mk/protocol-notes/" rel="noopener" target="_blank">Protocol Notes индекс →</a>
</div>
<!-- WPA-PN-001 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20727210" data-index="doi zenodo" data-search="wpa-pn-001 протоколарна белешка: 52. самит на групата г7 — евијан ле бен, француска република, 15–17 јуни 2026 protocol note: 52nd g7 leaders' summit — évian-les-bains, french republic, 15–17 june 2026 2026 | wpa protocol note no. 001 · applied protocolometry record · bilingual en/mk · v1.4 | author-reviewed final release doi 10.5281/zenodo.20727210 citation: smiljanov, s. (2026). protocol note: 52nd g7 leaders' summit — évian-les-bains, french republic, 15–17 june 2026 (wpa protocol note no. 001, version 1.4). world protocol academy. https://doi.org/10.5281/zenodo.20727210 protocol note zenodo doi protocolometry g7 summit visual statecraft protocol note page → · scholar record → · zenodo record →" data-title="Протоколарна белешка: 52. Самит на Групата Г7 — Евијан ле Бен, Француска Република, 15–17 јуни 2026" data-type="protocol-note" data-wpa-record="PN-001" data-wpa-title-hash="cf8793b487d28fd013838083ebb47d98abce9b5a91452a59334684be3aa48729" data-year="2026" id="pn-001">
<div class="bib-num">WPA-PN-001</div>
<div class="bib-mk">Протоколарна белешка: 52. Самит на Групата Г7 — Евијан ле Бен, Француска Република, 15–17 јуни 2026</div>
<div class="bib-en">Protocol Note: 52nd G7 Leaders' Summit — Évian-les-Bains, French Republic, 15–17 June 2026</div>
<div class="bib-meta">
<strong>2026</strong>  |  WPA Protocol Note No. 001 · Applied Protocolometry Record · Bilingual EN/MK · v1.4  |  Author-Reviewed Final Release<br>
        DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20727210" rel="noopener" target="_blank">10.5281/zenodo.20727210</a>
</br></div>
<div class="bib-meta" style="margin-top:8px">
<strong>Citation:</strong> Smiljanov, S. (2026). <em>Protocol Note: 52nd G7 Leaders' Summit — Évian-les-Bains, French Republic, 15–17 June 2026</em> (WPA Protocol Note No. 001, Version 1.4). World Protocol Academy. <a class="bib-link" href="https://doi.org/10.5281/zenodo.20727210" rel="noopener" target="_blank">https://doi.org/10.5281/zenodo.20727210</a>
</div>
<div class="bib-tags">
<span class="bib-tag">Protocol Note</span>
<span class="bib-tag green">Zenodo DOI</span>
<span class="bib-tag blue">Protocolometry</span>
<span class="bib-tag purple">G7 Summit</span>
<span class="bib-tag">Visual Statecraft</span>
</div>
<div class="bib-links" style="margin-top:8px">
<a class="bib-link" href="https://worldprotocolacademy.mk/scholar/wpa-pn-001.html" rel="noopener" target="_blank">Scholar record →</a>  · 
        <a class="bib-link" href="https://worldprotocolacademy.mk/scholar/wpa-pn-001.html" rel="noopener" target="_blank">Scholar record →</a>  · 
        <a class="bib-link" href="https://doi.org/10.5281/zenodo.20727210" rel="noopener" target="_blank">Zenodo record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WPA-PN-002 -->
<div class="bib-entry" data-doi="10.5281/zenodo.20777938" data-index="doi zenodo" data-search="wpa-pn-002 негативен јавен дипломатски регистар и дигитален протоколарно-дипломатски демарш — спорот трамп–мелони по 52. самит на г7, евијан ле бен, 15–17 јуни 2026 negative public diplomatic register and digital protocol-diplomatic demarche — trump–meloni dispute after the 52nd g7 summit, évian-les-bains, 15–17 june 2026 2026 | wpa protocol note no. 002 · applied protocolometry record · bilingual en/mk · v1.3 | author-reviewed final release doi 10.5281/zenodo.20777938 citation: smiljanov, s. (2026). negative public diplomatic register and digital protocol-diplomatic demarche — trump–meloni dispute after the 52nd g7 summit, évian-les-bains, 15–17 june 2026 (wpa protocol note no. 002, version 1.3). world protocol academy. https://doi.org/10.5281/zenodo.20777938 protocol note zenodo doi protocolometry g7 / bilateral digital demarche protocol notes индекс → · zenodo record →" data-title="Негативен јавен дипломатски регистар и дигитален протоколарно-дипломатски демарш — спорот Трамп–Мелони по 52. Самит на Г7, Евијан ле Бен, 15–17 јуни 2026" data-type="protocol-note" data-wpa-record="PN-002" data-wpa-title-hash="0b4dfd60cee817b31b8c4aa62c42c8886f38b9e0fca2fd5dcae21f9438c5e5e0" data-year="2026" id="pn-002">
<div class="bib-num">WPA-PN-002</div>
<div class="bib-mk">Негативен јавен дипломатски регистар и дигитален протоколарно-дипломатски демарш — спорот Трамп–Мелони по 52. Самит на Г7, Евијан ле Бен, 15–17 јуни 2026</div>
<div class="bib-en">Negative Public Diplomatic Register and Digital Protocol-Diplomatic Demarche — Trump–Meloni Dispute after the 52nd G7 Summit, Évian-les-Bains, 15–17 June 2026</div>
<div class="bib-meta">
<strong>2026</strong>  |  WPA Protocol Note No. 002 · Applied Protocolometry Record · Bilingual EN/MK · v1.3  |  Author-Reviewed Final Release<br/>
DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.20777938" rel="noopener" target="_blank">10.5281/zenodo.20777938</a>
</div>
<div class="bib-meta" style="margin-top:8px">
<strong>Citation:</strong> Smiljanov, S. (2026). <em>Negative Public Diplomatic Register and Digital Protocol-Diplomatic Demarche — Trump–Meloni Dispute after the 52nd G7 Summit, Évian-les-Bains, 15–17 June 2026</em> (WPA Protocol Note No. 002, Version 1.3). World Protocol Academy. <a class="bib-link" href="https://doi.org/10.5281/zenodo.20777938" rel="noopener" target="_blank">https://doi.org/10.5281/zenodo.20777938</a>
</div>
<div class="bib-tags">
<span class="bib-tag">Protocol Note</span>
<span class="bib-tag green">Zenodo DOI</span>
<span class="bib-tag blue">Protocolometry</span>
<span class="bib-tag purple">G7 / Bilateral</span>
<span class="bib-tag">Digital Demarche</span>
</div>
<div class="bib-links" style="margin-top:8px">
<a class="bib-link" href="https://worldprotocolacademy.mk/protocol-notes/" rel="noopener" target="_blank">Protocol Notes индекс →</a>  · 
<a class="bib-link" href="https://doi.org/10.5281/zenodo.20777938" rel="noopener" target="_blank">Zenodo record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WPA-PN-003 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21390763" data-index="doi zenodo" data-search="wpa-pn-003 инвалидите 2026 самитот на коалицијата на волонтерите и денот на бастилја les invalides 2026 coalition of the willing summit and bastille day paris 13 14 july 2026 protocol note evidence ladder chrono-binding ceremonial condensation arrival architecture flag geometry north macedonia doi 10.5281/zenodo.21390763" data-title="Инвалидите 2026: Самитот на Коалицијата на волонтерите и Денот на Бастилја, Париз, 13–14 јули 2026" data-type="protocol-note" data-wpa-record="PN-003" data-wpa-title-hash="f6879e4feb7c4516ed09f48a71f5248cb6044b792430fee9bcc420529e10b79a" data-year="2026" id="pn-003">
<div class="bib-num">WPA-PN-003</div>
<div class="bib-mk">Инвалидите 2026: Самитот на Коалицијата на волонтерите и Денот на Бастилја, Париз, 13–14 јули 2026</div>
<div class="bib-en">Les Invalides 2026: The Coalition of the Willing Summit and Bastille Day, Paris, 13–14 July 2026</div>
<div class="bib-meta">
<strong>2026</strong>  |  WPA Protocol Note No. 003 · Bilingual Macedonian–English Interleaved Edition · v1.0 Final Publication-Lock Edition  |  Source-audited and author-approved<br/>
DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21390763" rel="noopener" target="_blank">10.5281/zenodo.21390763</a>
</div>
<div class="bib-meta" style="margin-top:8px">
<strong>Citation:</strong> Smiljanov, S. (2026). <em>WPA-PN-003: Les Invalides 2026 — The Coalition of the Willing Summit and Bastille Day, Paris, 13–14 July 2026</em> (Version 1.0). World Protocol Academy. <a class="bib-link" href="https://doi.org/10.5281/zenodo.21390763" rel="noopener" target="_blank">https://doi.org/10.5281/zenodo.21390763</a>
</div>
<div class="bib-tags">
<span class="bib-tag">Protocol Note</span>
<span class="bib-tag green">Zenodo DOI</span>
<span class="bib-tag blue">Evidence Ladder+</span>
<span class="bib-tag purple">Chrono-Binding</span>
<span class="bib-tag">Ceremonial Condensation</span>
</div>
<div class="bib-links" style="margin-top:8px">
<a class="bib-link" href="https://worldprotocolacademy.mk/protocol-notes/" rel="noopener" target="_blank">Protocol Notes индекс →</a>  · 
<a class="bib-link" href="https://doi.org/10.5281/zenodo.21390763" rel="noopener" target="_blank">Zenodo record →</a>
</div>
<div class="bib-entry-tools">
<button class="bib-mini-btn cite-btn" type="button">Copy APA Citation</button>
<button class="bib-mini-btn link-btn" type="button">Copy Deep Link</button>
<span aria-live="polite" class="bib-copy-status"></span>
</div>
</div>
<!-- WPA-PN-004 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21469146" data-index="doi zenodo" data-search="wpa-pn-004 метлајф 2026: асиметрична церемонијална руптура — суверенитетот на победничкиот кадар на тест metlife 2026: asymmetric ceremonial rupture — the sovereignty of the victory frame under test 2026 10.5281/zenodo.21469146" data-title="МетЛајф 2026: Асиметрична церемонијална руптура — суверенитетот на победничкиот кадар на тест" data-type="protocol-note" data-wpa-record="PN-004" data-wpa-title-hash="d2bf865b09c0da3abb8c24889a0cb522786630e9e22ddefc67e57b2d1047e26c" data-year="2026" id="pn-004">
<div class="bib-num">WPA-PN-004</div>
<div class="bib-mk">МетЛајф 2026: Асиметрична церемонијална руптура — суверенитетот на победничкиот кадар на тест</div><div class="bib-en">MetLife 2026: Asymmetric Ceremonial Rupture — The Sovereignty of the Victory Frame under Test</div>
<div class="bib-meta"><strong>2026</strong> · WPA Protocol Note No. 004 · Version 1.10 · Bilingual MK/EN<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21469146" rel="noopener" target="_blank">10.5281/zenodo.21469146</a></div>
<div class="bib-tags"><span class="bib-tag">Protocol Note</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links"><a class="bib-link-btn" href="/scholar/wpa-pn-004.html">Scholar record →</a><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.21469146" rel="noopener" target="_blank">Zenodo record →</a></div>
</div>
<!-- WPA-PN-005 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21651611" data-index="doi zenodo" data-search="wpa-pn-005 протокол на вештачката интелигенција и државниот суверенитет protocol of artificial intelligence and state sovereignty 2026 10.5281/zenodo.21651611" data-title="Протокол на вештачката интелигенција и државниот суверенитет" data-type="protocol-note" data-wpa-record="PN-005" data-wpa-title-hash="c371311ee28f428208c54ae7b1e086d98c742649a8c87e427782ef0993224e9c" data-year="2026" id="pn-005">
<div class="bib-num">WPA-PN-005</div>
<div class="bib-mk">Протокол на вештачката интелигенција и државниот суверенитет</div><div class="bib-en">Protocol of Artificial Intelligence and State Sovereignty</div>
<div class="bib-meta"><strong>2026</strong> · WPA Protocol Note No. 005 · Version 1.6 · Bilingual MK/EN<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21651611" rel="noopener" target="_blank">10.5281/zenodo.21651611</a></div>
<div class="bib-tags"><span class="bib-tag">Protocol Note</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links"><a class="bib-link-btn" href="/scholar/wpa-pn-005.html">Scholar record →</a><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.21651611" rel="noopener" target="_blank">Zenodo record →</a></div>
</div>
<!-- WPA-PN-006 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21669195" data-index="doi zenodo" data-search="wpa-pn-006 невропротокол 2030: од мисла до дејство neuroprotocol 2030: from thought to action 2026 10.5281/zenodo.21669195" data-title="Невропротокол 2030: Од мисла до дејство" data-type="protocol-note" data-wpa-record="PN-006" data-wpa-title-hash="6604afa81223c50928a90686e9ec3b6e40dbbb99f8d3c9b130f38117047e577f" data-year="2026" id="pn-006">
<div class="bib-num">WPA-PN-006</div>
<div class="bib-mk">Невропротокол 2030: Од мисла до дејство</div><div class="bib-en">Neuroprotocol 2030: From Thought to Action</div>
<div class="bib-meta"><strong>2026</strong> · WPA Protocol Note No. 006 · Version 1.6 · Bilingual MK/EN<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21669195" rel="noopener" target="_blank">10.5281/zenodo.21669195</a></div>
<div class="bib-tags"><span class="bib-tag">Protocol Note</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links"><a class="bib-link-btn" href="/scholar/wpa-pn-006.html">Scholar record →</a><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.21669195" rel="noopener" target="_blank">Zenodo record →</a></div>
</div>
<!-- WPA-PN-007 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21772500" data-index="doi zenodo" data-search="wpa-pn-007 течен протокол и ви-агенти: од статичен код до динамична дипломатија liquid protocol and ai agents: from static code to dynamic diplomacy 2026 10.5281/zenodo.21772500" data-title="Течен протокол и ВИ-агенти: Од статичен код до динамична дипломатија" data-type="protocol-note" data-wpa-record="PN-007" data-wpa-title-hash="0031cb7388c57f1f6def11fc7d45b07c43ed9779dee0f26ebc2e18c3ddb06cc8" data-year="2026" id="pn-007">
<div class="bib-num">WPA-PN-007</div>
<div class="bib-mk">Течен протокол и ВИ-агенти: Од статичен код до динамична дипломатија</div><div class="bib-en">Liquid Protocol and AI Agents: From Static Code to Dynamic Diplomacy</div>
<div class="bib-meta"><strong>2026</strong> · WPA Protocol Note No. 007 · Version v1.9.2 · Bilingual MK/EN · 27 pages<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21772500" rel="noopener" target="_blank">10.5281/zenodo.21772500</a></div>
<div class="bib-tags"><span class="bib-tag">Protocol Note</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links"><a class="bib-link-btn" href="/scholar/wpa-pn-007.html">Scholar record →</a><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.21772500" rel="noopener" target="_blank">Zenodo record →</a></div>
</div>
<!-- WPA-PN-008 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21779849" data-index="doi zenodo" data-search="wpa-pn-008 мултиагентска дипломатија: мандат, доказно потекло и институционална волја во мрежи од ви-агенти multi-agent diplomacy: mandate, provenance and institutional will in networks of ai agents 2026 10.5281/zenodo.21779849" data-title="Мултиагентска дипломатија: Мандат, доказно потекло и институционална волја во мрежи од ВИ-агенти" data-type="protocol-note" data-wpa-record="PN-008" data-wpa-title-hash="2117c63a24527017d0c0bc73ff0dab5e9bed70d7bd99eb7ec647667e9aeffe37" data-year="2026" id="pn-008">
<div class="bib-num">WPA-PN-008</div>
<div class="bib-mk">Мултиагентска дипломатија: Мандат, доказно потекло и институционална волја во мрежи од ВИ-агенти</div><div class="bib-en">Multi-Agent Diplomacy: Mandate, Provenance and Institutional Will in Networks of AI Agents</div>
<div class="bib-meta"><strong>2026</strong> · WPA Protocol Note No. 008 · Version v1.0 · Bilingual MK/EN · 45 pages<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21779849" rel="noopener" target="_blank">10.5281/zenodo.21779849</a></div>
<div class="bib-tags"><span class="bib-tag">Protocol Note</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links"><a class="bib-link-btn" href="/scholar/wpa-pn-008.html">Scholar record →</a><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.21779849" rel="noopener" target="_blank">Zenodo record →</a></div>
</div>
<!-- WPA-PN-009 -->
<div class="bib-entry" data-doi="10.5281/zenodo.21933739" data-index="doi zenodo" data-search="wpa-pn-009 транспарентност на ви и протокол на авторството: водени жигови, доказно потекло, човечка одговорност и актот на еу за вештачка интелигенција по 2 август 2026 ai transparency and the protocol of authorship: watermarking, provenance, human responsibility and the eu ai act after 2 august 2026 2026 10.5281/zenodo.21933739" data-title="Транспарентност на ВИ и протокол на авторството: Водени жигови, доказно потекло, човечка одговорност и Актот на ЕУ за вештачка интелигенција по 2 август 2026" data-type="protocol-note" data-wpa-record="PN-009" data-wpa-title-hash="f728084dbf793ad4224c651514ccf3ad4d63ea5504be08bd3a4d6afd3d7e2c43" data-year="2026" id="pn-009">
<div class="bib-num">WPA-PN-009</div>
<div class="bib-mk">Транспарентност на ВИ и протокол на авторството: Водени жигови, доказно потекло, човечка одговорност и Актот на ЕУ за вештачка интелигенција по 2 август 2026</div><div class="bib-en">AI Transparency and the Protocol of Authorship: Watermarking, Provenance, Human Responsibility and the EU AI Act after 2 August 2026</div>
<div class="bib-meta"><strong>2026</strong> · WPA Protocol Note No. 009 · v1.0 FINAL DOI-LOCKED · Bilingual MK/EN · Author-approved public release · 14 Aug 2026<br/>DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21933739" rel="noopener" target="_blank">10.5281/zenodo.21933739</a></div>
<div class="bib-tags"><span class="bib-tag">Protocol Note</span><span class="bib-tag green">Zenodo DOI</span></div>
<div class="bib-links"><a class="bib-link-btn" href="/scholar/wpa-pn-009.html">Scholar record →</a><a class="bib-link-btn" href="https://doi.org/10.5281/zenodo.21933739" rel="noopener" target="_blank">Zenodo record →</a></div>
</div>
<div class="bib-entry" data-doi="10.5281/zenodo.21675100" data-index="doi zenodo" data-search="wpa global strategic plan 2026 version 1.1 zenodo 21675100" data-title="Светска академија за протокол — Глобален стратешки план 2026" data-type="strategic-report" data-wpa-record="STRATEGIC-2026" data-wpa-title-hash="e4de7b5bf4c50114f3db9076cc8ae42eb360890e814e9e5a41a67cf2d4cc8a6d" data-year="2026" id="wpa-strategic-plan-2026">
<div class="bib-num">WPA Strategic Publication · Version 1.1</div>
<div class="bib-mk">Светска академија за протокол — Глобален стратешки план 2026</div><div class="bib-en">World Protocol Academy — Global Strategic Plan 2026</div>
<div class="bib-meta"><strong>2026</strong> · Strategic Report · Revised and expanded edition · 26 pages · Bilingual MK/EN<br/>Version DOI <a class="bib-link" href="https://doi.org/10.5281/zenodo.21675100" rel="noopener" target="_blank">10.5281/zenodo.21675100</a></div>
<div class="bib-tags"><span class="bib-tag blue">Strategic Report</span><span class="bib-tag green">Zenodo DOI</span></div>
</div>
<!-- ═══════════ VI. WPA RESEARCH PROGRAMME ═══════════ -->
<h2 class="part-heading" id="research-programme">VI. WPA Истражувачка програма · WPA Research Programme</h2>
<div style="margin-bottom:20px;padding:12px 16px;background:rgba(201,168,76,.08);border-left:3px solid var(--gold);border-radius:0 var(--r2) var(--r2) 0;font-size:13px;color:var(--muted);line-height:1.65">
Истражувачката програма на WPA е организирана околу неколку поврзани домени. Секој домен е застапен со веќе објавени трудови наведени погоре; ова мапирање служи само за прегледност и не воведува нови публикации. / The WPA research programme is organised around several connected domains, each represented by works already listed above.
</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:14px;margin-bottom:8px">
<div style="padding:16px 18px;background:var(--cream2);border:1px solid var(--line);border-radius:var(--r2)">
<div style="font-family:var(--fb);font-weight:700;color:var(--navy);font-size:14px;margin-bottom:6px">Протоколометрија · Protocolometry</div>
<div style="font-size:12.5px;color:var(--muted);line-height:1.6">Мерливи протоколарни индикатори, PSPI и V-PSPI, Protocol Impact Assessment.<br/><span style="color:var(--goldd);font-weight:600">WP-005 · WP-007 · WP-008 · WP-011 · WP-012 · PN-001 · PN-002 · PN-003</span></div>
</div>
<div style="padding:16px 18px;background:var(--cream2);border:1px solid var(--line);border-radius:var(--r2)">
<div style="font-family:var(--fb);font-weight:700;color:var(--navy);font-size:14px;margin-bottom:6px">Церемонијална дипломатија · Ceremonial Diplomacy</div>
<div style="font-size:12.5px;color:var(--muted);line-height:1.6">Анатомија на државни посети, церемонијална секвенца, реципроцитет и престиж.<br/><span style="color:var(--goldd);font-weight:600">WP-006 · WP-009 · WP-011 · WP-012 · PN-003</span></div>
</div>
<div style="padding:16px 18px;background:var(--cream2);border:1px solid var(--line);border-radius:var(--r2)">
<div style="font-family:var(--fb);font-weight:700;color:var(--navy);font-size:14px;margin-bottom:6px">Визуелна државност · Visual Statecraft</div>
<div style="font-size:12.5px;color:var(--muted);line-height:1.6">Семиотика на сликата, проксемика, family-photo и медиумска хореографија.<br/><span style="color:var(--goldd);font-weight:600">WP-009 · WP-010 · WP-012 · PN-001 · PN-003</span></div>
</div>
<div style="padding:16px 18px;background:var(--cream2);border:1px solid var(--line);border-radius:var(--r2)">
<div style="font-family:var(--fb);font-weight:700;color:var(--navy);font-size:14px;margin-bottom:6px">Сакрална и религиска дипломатија · Sacred &amp; Religious Protocol</div>
<div style="font-size:12.5px;color:var(--muted);line-height:1.6">Свет простор и свето време, дипломатска литургија, канонска граница.<br/><span style="color:var(--goldd);font-weight:600">WP-011</span></div>
</div>
<div style="padding:16px 18px;background:var(--cream2);border:1px solid var(--line);border-radius:var(--r2)">
<div style="font-family:var(--fb);font-weight:700;color:var(--navy);font-size:14px;margin-bottom:6px">Компаративна анализа на државни посети · Comparative State-Visit Analysis</div>
<div style="font-size:12.5px;color:var(--muted);line-height:1.6">Споредбени и 360° формати, China / PRC корпус, билатерали.<br/><span style="color:var(--goldd);font-weight:600">WP-003 · WP-004 · WP-007 · WP-010</span></div>
</div>
<div style="padding:16px 18px;background:var(--cream2);border:1px solid var(--line);border-radius:var(--r2)">
<div style="font-family:var(--fb);font-weight:700;color:var(--navy);font-size:14px;margin-bottom:6px">Протоколарна теорија и пракса · Protocol Theory &amp; Practice</div>
<div style="font-size:12.5px;color:var(--muted);line-height:1.6">Дрес-код, контингенциски протокол (Plan B), институционална симболика.<br/><span style="color:var(--goldd);font-weight:600">WP-001 · WP-002</span></div>
</div>
<div style="padding:16px 18px;background:var(--cream2);border:1px solid var(--line);border-radius:var(--r2)">
<div style="font-family:var(--fb);font-weight:700;color:var(--navy);font-size:14px;margin-bottom:6px">Дигитален протокол и управување со ВИ · Digital Protocol &amp; AI Governance</div>
<div style="font-size:12.5px;color:var(--muted);line-height:1.6">Истражување на дигиталниот протокол, управувањето со вештачка интелигенција, дигиталната трансформација на јавниот сектор и иднината на протоколарните системи.<br/><span style="color:var(--goldd);font-weight:600">Digital Era (2023) · IMCSM26 (2026)</span></div>
</div>
</div>
<!-- ═══════════ VII. ACADEMIC PROFILES AND IDENTIFIERS ═══════════ -->
<h2 class="part-heading" id="academic-profiles">VII. Академски профили и истражувачки идентификатори · Academic Profiles and Research Identifiers</h2>
<div class="bib-profile" data-doi="" data-index="zenodo" data-search="доц. д-р санде смиљанов doc. dr sande smiljanov researcher identity: orcid 0009-0008-3219-394x academic visibility: google scholar · researchgate · academia.edu · zenodo · ad scientific index core research areas: protocol studies, protocolometry, diplomatic protocol, ceremonial diplomacy, visual statecraft, sacred diplomacy, security studies, digital protocol and artificial intelligence governance. orcid google scholar zenodo research identity" data-title="Доц. д-р Санде Смиљанов" data-type="scientific" data-year="" id="record">
<div class="bib-mk">Доц. д-р Санде Смиљанов</div>
<div class="bib-en">Doc. Dr Sande Smiljanov</div>
<div class="bib-meta">
<strong>Researcher identity:</strong> ORCID 0009-0008-3219-394X<br/>
<strong>Academic visibility:</strong> Google Scholar · ResearchGate · Academia.edu · Zenodo · AD Scientific Index<br/>
<strong>Core research areas:</strong> Protocol Studies, Protocolometry, Diplomatic Protocol, Ceremonial Diplomacy, Visual Statecraft, Sacred Diplomacy, Security Studies, Digital Protocol and Artificial Intelligence Governance.
  </div>
<div class="bib-tags"><span class="bib-tag green">ORCID</span><span class="bib-tag blue">Google Scholar</span><span class="bib-tag purple">Zenodo</span><span class="bib-tag">Research Identity</span></div>
</div>
<!-- ACADEMIC PRESENCE LINKS -->
<div style="margin-top:18px;padding:28px 30px;background:var(--navy);border-radius:var(--r2);color:var(--white)">
<div style="font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1.2px;color:var(--goldl);font-family:var(--fb);margin-bottom:16px">◆ Академски профили на авторот · Author Academic Profiles</div>
<div class="profiles-grid" style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px">
<a href="https://scholar.google.com/citations?user=5XDYIA0AAAAJ" onmouseout="this.style.background='rgba(255,255,255,.07)'" onmouseover="this.style.background='rgba(255,255,255,.12)'" rel="noopener" style="padding:12px 14px;background:rgba(255,255,255,.07);border-radius:var(--r2);color:var(--goldl);font-size:13px;font-family:var(--fb);transition:background .18s;display:block" target="_blank">Google Scholar →</a>
<a href="https://orcid.org/0009-0008-3219-394X" onmouseout="this.style.background='rgba(255,255,255,.07)'" onmouseover="this.style.background='rgba(255,255,255,.12)'" rel="noopener" style="padding:12px 14px;background:rgba(255,255,255,.07);border-radius:var(--r2);color:var(--goldl);font-size:13px;font-family:var(--fb);transition:background .18s;display:block" target="_blank">ORCID 0009-0008-3219-394X →</a>
<a href="https://www.researchgate.net/profile/Sande-Smiljanov-2" onmouseout="this.style.background='rgba(255,255,255,.07)'" onmouseover="this.style.background='rgba(255,255,255,.12)'" rel="noopener" style="padding:12px 14px;background:rgba(255,255,255,.07);border-radius:var(--r2);color:var(--goldl);font-size:13px;font-family:var(--fb);transition:background .18s;display:block" target="_blank">ResearchGate →</a>
<a href="https://zenodo.org/search?q=metadata.creators.person_or_org.name:%22Smiljanov%2C%20Sande%22" onmouseout="this.style.background='rgba(255,255,255,.07)'" onmouseover="this.style.background='rgba(255,255,255,.12)'" rel="noopener" style="padding:12px 14px;background:rgba(255,255,255,.07);border-radius:var(--r2);color:var(--goldl);font-size:13px;font-family:var(--fb);transition:background .18s;display:block" target="_blank">Zenodo →</a>
<a href="https://independent.academia.edu/SandeSmiljanov" onmouseout="this.style.background='rgba(255,255,255,.07)'" onmouseover="this.style.background='rgba(255,255,255,.12)'" rel="noopener" style="padding:12px 14px;background:rgba(255,255,255,.07);border-radius:var(--r2);color:var(--goldl);font-size:13px;font-family:var(--fb);transition:background .18s;display:block" target="_blank">Academia.edu →</a>
<a href="https://worldprotocolacademy.mk/papers.html" onmouseout="this.style.background='rgba(255,255,255,.07)'" onmouseover="this.style.background='rgba(255,255,255,.12)'" rel="noopener" style="padding:12px 14px;background:rgba(255,255,255,.07);border-radius:var(--r2);color:var(--goldl);font-size:13px;font-family:var(--fb);transition:background .18s;display:block" target="_blank">WPA Papers page →</a>
<a href="https://adscientificindex.com/scientist/-sande-smiljanov/5285340/" onmouseout="this.style.background='rgba(255,255,255,.07)'" onmouseover="this.style.background='rgba(255,255,255,.12)'" rel="noopener" style="padding:12px 14px;background:rgba(255,255,255,.07);border-radius:var(--r2);color:var(--goldl);font-size:13px;font-family:var(--fb);transition:background .18s;display:block" target="_blank">AD Scientific Index →</a>
</div>
</div>
</div>
<div style="margin-top:18px;padding:18px 22px;background:#fff;border:1px solid rgba(13,31,60,.14);border-left:4px solid var(--gold);border-radius:var(--r2);font-family:var(--fb);font-size:13px;line-height:1.7">
<strong>Publication governance:</strong> DOI/identifier status does not by itself prove peer review or methodological validity. Future and corrected WPA deposits follow the <a href="/publication-metadata-standard.html">Publication Metadata Standard</a>. Material public corrections are recorded in the <a href="/corrections-register.html">Public Corrections Register</a>.
</div>
</main>
<!-- FOOTER -->
<div class="wpa-legal-disclaimer">
<strong>Светска академија за протокол — World Protocol Academy</strong><br/>
  Светска академија за протокол — Институт за протокол, дипломатија, јавна комуникација и безбедносни студии — World Protocol Academy — Institute for Protocol, Diplomacy, Public Communication &amp; Security Studies<br/>
  Независна дигитална образовна, истражувачка и авторска платформа. Во фаза на развој, тестирање и пилот-примена — 2026.<br/>Independent digital educational, research and authorial platform. Development, testing and pilot phase — 2026.<br/>
  WPA is not a university, governmental institution, accreditation body, registered academy or degree-granting institution. The views expressed in WPA publications are solely those of the respective authors and do not represent the views, policies or positions of any governmental institution, ministry, agency or employer.
</div>
<footer class="bib-footer">
<div class="container bib-footer-inner">
<div>
<p style="color:rgba(255,255,255,.7);font-size:14px;margin-bottom:4px">Светска академија за протокол — World Protocol Academy — Официјална библиографија</p>
<p>© <span id="year"></span> Светска академија за протокол — World Protocol Academy. Сите права се задржани.</p>
</div>
<a class="btn btn-ghost" href="https://worldprotocolacademy.mk/">← Назад кон WPA</a>
</div>
<p style="font-size:11px;color:rgba(255,255,255,.3);margin-top:10px;font-family:var(--fb)">Последно ажурирано: 8 декември 2026 · Last updated: 8 December 2026 · WPA-BIB-001 v1.6 Interactive</p>
</footer>
<script>document.getElementById('year').textContent=new Date().getFullYear();</script>
<script>
(function(){
  const q = document.getElementById('bibSearch');
  const type = document.getElementById('bibType');
  const year = document.getElementById('bibYear');
  const idx = document.getElementById('bibIndex');
  const reset = document.getElementById('bibReset');
  const printBtn = document.getElementById('bibPrint');
  const copyPage = document.getElementById('bibCopyLink');
  const count = document.getElementById('bibResultCount');
  const records = Array.from(document.querySelectorAll('.bib-entry[data-search]'));
  const back = document.createElement('button');
  back.id = 'backToTop';
  back.type = 'button';
  back.title = 'Back to top';
  back.textContent = '↑';
  document.body.appendChild(back);

  const years = Array.from(new Set(records.map(r => r.dataset.year).filter(Boolean))).sort();
  years.forEach(y => {
    const opt = document.createElement('option');
    opt.value = y;
    opt.textContent = y;
    year.appendChild(opt);
  });

  function norm(s){ return (s || '').toString().toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,''); }
  function escapeRegExp(s){ return s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'); }
  function clearMarks(el){
    el.querySelectorAll('mark').forEach(m => m.replaceWith(document.createTextNode(m.textContent)));
    el.normalize();
  }
  function highlightText(node, term){
    if(!term || !node || !node.childNodes) return;
    const rx = new RegExp('(' + escapeRegExp(term) + ')','ig');
    Array.from(node.childNodes).forEach(child => {
      if(child.nodeType === Node.TEXT_NODE){
        const txt = child.nodeValue;
        if(rx.test(txt)){
          const span = document.createElement('span');
          span.innerHTML = txt.replace(rx, '<mark>$1</mark>');
          child.replaceWith(span);
        }
      } else if(child.nodeType === Node.ELEMENT_NODE && !['A','BUTTON','SCRIPT','STYLE','MARK'].includes(child.tagName)) {
        highlightText(child, term);
      }
    });
  }
  function apply(){
    const termRaw = q.value.trim();
    const term = norm(termRaw);
    const t = type.value;
    const y = year.value;
    const index = idx.value;
    let visible = 0;
    records.forEach(r => {
      clearMarks(r);
      const matchTerm = !term || norm(r.dataset.search).includes(term);
      const matchType = t === 'all' || r.dataset.type === t;
      const matchYear = y === 'all' || r.dataset.year === y;
      const matchIndex = index === 'all' || (r.dataset.index || '').split(' ').includes(index);
      const show = matchTerm && matchType && matchYear && matchIndex;
      r.hidden = !show;
      if(show){
        visible++;
        if(termRaw.length >= 2) {
          const mk = r.querySelector('.bib-mk');
          const en = r.querySelector('.bib-en');
          const meta = r.querySelector('.bib-meta');
          [mk,en,meta].forEach(el => highlightText(el, termRaw));
        }
      }
    });
    count.textContent = 'Прикажани ' + visible + ' од ' + records.length + ' записи · Showing ' + visible + ' of ' + records.length + ' records';
  }
  [q,type,year,idx].forEach(el => el && el.addEventListener('input', apply));
  reset && reset.addEventListener('click', () => { q.value=''; type.value='all'; year.value='all'; idx.value='all'; apply(); q.focus(); });
  printBtn && printBtn.addEventListener('click', () => window.print());
  copyPage && copyPage.addEventListener('click', async () => { try{ await navigator.clipboard.writeText(location.href.split('#')[0]); copyPage.textContent='Copied · Копирано'; setTimeout(()=>copyPage.textContent='Copy page link · Копирај линк',1600);}catch(e){} });

  function apaFor(record){
    if(record.dataset.apa) return record.dataset.apa;
    const year = record.dataset.year || '2026';
    const title = record.dataset.title || 'Untitled record';
    const doi = record.dataset.doi;
    let series = 'World Protocol Academy.';
    if(record.dataset.type === 'working-paper') series = 'World Protocol Academy Working Paper Series.';
    if(record.dataset.type === 'protocol-note') series = 'World Protocol Academy Protocol Notes Series.';
    let out = 'Smiljanov, S. (' + year + '). ' + title + '. ' + series;
    if(doi) out += ' https://doi.org/' + doi.replace(/^https?:\/\/doi\.org\//,'');
    return out;
  }
  document.querySelectorAll('.cite-btn').forEach(btn => btn.addEventListener('click', async () => {
    const r = btn.closest('.bib-entry');
    const status = r.querySelector('.bib-copy-status');
    try { await navigator.clipboard.writeText(apaFor(r)); status.textContent = 'APA copied · APA цитатот е копиран'; }
    catch(e) { status.textContent = 'Copy failed · Не се копираше'; }
    setTimeout(()=>status.textContent='',2200);
  }));
  document.querySelectorAll('.link-btn').forEach(btn => btn.addEventListener('click', async () => {
    const r = btn.closest('.bib-entry');
    const status = r.querySelector('.bib-copy-status');
    const url = location.href.split('#')[0] + '#' + r.id;
    try { await navigator.clipboard.writeText(url); status.textContent = 'Link copied · Линкот е копиран'; }
    catch(e) { status.textContent = 'Copy failed · Не се копираше'; }
    setTimeout(()=>status.textContent='',2200);
  }));
  window.addEventListener('scroll', () => { back.classList.toggle('show', window.scrollY > 600); });
  back.addEventListener('click', () => window.scrollTo({top:0, behavior:'smooth'}));
  window.addEventListener('keydown', (e) => {
    if((e.ctrlKey || e.metaKey) && e.key.toLowerCase()==='k'){ e.preventDefault(); q.focus(); }
    if(e.key === 'Escape'){ q.value=''; type.value='all'; year.value='all'; idx.value='all'; apply(); }
  });
  if(location.hash){
    const target = document.querySelector(location.hash);
    if(target){ target.classList.add('is-focus'); setTimeout(()=>target.classList.remove('is-focus'),2800); }
  }
  apply();
})();
</script>
<script id="wpa-bibliography-export-v1">
(function(){
  function clean(s){return (s||'').replace(/\s+/g,' ').trim()}
  function entries(){return Array.from(document.querySelectorAll('.bib-entry')).map(function(el,i){
    var mk=clean((el.querySelector('.bib-mk')||{}).textContent), en=clean((el.querySelector('.bib-en')||{}).textContent), meta=clean((el.querySelector('.bib-meta')||{}).textContent);
    var doiLink=el.querySelector('a[href*="doi.org"]'); var url=doiLink?doiLink.href:''; var y=(meta.match(/\b(19|20)\d{2}\b/)||['2026'])[0];
    return {recordId:el.id,id:i+1,title:en||mk,title_mk:mk,year:y,meta:meta,url:url};
  })}
  function key(r){return 'Smiljanov'+r.year+'WPA'+String(r.id).padStart(2,'0')}
  function bib(rows){return rows.map(function(r){if(r.recordId==='pub-27')return "@article{smiljanov2026flag,\n  author = {Smiljanov, Sande},\n  title = {The Flag Is Not Decoration: Wrong Flag Display as a Protocol Breach and Security Communication Failure},\n  journal = {Security Horizons},\n  year = {2026},\n  volume = {XI},\n  number = {3},\n  pages = {177--194},\n  issn = {2671-3624},\n  doi = {10.5281/zenodo.22305077},\n  url = {https://worldprotocolacademy.mk/scholar/p20.html}\n}\n";return '@misc{'+key(r)+',\n  author = {Smiljanov, Sande},\n  title = {'+r.title.replace(/[{}]/g,'')+'},\n  year = {'+r.year+'},\n  publisher = {World Protocol Academy},'+(r.url?'\n  url = {'+r.url+'},':'')+'\n  note = {'+r.meta.replace(/[{}]/g,'')+'}\n}'}).join('\n\n')}
  function ris(rows){return rows.map(function(r){if(r.recordId==='pub-27')return "TY  - JOUR\nAU  - Smiljanov, Sande\nTI  - The Flag Is Not Decoration: Wrong Flag Display as a Protocol Breach and Security Communication Failure\nJO  - Security Horizons\nPY  - 2026\nVL  - XI\nIS  - 3\nSP  - 177\nEP  - 194\nSN  - 2671-3624\nDO  - 10.5281/zenodo.22305077\nUR  - https://worldprotocolacademy.mk/scholar/p20.html\nER  - \n";return ['TY  - GEN','AU  - Smiljanov, Sande','TI  - '+r.title,'PY  - '+r.year,'PB  - World Protocol Academy'].concat(r.url?['UR  - '+r.url]:[]).concat(['N1  - '+r.meta,'ER  - ']).join('\n')}).join('\n\n')}
  function csv(rows){var q=function(v){return '"'+String(v||'').replace(/"/g,'""')+'"'};return ['id,title_en,title_mk,author,year,publisher,url,metadata'].concat(rows.map(function(r){return [r.id,r.title,r.title_mk,'Sande Smiljanov',r.year,r.recordId==='pub-27'?'Faculty of Security - Skopje':'World Protocol Academy',r.url,r.meta].map(q).join(',')})).join('\n')}
  function save(kind){var rows=entries(), text=kind==='bib'?bib(rows):kind==='ris'?ris(rows):csv(rows), mime=kind==='csv'?'text/csv;charset=utf-8':'text/plain;charset=utf-8', ext=kind==='bib'?'bib':kind;var blob=new Blob([text],{type:mime}),a=document.createElement('a');a.href=URL.createObjectURL(blob);a.download='WPA-BIB-001.'+ext;document.body.appendChild(a);a.click();setTimeout(function(){URL.revokeObjectURL(a.href);a.remove()},0)}
  document.addEventListener('click',function(e){var b=e.target.closest('[data-bib-export]');if(b)save(b.getAttribute('data-bib-export'))});
})();
</script>
</body>
</html>
