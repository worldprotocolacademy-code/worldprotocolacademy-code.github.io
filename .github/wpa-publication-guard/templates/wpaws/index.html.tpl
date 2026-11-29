<!DOCTYPE html><html lang="mk" translate="no" class="notranslate" data-wpa-page="wpaws"><head>
<script defer src="/scripts/wpa-analytics.js?v=20260909-2"></script>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<meta name="google" content="notranslate">

<!-- WPAWS is a working tool surface, not a public SEO landing page. -->
<meta name="robots" content="noindex, nofollow, noarchive, nosnippet, noimageindex">
<meta name="description" content="WPAWS 11.1.7 — governed academic and institutional working environment with 17 executive agent roles, source-aware workflows, controlled adapters and human review." data-i18n-attr="content:meta.description">
<link rel="canonical" href="https://worldprotocolacademy.mk/wpaws/">

<meta property="og:title" content="WPAWS | World Protocol Academy" data-i18n-attr="content:meta.ogtitle">
<meta property="og:description" content="Академска работна околина и специјализиран алатник на World Protocol Academy." data-i18n-attr="content:meta.ogdesc">
<meta property="og:type" content="website">
<meta property="og:url" content="https://worldprotocolacademy.mk/wpaws/">
<meta property="og:image" content="https://worldprotocolacademy.mk/logo.png">

<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="WPAWS | World Protocol Academy" data-i18n-attr="content:meta.ogtitle">
<meta name="twitter:description" content="Академска работна околина и специјализиран WPA алатник." data-i18n-attr="content:meta.twdesc">
<meta name="twitter:image" content="https://worldprotocolacademy.mk/logo.png">

<title data-i18n="meta.title">WPAWS Workspace | World Protocol Academy</title>
<style>
:root{
  --bg:#07090f;--surf:#0f1520;--surf2:#151e2d;--surf3:#1c2740;--surf4:#233050;
  --gold:#c8a84b;--goldd:#9e7e30;--goldl:#f0d080;--goldx:#fffaeb;
  --navy:#0a1628;--blue:#3b82f6;--indigo:#818cf8;--violet:#a78bfa;
  --text:#dde4f4;--muted:#7a8eb0;--dim:#4a5a78;--line:#1e2d45;
  --green:#22c55e;--red:#f43f5e;--amber:#f59e0b;--cyan:#06b6d4;
  --r:12px;--rr:20px;
  --sh:0 4px 24px rgba(0,0,0,.5);--shl:0 12px 48px rgba(0,0,0,.6);
  --glow:0 0 30px rgba(200,168,75,.15);
  --fd:'Georgia','Times New Roman',serif;
  --fb:'Segoe UI','Helvetica Neue',Arial,sans-serif;
  --fm:'Consolas','Courier New',monospace;
}
*{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth}
body{font-family:var(--fb);background:var(--bg);color:var(--text);min-height:100vh;overflow-x:hidden}
a{color:inherit;text-decoration:none}

/* ══ TOPBAR ══ */
.topbar{background:linear-gradient(90deg,#060c18,#0d1a2e,#060c18);border-bottom:1px solid var(--line);padding:0}
.tb-inner{max-width:1600px;margin:0 auto;padding:10px 20px;display:flex;align-items:center;gap:14px;flex-wrap:wrap}
.tb-brand{display:flex;align-items:center;gap:12px;flex:0 0 auto}
.tb-gem{width:38px;height:38px;background:linear-gradient(135deg,var(--gold),var(--goldd));border-radius:9px;display:flex;align-items:center;justify-content:center;font-size:20px;box-shadow:var(--glow);flex-shrink:0}
.tb-name{font-family:var(--fd);font-size:17px;font-weight:700;color:#fff;line-height:1}
.tb-sub{font-size:10px;color:var(--muted);margin-top:2px;font-family:var(--fb);letter-spacing:.3px}
.tb-sep{width:1px;height:32px;background:var(--line);flex-shrink:0}
.tb-right{display:flex;align-items:center;gap:8px;margin-left:auto;flex-wrap:wrap}
.ai-pill{display:flex;align-items:center;gap:6px;padding:5px 10px;border-radius:20px;background:var(--surf2);border:1px solid var(--line);font-size:11px;font-weight:700;font-family:var(--fb)}
.ai-dot{width:7px;height:7px;border-radius:50%;background:var(--green);box-shadow:0 0 6px var(--green)}
.tb-btn{padding:6px 14px;border-radius:8px;background:var(--surf2);border:1px solid var(--line);color:var(--muted);font-size:11px;font-family:var(--fb);cursor:pointer;transition:all .2s;font-weight:600;white-space:nowrap}
.tb-btn:hover,.tb-btn.on{border-color:var(--gold);color:var(--gold)}
.tb-btn.key-set{border-color:rgba(34,197,94,.4);color:var(--green)}
.tb-sel{background:var(--surf2);border:1px solid var(--line);color:var(--text);font-size:11px;font-family:var(--fb);padding:5px 8px;border-radius:8px;cursor:pointer}
.tb-back{color:var(--dim);font-size:11px;display:flex;align-items:center;gap:4px;white-space:nowrap}
.tb-back:hover{color:var(--gold)}

/* ══ AGENT NAV ══ */
#agentNav{background:var(--surf);border-bottom:1px solid var(--line);position:sticky;top:0;z-index:900;overflow-x:auto;scrollbar-width:thin;scrollbar-color:var(--gold) transparent}
#agentNav::-webkit-scrollbar{height:3px}
#agentNav::-webkit-scrollbar-thumb{background:var(--gold);border-radius:2px}
.anav-inner{display:flex;min-width:max-content;padding:0 12px}
.abt{display:flex;flex-direction:column;align-items:center;padding:10px 14px;border:none;background:transparent;color:var(--muted);cursor:pointer;border-bottom:2px solid transparent;transition:all .2s;gap:3px;min-width:72px;font-family:var(--fb)}
.abt:hover{color:var(--text);background:var(--surf2)}
.abt.active{color:var(--gold);border-bottom-color:var(--gold);background:rgba(200,168,75,.05)}
.abt .ai{font-size:18px}
.abt .al{font-size:10px;font-weight:700;letter-spacing:.2px;white-space:nowrap}
.abt .new-badge{font-size:8px;background:var(--gold);color:#000;padding:1px 4px;border-radius:3px;font-weight:800;margin-top:1px}

/* ══ LAYOUT ══ */
.workspace{max-width:1600px;margin:0 auto;padding:16px;display:grid;grid-template-columns:1fr 300px;gap:14px;align-items:start}
@media(max-width:1100px){.workspace{grid-template-columns:1fr}}
.main-col{display:flex;flex-direction:column;gap:14px}

/* ══ PANELS ══ */
.sp{display:none}
.sp.active{display:block}
.panel{background:var(--surf);border:1px solid var(--line);border-radius:var(--rr);overflow:hidden}
.phd{padding:16px 20px;border-bottom:1px solid var(--line);background:var(--surf2);display:flex;align-items:center;gap:10px}
.phd-ico{font-size:24px}
.phd-title{font-family:var(--fd);font-size:22px;font-weight:700;color:#fff;flex:1}
.phd-tag{font-size:10px;color:var(--muted);background:var(--surf3);padding:3px 8px;border-radius:5px;font-family:var(--fm)}
.pbody{padding:20px}

/* ══ FORMS ══ */
.fg{display:grid;gap:12px;margin-bottom:12px}
.fg.c2{grid-template-columns:1fr 1fr}
.fg.c3{grid-template-columns:1fr 1fr 1fr}
.flabel{font-size:11px;font-weight:700;color:var(--gold);text-transform:uppercase;letter-spacing:.5px;margin-bottom:5px;display:block;font-family:var(--fb)}
.fi,.fs,.fta{background:var(--surf2);border:1px solid var(--line);border-radius:9px;color:var(--text);font-family:var(--fb);font-size:13.5px;padding:9px 13px;transition:border-color .2s;width:100%}
.fi:focus,.fs:focus,.fta:focus{outline:none;border-color:var(--gold);box-shadow:0 0 0 3px rgba(200,168,75,.08)}
.fta{resize:vertical;min-height:80px;line-height:1.6}
.fs option{background:var(--surf2)}

/* ══ TABS ══ */
.ttabs{display:flex;border-bottom:1px solid var(--line);margin:-20px -20px 20px}
.ttab{padding:11px 16px;font-size:12px;font-weight:700;color:var(--muted);cursor:pointer;border-bottom:2px solid transparent;font-family:var(--fb);transition:all .2s;white-space:nowrap}
.ttab:hover{color:var(--text)}
.ttab.active{color:var(--gold);border-bottom-color:var(--gold)}
.tpanel{display:none}
.tpanel.active{display:block}

/* ══ BUTTONS ══ */
.brow{display:flex;flex-wrap:wrap;gap:8px;margin-top:10px}
.btn{display:inline-flex;align-items:center;gap:6px;padding:9px 16px;border-radius:9px;font-weight:700;font-size:12.5px;font-family:var(--fb);cursor:pointer;border:1px solid transparent;transition:all .2s;white-space:nowrap}
.bgo{background:linear-gradient(135deg,var(--gold),var(--goldd));color:#fff;box-shadow:0 4px 14px rgba(200,168,75,.3)}
.bgo:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(200,168,75,.4)}
.bbl{background:linear-gradient(135deg,#3b82f6,#2563eb);color:#fff}
.bbl:hover{transform:translateY(-1px)}
.bvi{background:linear-gradient(135deg,#7c3aed,#6d28d9);color:#fff}
.bvi:hover{transform:translateY(-1px)}
.bgr{background:linear-gradient(135deg,#059669,#047857);color:#fff}
.bgr:hover{transform:translateY(-1px)}
.bgh{background:var(--surf2);border-color:var(--line);color:var(--muted)}
.bgh:hover{border-color:var(--gold);color:var(--gold)}
.bsm{padding:6px 12px;font-size:11.5px}
.btn:disabled{opacity:.45;cursor:not-allowed;transform:none!important}

/* ══ AI MODE BAR ══ */
.aibar{display:flex;align-items:center;gap:8px;padding:10px 14px;background:var(--surf2);border-radius:9px;margin-bottom:14px;flex-wrap:wrap;border:1px solid var(--line)}
.aibar-label{font-size:10px;font-weight:800;color:var(--dim);text-transform:uppercase;letter-spacing:.6px;margin-right:4px}
.aibtn{padding:5px 11px;border-radius:6px;font-size:11px;font-weight:700;font-family:var(--fb);cursor:pointer;border:1px solid var(--line);color:var(--muted);background:transparent;transition:all .2s}
.aibtn.active.claude{border-color:#60a5fa;color:#60a5fa;background:rgba(96,165,250,.1)}
.aibtn.active.hybrid{border-color:var(--gold);color:var(--gold);background:rgba(200,168,75,.1)}
.aibtn.active.gpt{border-color:#4ade80;color:#4ade80;background:rgba(74,222,128,.1)}
.aibtn.active.local{border-color:var(--muted);color:var(--text);background:rgba(255,255,255,.05)}

/* ══ OUTPUT ══ */
.rbox{background:var(--surf2);border:1px solid var(--line);border-radius:10px;padding:18px;font-size:14px;line-height:1.78;color:var(--text);min-height:180px;max-height:700px;overflow-y:auto;margin-top:14px;transition:all .3s}
.rbox h1,.rbox h2,.rbox h3{font-family:var(--fd);color:#fff;margin:1em 0 .5em;line-height:1.2}
.rbox h1{font-size:1.7em;border-bottom:1px solid var(--line);padding-bottom:.3em}
.rbox h2{font-size:1.35em}
.rbox h3{font-size:1.1em;color:var(--goldl)}
.rbox p{margin-bottom:.8em}
.rbox ul,.rbox ol{margin:0 0 .8em 1.5em}
.rbox li{margin-bottom:.3em}
.rbox strong{color:var(--goldl);font-weight:700}
.rbox em{color:var(--muted)}
.rbox code{font-family:var(--fm);background:rgba(255,255,255,.05);padding:2px 6px;border-radius:4px;font-size:.87em;color:var(--cyan)}
.rbox blockquote{border-left:3px solid var(--gold);padding-left:14px;color:var(--muted);margin:1em 0;font-style:italic}
.rbox hr{border:none;border-top:1px solid var(--line);margin:1.5em 0}
.rbox table{width:100%;border-collapse:collapse;margin:1em 0;font-size:13px}
.rbox th{background:var(--surf3);padding:8px 12px;text-align:left;font-weight:700;color:var(--goldl);border:1px solid var(--line)}
.rbox td{padding:7px 12px;border:1px solid var(--line)}
.rbox-empty{color:var(--dim);font-style:italic;text-align:center;padding:40px 20px}

/* ══ THINKING ══ */
.thinking{display:flex;align-items:center;gap:10px;color:var(--muted);font-size:13px;padding:24px}
.dots span{display:inline-block;width:7px;height:7px;border-radius:50%;background:var(--gold);animation:dotpulse 1.3s infinite;margin:0 2px}
.dots span:nth-child(2){animation-delay:.2s}
.dots span:nth-child(3){animation-delay:.4s}
@keyframes dotpulse{0%,80%,100%{opacity:.2;transform:scale(.75)}40%{opacity:1;transform:scale(1)}}

/* ══ PROGRESS ══ */
.pbar{height:2px;background:var(--line);border-radius:1px;overflow:hidden;margin:8px 0}
.pfill{height:100%;background:linear-gradient(90deg,var(--gold),var(--goldl),var(--gold));background-size:200% 100%;border-radius:1px;transition:width .5s ease;width:0%;animation:shimmer 1.5s infinite linear}
@keyframes shimmer{0%{background-position:200% 0}100%{background-position:-200% 0}}

/* ══ OUT ACTIONS ══ */
.oactions{display:flex;gap:7px;margin-top:10px;flex-wrap:wrap}
.metabar{display:flex;gap:14px;font-size:11px;color:var(--dim);margin-top:7px;font-family:var(--fm);flex-wrap:wrap}

/* ══ SIDEBAR ══ */
.sidebar{display:flex;flex-direction:column;gap:12px}
.scard{background:var(--surf);border:1px solid var(--line);border-radius:var(--rr);padding:16px}
.scard h3{font-family:var(--fd);font-size:15px;font-weight:700;color:#fff;margin-bottom:12px;padding-bottom:8px;border-bottom:1px solid var(--line)}
.srow{display:flex;justify-content:space-between;align-items:center;padding:5px 0;border-bottom:1px solid rgba(255,255,255,.03);font-size:11.5px}
.srow:last-child{border-bottom:none}
.srow-l{color:var(--muted)}
.srow-v{font-weight:700;font-family:var(--fm);font-size:10.5px;color:var(--gold)}
.sdot{width:6px;height:6px;border-radius:50%;background:var(--green);display:inline-block;margin-right:5px;box-shadow:0 0 5px var(--green)}
.qgrid{display:grid;grid-template-columns:1fr 1fr;gap:7px}
.qbtn{padding:9px 8px;border-radius:8px;background:var(--surf2);border:1px solid var(--line);color:var(--muted);font-size:11px;font-family:var(--fb);cursor:pointer;text-align:center;transition:all .2s;font-weight:600;line-height:1.3}
.qbtn:hover{border-color:var(--gold);color:var(--gold)}
.hitem{padding:9px;border-radius:7px;background:var(--surf2);border:1px solid var(--line);font-size:11.5px;margin-bottom:6px;cursor:pointer;transition:all .2s}
.hitem:hover{border-color:var(--gold)}
.hitem-ag{font-size:10px;color:var(--gold);font-weight:700;margin-bottom:2px}
.hitem-tx{color:var(--text);font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;max-width:220px}
.hitem-ti{font-size:10px;color:var(--dim);margin-top:2px}

/* ══ UPLOAD ZONE ══ */
.dropzone{border:2px dashed var(--line);border-radius:10px;padding:20px;text-align:center;cursor:pointer;transition:all .2s;margin-bottom:12px}
.dropzone:hover,.dropzone.drag-over{border-color:var(--gold);background:rgba(200,168,75,.04)}
.dropzone-ico{font-size:28px;margin-bottom:8px}
.dropzone-txt{font-size:13px;color:var(--muted)}
.file-item{display:flex;align-items:center;gap:10px;padding:8px;background:var(--surf2);border-radius:8px;border:1px solid var(--line);margin-bottom:6px;font-size:12.5px}
.file-item-name{font-weight:600;color:var(--text)}
.file-item-meta{font-size:11px;color:var(--muted)}
.file-rm{border:none;background:transparent;color:var(--red);cursor:pointer;font-size:16px;margin-left:auto}

/* ══ PPP SLIDES ══ */
.slide-preview{background:linear-gradient(135deg,var(--navy),var(--surf3));border:1px solid var(--line);border-radius:10px;padding:28px;min-height:180px;position:relative}
.slide-preview h2{font-family:var(--fd);font-size:1.5em;color:#fff;margin-bottom:14px}
.slide-preview ul{list-style:disc;padding-left:20px;color:rgba(255,255,255,.85);font-size:14px;line-height:1.8}
.slide-nav{display:flex;align-items:center;justify-content:center;gap:14px;margin-top:10px}
.slide-nav button{padding:5px 14px;border-radius:7px;background:var(--surf2);border:1px solid var(--line);color:var(--text);cursor:pointer;font-family:var(--fb);font-size:12px}
.slide-nav button:hover{border-color:var(--gold);color:var(--gold)}
.slide-counter{font-size:12px;color:var(--muted);font-family:var(--fm)}
.slide-list{display:grid;gap:6px;max-height:160px;overflow-y:auto;margin-top:10px}
.slide-pill{padding:7px 12px;background:var(--surf2);border:1px solid var(--line);border-radius:7px;font-size:12px;cursor:pointer;transition:all .2s}
.slide-pill.active{border-color:var(--gold);color:var(--gold)}

/* ══ TOAST ══ */
#toasts{position:fixed;bottom:20px;right:20px;z-index:9999;display:flex;flex-direction:column;gap:7px;pointer-events:none}
.toast{padding:9px 16px;border-radius:9px;background:var(--surf);border:1px solid var(--line);color:var(--text);font-size:12.5px;font-family:var(--fb);box-shadow:var(--sh);animation:tin .3s ease;display:flex;align-items:center;gap:8px}
@keyframes tin{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:translateY(0)}}

/* ══ MODAL ══ */
.mbg{position:fixed;inset:0;background:rgba(0,0,0,.75);z-index:9998;display:none;align-items:center;justify-content:center}
.mbg.open{display:flex}
.modal{background:var(--surf);border:1px solid var(--line);border-radius:var(--rr);padding:26px;max-width:500px;width:100%;margin:20px;box-shadow:var(--shl)}
.modal h3{font-family:var(--fd);font-size:22px;color:#fff;margin-bottom:12px}
.modal p{color:var(--muted);font-size:13.5px;margin-bottom:16px;line-height:1.6}
.mclose{background:none;border:none;color:var(--muted);font-size:24px;cursor:pointer;float:right;margin-top:-5px}
.mactions{display:flex;gap:10px;margin-top:18px}
.key-note{font-size:11px;color:var(--dim);margin-top:5px}

/* ══ STYLE SWITCHER ══ */
.stsw{display:flex;gap:7px;flex-wrap:wrap;margin-bottom:14px}
.ssb{padding:6px 12px;border-radius:7px;background:var(--surf2);border:1px solid var(--line);color:var(--muted);font-size:11px;font-family:var(--fb);cursor:pointer;transition:all .2s;font-weight:600}
.ssb.active{border-color:var(--gold);color:var(--gold);background:rgba(200,168,75,.08)}

/* ══ BADGE ══ */
.badge{display:inline-block;padding:3px 8px;border-radius:4px;font-size:10px;font-weight:800;letter-spacing:.3px;font-family:var(--fb)}
.badge-gold{background:linear-gradient(135deg,var(--gold),var(--goldd));color:#000}
.badge-new{background:#7c3aed;color:#fff}
.badge-pro{background:var(--surf3);color:var(--gold);border:1px solid var(--goldd)}

@media(max-width:768px){
  .fg.c2,.fg.c3{grid-template-columns:1fr}
  .workspace{padding:10px}
  .abt{padding:8px 10px;min-width:60px}
  .abt .al{font-size:9px}
}

/* ══ F1: EXPORT ══ */
.export-bar{display:flex;align-items:center;gap:7px;padding:10px 14px;background:var(--surf3);border:1px solid var(--line);border-radius:9px;margin-top:10px;flex-wrap:wrap}
.export-label{font-size:10px;font-weight:800;color:var(--dim);text-transform:uppercase;letter-spacing:.5px;margin-right:4px;font-family:var(--fb)}
.exp-btn{display:inline-flex;align-items:center;gap:5px;padding:5px 11px;border-radius:6px;font-size:11px;font-weight:700;font-family:var(--fb);cursor:pointer;border:1px solid var(--line);background:var(--surf);color:var(--muted);transition:all .2s}
.exp-btn:hover{transform:translateY(-1px)}
.exp-btn.docx{border-color:#2563eb;color:#2563eb;background:rgba(37,99,235,.08)}
.exp-btn.pdf{border-color:#dc2626;color:#dc2626;background:rgba(220,38,38,.08)}
.exp-btn.txt{border-color:#059669;color:#059669;background:rgba(5,150,105,.08)}
.exp-btn.md{border-color:#7c3aed;color:#7c3aed;background:rgba(124,58,237,.08)}

/* ══ F2: MEMORY ══ */
.mem-item{padding:10px 12px;background:var(--surf2);border:1px solid var(--line);border-radius:8px;margin-bottom:7px;cursor:pointer;transition:all .2s;position:relative}
.mem-item:hover{border-color:var(--gold)}
.mem-item-hd{display:flex;align-items:center;gap:8px;margin-bottom:4px}
.mem-item-agent{font-size:10px;font-weight:800;color:var(--gold);font-family:var(--fb)}
.mem-item-time{font-size:10px;color:var(--dim);font-family:var(--fm);margin-left:auto}
.mem-item-title{font-size:12.5px;font-weight:600;color:var(--text);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;max-width:230px}
.mem-item-preview{font-size:11px;color:var(--dim);margin-top:3px;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden}
.mem-item-del{position:absolute;top:8px;right:8px;background:none;border:none;color:var(--red);cursor:pointer;font-size:14px;opacity:0;transition:.2s}
.mem-item:hover .mem-item-del{opacity:1}
.mem-count-badge{font-size:10px;background:var(--gold);color:#000;padding:1px 6px;border-radius:8px;font-weight:800;font-family:var(--fm);margin-left:6px}

/* ══ F3: DIALOG ══ */
.dialog-wrap{display:none;flex-direction:column;border:1px solid var(--line);border-radius:10px;overflow:hidden;margin-top:14px}
.dialog-wrap.open{display:flex}
.dialog-msgs{max-height:320px;overflow-y:auto;padding:12px;background:var(--surf2);display:flex;flex-direction:column;gap:8px}
.dmsg{display:flex;gap:9px;max-width:92%}
.dmsg.user{align-self:flex-end;flex-direction:row-reverse}
.dmsg-av{width:26px;height:26px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:13px;flex-shrink:0}
.dmsg.bot .dmsg-av{background:var(--surf3)}
.dmsg.user .dmsg-av{background:linear-gradient(135deg,var(--gold),var(--goldd))}
.dmsg-bub{padding:8px 12px;border-radius:11px;font-size:13px;line-height:1.6}
.dmsg.bot .dmsg-bub{background:var(--surf);border:1px solid var(--line);color:var(--text)}
.dmsg.user .dmsg-bub{background:var(--navy);color:#fff}
.dialog-inp-row{display:flex;gap:8px;padding:10px;background:var(--surf);border-top:1px solid var(--line)}
.dialog-inp{flex:1;background:var(--surf2);border:1px solid var(--line);border-radius:8px;padding:8px 12px;font-size:13px;color:var(--text);font-family:var(--fb);outline:none}
.dialog-inp:focus{border-color:var(--gold)}
.dialog-send{padding:8px 14px;border-radius:8px;background:linear-gradient(135deg,var(--gold),var(--goldd));border:none;color:#fff;font-weight:700;font-size:12px;cursor:pointer;font-family:var(--fb)}
.dialog-toggle{display:inline-flex;align-items:center;gap:5px;padding:4px 10px;border-radius:6px;background:var(--surf2);border:1px solid var(--line);color:var(--muted);font-size:11px;font-weight:700;cursor:pointer;transition:all .2s;font-family:var(--fb)}
.dialog-toggle.active{border-color:#818cf8;color:#818cf8;background:rgba(129,140,248,.1)}

/* ══ F4: CHAIN ══ */
.chain-bar{display:flex;align-items:center;gap:7px;padding:10px 14px;background:var(--surf2);border:1px solid var(--line);border-radius:9px;margin-bottom:14px;flex-wrap:wrap}
.chain-label{font-size:10px;font-weight:800;color:var(--dim);text-transform:uppercase;letter-spacing:.5px;font-family:var(--fb)}
.chain-step{display:inline-flex;align-items:center;gap:4px;padding:4px 9px;border-radius:5px;font-size:11px;font-weight:700;font-family:var(--fb);cursor:pointer;border:1px solid var(--line);background:var(--surf);color:var(--muted);transition:all .2s}
.chain-step.cs-active{border-color:var(--gold);color:var(--gold);background:rgba(200,168,75,.08)}
.chain-step.cs-done{border-color:#22c55e;color:#22c55e;background:rgba(34,197,94,.08)}
.chain-step.cs-run{border-color:#60a5fa;color:#60a5fa;animation:cpulse 1s infinite}
@keyframes cpulse{0%,100%{opacity:1}50%{opacity:.5}}
.chain-arr{color:var(--dim);font-size:11px}
.chain-run-btn{margin-left:auto;padding:5px 13px;border-radius:6px;background:linear-gradient(135deg,var(--gold),var(--goldd));border:none;color:#fff;font-size:11px;font-weight:700;cursor:pointer;font-family:var(--fb)}

/* ══ F5: WEB SEARCH ══ */
.web-toggle{display:inline-flex;align-items:center;gap:5px;padding:4px 10px;border-radius:6px;font-size:11px;font-weight:700;font-family:var(--fb);cursor:pointer;border:1px solid var(--line);background:var(--surf2);color:var(--muted);transition:all .2s}
.web-toggle.on{border-color:#06b6d4;color:#06b6d4;background:rgba(6,182,212,.08)}
.web-sources{margin-top:8px;padding:9px 12px;background:var(--surf2);border-radius:8px;border-left:3px solid #06b6d4;font-size:12px}
.web-src-title{font-size:10px;font-weight:800;color:#06b6d4;text-transform:uppercase;letter-spacing:.4px;margin-bottom:5px;font-family:var(--fb)}
.web-src-item{color:var(--muted);margin-bottom:3px;display:flex;gap:5px;align-items:flex-start}
.web-src-item::before{content:'🔗';flex-shrink:0}

/* ══ WPA RTL SUPPORT ══ */
html.wpa-rtl,html.wpa-rtl body{direction:rtl;text-align:right}
html.wpa-rtl .tb-inner{flex-direction:row-reverse}
html.wpa-rtl .tb-right{margin-left:0;margin-right:auto}
html.wpa-rtl .brow{flex-direction:row-reverse}
html.wpa-rtl .aibar{flex-direction:row-reverse}
html.wpa-rtl .phd{flex-direction:row-reverse}
html.wpa-rtl .fg.c2,html.wpa-rtl .fg.c3{direction:rtl}
html.wpa-rtl .rbox ul,html.wpa-rtl .rbox ol{margin:0 1.5em .8em 0}
html.wpa-rtl #agentNav .anav-inner{direction:rtl}
html.wpa-rtl .srow{flex-direction:row-reverse}
html.wpa-rtl .mem-item-del{right:auto;left:8px}
html.wpa-rtl .export-bar{flex-direction:row-reverse}
html.wpa-rtl .dialog-inp-row{flex-direction:row-reverse}

</style>
<script defer src="/scripts/virtual-sande-connected-vessels.js?v=20260718-1"></script>
<meta name="wpa-canonical-version" content="11.1.7">
<meta name="wpa-academic-quality-standard" content="/data/wpa-academic-quality-standard.json">
<link rel="alternate" type="application/json" href="/data/wpa-public-evidence-index.json" title="WPA Public Evidence Index">
<link rel="alternate" type="application/json" href="/data/wpa-canonical-version-manifest.json" title="WPA Canonical Version Manifest">
<script data-wpa-canonical-fail-closed="true">
try { localStorage.removeItem('wpaws_claude_key'); localStorage.removeItem('wpaws_gpt_key'); } catch (_) {}
window.WPAWS_BROWSER_KEYS_DISABLED = true;
</script>
<!-- WPAWS_CANONICAL_FAIL_CLOSED_20260831 -->
</head>
<body>

<!-- ============ PROTOTYPE / BETA DISCLAIMER (institutional) ============ -->
<div role="note" style="background:linear-gradient(135deg,#1a2a4a,#0e1a30);color:#efe6cf;font-family:system-ui,-apple-system,'Segoe UI',sans-serif;font-size:12.5px;line-height:1.5;padding:9px 18px;text-align:center;border-bottom:2px solid #b8893b;">
  <strong style="color:#d4a64a;letter-spacing:.08em;text-transform:uppercase;font-size:11px;" data-i18n="w_w.51">Prototype / Demo — not final production system</strong><br>
  <span style="opacity:.88;" data-i18n="w_w.52">This interface is a development prototype. API providers, engine names and configuration fields are shown for testing and integration planning only. Production availability depends on final deployment, security review and active provider configuration. · Ова е развоен прототип; AI провајдерите и конфигурациските полиња се прикажани само за тестирање и планирање.</span>
</div>

<!-- TOPBAR -->
<div class="topbar">
  <div class="tb-inner">
    <div class="tb-brand">
      <div class="tb-gem">⚜️</div>
      <div>
        <div class="tb-name" data-i18n-html="w_w.8">WPAWS 11.1.7 <span style="color:var(--gold);font-size:13px" data-i18n="w_w.1">PPP локално</span></div>
        <div class="tb-sub" data-i18n="w_w.9">World Protocol Academy — WPAWS 11.1.7 · 17 агенти + PPP Local Engine + Export + Меморија + Дијалог + Синџир + Web</div>
      </div>
    </div>
    <div class="tb-sep"></div>
    <div class="ai-pill"><div class="ai-dot"></div><span id="aiPillTxt" data-i18n="w_aipilltxt.1">AI adapter</span></div>
    <div class="tb-right">
      <a href="../index.html" class="tb-back" data-i18n="w_w.38">← Академија</a>
      <button class="tb-btn" id="planBtn" data-i18n="w_planbtn.1">Free</button>
      <button class="web-toggle" id="webToggle" onclick="toggleWebSearch()" title="Web пребарување" data-i18n-attr="title:w_title_web" data-i18n="w_webtoggle.1">🌐 Web</button>
      <button class="dialog-toggle" id="globalDialog" onclick="toggleGlobalDialog()" title="Дијалог режим" data-i18n-attr="title:w_title_dialog" data-i18n="w_globaldialog.1">💬 Дијалог</button>
      <button class="tb-btn" id="keyBtn" onclick="openModal()" data-i18n="w_keybtn.1">🔑 API Клуч</button>
      <button class="tb-btn" onclick="openMemoryPanel()" title="Зачувани документи" data-i18n-attr="title:w_title_saved"><span data-i18n="w_w.39">💾 Меморија</span><span class="mem-count-badge" id="memCountBadge">0</span></button>
      <div style="display:flex;flex-direction:column;gap:2px">
        <div style="font-size:9px;color:var(--dim);font-weight:700;text-align:center" title="Interface language" data-i18n="w_w.10">Interface</div>
        <select class="tb-sel" id="uiLang" onchange="setUILang(this.value)" style="min-width:78px"><option value="mk">🇲🇰 MK</option><option value="en">🇬🇧 EN</option></select>
      </div>
      <div style="display:flex;flex-direction:column;gap:2px">
        <div style="font-size:9px;color:var(--dim);font-weight:700;text-align:center" title="AI output languages — future / experimental (Phase 2)" data-i18n="w_w.11">AI output (exp.)</div>
        <select class="tb-sel" id="aiLang" onchange="setAILang(this.value)" style="min-width:78px">
          <option value="mk">💬 MK</option>
          <option value="en">💬 EN</option>
          <!-- PHASE 2 (inactive — not exposed in Phase 1 MK/EN):
          <option value="de">💬 DE</option><option value="fr">💬 FR</option>
          <option value="it">💬 IT</option><option value="es">💬 ES</option>
          <option value="pt">💬 PT</option><option value="sq">💬 SQ</option>
          <option value="tr">💬 TR</option><option value="hr">💬 HR</option>
          <option value="ar">💬 AR</option><option value="ru">💬 RU</option>
          <option value="zh">💬 ZH</option> -->
        </select>
      </div>
    </div>
  </div>
</div>

<!-- AGENT NAV — 17 AGENTS -->
<nav id="agentNav">
  <div class="anav-inner">
    <button class="abt active" id="abt-architect" onclick="swA('architect',this)"><span class="ai">🏛️</span><span class="al" data-i18n="w_abt_architect.1">Архитект</span></button>
    <button class="abt" id="abt-structure" onclick="swA('structure',this)"><span class="ai">📐</span><span class="al" data-i18n="w_abt_structure.1">Структура</span></button>
    <button class="abt" id="abt-book" onclick="swA('book',this)"><span class="ai">📚</span><span class="al" data-i18n="w_abt_book.1">Книга</span></button>
    <button class="abt" id="abt-analyze" onclick="swA('analyze',this)"><span class="ai">🔬</span><span class="al" data-i18n="w_abt_analyze.1">Анализа</span></button>
    <button class="abt" id="abt-semantic" onclick="swA('semantic',this)"><span class="ai">🧠</span><span class="al" data-i18n="w_abt_semantic.1">Семантика</span></button>
    <button class="abt" id="abt-ppp" onclick="swA('ppp',this)"><span class="ai">📊</span><span class="al" data-i18n="w_abt_ppp.1">PPP</span></button>
    <button class="abt" id="abt-protocol" onclick="swA('protocol',this)"><span class="ai">🎩</span><span class="al" data-i18n="w_abt_protocol.1">Протокол</span></button>
    <button class="abt" id="abt-diplomacy" onclick="swA('diplomacy',this)"><span class="ai">🌍</span><span class="al" data-i18n="w_abt_diplomacy.1">Дипломатија</span></button>
    <button class="abt" id="abt-security" onclick="swA('security',this)"><span class="ai">🛡️</span><span class="al" data-i18n="w_abt_security.1">Безбедност</span></button>
    <button class="abt" id="abt-stylist" onclick="swA('stylist',this)"><span class="ai">✨</span><span class="al" data-i18n="w_abt_stylist.1">Стилист</span></button>
    <button class="abt" id="abt-citations" onclick="swA('citations',this)"><span class="ai">📖</span><span class="al" data-i18n="w_abt_citations.1">Цитати</span></button>
    <button class="abt" id="abt-editor" onclick="swA('editor',this)"><span class="ai">✍️</span><span class="al" data-i18n="w_abt_editor.1">Уредник</span><span class="new-badge" data-i18n="w_abt_editor.2">NEW</span></button>
    <button class="abt" id="abt-reviewer" onclick="swA('reviewer',this)"><span class="ai">🧐</span><span class="al" data-i18n="w_abt_reviewer.1">Рецензент</span><span class="new-badge" data-i18n="w_abt_reviewer.2">NEW</span></button>
    <button class="abt" id="abt-plagiat" onclick="swA('plagiat',this)"><span class="ai">🔍</span><span class="al" data-i18n="w_abt_plagiat.1">Плагијат</span><span class="new-badge" data-i18n="w_abt_plagiat.2">NEW</span></button>
    <button class="abt" id="abt-press" onclick="swA('press',this)"><span class="ai">📰</span><span class="al" data-i18n="w_abt_press.1">WPA Press</span><span class="new-badge" data-i18n="w_abt_press.2">NEW</span></button>
    <button class="abt" id="abt-sandeai" onclick="swA('sandeai',this)"><span class="ai">👑</span><span class="al" data-i18n="w_abt_sandeai.1">Санде AI</span></button>
    <button class="abt" id="abt-mentor" onclick="swA('mentor',this)"><span class="ai">🧠🏛️</span><span class="al" data-i18n="w_abt_mentor.1">Ментор-Архитект</span><span class="new-badge" data-i18n="w_abt_mentor.2">NEW</span></button>
  </div>
</nav>

<!-- WORKSPACE -->
<div class="workspace">
<div class="main-col">

<!-- ══════════════════════════════════════ -->
<!-- AGENT 1: АРХИТЕКТ -->
<!-- ══════════════════════════════════════ -->
<div class="sp active panel" id="sp-architect">
  <div class="phd"><span class="phd-ico">🏛️</span><span class="phd-title" data-i18n="w_sp_architect.13">Агент Архитект — Осмислување</span><span class="phd-tag" data-i18n="w_sp_architect.14">Концепт • Теза • Методологија</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_architect.3">AI:</span>
      <button class="aibtn active claude" onclick="setAI(this,'claude','architect')" data-i18n="w_sp_architect.4">🔵 Claude</button>
      <button class="aibtn hybrid" onclick="setAI(this,'hybrid','architect')" data-i18n="w_sp_architect.5">⚡ Хибрид</button>
      <button class="aibtn gpt" onclick="setAI(this,'gpt','architect')" data-i18n="w_sp_architect.6">🟢 GPT-4o</button>
      <button class="aibtn local" onclick="setAI(this,'local','architect')" data-i18n="w_sp_architect.7">⚙️ Локален</button>
    </div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_architect.1">Тип на документ</label>
        <select class="fs" id="docType">
          <option value="scientific" data-i18n="w_doctype.1">Научен труд</option><option value="monograph" data-i18n="w_doctype.2">Монографија</option>
          <option value="conference" data-i18n="w_doctype.3">Конференциски труд</option><option value="policy" data-i18n="w_doctype.4">Policy Paper</option>
          <option value="report" data-i18n="w_doctype.5">Стратешки извештај</option><option value="dissertation" data-i18n="w_doctype.6">Дисертација</option>
        </select></div>
      <div><label class="flabel" data-i18n="w_sp_architect.2">Наслов / Тема</label><input class="fi" id="topic" placeholder="пр. Одбранбената дипломатија и безбедноста на РСМ" data-i18n-attr="placeholder:w_topic.1"></div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_architect.8">Главна идеја / Хипотеза / Концепт</label>
      <textarea class="fta" id="concept" rows="3" placeholder="Опишете ја главната хипотеза, истражувачките прашања и очекуваниот придонес..." data-i18n-attr="placeholder:w_concept.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('architect','full')" data-i18n="w_sp_architect.9">🏛️ Комплетна анализа</button>
      <button class="btn bbl bsm" onclick="cc('architect','analyze')" data-i18n="w_sp_architect.10">🧠 Анализирај концепт</button>
      <button class="btn bgh bsm" onclick="cc('architect','thesis')" data-i18n="w_sp_architect.11">📝 Генерирај теза</button>
      <button class="btn bgh bsm" onclick="cc('architect','keywords')" data-i18n="w_sp_architect.12">🔑 Клучни зборови</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-architect"></div></div>
    <div class="rbox" id="r-architect"><div class="rbox-empty" data-i18n="w_r_architect.1">🏛️ Внеси тема и кликни Генерирај</div></div>
    <div class="metabar" id="m-architect"></div>
    <div class="oactions" id="oa-architect" style="display:none">
      <button class="btn bgh bsm" onclick="copyR('r-architect')" data-i18n="w_oa_architect.1">📋 Копирај</button>
      <button class="btn bgh bsm" onclick="cc('architect','expand_result')" data-i18n="w_oa_architect.2">🔮 Прошири</button>
      <button class="btn bgh bsm" onclick="swA('structure',null);setTimeout(()=>cc('structure','generate'),200)" data-i18n="w_oa_architect.3">→ Структура</button>
    </div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 2: СТРУКТУРА -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-structure">
  <div class="phd"><span class="phd-ico">📐</span><span class="phd-title" data-i18n="w_sp_structure.12">Агент Структура — Организација</span><span class="phd-tag" data-i18n="w_sp_structure.13">Хиерархија • Поглавија • Логика</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_structure.3">AI:</span>
      <button class="aibtn active claude" onclick="setAI(this,'claude','structure')" data-i18n="w_sp_structure.4">🔵 Claude</button>
      <button class="aibtn hybrid" onclick="setAI(this,'hybrid','structure')" data-i18n="w_sp_structure.5">⚡ Хибрид</button>
      <button class="aibtn gpt" onclick="setAI(this,'gpt','structure')" data-i18n="w_sp_structure.6">🟢 GPT-4o</button>
    </div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_structure.1">Тема на документот</label><input class="fi" id="stopic" placeholder="пр. Дипломатскиот протокол и Виенска конвенција" data-i18n-attr="placeholder:w_stopic.1"></div>
      <div><label class="flabel" data-i18n="w_sp_structure.2">Број на поглавија</label>
        <select class="fs" id="schapters"><option value="3" data-i18n="w_schapters.1">3 поглавија</option><option value="5" selected="" data-i18n="w_schapters.2">5 поглавија</option><option value="7" data-i18n="w_schapters.3">7 поглавија</option><option value="10" data-i18n="w_schapters.4">10 поглавија</option></select>
      </div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_structure.7">Постоечка структура (за проширување/оптимизирање)</label>
      <textarea class="fta" id="strtext" rows="5" placeholder="Залепи постоечка структура или остави празно за генерирање..." data-i18n-attr="placeholder:w_strtext.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('structure','generate')" data-i18n="w_sp_structure.8">📐 Генерирај структура</button>
      <button class="btn bbl bsm" onclick="cc('structure','expand')" data-i18n="w_sp_structure.9">➕ Прошири</button>
      <button class="btn bgh bsm" onclick="cc('structure','optimize')" data-i18n="w_sp_structure.10">⚡ Оптимизирај</button>
      <button class="btn bgh bsm" onclick="cc('structure','with_summaries')" data-i18n="w_sp_structure.11">📄 Со описи</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-structure"></div></div>
    <div class="rbox" id="r-structure"><div class="rbox-empty" data-i18n="w_r_structure.1">📐 Внеси тема и генерирај структура</div></div>
    <div class="metabar" id="m-structure"></div>
    <div class="oactions" id="oa-structure" style="display:none">
      <button class="btn bgh bsm" onclick="copyR('r-structure')" data-i18n="w_oa_structure.1">📋 Копирај</button>
      <button class="btn bgh bsm" onclick="cc('structure','full_doc_from_structure')" data-i18n="w_oa_structure.2">→ Пишувај по структура</button>
    </div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 3: КНИГА -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-book">
  <div class="phd"><span class="phd-ico">📚</span><span class="phd-title" data-i18n="w_sp_book.10">Агент Книга — Целосна Изработка</span><span class="phd-tag" data-i18n="w_sp_book.11">Монографии • Поглавија • Издаваштво</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_book.1">AI:</span>
      <button class="aibtn active claude" onclick="setAI(this,'claude','book')" data-i18n="w_sp_book.2">🔵 Claude</button>
      <button class="aibtn hybrid" onclick="setAI(this,'hybrid','book')" data-i18n="w_sp_book.3">⚡ Хибрид</button>
      <button class="aibtn gpt" onclick="setAI(this,'gpt','book')" data-i18n="w_sp_book.4">🟢 GPT-4o</button>
    </div>
    <div class="ttabs">
      <div class="ttab active" onclick="swTab('book','setup',this)" data-i18n="w_sp_book.5">⚙️ Поставки</div>
      <div class="ttab" onclick="swTab('book','write',this)" data-i18n="w_sp_book.6">✍️ Пишувај</div>
      <div class="ttab" onclick="swTab('book','biblio',this)" data-i18n="w_sp_book.7">📖 Библиографија</div>
      <div class="ttab" onclick="swTab('book','index',this)" data-i18n="w_sp_book.8">🔍 Индекс</div>
      <div class="ttab" onclick="swTab('book','output',this)" data-i18n="w_sp_book.9">📤 Финален излез</div>
    </div>
    <div class="tpanel active" id="bktab-setup">
      <div class="fg c2">
        <div><label class="flabel" data-i18n="w_bktab_setup.1">Наслов на книгата</label><input class="fi" id="bkTitle" placeholder="пр. Дипломатијата, протоколот и безбедноста" data-i18n-attr="placeholder:w_bktitle.1"></div>
        <div><label class="flabel" data-i18n="w_bktab_setup.2">Автор</label><input class="fi" id="bkAuthor" value="Доц. д-р Санде Смиљанов"></div>
      </div>
      <div class="fg c2">
        <div><label class="flabel" data-i18n="w_bktab_setup.3">Издавач</label><input class="fi" id="bkPublisher" placeholder="пр. WPA Publishing" data-i18n-attr="placeholder:w_bkpublisher.1"></div>
        <div><label class="flabel" data-i18n="w_bktab_setup.4">Тип</label>
          <select class="fs" id="bkType"><option value="monograph" data-i18n="w_bktype.1">Монографија</option><option value="handbook" data-i18n="w_bktype.2">Прирачник</option><option value="textbook" data-i18n="w_bktype.3">Учебник</option><option value="collection" data-i18n="w_bktype.4">Зборник</option></select>
        </div>
      </div>
      <div class="fg"><label class="flabel" data-i18n="w_bktab_setup.5">Опис / Апстракт на книгата</label>
        <textarea class="fta" id="bkAbstract" rows="3" placeholder="Главна теза, содржина, целна публика и научен придонес..." data-i18n-attr="placeholder:w_bkabstract.1"></textarea></div>
      <div class="fg"><label class="flabel" data-i18n="w_bktab_setup.6">Структура на поглавија</label>
        <textarea class="fta" id="bkChapters" rows="4" placeholder="1. Вовед
2. Протоколот низ историјата
3. Дипломатски церемонијал
4. Безбедност и протокол
5. Заклучок" data-i18n-attr="placeholder:w_bkchapters.1"></textarea></div>
      <div class="brow">
        <button class="btn bgo" onclick="cc('book','plan')" data-i18n="w_bktab_setup.7">📋 Генерирај целосен план</button>
        <button class="btn bgh bsm" onclick="cc('book','full_doc')" data-i18n="w_bktab_setup.8">📚 Целосна книга</button>
        <button class="btn bgh bsm" onclick="cc('book','exec_summary')" data-i18n="w_bktab_setup.9">📄 Executive Summary</button>
        <button class="btn bgh bsm" onclick="cc('book','synopsis')" data-i18n="w_bktab_setup.10">📝 Синопсис за издавач</button>
      </div>
      <div class="pbar"><div class="pfill" id="p-book-setup"></div></div>
      <div class="rbox" id="r-book-setup"><div class="rbox-empty" data-i18n="w_r_book_setup.1">📚 Пополни ги деталите за книгата</div></div>
      <div class="oactions" id="oa-book-setup" style="display:none">
        <button class="btn bgh bsm" onclick="copyR('r-book-setup')" data-i18n="w_oa_book_setup.1">📋 Копирај</button>
      </div>
    </div>
    <div class="tpanel" id="bktab-write">
      <div class="fg c3">
        <div><label class="flabel" data-i18n="w_bktab_write.1">Поглавје</label>
          <select class="fs" id="bkChapterSel"><option data-i18n="w_bkchaptersel.1">1. Вовед</option><option data-i18n="w_bkchaptersel.2">2. Теоретска рамка</option><option data-i18n="w_bkchaptersel.3">3. Анализа</option><option data-i18n="w_bkchaptersel.4">4. Дискусија</option><option data-i18n="w_bkchaptersel.5">5. Заклучок</option></select>
        </div>
        <div><label class="flabel" data-i18n="w_bktab_write.2">Должина</label>
          <select class="fs" id="bkLength"><option value="800" data-i18n="w_bklength.1">~800 зборови</option><option value="1500" selected="" data-i18n="w_bklength.2">~1500 зборови</option><option value="3000" data-i18n="w_bklength.3">~3000 зборови</option><option value="5000" data-i18n="w_bklength.4">~5000 зборови</option></select>
        </div>
        <div><label class="flabel" data-i18n="w_bktab_write.3">Стил на пишување</label>
          <select class="fs" id="bkStyle"><option value="sande" data-i18n="w_bkstyle.1">Санде стил</option><option value="academic" data-i18n="w_bkstyle.2">Строго академски</option><option value="narrative" data-i18n="w_bkstyle.3">Наративен</option></select>
        </div>
      </div>
      <div class="fg"><label class="flabel" data-i18n="w_bktab_write.4">Клучни точки за поглавјето</label>
        <textarea class="fta" id="bkKeyPoints" rows="4" placeholder="Главни аргументи, примери, цитати и точки кои мора да ги содржи поглавјето..." data-i18n-attr="placeholder:w_bkkeypoints.1"></textarea></div>
      <div class="brow">
        <button class="btn bgo" onclick="cc('book','write')" data-i18n="w_bktab_write.5">✍️ Напиши поглавје</button>
        <button class="btn bbl bsm" onclick="cc('book','expand')" data-i18n="w_bktab_write.6">📈 Прошири</button>
        <button class="btn bvi bsm" onclick="cc('book','sande_style')" data-i18n="w_bktab_write.7">👑 Санде стил</button>
        <button class="btn bgh bsm" onclick="cc('book','critique')" data-i18n="w_bktab_write.8">🔍 Рецензија</button>
      </div>
      <div class="pbar"><div class="pfill" id="p-book-write"></div></div>
      <div class="rbox" id="r-book-write"><div class="rbox-empty" data-i18n="w_r_book_write.1">✍️ Избери поглавје и клучни точки</div></div>
      <div class="oactions" id="oa-book-write" style="display:none">
        <button class="btn bgh bsm" onclick="copyR('r-book-write')" data-i18n="w_oa_book_write.1">📋 Копирај</button>
        <button class="btn bgh bsm" onclick="cc('book','expand')" data-i18n="w_oa_book_write.2">📈 Прошири</button>
        <button class="btn bgh bsm" onclick="cc('book','sande_style')" data-i18n="w_oa_book_write.3">👑 Санде стил</button>
      </div>
    </div>
    <div class="tpanel" id="bktab-biblio">
      <div class="fg c3">
        <div><label class="flabel" data-i18n="w_bktab_biblio.1">Формат</label>
          <select class="fs" id="bkCitFmt"><option data-i18n="w_bkcitfmt.1">APA 7th Edition</option><option data-i18n="w_bkcitfmt.2">Chicago</option><option data-i18n="w_bkcitfmt.3">Harvard</option><option data-i18n="w_bkcitfmt.4">MLA</option></select>
        </div>
        <div><label class="flabel" data-i18n="w_bktab_biblio.2">Тема</label><input class="fi" id="bkBibTopic" placeholder="пр. протокол и дипломатија" data-i18n-attr="placeholder:w_bkbibtopic.1"></div>
        <div><label class="flabel" data-i18n="w_bktab_biblio.3">Број на записи</label>
          <select class="fs" id="bkBibNum"><option value="10">10</option><option value="15" selected="">15</option><option value="25">25</option><option value="50">50</option></select>
        </div>
      </div>
      <div class="brow">
        <button class="btn bgo" onclick="cc('book','biblio')" data-i18n="w_bktab_biblio.4">📖 Генерирај библиографија</button>
        <button class="btn bbl bsm" onclick="cc('book','smiljanov_refs')" data-i18n="w_bktab_biblio.5">👑 Смиљанов реф.</button>
        <button class="btn bgh bsm" onclick="cc('book','annotate')" data-i18n="w_bktab_biblio.6">🔍 Анотирана</button>
      </div>
      <div class="pbar"><div class="pfill" id="p-book-biblio"></div></div>
      <div class="rbox" id="r-book-biblio"><div class="rbox-empty" data-i18n="w_r_book_biblio.1">📖 Генерирај библиографија</div></div>
      <div class="oactions" id="oa-book-biblio" style="display:none">
        <button class="btn bgh bsm" onclick="copyR('r-book-biblio')" data-i18n="w_oa_book_biblio.1">📋 Копирај</button>
      </div>
    </div>
    <div class="tpanel" id="bktab-index">
      <div class="fg c2">
        <div><label class="flabel" data-i18n="w_bktab_index.1">Тип на индекс</label>
          <select class="fs" id="bkIdxType"><option value="subject" data-i18n="w_bkidxtype.1">Предметен индекс</option><option value="name" data-i18n="w_bkidxtype.2">Именски индекс</option><option value="both" data-i18n="w_bkidxtype.3">И двата</option></select>
        </div>
        <div><label class="flabel" data-i18n="w_bktab_index.2">Термини / имиња (опционално)</label>
          <input class="fi" id="bkIdxTerms" placeholder="пр. протокол, протоколарен ред, Смиљанов..." data-i18n-attr="placeholder:w_bkidxterms.1"></div>
      </div>
      <div class="brow">
        <button class="btn bgo" onclick="cc('book','index')" data-i18n="w_bktab_index.3">🔍 Генерирај индекс</button>
        <button class="btn bgh bsm" onclick="cc('book','glossary')" data-i18n="w_bktab_index.4">📖 Речник на поими</button>
        <button class="btn bgh bsm" onclick="cc('book','abbrev')" data-i18n="w_bktab_index.5">🔤 Листа на кратенки</button>
      </div>
      <div class="pbar"><div class="pfill" id="p-book-index"></div></div>
      <div class="rbox" id="r-book-index"><div class="rbox-empty" data-i18n="w_r_book_index.1">🔍 Генерирај индекс или речник</div></div>
      <div class="oactions" id="oa-book-index" style="display:none">
        <button class="btn bgh bsm" onclick="copyR('r-book-index')" data-i18n="w_oa_book_index.1">📋 Копирај</button>
      </div>
    </div>
    <div class="tpanel" id="bktab-output">
      <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:10px;margin-bottom:14px">
        <div onclick="cc('book','full_doc')" style="background:var(--surf2);border:1px solid var(--line);border-radius:10px;padding:16px;text-align:center;cursor:pointer" onmouseover="this.style.borderColor='var(--gold)'" onmouseout="this.style.borderColor='var(--line)'">
          <div style="font-size:24px">📚</div><div style="font-weight:700;color:#fff;font-size:13px;margin-top:6px" data-i18n="w_bktab_output.1">Целосна книга</div><div style="font-size:11px;color:var(--muted)" data-i18n="w_bktab_output.2">Сите делови</div></div>
        <div onclick="cc('book','exec_summary')" style="background:var(--surf2);border:1px solid var(--line);border-radius:10px;padding:16px;text-align:center;cursor:pointer" onmouseover="this.style.borderColor='var(--gold)'" onmouseout="this.style.borderColor='var(--line)'">
          <div style="font-size:24px">📄</div><div style="font-weight:700;color:#fff;font-size:13px;margin-top:6px" data-i18n="w_bktab_output.3">Executive Summary</div><div style="font-size:11px;color:var(--muted)" data-i18n="w_bktab_output.4">400-500 зборови</div></div>
        <div onclick="cc('book','synopsis')" style="background:var(--surf2);border:1px solid var(--line);border-radius:10px;padding:16px;text-align:center;cursor:pointer" onmouseover="this.style.borderColor='var(--gold)'" onmouseout="this.style.borderColor='var(--line)'">
          <div style="font-size:24px">📝</div><div style="font-weight:700;color:#fff;font-size:13px;margin-top:6px" data-i18n="w_bktab_output.5">Синопсис</div><div style="font-size:11px;color:var(--muted)" data-i18n="w_bktab_output.6">За издавач</div></div>
      </div>
      <div class="pbar"><div class="pfill" id="p-book-output"></div></div>
      <div class="rbox" id="r-book-output"><div class="rbox-empty" data-i18n="w_r_book_output.1">📤 Избери финален излез</div></div>
      <div class="oactions" id="oa-book-output" style="display:none">
        <button class="btn bgh bsm" onclick="copyR('r-book-output')" data-i18n="w_oa_book_output.1">📋 Копирај</button>
      </div>
    </div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 4: АНАЛИЗА -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-analyze">
  <div class="phd"><span class="phd-ico">🔬</span><span class="phd-title" data-i18n="w_sp_analyze.7">Агент Анализа — Книги и Документи</span><span class="phd-tag" data-i18n="w_sp_analyze.8">PDF анализа • Екстракција • Синтеза</span></div>
  <div class="pbody">
    <div class="dropzone" id="dropZone" onclick="document.getElementById('fileIn').click()" ondragover="ev.preventDefault();this.classList.add('drag-over')" ondragleave="this.classList.remove('drag-over')" ondrop="handleDrop(event)">
      <input type="file" id="fileIn" multiple="" accept=".pdf,.txt,.md" style="display:none" onchange="handleFiles(this.files)">
      <div class="dropzone-ico">📂</div>
      <div class="dropzone-txt" data-i18n-html="w_dropzone.2">Влечи PDF/TXT/MD тука или клик за прикачување<br><small style="font-size:11px" data-i18n="w_dropzone.1">Макс 3 фајлови · 5MB по фајл</small></div>
    </div>
    <div id="fileList"></div>
    <div class="fg">
      <label class="flabel" data-i18n="w_sp_analyze.1">Прашање / Фокус на анализата</label>
      <textarea class="fta" id="analyzeQ" rows="2" placeholder="пр. 'Кои се главните аргументи?' или 'Извлечи цитати за Виенска конвенција'..." data-i18n-attr="placeholder:w_analyzeq.1"></textarea>
    </div>
    <div class="fg">
      <label class="flabel" data-i18n="w_sp_analyze.2">Режим на анализа</label>
      <select class="fs" id="analyzeMode">
        <option value="general" data-i18n="w_analyzemode.1">Општа анализа</option><option value="citations" data-i18n="w_analyzemode.2">Екстракција на цитати</option>
        <option value="themes" data-i18n="w_analyzemode.3">Тематска анализа</option><option value="summary" data-i18n="w_analyzemode.4">Длабоко резиме</option>
        <option value="compare" data-i18n="w_analyzemode.5">Компаративна анализа</option><option value="keywords" data-i18n="w_analyzemode.6">Клучни поими</option>
      </select>
    </div>
    <div class="brow">
      <button class="btn bgo" onclick="runAnalyze(document.getElementById('analyzeMode').value)" data-i18n="w_sp_analyze.3">🔬 Анализирај</button>
      <button class="btn bgh bsm" onclick="runAnalyze('citations')" data-i18n="w_sp_analyze.4">📖 Извлечи цитати</button>
      <button class="btn bgh bsm" onclick="runAnalyze('themes')" data-i18n="w_sp_analyze.5">🎯 Теми</button>
      <button class="btn bgh bsm" onclick="runAnalyze('summary')" data-i18n="w_sp_analyze.6">📄 Резиме</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-analyze"></div></div>
    <div class="rbox" id="r-analyze"><div class="rbox-empty" data-i18n="w_r_analyze.1">🔬 Прикачи книга/документ за анализа</div></div>
    <div class="metabar" id="m-analyze"></div>
    <div class="oactions" id="oa-analyze" style="display:none">
      <button class="btn bgh bsm" onclick="copyR('r-analyze')" data-i18n="w_oa_analyze.1">📋 Копирај</button>
    </div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 5: СЕМАНТИКА -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-semantic">
  <div class="phd"><span class="phd-ico">🧠</span><span class="phd-title" data-i18n="w_sp_semantic.11">Агент Семантика — Архитектура</span><span class="phd-tag" data-i18n="w_sp_semantic.12">Арка • Кохерентност • Логика</span></div>
  <div class="pbody">
    <div class="fg"><label class="flabel" data-i18n="w_sp_semantic.6">Тема на трудот</label><input class="fi" id="semTopic" placeholder="пр. Пресеансот во дипломатскиот протокол" data-i18n-attr="placeholder:w_semtopic.1"></div>
    <div class="fg c3">
      <div><label class="flabel" data-i18n="w_sp_semantic.1">① Вовед</label><textarea class="fta" id="semIntro" rows="3" placeholder="Тезата и воведните аргументи..." data-i18n-attr="placeholder:w_semintro.1"></textarea></div>
      <div><label class="flabel" data-i18n="w_sp_semantic.2">② Развој / Заплет</label><textarea class="fta" id="semDev" rows="3" placeholder="Главните аргументи и анализата..." data-i18n-attr="placeholder:w_semdev.1"></textarea></div>
      <div><label class="flabel" data-i18n="w_sp_semantic.3">③ Заклучок</label><textarea class="fta" id="semConc" rows="3" placeholder="Синтезата и финалните согледувања..." data-i18n-attr="placeholder:w_semconc.1"></textarea></div>
    </div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_semantic.4">Клучни концепти</label><input class="fi" id="semConcepts" placeholder="протокол, протоколарен ред, дипломатија..." data-i18n-attr="placeholder:w_semconcepts.1"></div>
      <div><label class="flabel" data-i18n="w_sp_semantic.5">Логичка нишка</label><input class="fi" id="semThread" placeholder="пр. 'Протоколот обезбедува ред и предвидливост'" data-i18n-attr="placeholder:w_semthread.1"></div>
    </div>
    <div class="brow">
      <button class="btn bgo" onclick="runSemantic('full')" data-i18n="w_sp_semantic.7">🧠 Анализирај арката</button>
      <button class="btn bbl bsm" onclick="runSemantic('gaps')" data-i18n="w_sp_semantic.8">🔍 Најди празнини</button>
      <button class="btn bgh bsm" onclick="runSemantic('map')" data-i18n="w_sp_semantic.9">🗺️ Концептна мапа</button>
      <button class="btn bgh bsm" onclick="cc('semantic','coherence')" data-i18n="w_sp_semantic.10">📊 Кохерентност</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-semantic"></div></div>
    <div class="rbox" id="r-semantic"><div class="rbox-empty" data-i18n="w_r_semantic.1">🧠 Внеси ги деловите за семантичка анализа</div></div>
    <div class="oactions" id="oa-semantic" style="display:none">
      <button class="btn bgh bsm" onclick="copyR('r-semantic')" data-i18n="w_oa_semantic.1">📋 Копирај</button>
    </div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 6: PPP -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-ppp">
  <div class="phd"><span class="phd-ico">📊</span><span class="phd-title" data-i18n="w_sp_ppp.4">Агент PPP — Презентации</span><span class="phd-tag" data-i18n="w_sp_ppp.5">Слајдови • Говорни белешки • Q&amp;A</span></div>
  <div class="pbody">
    <div class="ttabs">
      <div class="ttab active" onclick="swTab('ppp','create',this)" data-i18n="w_sp_ppp.1">⚙️ Создај</div>
      <div class="ttab" onclick="swTab('ppp','preview',this)" data-i18n="w_sp_ppp.2">👁️ Преглед</div>
      <div class="ttab" onclick="swTab('ppp','notes',this)" data-i18n="w_sp_ppp.3">🎤 Белешки &amp; Q&amp;A</div>
    </div>
    <div class="tpanel active" id="ppptab-create">
      <div class="fg c2">
        <div><label class="flabel" data-i18n="w_ppptab_create.1">Наслов на презентацијата</label><input class="fi" id="pppTitle" placeholder="пр. Дипломатски протокол при официјална државна посета" data-i18n-attr="placeholder:w_ppptitle.1"></div>
        <div><label class="flabel" data-i18n="w_ppptab_create.2">Автор</label><input class="fi" id="pppAuthor" value="Доц. д-р Санде Смиљанов | WPA"></div>
      </div>
      <div class="fg c2">
        <div><label class="flabel" data-i18n="w_ppptab_create.3">Тип</label>
          <select class="fs" id="pppType"><option value="academic" data-i18n="w_ppptype.1">Академска</option><option value="institutional" data-i18n="w_ppptype.2">Институционална</option><option value="training" data-i18n="w_ppptype.3">Обука</option><option value="keynote" data-i18n="w_ppptype.4">Keynote</option></select>
        </div>
        <div><label class="flabel" data-i18n="w_ppptab_create.4">Број на слајдови</label>
          <select class="fs" id="pppSlides"><option value="8">8</option><option value="12" selected="">12</option><option value="16">16</option><option value="20">20</option></select>
        </div>
      </div>
      <div class="fg"><label class="flabel" data-i18n="w_ppptab_create.5">Содржина / Клучни точки</label>
        <textarea class="fta" id="pppContent" rows="3" placeholder="Главните теми, аргументи и пораки на презентацијата..." data-i18n-attr="placeholder:w_pppcontent.1"></textarea></div>
      <div class="brow">
        <button class="btn bgo" onclick="cc('ppp','generate')" data-i18n="w_ppptab_create.6">📊 Генерирај слајдови</button>
        <button class="btn bbl bsm" onclick="cc('ppp','full_slides')" data-i18n="w_ppptab_create.7">🎯 Сите слајдови</button>
        <button class="btn bgh bsm" onclick="cc('ppp','outline')" data-i18n="w_ppptab_create.8">📋 Структура</button>
      </div>
      <div class="pbar"><div class="pfill" id="p-ppp-create"></div></div>
      <div class="rbox" id="r-ppp-create"><div class="rbox-empty" data-i18n="w_r_ppp_create.1">📊 Внеси детали и генерирај презентација</div></div>
      <div class="oactions" id="oa-ppp-create" style="display:none">
        <button class="btn bgh bsm" onclick="copyR('r-ppp-create')" data-i18n="w_oa_ppp_create.1">📋 Копирај</button>
      </div>
    </div>
    <div class="tpanel" id="ppptab-preview">
      <div class="slide-preview" id="slideDisplay"><h2 data-i18n="w_slidedisplay.4">Наслов на слајдот</h2><ul><li data-i18n="w_slidedisplay.1">Прва точка</li><li data-i18n="w_slidedisplay.2">Втора точка</li><li data-i18n="w_slidedisplay.3">Трета точка</li></ul></div>
      <div class="slide-nav">
        <button onclick="navSlide(-1)" data-i18n="w_ppptab_preview.1">← Претходен</button>
        <span class="slide-counter" id="slideCtr">0/0</span>
        <button onclick="navSlide(1)" data-i18n="w_ppptab_preview.2">Следен →</button>
      </div>
      <div class="slide-list" id="slideList"></div>
    </div>
    <div class="tpanel" id="ppptab-notes">
      <div class="fg c2">
        <div><label class="flabel" data-i18n="w_ppptab_notes.1">Траење (минути)</label><input class="fi" id="pppDuration" value="45"></div>
        <div><label class="flabel" data-i18n="w_ppptab_notes.2">Формат</label><select class="fs" id="pppNotesFormat"><option value="detailed" data-i18n="w_pppnotesformat.1">Детални белешки</option><option value="brief" data-i18n="w_pppnotesformat.2">Кратки белешки</option></select></div>
      </div>
      <div class="brow">
        <button class="btn bgo" onclick="cc('ppp','speaker_notes')" data-i18n="w_ppptab_notes.3">🎤 Говорни белешки</button>
        <button class="btn bbl bsm" onclick="cc('ppp','qa_prep')" data-i18n="w_ppptab_notes.4">❓ Q&amp;A подготовка</button>
        <button class="btn bgh bsm" onclick="cc('ppp','elevator')" data-i18n="w_ppptab_notes.5">⚡ Elevator Pitch</button>
      </div>
      <div class="pbar"><div class="pfill" id="p-ppp-notes"></div></div>
      <div class="rbox" id="r-ppp-notes"><div class="rbox-empty" data-i18n="w_r_ppp_notes.1">🎤 Генерирај говорни белешки или Q&amp;A</div></div>
      <div class="oactions" id="oa-ppp-notes" style="display:none">
        <button class="btn bgh bsm" onclick="copyR('r-ppp-notes')" data-i18n="w_oa_ppp_notes.1">📋 Копирај</button>
      </div>
    </div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENTS 7-11: PROTOCOL, DIPLOMACY, SECURITY, STYLIST, CITATIONS -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-protocol">
  <div class="phd"><span class="phd-ico">🎩</span><span class="phd-title" data-i18n="w_sp_protocol.13">Агент Протокол — Експерт</span><span class="phd-tag" data-i18n="w_sp_protocol.14">Виенска конвенција • Пресеанс • Церемонијал</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_protocol.3">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','protocol')" data-i18n="w_sp_protocol.4">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','protocol')" data-i18n="w_sp_protocol.5">⚡ Хибрид</button><button class="aibtn gpt" onclick="setAI(this,'gpt','protocol')" data-i18n="w_sp_protocol.6">🟢 GPT-4o</button></div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_protocol.1">Тип на барање</label>
        <select class="fs" id="protType"><option value="state_visit" data-i18n="w_prottype.1">Државна посета</option><option value="official_visit" data-i18n="w_prottype.2">Официјална посета</option><option value="conference" data-i18n="w_prottype.3">Меѓународна конференција</option><option value="ceremony" data-i18n="w_prottype.4">Државна церемонија</option><option value="seating" data-i18n="w_prottype.5">Ред на седење</option><option value="precedence" data-i18n="w_prottype.6">Пресеанс листа</option><option value="flags" data-i18n="w_prottype.7">Протокол на знамиња</option><option value="vip" data-i18n="w_prottype.8">VIP заштита</option></select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_protocol.2">Аспект</label>
        <select class="fs" id="protAspect"><option value="analyze" data-i18n="w_protaspect.1">Анализа</option><option value="checklist" data-i18n="w_protaspect.2">Чеклиста</option><option value="errors" data-i18n="w_protaspect.3">Чести грешки</option><option value="vienna" data-i18n="w_protaspect.4">Виенска конвенција</option></select>
      </div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_protocol.7">Детали за ситуацијата / Прашање</label><textarea class="fta" id="protDet" rows="4" placeholder="Опишете ја конкретната ситуација, учесниците, нивниот ранг и специфичните протоколарни прашања..." data-i18n-attr="placeholder:w_protdet.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('protocol','analyze')" data-i18n="w_sp_protocol.8">🎩 Анализирај</button>
      <button class="btn bbl bsm" onclick="cc('protocol','checklist')" data-i18n="w_sp_protocol.9">✅ Чеклиста</button>
      <button class="btn bgh bsm" onclick="cc('protocol','viena')" data-i18n="w_sp_protocol.10">⚖️ Виенска конвенција</button>
      <button class="btn bgh bsm" onclick="cc('protocol','errors')" data-i18n="w_sp_protocol.11">⚠️ Чести грешки</button>
      <button class="btn bgh bsm" onclick="cc('protocol','precedence_list')" data-i18n="w_sp_protocol.12">🏆 Пресеанс листа</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-protocol"></div></div>
    <div class="rbox" id="r-protocol"><div class="rbox-empty" data-i18n="w_r_protocol.1">🎩 Внеси детали за протоколарен советувач</div></div>
    <div class="oactions" id="oa-protocol" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-protocol')" data-i18n="w_oa_protocol.1">📋 Копирај</button></div>
  </div>
</div>

<div class="sp panel" id="sp-diplomacy">
  <div class="phd"><span class="phd-ico">🌍</span><span class="phd-title" data-i18n="w_sp_diplomacy.12">Агент Дипломатија — Анализа</span><span class="phd-tag" data-i18n="w_sp_diplomacy.13">Меѓународни односи • Стратегија • Одбрана</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_diplomacy.3">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','diplomacy')" data-i18n="w_sp_diplomacy.4">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','diplomacy')" data-i18n="w_sp_diplomacy.5">⚡ Хибрид</button><button class="aibtn gpt" onclick="setAI(this,'gpt','diplomacy')" data-i18n="w_sp_diplomacy.6">🟢 GPT-4o</button></div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_diplomacy.1">Дипломатски аспект</label>
        <select class="fs" id="dipAsp"><option value="bilateral" data-i18n="w_dipasp.1">Билатерални односи</option><option value="multilateral" data-i18n="w_dipasp.2">Мултилатерална дипломатија</option><option value="defence" data-i18n="w_dipasp.3">Одбранбена дипломатија</option><option value="protocol" data-i18n="w_dipasp.4">Дипломатски протокол</option><option value="crisis" data-i18n="w_dipasp.5">Кризна дипломатија</option><option value="economic" data-i18n="w_dipasp.6">Економска дипломатија</option></select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_diplomacy.2">Организациска рамка</label>
        <select class="fs" id="dipOrg"><option value="bilateral" data-i18n="w_diporg.1">Билатерална</option><option value="un" data-i18n="w_diporg.2">ОН</option><option value="nato" data-i18n="w_diporg.3">НАТО</option><option value="eu" data-i18n="w_diporg.4">ЕУ</option><option value="osce" data-i18n="w_diporg.5">ОБСЕ</option></select>
      </div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_diplomacy.7">Ситуација / Тема за анализа</label><textarea class="fta" id="dipDet" rows="4" placeholder="Опишете ја дипломатската ситуација, актерите, целите и специфичните аналитички прашања..." data-i18n-attr="placeholder:w_dipdet.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('diplomacy','analyze')" data-i18n="w_sp_diplomacy.8">🌍 Дипломатска анализа</button>
      <button class="btn bbl bsm" onclick="cc('diplomacy','strategy')" data-i18n="w_sp_diplomacy.9">♟️ Стратегија</button>
      <button class="btn bgh bsm" onclick="cc('diplomacy','historical')" data-i18n="w_sp_diplomacy.10">📜 Историски преседани</button>
      <button class="btn bgh bsm" onclick="cc('diplomacy','defence')" data-i18n="w_sp_diplomacy.11">🛡️ Одбранбена дипломатија</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-diplomacy"></div></div>
    <div class="rbox" id="r-diplomacy"><div class="rbox-empty" data-i18n="w_r_diplomacy.1">🌍 Внеси ситуација за дипломатска анализа</div></div>
    <div class="oactions" id="oa-diplomacy" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-diplomacy')" data-i18n="w_oa_diplomacy.1">📋 Копирај</button></div>
  </div>
</div>

<div class="sp panel" id="sp-security">
  <div class="phd"><span class="phd-ico">🛡️</span><span class="phd-title" data-i18n="w_sp_security.12">Агент Безбедност — Одбрана</span><span class="phd-tag" data-i18n="w_sp_security.13">SWOT • Ризици • Одбранбена дипломатија</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_security.3">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','security')" data-i18n="w_sp_security.4">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','security')" data-i18n="w_sp_security.5">⚡ Хибрид</button><button class="aibtn gpt" onclick="setAI(this,'gpt','security')" data-i18n="w_sp_security.6">🟢 GPT-4o</button></div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_security.1">Тип на анализа</label>
        <select class="fs" id="secType"><option value="swot" data-i18n="w_sectype.1">SWOT анализа</option><option value="risk" data-i18n="w_sectype.2">Проценка на ризици</option><option value="threat" data-i18n="w_sectype.3">Безбедносна закана</option><option value="vip" data-i18n="w_sectype.4">VIP заштитен протокол</option><option value="defence" data-i18n="w_sectype.5">Одбранбена дипломатија</option></select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_security.2">Ниво</label>
        <select class="fs" id="secLevel"><option value="national" data-i18n="w_seclevel.1">Национален</option><option value="regional" data-i18n="w_seclevel.2">Регионален</option><option value="international" data-i18n="w_seclevel.3">Меѓународен</option></select>
      </div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_security.7">Ситуација / Контекст</label><textarea class="fta" id="secDet" rows="4" placeholder="Опишете ја безбедносната ситуација, актерите, заканите и специфичните прашања..." data-i18n-attr="placeholder:w_secdet.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('security','analyze')" data-i18n="w_sp_security.8">🛡️ Безбедносна анализа</button>
      <button class="btn bbl bsm" onclick="cc('security','risk')" data-i18n="w_sp_security.9">⚠️ Матрица на ризици</button>
      <button class="btn bgh bsm" onclick="cc('security','defensive')" data-i18n="w_sp_security.10">🎯 Одбранбена дипломатија</button>
      <button class="btn bgh bsm" onclick="cc('security','vip')" data-i18n="w_sp_security.11">👤 VIP протокол</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-security"></div></div>
    <div class="rbox" id="r-security"><div class="rbox-empty" data-i18n="w_r_security.1">🛡️ Внеси ситуација за безбедносна анализа</div></div>
    <div class="oactions" id="oa-security" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-security')" data-i18n="w_oa_security.1">📋 Копирај</button></div>
  </div>
</div>

<div class="sp panel" id="sp-stylist">
  <div class="phd"><span class="phd-ico">✨</span><span class="phd-title" data-i18n="w_sp_stylist.17">Агент Стилист — Јазик</span><span class="phd-tag" data-i18n="w_sp_stylist.18">Преработка • Читливост • Санде стил</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_stylist.1">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','stylist')" data-i18n="w_sp_stylist.2">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','stylist')" data-i18n="w_sp_stylist.3">⚡ Хибрид</button><button class="aibtn gpt" onclick="setAI(this,'gpt','stylist')" data-i18n="w_sp_stylist.4">🟢 GPT-4o</button></div>
    <div class="stsw">
      <span style="font-size:11px;color:var(--muted);font-weight:700;align-self:center" data-i18n="w_sp_stylist.5">СТИЛ:</span>
      <button class="ssb active" onclick="setSt('sande',this)" data-i18n="w_sp_stylist.6">👑 Санде</button>
      <button class="ssb" onclick="setSt('academic',this)" data-i18n="w_sp_stylist.7">🎓 Академски</button>
      <button class="ssb" onclick="setSt('diplomatic',this)" data-i18n="w_sp_stylist.8">🌍 Дипломатски</button>
      <button class="ssb" onclick="setSt('institutional',this)" data-i18n="w_sp_stylist.9">🏛️ Институционален</button>
      <button class="ssb" onclick="setSt('nato',this)" data-i18n="w_sp_stylist.10">⚔️ NATO стандард</button>
    </div>
    <div class="fg">
      <label class="flabel" data-i18n="w_sp_stylist.11">Профил на публиката</label>
      <select class="fs" id="stProfile" style="margin-bottom:10px">
        <option value="academic" data-i18n="w_stprofile.1">Академска публика</option><option value="diplomatic" data-i18n="w_stprofile.2">Дипломатски кор</option>
        <option value="institutional" data-i18n="w_stprofile.3">Институционален орган</option><option value="general" data-i18n="w_stprofile.4">Широка јавност</option>
      </select>
      <label class="flabel" data-i18n="w_sp_stylist.12">Текст за преработка</label>
      <textarea class="fta" id="stText" rows="7" placeholder="Залепи го текстот кој треба да биде преработен..." data-i18n-attr="placeholder:w_sttext.1"></textarea>
    </div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('stylist','rewrite')" data-i18n="w_sp_stylist.13">✍️ Преработи</button>
      <button class="btn bbl bsm" onclick="cc('stylist','elevate')" data-i18n="w_sp_stylist.14">🚀 Подигни ниво</button>
      <button class="btn bgh bsm" onclick="cc('stylist','readability')" data-i18n="w_sp_stylist.15">📖 Анализа читливост</button>
      <button class="btn bgh bsm" onclick="cc('stylist','sande_voice')" data-i18n="w_sp_stylist.16">👑 Санде глас</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-stylist"></div></div>
    <div class="rbox" id="r-stylist"><div class="rbox-empty" data-i18n="w_r_stylist.1">✨ Залепи текст за стилска преработка</div></div>
    <div class="oactions" id="oa-stylist" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-stylist')" data-i18n="w_oa_stylist.1">📋 Копирај</button></div>
  </div>
</div>

<div class="sp panel" id="sp-citations">
  <div class="phd"><span class="phd-ico">📖</span><span class="phd-title" data-i18n="w_sp_citations.11">Агент Цитати — Библиографија</span><span class="phd-tag" data-i18n="w_sp_citations.12">APA • Chicago • Harvard • Смиљанов</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_citations.4">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','citations')" data-i18n="w_sp_citations.5">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','citations')" data-i18n="w_sp_citations.6">⚡ Хибрид</button></div>
    <div class="fg c3">
      <div><label class="flabel" data-i18n="w_sp_citations.1">Формат</label>
        <select class="fs" id="ctFmt"><option data-i18n="w_ctfmt.1">APA 7th Edition</option><option data-i18n="w_ctfmt.2">Chicago 17th</option><option data-i18n="w_ctfmt.3">Harvard</option><option data-i18n="w_ctfmt.4">MLA</option><option data-i18n="w_ctfmt.5">IEEE</option></select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_citations.2">Тема</label><input class="fi" id="ctTopic" placeholder="пр. протокол и дипломатија" data-i18n-attr="placeholder:w_cttopic.1"></div>
      <div><label class="flabel" data-i18n="w_sp_citations.3">Број записи</label>
        <select class="fs" id="ctNum"><option value="5">5</option><option value="10">10</option><option value="15" selected="">15</option><option value="25">25</option><option value="50">50</option></select>
      </div>
    </div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('citations','generate')" data-i18n="w_sp_citations.7">📖 Генерирај библиографија</button>
      <button class="btn bbl bsm" onclick="cc('citations','smiljanov')" data-i18n="w_sp_citations.8">👑 Смиљанов реф.</button>
      <button class="btn bgh bsm" onclick="cc('citations','verify')" data-i18n="w_sp_citations.9">✅ Верификација</button>
      <button class="btn bgh bsm" onclick="cc('citations','annotate')" data-i18n="w_sp_citations.10">🔍 Анотирана</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-citations"></div></div>
    <div class="rbox" id="r-citations"><div class="rbox-empty" data-i18n="w_r_citations.1">📖 Генерирај библиографија</div></div>
    <div class="oactions" id="oa-citations" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-citations')" data-i18n="w_oa_citations.1">📋 Копирај</button></div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 12: УРЕДНИК (NEW) -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-editor">
  <div class="phd"><span class="phd-ico">✍️</span><span class="phd-title" data-i18n-html="w_sp_editor.13">Агент Уредник <span class="badge badge-new" data-i18n="w_sp_editor.3">NEW</span></span><span class="phd-tag" data-i18n="w_sp_editor.14">Уредување • Полирање • Финален слој</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_editor.4">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','editor')" data-i18n="w_sp_editor.5">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','editor')" data-i18n="w_sp_editor.6">⚡ Хибрид</button><button class="aibtn gpt" onclick="setAI(this,'gpt','editor')" data-i18n="w_sp_editor.7">🟢 GPT-4o</button></div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_editor.1">Тип на уредување</label>
        <select class="fs" id="edType">
          <option value="full" data-i18n="w_edtype.1">Комплетно уредување</option>
          <option value="structural" data-i18n="w_edtype.2">Структурно</option>
          <option value="language" data-i18n="w_edtype.3">Јазично/стилско</option>
          <option value="consistency" data-i18n="w_edtype.4">Конзистентност</option>
          <option value="flow" data-i18n="w_edtype.5">Проток и транзиции</option>
          <option value="final" data-i18n="w_edtype.6">Финален преглед</option>
        </select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_editor.2">Ниво на интервенција</label>
        <select class="fs" id="edLevel">
          <option value="light" data-i18n="w_edlevel.1">Лесно (само јасност)</option>
          <option value="medium" selected="" data-i18n="w_edlevel.2">Средно (структура + јазик)</option>
          <option value="heavy" data-i18n="w_edlevel.3">Длабоко (целосна преработка)</option>
        </select>
      </div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_editor.8">Текст за уредување</label>
      <textarea class="fta" id="edText" rows="8" placeholder="Залепи го текстот кој треба да биде уреден. Агентот Уредник ќе направи структурна, јазична и стилска обработка..." data-i18n-attr="placeholder:w_edtext.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('editor','full')" data-i18n="w_sp_editor.9">✍️ Комплетно уредување</button>
      <button class="btn bbl bsm" onclick="cc('editor','track_changes')" data-i18n="w_sp_editor.10">📝 Забелешки за промени</button>
      <button class="btn bgh bsm" onclick="cc('editor','improve_flow')" data-i18n="w_sp_editor.11">🌊 Подобри проток</button>
      <button class="btn bgh bsm" onclick="cc('editor','academic_polish')" data-i18n="w_sp_editor.12">🎓 Академско полирање</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-editor"></div></div>
    <div class="rbox" id="r-editor"><div class="rbox-empty" data-i18n="w_r_editor.1">✍️ Залепи текст за уредување</div></div>
    <div class="oactions" id="oa-editor" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-editor')" data-i18n="w_oa_editor.1">📋 Копирај</button></div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 13: РЕЦЕНЗЕНТ (NEW) -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-reviewer">
  <div class="phd"><span class="phd-ico">🧐</span><span class="phd-title" data-i18n-html="w_sp_reviewer.12">Агент Рецензент <span class="badge badge-new" data-i18n="w_sp_reviewer.3">NEW</span></span><span class="phd-tag" data-i18n="w_sp_reviewer.13">Академска рецензија • Вердикт • Препораки</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_reviewer.4">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','reviewer')" data-i18n="w_sp_reviewer.5">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','reviewer')" data-i18n="w_sp_reviewer.6">⚡ Хибрид</button></div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_reviewer.1">Тип на рецензија</label>
        <select class="fs" id="revType">
          <option value="full" data-i18n="w_revtype.1">Целосна рецензија</option>
          <option value="blind" data-i18n="w_revtype.2">Blind peer review</option>
          <option value="thesis" data-i18n="w_revtype.3">Оценка на теза</option>
          <option value="methodology" data-i18n="w_revtype.4">Методологија</option>
          <option value="contribution" data-i18n="w_revtype.5">Научен придонес</option>
        </select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_reviewer.2">Стандард</label>
        <select class="fs" id="revStandard">
          <option value="academic" data-i18n="w_revstandard.1">Академски журнал</option>
          <option value="conference" data-i18n="w_revstandard.2">Конференција</option>
          <option value="phd" data-i18n="w_revstandard.3">Докторска дисертација</option>
          <option value="monograph" data-i18n="w_revstandard.4">Монографија</option>
        </select>
      </div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_reviewer.7">Труд / Текст за рецензија</label>
      <textarea class="fta" id="revText" rows="8" placeholder="Залепи го трудот, поглавјето или текстот за академска рецензија..." data-i18n-attr="placeholder:w_revtext.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('reviewer','full')" data-i18n="w_sp_reviewer.8">🧐 Рецензирај</button>
      <button class="btn bbl bsm" onclick="cc('reviewer','quick')" data-i18n="w_sp_reviewer.9">⚡ Брза рецензија</button>
      <button class="btn bgh bsm" onclick="cc('reviewer','strengths')" data-i18n="w_sp_reviewer.10">✅ Силни страни</button>
      <button class="btn bgh bsm" onclick="cc('reviewer','verdict')" data-i18n="w_sp_reviewer.11">⚖️ Финален вердикт</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-reviewer"></div></div>
    <div class="rbox" id="r-reviewer"><div class="rbox-empty" data-i18n="w_r_reviewer.1">🧐 Залепи труд за академска рецензија</div></div>
    <div class="oactions" id="oa-reviewer" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-reviewer')" data-i18n="w_oa_reviewer.1">📋 Копирај</button></div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 14: ПЛАГИЈАТ (NEW) -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-plagiat">
  <div class="phd"><span class="phd-ico">🔍</span><span class="phd-title" data-i18n-html="w_sp_plagiat.12">Агент Плагијат <span class="badge badge-new" data-i18n="w_sp_plagiat.3">NEW</span></span><span class="phd-tag" data-i18n="w_sp_plagiat.13">Интегритет • Атрибуција • Оригиналност</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_plagiat.4">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','plagiat')" data-i18n="w_sp_plagiat.5">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','plagiat')" data-i18n="w_sp_plagiat.6">⚡ Хибрид</button></div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_plagiat.1">Тип на проверка</label>
        <select class="fs" id="plagType">
          <option value="full" data-i18n="w_plagtype.1">Целосна проверка</option>
          <option value="attribution" data-i18n="w_plagtype.2">Проверка на атрибуција</option>
          <option value="self" data-i18n="w_plagtype.3">Само-плагијат</option>
          <option value="paraphrase" data-i18n="w_plagtype.4">Парафраза без атрибуција</option>
        </select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_plagiat.2">Бази за проверка</label>
        <select class="fs" id="plagBases">
          <option value="all" data-i18n="w_plagbases.1">Сите бази</option>
          <option value="academic" data-i18n="w_plagbases.2">Академски (Scholar, JSTOR)</option>
          <option value="cobiss" data-i18n="w_plagbases.3">COBISS + WPA</option>
        </select>
      </div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_plagiat.7">Текст за проверка</label>
      <textarea class="fta" id="plagText" rows="8" placeholder="Залепи го трудот или пасусите за проверка на академски интегритет и оригиналност..." data-i18n-attr="placeholder:w_plagtext.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('plagiat','full')" data-i18n="w_sp_plagiat.8">🔍 Провери интегритет</button>
      <button class="btn bbl bsm" onclick="cc('plagiat','attribution')" data-i18n="w_sp_plagiat.9">📌 Провери атрибуција</button>
      <button class="btn bgh bsm" onclick="cc('plagiat','report')" data-i18n="w_sp_plagiat.10">📊 Извештај</button>
      <button class="btn bgh bsm" onclick="cc('plagiat','fix')" data-i18n="w_sp_plagiat.11">🔧 Предложи поправки</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-plagiat"></div></div>
    <div class="rbox" id="r-plagiat"><div class="rbox-empty" data-i18n="w_r_plagiat.1">🔍 Залепи текст за проверка на интегритет</div></div>
    <div class="oactions" id="oa-plagiat" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-plagiat')" data-i18n="w_oa_plagiat.1">📋 Копирај</button></div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 15: WPA PRESS (NEW) -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-press">
  <div class="phd"><span class="phd-ico">📰</span><span class="phd-title" data-i18n-html="w_sp_press.14">WPA Press <span class="badge badge-new" data-i18n="w_sp_press.4">NEW</span></span><span class="phd-tag" data-i18n="w_sp_press.15">Соопштенија • Статии • Комуникации</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_press.5">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','press')" data-i18n="w_sp_press.6">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','press')" data-i18n="w_sp_press.7">⚡ Хибрид</button><button class="aibtn gpt" onclick="setAI(this,'gpt','press')" data-i18n="w_sp_press.8">🟢 GPT-4o</button></div>
    <div class="fg c3">
      <div><label class="flabel" data-i18n="w_sp_press.1">Тип</label>
        <select class="fs" id="prType">
          <option value="press_release" data-i18n="w_prtype.1">Соопштение за медиуми</option>
          <option value="article" data-i18n="w_prtype.2">Академска статија</option>
          <option value="blog" data-i18n="w_prtype.3">WPA Blog пост</option>
          <option value="newsletter" data-i18n="w_prtype.4">Билтен</option>
          <option value="announcement" data-i18n="w_prtype.5">Официјална најава</option>
          <option value="social" data-i18n="w_prtype.6">Социјални мрежи пакет</option>
          <option value="interview" data-i18n="w_prtype.7">Интервју одговори</option>
        </select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_press.2">Јазик</label>
        <select class="fs" id="prLang"><option value="mk" data-i18n="w_prlang.1">Македонски</option><option value="en" data-i18n="w_prlang.2">English</option><option value="both" data-i18n="w_prlang.3">МК + EN</option></select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_press.3">Тон</label>
        <select class="fs" id="prTone"><option value="formal" data-i18n="w_prtone.1">Формален</option><option value="academic" data-i18n="w_prtone.2">Академски</option><option value="institutional" data-i18n="w_prtone.3">Институционален</option><option value="media" data-i18n="w_prtone.4">Медиумски</option></select>
      </div>
    </div>
    <div class="fg"><label class="flabel" data-i18n="w_sp_press.9">Тема / Содржина / Пораки</label>
      <textarea class="fta" id="prContent" rows="4" placeholder="Темата, настанот, клучните пораки или содржината за генерирање..." data-i18n-attr="placeholder:w_prcontent.1"></textarea></div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('press','write')" data-i18n="w_sp_press.10">📰 Генерирај</button>
      <button class="btn bbl bsm" onclick="cc('press','social_pack')" data-i18n="w_sp_press.11">📱 Социјален пакет</button>
      <button class="btn bgh bsm" onclick="cc('press','headline')" data-i18n="w_sp_press.12">🎯 Наслов пакет</button>
      <button class="btn bgh bsm" onclick="cc('press','translate')" data-i18n="w_sp_press.13">🌍 Преведи</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-press"></div></div>
    <div class="rbox" id="r-press"><div class="rbox-empty" data-i18n="w_r_press.1">📰 Внеси тема и генерирај медиумски материјал</div></div>
    <div class="oactions" id="oa-press" style="display:none"><button class="btn bgh bsm" onclick="copyR('r-press')" data-i18n="w_oa_press.1">📋 Копирај</button></div>
  </div>
</div>

<!-- ══════════════════════════════════════ -->
<!-- AGENT 16: САНДЕ AI -->
<!-- ══════════════════════════════════════ -->
<div class="sp panel" id="sp-sandeai">
  <div class="phd"><span class="phd-ico">👑</span><span class="phd-title" data-i18n="w_sp_sandeai.13">Санде AI — Виртуелен Асистент</span><span class="phd-tag" data-i18n="w_sp_sandeai.14">„Протоколот е апсолутен." — Доц. д-р Санде Смиљанов</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_sandeai.3">AI:</span><button class="aibtn active claude" onclick="setAI(this,'claude','sandeai')" data-i18n="w_sp_sandeai.4">🔵 Claude</button><button class="aibtn hybrid" onclick="setAI(this,'hybrid','sandeai')" data-i18n="w_sp_sandeai.5">⚡ Хибрид</button><button class="aibtn gpt" onclick="setAI(this,'gpt','sandeai')" data-i18n="w_sp_sandeai.6">🟢 GPT-4o</button></div>
    <div class="fg">
      <label class="flabel" data-i18n="w_sp_sandeai.7">Прашање / Барање до Санде AI</label>
      <textarea class="fta" id="saiq" rows="4" placeholder="пр. 'Кои се основните правила на протоколот при официјална државна посета?' или 'Напиши поглавје за одбранбената дипломатија'..." data-i18n-attr="placeholder:w_saiq.1"></textarea>
    </div>
    <div class="fg c2">
      <div><label class="flabel" data-i18n="w_sp_sandeai.1">Формат на одговор</label>
        <select class="fs" id="saiType">
          <option value="academic" data-i18n="w_saitype.1">Академски одговор</option>
          <option value="practical" data-i18n="w_saitype.2">Практичен водич</option>
          <option value="definition" data-i18n="w_saitype.3">Дефиниција + објаснување</option>
          <option value="lecture" data-i18n="w_saitype.4">Лекциски материјал</option>
          <option value="chapter" data-i18n="w_saitype.5">Поглавје за книга</option>
          <option value="protocol_note" data-i18n="w_saitype.6">Протоколарна белешка</option>
        </select>
      </div>
      <div><label class="flabel" data-i18n="w_sp_sandeai.2">Должина</label>
        <select class="fs" id="saiLength">
          <option value="short" data-i18n="w_sailength.1">Краток (200-300 зб)</option>
          <option value="medium" selected="" data-i18n="w_sailength.2">Средно (500-800 зб)</option>
          <option value="long" data-i18n="w_sailength.3">Долг (1000-1500 зб)</option>
          <option value="full" data-i18n="w_sailength.4">Полн (2000+ зб)</option>
        </select>
      </div>
    </div>
    <div class="brow">
      <button class="btn bgo" style="min-width:200px" onclick="cc('sandeai','ask')" data-i18n="w_sp_sandeai.8">👑 Прашај Санде AI</button>
      <button class="btn bbl bsm" onclick="cc('sandeai','book')" data-i18n="w_sp_sandeai.9">📚 Напиши поглавје</button>
      <button class="btn bgh bsm" onclick="cc('sandeai','lecture')" data-i18n="w_sp_sandeai.10">🎓 Предавање</button>
      <button class="btn bgh bsm" onclick="cc('sandeai','doctrine')" data-i18n="w_sp_sandeai.11">⚜️ Доктрина</button>
      <button class="btn bgh bsm" onclick="cc('sandeai','protocol_note')" data-i18n="w_sp_sandeai.12">🎩 Протоколарна белешка</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-sandeai"></div></div>
    <div class="rbox" id="r-sandeai"><div class="rbox-empty" data-i18n="w_r_sandeai.1">👑 Прашај го Санде AI — виртуелниот асистент на WPA</div></div>
    <div class="metabar" id="m-sandeai"></div>
    <div class="oactions" id="oa-sandeai" style="display:none">
      <button class="btn bgh bsm" onclick="copyR('r-sandeai')" data-i18n="w_oa_sandeai.1">📋 Копирај</button>
      <button class="btn bgh bsm" onclick="cc('sandeai','expand')" data-i18n="w_oa_sandeai.2">🔮 Прошири</button>
      <button class="btn bgh bsm" onclick="cc('sandeai','translate_en')" data-i18n="w_oa_sandeai.3">🌍 Преведи EN</button>
    </div>
  </div>
</div>

</div><!-- /main-col -->

<!-- SIDEBAR -->
<div class="sidebar">
  <div class="scard">
    <h3 data-i18n="w_w.40">Session Status</h3>
    <div class="srow"><span class="srow-l" data-i18n="w_w.12">Статус</span><span class="srow-v" data-i18n-html="w_w.13"><span class="sdot"></span>Активен</span></div>
    <div class="srow"><span class="srow-l" data-i18n="w_w.14">Агент</span><span class="srow-v" id="sb-agent" data-i18n="w_sb_agent.1">🏛️ Архитект</span></div>
    <div class="srow"><span class="srow-l" data-i18n="w_w.15">AI Мотор</span><span class="srow-v" id="sb-ai" data-i18n="w_sb_ai.1">🔵 Claude</span></div>
    <div class="srow"><span class="srow-l" data-i18n="w_w.16">Верзија</span><span class="srow-v" data-i18n="w_w.17">WPAWS 9.0</span></div>
    <div class="srow"><span class="srow-l" data-i18n="w_w.18">Claude API</span><span class="srow-v" id="sb-ckey" data-i18n="w_sb_ckey.1">⚪ Нема</span></div>
    <div class="srow"><span class="srow-l" data-i18n="w_w.19">GPT-4o API</span><span class="srow-v" id="sb-gkey" data-i18n="w_sb_gkey.1">⚪ Нема</span></div>
    <span class="srow-l" data-i18n="w_w.41">Агенти</span><span class="srow-v" data-i18n="w_w.42">17 / 17 активни</span>
  </div>

  <div class="scard">
    <h3 data-i18n="w_w.43">Брзи акции</h3>
    <div class="qgrid">
      <button class="qbtn" onclick="qa('mentor','full')" data-i18n="w_w.20">🧠🏛️ Ментор-Архитект</button>
      <button class="qbtn" onclick="qa('architect','full')" data-i18n="w_w.21">🏛️ Анализа концепт</button>
      <button class="qbtn" onclick="qa('structure','generate')" data-i18n="w_w.22">📐 Генерирај структура</button>
      <button class="qbtn" onclick="qa('protocol','analyze')" data-i18n="w_w.23">🎩 Протоколарен советувач</button>
      <button class="qbtn" onclick="qa('citations','smiljanov')" data-i18n="w_w.24">👑 Смиљанов цитати</button>
      <button class="qbtn" onclick="qa('stylist','elevate')" data-i18n="w_w.25">🚀 Подигни текст</button>
      <button class="qbtn" onclick="qa('reviewer','full')" data-i18n="w_w.26">🧐 Рецензирај</button>
      <button class="qbtn" onclick="qa('plagiat','full')" data-i18n="w_w.27">🔍 Провери плагијат</button>
      <button class="qbtn" onclick="qa('press','write')" data-i18n="w_w.28">📰 Соопштение</button>
      <a class="qbtn" href="/wpaws/lessons-learned-360/" data-i18n="w_w.29">📘 Lessons Learned 360</a>
    </div>
  </div>

  <div class="scard">
    <h3 data-i18n="w_w.44">📖 Смиљанов — Брзи цитати</h3>
    <div style="font-size:11.5px;line-height:1.7">
      <div style="background:var(--surf2);padding:8px 10px;border-radius:7px;margin-bottom:7px;border-left:2px solid var(--gold)" data-i18n-html="w_w.30">
        <strong style="color:var(--gold)" data-i18n="w_w.2">APA:</strong> Смиљанов, С. (2021). <em data-i18n="w_w.3">Дипломатијата, протоколот и безбедноста.</em> ISBN 978-608-66168-3-0
      </div>
      <div style="background:var(--surf2);padding:8px 10px;border-radius:7px;margin-bottom:7px;border-left:2px solid var(--gold)" data-i18n-html="w_w.31">
        <strong style="color:var(--gold)" data-i18n="w_w.4">APA:</strong> Smiljanov, S. (2023). <em data-i18n="w_w.5">Дигитална ера.</em> ISBN 978-608-66168-4-7
      </div>
      <div style="background:var(--surf2);padding:8px 10px;border-radius:7px;border-left:2px solid var(--gold)" data-i18n-html="w_w.32">
        <strong style="color:var(--gold)" data-i18n="w_w.6">Doc:</strong> Smiljanov, S. (2021). Улогата на протоколот и одбранбената дипломатија... <em data-i18n="w_w.7">Дисертација, УКИМ.</em>
      </div>
    </div>
  </div>

  <div class="scard">
    <h3 data-i18n="w_w.45">Историја на сесијата</h3>
    <div id="histList"><div style="color:var(--dim);font-size:12px;text-align:center;padding:12px" data-i18n="w_histlist.1">Нема записи.</div></div>
  </div>

  <div class="scard" style="background:linear-gradient(135deg,rgba(200,168,75,.08),var(--surf));border-color:rgba(200,168,75,.2)">
    <h3 style="color:var(--gold)" data-i18n="w_w.46">⚜️ WPA Доктрина</h3>
    <p style="font-family:var(--fd);font-size:15px;font-style:italic;color:rgba(255,255,255,.85);line-height:1.6" data-i18n="w_w.47">"Преговарањето е опционално. Протоколот е апсолутен."</p>
    <p style="font-size:11px;color:var(--muted);margin-top:6px" data-i18n="w_w.48">— Доц. д-р Санде Смиљанов</p>
  </div>

  <!-- F2: MEMORY PANEL -->
  <div class="scard" id="memoryCard">
    <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:12px;padding-bottom:8px;border-bottom:1px solid var(--line)">
      <h3 style="margin:0;padding:0;border:none;font-family:var(--fd);font-size:15px;font-weight:700;color:#fff"><span data-i18n="w_memorycard.3">💾 Зачувани документи</span><span class="mem-count-badge" id="memCount2">0</span></h3>
      <div style="display:flex;gap:6px">
        <button class="exp-btn txt" onclick="exportAllMemory()" style="font-size:10px;padding:3px 8px" data-i18n="w_memorycard.1">⬇️ Сите</button>
        <button class="exp-btn" style="color:var(--red);border-color:var(--red);background:rgba(220,38,38,.05);font-size:10px;padding:3px 8px" onclick="clearAllMemory()" data-i18n="w_memorycard.2">🗑️ Бриши</button>
      </div>
    </div>
    <div id="memoryList"><div class="mem-empty" data-i18n-html="w_memorylist.1">Нема зачувани документи.<br>Кликни 💾 по генерирање.</div></div>
  </div>

  <!-- F4: AUTO-CHAIN -->
  <div class="scard">
    <h3 data-i18n="w_w.49">🔗 Автоматски синџир</h3>
    <p style="font-size:12px;color:var(--muted);margin-bottom:12px" data-i18n="w_w.50">Избери работен тек и WPAWS автоматски ќе ги повика агентите по ред.</p>
    <div style="display:grid;gap:7px">
      <button class="btn bgh bsm" style="justify-content:flex-start" onclick="startChain('new_paper')" data-i18n="w_w.33">📄 Нов научен труд</button>
      <button class="btn bgh bsm" style="justify-content:flex-start" onclick="startChain('monograph')" data-i18n="w_w.34">📚 Монографија</button>
      <button class="btn bgh bsm" style="justify-content:flex-start" onclick="startChain('protocol_doc')" data-i18n="w_w.35">🎩 Протоколарен документ</button>
      <button class="btn bgh bsm" style="justify-content:flex-start" onclick="startChain('review_paper')" data-i18n="w_w.36">🧐 Рецензија на труд</button>
      <button class="btn bgh bsm" style="justify-content:flex-start" onclick="startChain('press_release')" data-i18n="w_w.37">📰 Медиумска комуникација</button>
    </div>
    <div id="chainStatus" style="margin-top:10px;display:none">
      <div class="chain-bar" id="chainBar"></div>
      <div id="chainLog" style="font-size:11px;color:var(--muted);font-family:var(--fm);padding:6px 0"></div>
    </div>
  </div>
</div>

</div><!-- /workspace -->

<!-- MODAL — moved below main workspace to prevent API-key text dominating public snippets. -->
<div class="mbg" id="keyModal" data-nosnippet="" aria-hidden="true">
  <div class="modal">
    <button class="mclose" onclick="closeModal()">×</button>
    <h3 data-i18n="w_keymodal.8">🔑 API Клучеви</h3>
    <p data-i18n="w_keymodal.9">Чуваат се само локално во прелистувачот. Никогаш не се испраќаат на надворешни сервери.</p>
    <div class="fg" style="margin-bottom:12px">
      <div>
        <label class="flabel" data-i18n="w_keymodal.1">🔵 Claude API Key (Anthropic)</label>
        <input type="password" class="fi" id="claudeIn" placeholder="sk-ant-api03-..." data-i18n-attr="placeholder:w_claudein.1">
        <p class="key-note" data-i18n="w_keymodal.2">anthropic.com/console → API Keys</p>
      </div>
      <div>
        <label class="flabel" data-i18n="w_keymodal.3">🟢 OpenAI API Key (GPT-4o)</label>
        <input type="password" class="fi" id="gptIn" placeholder="sk-proj-..." data-i18n-attr="placeholder:w_gptin.1">
        <p class="key-note" data-i18n="w_keymodal.4">platform.openai.com → API Keys</p>
      </div>
    </div>
    <div class="mactions">
      <button class="btn bgo" onclick="saveKeys()" data-i18n="w_keymodal.5">Зачувај</button>
      <button class="btn bgh" onclick="closeModal()" data-i18n="w_keymodal.6">Откажи</button>
      <button class="btn bgh bsm" onclick="clearKeys()" style="margin-left:auto;color:var(--red)" data-i18n="w_keymodal.7">Избриши клучеви</button>
    </div>
  </div>
</div>

<div id="toasts"></div>
 <!-- ══════════════════════════════════════════ -->
<!-- AGENT 17: МЕНТОР-АРХИТЕКТ (NEW) -->
<!-- ══════════════════════════════════════════ -->
<div class="sp panel" id="sp-mentor">
  <div class="phd"><span class="phd-ico">🧠🏛️</span><span class="phd-title" data-i18n-html="w_sp_mentor.12">Агент Ментор-Архитект <span class="badge badge-new" data-i18n="w_sp_mentor.1">NEW</span></span><span class="phd-tag" data-i18n="w_sp_mentor.13">Врховен надзор • Конзистентност • Финален вердикт</span></div>
  <div class="pbody">
    <div class="aibar"><span class="aibar-label" data-i18n="w_sp_mentor.2">AI:</span>
      <button class="aibtn active claude" onclick="setAI(this,'claude','mentor')" data-i18n="w_sp_mentor.3">🔵 Claude</button>
      <button class="aibtn hybrid" onclick="setAI(this,'hybrid','mentor')" data-i18n="w_sp_mentor.4">⚡ Хибрид</button>
      <button class="aibtn gpt" onclick="setAI(this,'gpt','mentor')" data-i18n="w_sp_mentor.5">🟢 GPT-4o</button>
      <button class="aibtn local" onclick="setAI(this,'local','mentor')" data-i18n="w_sp_mentor.6">⚙️ Локален</button>
    </div>
    <div class="fg">
      <label class="flabel" data-i18n="w_sp_mentor.7">Излези од агенти (залепи ги овде)</label>
      <textarea class="fta" id="mentorInput" rows="12" placeholder="Залепи ги излезите од 2-3 агенти. Ментор-Архитект ќе провери:

--- АГЕНТ 1: Архитект ---
[теза, методологија...]

--- АГЕНТ 2: Структура ---
[поглавја...]

--- АГЕНТ 3: Уредник ---
[уреден текст...]" data-i18n-attr="placeholder:w_mentorinput.1"></textarea>
    </div>
    <div class="brow">
      <button class="btn bgo" onclick="cc('mentor','full')" data-i18n="w_sp_mentor.8">🧠🏛️ Провери синџир</button>
      <button class="btn bbl bsm" onclick="cc('mentor','consistency')" data-i18n="w_sp_mentor.9">📊 Конзистентност</button>
      <button class="btn bvi bsm" onclick="cc('mentor','risks')" data-i18n="w_sp_mentor.10">⚠️ Ризици</button>
      <button class="btn bgh bsm" onclick="cc('mentor','verdict')" data-i18n="w_sp_mentor.11">⚖️ Финален вердикт</button>
    </div>
    <div class="pbar"><div class="pfill" id="p-mentor"></div></div>
    <div class="rbox" id="r-mentor"><div class="rbox-empty" data-i18n="w_r_mentor.1">🧠🏛️ Залепи излези од агенти и кликни Провери синџир</div></div>
    <div class="oactions" id="oa-mentor" style="display:none">
      <button class="btn bgh bsm" onclick="copyR('r-mentor')" data-i18n="w_oa_mentor.1">📋 Копирај</button>
      <button class="btn bgh bsm" onclick="saveToMemory()" data-i18n="w_oa_mentor.2">💾 Зачувај</button>
    </div>
  </div>
</div> 

<script>
/* ============================================================
   WPAWS i18n SYSTEM v3.0 — PRODUCTION FINAL
   World Protocol Academy — Macedonian-first multilingual
   
   INSERT THIS ENTIRE BLOCK before:
   window.WPA_API_BASE = 'https://...'
   ============================================================ */
/* ============================================================
   WPAWS MULTILINGUAL SYSTEM v3.0 — PRODUCTION
   World Protocol Academy · Macedonian-first
   Two independent states: _uiLang (UI) and _aiLang (AI output)
   ============================================================ */

/* --- LANGUAGE REGISTRY --- */
/* Phase 1 exposes only mk/en in every selector. Other entries below are retained
   for Phase 2 (AI output / future UI) and are NOT exposed in any Phase 1 UI selector. */
const WPA_REGISTRY = {
  mk:  {label:'Македонски', native:'Македонски', dir:'ltr', script:'Cyrl', tier:1, fallback:null},
  en:  {label:'English',    native:'English',    dir:'ltr', script:'Latn', tier:1, fallback:'mk'},
  de:  {label:'Deutsch',    native:'Deutsch',    dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  fr:  {label:'Français',   native:'Français',   dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  it:  {label:'Italiano',   native:'Italiano',   dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  es:  {label:'Español',    native:'Español',    dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  pt:  {label:'Português',  native:'Português',  dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  sq:  {label:'Shqip',      native:'Shqip',      dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  tr:  {label:'Türkçe',     native:'Türkçe',     dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  hr:  {label:'Hrvatski',   native:'Hrvatski',   dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  bs:  {label:'Bosanski',   native:'Bosanski',   dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  sl:  {label:'Slovenščina',native:'Slovenščina',dir:'ltr', script:'Latn', tier:2, fallback:'en'},
  ru:  {label:'Русский',    native:'Русский',    dir:'ltr', script:'Cyrl', tier:2, fallback:'mk'},
  ar:  {label:'العربية',    native:'العربية',    dir:'rtl', script:'Arab', tier:3, fallback:'en'},
  zh:  {label:'中文',        native:'中文',        dir:'ltr', script:'Hans', tier:3, fallback:'en'},
  ja:  {label:'日本語',      native:'日本語',      dir:'ltr', script:'Jpan', tier:3, fallback:'en'},
  ko:  {label:'한국어',      native:'한국어',      dir:'ltr', script:'Kore', tier:3, fallback:'en'},
  hi:  {label:'हिन्दी',     native:'हिन्दी',     dir:'ltr', script:'Deva', tier:3, fallback:'en'},
};

/* --- TERMINOLOGY PROTECTION MAP --- */
/* WPA doctrinal terms — never loosely translated */
const WPA_TERMS = {
  mk:{
    protocol:'протокол', diplomacy:'дипломатија', preseans:'протоколарен ред',
    ceremonial:'церемонијал', etiquette:'етикеција', bonTon:'бон-тон',
    agreman:'агреман', exequatur:'егзекватура',
    stateProtocol:'државен протокол', dipProtocol:'дипломатски протокол',
    defDiplomacy:'одбранбена дипломатија', milDiplomacy:'воена дипломатија',
  },
  en:{
    protocol:'protocol', diplomacy:'diplomacy', preseans:'precedence',
    ceremonial:'ceremonial', etiquette:'etiquette', bonTon:'bon ton',
    agreman:'agrément', exequatur:'exequatur',
    stateProtocol:'state protocol', dipProtocol:'diplomatic protocol',
    defDiplomacy:'defence diplomacy', milDiplomacy:'military diplomacy',
  },
  de:{protocol:'Protokoll',diplomacy:'Diplomatie',preseans:'Präzedenz',
      ceremonial:'Zeremoniell',stateProtocol:'Staatsprotokoll',
      defDiplomacy:'Verteidigungsdiplomatie',milDiplomacy:'Militärdiplomatie'},
  fr:{protocol:'protocole',diplomacy:'diplomatie',preseans:'préséance',
      ceremonial:'cérémonial',stateProtocol:"protocole d'État",
      defDiplomacy:'diplomatie de défense',milDiplomacy:'diplomatie militaire'},
  it:{protocol:'protocollo',diplomacy:'diplomazia',preseans:'precedenza',
      stateProtocol:'protocollo di stato',defDiplomacy:'diplomazia della difesa'},
  es:{protocol:'protocolo',diplomacy:'diplomacia',preseans:'precedencia',
      stateProtocol:'protocolo de estado',defDiplomacy:'diplomacia de defensa'},
  ar:{protocol:'البروتوكول',diplomacy:'الدبلوماسية',preseans:'الأسبقية',
      ceremonial:'المراسم',stateProtocol:'بروتوكول الدولة',
      defDiplomacy:'الدبلوماسية الدفاعية',milDiplomacy:'الدبلوماسية العسكرية'},
  ru:{protocol:'протокол',diplomacy:'дипломатия',preseans:'старшинство',
      stateProtocol:'государственный протокол',defDiplomacy:'оборонная дипломатия'},
  zh:{protocol:'礼宾',diplomacy:'外交',preseans:'礼仪顺序',
      stateProtocol:'国家礼宾',defDiplomacy:'国防外交'},
};

/* --- UI TRANSLATIONS --- */
/* MK is canonical — EN is full secondary — others are partial overrides */
const WPA_UI_MK = {
  "aiHybrid": "Хибрид",
  "aiLocal": "Локален",
  "statusActive": "Активен",
  "statusMissing": "Нема",
  "dialogOnShort": "Дијалог ON",
  "dialogShort": "Дијалог",
  "apiKey": "API Клуч",
  "demoTag": "[Демо]",
  "demoEnterKey": "Внесете API клуч за вистинско генерирање.",
  "tKeysSaved": "API клучевите се зачувани!",
  "tDelKeysQ": "Избриши ги сите API клучеви?",
  "tKeysDeleted": "Клучевите се избришани",
  "tGenerating": "Генерирање во тек...",
  "tGenerating2": "Генерирање...",
  "tLocalMode": "Активиран локален режим — Worker не врати одговор",
  "tError": "Грешка",
  "tUploadFirst": "Прикачи книга/документ прво!",
  "tAnalysisDone": "Анализата е завршена!",
  "tEnterTopic": "Внеси тема!",
  "tSemanticDone": "Семантичката анализа е готова!",
  "tFileRemoved": "Фајлот е отстранет",
  "tCopied": "Копирано!",
  "tCopyError": "Грешка при копирање",
  "tNoContentExport": "Нема генерирана содржина за извоз!",
  "tExpTxt": "Извезено во TXT!",
  "tExpMd": "Извезено во Markdown!",
  "tExpWord": "Извезено — отвори со Microsoft Word!",
  "tExpPdf": "Отвори → Print → Save as PDF!",
  "tNoSave": "Нема содржина за зачувување!",
  "tSavedMem": "Зачувано во меморија!",
  "tDocRestored": "Документот е вратен!",
  "tDeleted": "Избришано",
  "tDelDocsQ": "Избриши ги сите зачувани документи?",
  "tMemCleared": "Меморијата е исчистена",
  "tMemSidebar": "Меморија — погледај ја страничната лента",
  "tDialogOnLong": "Дијалог режим активен — продолжи разговорот!",
  "tDialogOff": "Дијалог режим исклучен",
  "tChainRunning": "Синџирот е во тек...",
  "tWebOnLong": "Web пребарување активно — ќе се користи за актуелни извори!",
  "tWebOffLong": "Web пребарување исклучено",
  "tReady90": "WPAWS 9.0 — подготвен!",
  "tPppDone": "PPP готово",
  "tDone": "Готово!",
  "tSaved": "Зачувано!",
  "tRestored": "Вратено!",
  "tNoDocs": "Нема документи",
  "tExported": "Извезено!",
  "tKeysSaved2": "Клучевите се зачувани!",
  "tWebOn": "Web активно",
  "tWebOff": "Web исклучено",
  "tDialogOn": "Дијалог режим активен",
  "tDialogOff2": "Дијалог исклучен",
  "tChainStarting": "Започнување синџир...",
  "tChainDoneBang": "Синџирот завршен!",
  "tNoExport": "Нема содржина за извоз!",
  "tUploaded": "Прикачено: ",
  "tSlides": " слајдови",
  "aiLanguageChanged": "AI одговор јазик",
  "tDoneLc": "готово!",
  "tChainStarted": "Стартуван синџир",
  "tChainFinished": "Синџирот завршен",
  "tExportedN1": "Извезено ",
  "tExportedN2": " документи!",
  "tPppShown": "✅ PPP preview прикажан: ",
  "tEnter": "Внеси",
  "wToastReady117": "WPAWS 11.1.7 – 17 агенти подготвени!",

  "wNoSlides": "Нема слајдови",
  "wGenPPP": "Генерирај PPP.",
  "wMemEmptyHtml": "Нема зачувани документи.<br>Кликни 💾 по генерирање.",
  "wNoMemToast": "Нема зачувани документи!",

  "w1": "This interface is a development prototype. API providers, engine names and configuration fields are shown for testing and integration planning only. Production availability depends on final deployment, security review and active provider configuration. · Ова е развоен прототип; AI провајдерите и конфигурациските полиња се прикажани само за тестирање и планирање.",
  "w2": "World Protocol Academy — WPAWS 11.1.7 · 17 агенти + PPP Local Engine + Export + Меморија + Дијалог + Синџир + Web",
  "w3": "💬 Дијалог",
  "w4": "🔑 API Клуч",
  "w5": "💾 Меморија0",
  "w6": "🏛️Архитект",
  "w7": "Архитект",
  "w8": "📐Структура",
  "w9": "Структура",
  "w10": "📚Книга",
  "w11": "Книга",
  "w12": "🔬Анализа",
  "w13": "Анализа",
  "w14": "🧠Семантика",
  "w15": "Семантика",
  "w16": "🎩Протокол",
  "w17": "Протокол",
  "w18": "🌍Дипломатија",
  "w19": "Дипломатија",
  "w20": "🛡️Безбедност",
  "w21": "Безбедност",
  "w22": "✨Стилист",
  "w23": "Stylist",
  "w24": "📖Цитати",
  "w25": "Цитати",
  "w26": "✍️УредникNEW",
  "w27": "Уредник",
  "w28": "🧐РецензентNEW",
  "w29": "Рецензент",
  "w30": "🔍ПлагијатNEW",
  "w31": "Плагијат",
  "w32": "👑Санде AI",
  "w33": "Санде AI",
  "w34": "🧠🏛️Ментор-АрхитектNEW",
  "w35": "Ментор-Архитект",
  "w36": "Агент Архитект — Осмислување",
  "w37": "Концепт • Теза • Методологија",
  "w38": "⚡ Хибрид",
  "w39": "⚙️ Локален",
  "w40": "Тип на документ",
  "w41": "Научен труд",
  "w42": "Монографија",
  "w43": "Конференциски труд",
  "w44": "Стратешки извештај",
  "w45": "Дисертација",
  "w46": "Наслов / Тема",
  "w47": "Главна идеја / Хипотеза / Концепт",
  "w48": "🏛️ Комплетна анализа",
  "w49": "🧠 Анализирај концепт",
  "w50": "📝 Генерирај теза",
  "w51": "🔑 Клучни зборови",
  "w52": "🏛️ Внеси тема и кликни Генерирај",
  "w53": "📋 Копирај",
  "w54": "🔮 Прошири",
  "w55": "→ Структура",
  "w56": "Агент Структура — Организација",
  "w57": "Хиерархија • Поглавија • Логика",
  "w58": "⚡ Хибрид",
  "w59": "Тема на документот",
  "w60": "Број на поглавија",
  "w61": "3 поглавија",
  "w62": "5 поглавија",
  "w63": "7 поглавија",
  "w64": "10 поглавија",
  "w65": "Постоечка структура (за проширување/оптимизирање)",
  "w66": "📐 Генерирај структура",
  "w67": "➕ Прошири",
  "w68": "⚡ Оптимизирај",
  "w69": "📄 Со описи",
  "w70": "📐 Внеси тема и генерирај структура",
  "w71": "📋 Копирај",
  "w72": "→ Пишувај по структура",
  "w73": "Агент Книга — Целосна Изработка",
  "w74": "Монографии • Поглавија • Издаваштво",
  "w75": "⚡ Хибрид",
  "w76": "⚙️ Поставки",
  "w77": "✍️ Пишувај",
  "w78": "📖 Библиографија",
  "w79": "🔍 Индекс",
  "w80": "📤 Финален излез",
  "w81": "Наслов на книгата",
  "w82": "Автор",
  "w83": "Издавач",
  "w84": "Тип",
  "w85": "Монографија",
  "w86": "Прирачник",
  "w87": "Учебник",
  "w88": "Зборник",
  "w89": "Опис / Апстракт на книгата",
  "w90": "Структура на поглавија",
  "w91": "📋 Генерирај целосен план",
  "w92": "📚 Целосна книга",
  "w93": "📝 Синопсис за издавач",
  "w94": "📚 Пополни ги деталите за книгата",
  "w95": "📋 Копирај",
  "w96": "Поглавје",
  "w97": "1. Вовед",
  "w98": "2. Теоретска рамка",
  "w99": "3. Анализа",
  "w100": "4. Дискусија",
  "w101": "5. Заклучок",
  "w102": "Должина",
  "w103": "~800 зборови",
  "w104": "~1500 зборови",
  "w105": "~3000 зборови",
  "w106": "~5000 зборови",
  "w107": "Стил на пишување",
  "w108": "Санде стил",
  "w109": "Строго академски",
  "w110": "Наративен",
  "w111": "Клучни точки за поглавјето",
  "w112": "✍️ Напиши поглавје",
  "w113": "📈 Прошири",
  "w114": "👑 Санде стил",
  "w115": "🔍 Рецензија",
  "w116": "✍️ Избери поглавје и клучни точки",
  "w117": "📋 Копирај",
  "w118": "📈 Прошири",
  "w119": "👑 Санде стил",
  "w120": "Формат",
  "w121": "Тема",
  "w122": "Број на записи",
  "w123": "📖 Генерирај библиографија",
  "w124": "👑 Смиљанов реф.",
  "w125": "🔍 Анотирана",
  "w126": "📖 Генерирај библиографија",
  "w127": "📋 Копирај",
  "w128": "Тип на индекс",
  "w129": "Предметен индекс",
  "w130": "Именски индекс",
  "w131": "И двата",
  "w132": "Термини / имиња (опционално)",
  "w133": "🔍 Генерирај индекс",
  "w134": "📖 Речник на поими",
  "w135": "🔤 Листа на кратенки",
  "w136": "🔍 Генерирај индекс или речник",
  "w137": "📋 Копирај",
  "w138": "Целосна книга",
  "w139": "Сите делови",
  "w140": "400-500 зборови",
  "w141": "Синопсис",
  "w142": "За издавач",
  "w143": "📤 Избери финален излез",
  "w144": "📋 Копирај",
  "w145": "Агент Анализа — Книги и Документи",
  "w146": "PDF анализа • Екстракција • Синтеза",
  "w147": "Влечи PDF/TXT/MD тука или клик за прикачувањеМакс 3 фајлови · 5MB по фајл",
  "w148": "Макс 3 фајлови · 5MB по фајл",
  "w149": "Прашање / Фокус на анализата",
  "w150": "Режим на анализа",
  "w151": "Општа анализа",
  "w152": "Екстракција на цитати",
  "w153": "Тематска анализа",
  "w154": "Длабоко резиме",
  "w155": "Компаративна анализа",
  "w156": "Клучни поими",
  "w157": "🔬 Анализирај",
  "w158": "📖 Извлечи цитати",
  "w159": "🎯 Теми",
  "w160": "📄 Резиме",
  "w161": "🔬 Прикачи книга/документ за анализа",
  "w162": "📋 Копирај",
  "w163": "Агент Семантика — Архитектура",
  "w164": "Арка • Кохерентност • Логика",
  "w165": "Тема на трудот",
  "w166": "① Вовед",
  "w167": "② Развој / Заплет",
  "w168": "③ Заклучок",
  "w169": "Клучни концепти",
  "w170": "Логичка нишка",
  "w171": "🧠 Анализирај арката",
  "w172": "🔍 Најди празнини",
  "w173": "🗺️ Концептна мапа",
  "w174": "📊 Кохерентност",
  "w175": "🧠 Внеси ги деловите за семантичка анализа",
  "w176": "📋 Копирај",
  "w177": "Агент PPP — Презентации",
  "w178": "Слајдови • Говорни белешки • Q&A",
  "w179": "⚙️ Создај",
  "w180": "👁️ Преглед",
  "w181": "🎤 Белешки & Q&A",
  "w182": "Наслов на презентацијата",
  "w183": "Автор",
  "w184": "Тип",
  "w185": "Академска",
  "w186": "Институционална",
  "w187": "Обука",
  "w188": "Број на слајдови",
  "w189": "Содржина / Клучни точки",
  "w190": "📊 Генерирај слајдови",
  "w191": "🎯 Сите слајдови",
  "w192": "📋 Структура",
  "w193": "📊 Внеси детали и генерирај презентација",
  "w194": "📋 Копирај",
  "w195": "Наслов на слајдот",
  "w196": "Прва точка",
  "w197": "Втора точка",
  "w198": "Трета точка",
  "w199": "← Претходен",
  "w200": "Следен →",
  "w201": "Траење (минути)",
  "w202": "Формат",
  "w203": "Детални белешки",
  "w204": "Кратки белешки",
  "w205": "🎤 Говорни белешки",
  "w206": "❓ Q&A подготовка",
  "w207": "🎤 Генерирај говорни белешки или Q&A",
  "w208": "📋 Копирај",
  "w209": "Агент Протокол — Експерт",
  "w210": "Виенска конвенција • Протоколарен ред • Церемонијал",
  "w211": "⚡ Хибрид",
  "w212": "Тип на барање",
  "w213": "Државна посета",
  "w214": "Официјална посета",
  "w215": "Меѓународна конференција",
  "w216": "Државна церемонија",
  "w217": "Ред на седење",
  "w218": "Протоколарен ред",
  "w219": "Протокол на знамиња",
  "w220": "VIP заштита",
  "w221": "Аспект",
  "w222": "Анализа",
  "w223": "Чеклиста",
  "w224": "Чести грешки",
  "w225": "Виенска конвенција",
  "w226": "Детали за ситуацијата / Прашање",
  "w227": "🎩 Анализирај",
  "w228": "✅ Чеклиста",
  "w229": "⚖️ Виенска конвенција",
  "w230": "⚠️ Чести грешки",
  "w231": "🏆 Протоколарен ред",
  "w232": "🎩 Внеси детали за протоколарен советувач",
  "w233": "📋 Копирај",
  "w234": "Агент Дипломатија — Анализа",
  "w235": "Меѓународни односи • Стратегија • Одбрана",
  "w236": "⚡ Хибрид",
  "w237": "Дипломатски аспект",
  "w238": "Билатерални односи",
  "w239": "Мултилатерална дипломатија",
  "w240": "Одбранбена дипломатија",
  "w241": "Дипломатски протокол",
  "w242": "Кризна дипломатија",
  "w243": "Економска дипломатија",
  "w244": "Организациска рамка",
  "w245": "Билатерална",
  "w246": "ОН",
  "w247": "НАТО",
  "w248": "ЕУ",
  "w249": "ОБСЕ",
  "w250": "Ситуација / Тема за анализа",
  "w251": "🌍 Дипломатска анализа",
  "w252": "♟️ Стратегија",
  "w253": "📜 Историски преседани",
  "w254": "🛡️ Одбранбена дипломатија",
  "w255": "🌍 Внеси ситуација за дипломатска анализа",
  "w256": "📋 Копирај",
  "w257": "Агент Безбедност — Одбрана",
  "w258": "SWOT • Ризици • Одбранбена дипломатија",
  "w259": "⚡ Хибрид",
  "w260": "Тип на анализа",
  "w261": "SWOT анализа",
  "w262": "Проценка на ризици",
  "w263": "Безбедносна закана",
  "w264": "VIP заштитен протокол",
  "w265": "Одбранбена дипломатија",
  "w266": "Ниво",
  "w267": "Национален",
  "w268": "Регионален",
  "w269": "Меѓународен",
  "w270": "Ситуација / Контекст",
  "w271": "🛡️ Безбедносна анализа",
  "w272": "⚠️ Матрица на ризици",
  "w273": "🎯 Одбранбена дипломатија",
  "w274": "👤 VIP протокол",
  "w275": "🛡️ Внеси ситуација за безбедносна анализа",
  "w276": "📋 Копирај",
  "w277": "Агент Стилист — Јазик",
  "w278": "Преработка • Читливост • Санде стил",
  "w279": "⚡ Хибрид",
  "w280": "СТИЛ:",
  "w281": "👑 Санде",
  "w282": "🎓 Академски",
  "w283": "🌍 Дипломатски",
  "w284": "🏛️ Институционален",
  "w285": "⚔️ NATO стандард",
  "w286": "Профил на публиката",
  "w287": "Академска публика",
  "w288": "Дипломатски кор",
  "w289": "Институционален орган",
  "w290": "Широка јавност",
  "w291": "Текст за преработка",
  "w292": "✍️ Преработи",
  "w293": "🚀 Подигни ниво",
  "w294": "📖 Анализа читливост",
  "w295": "👑 Санде глас",
  "w296": "✨ Залепи текст за стилска преработка",
  "w297": "📋 Копирај",
  "w298": "Агент Цитати — Библиографија",
  "w299": "APA • Chicago • Harvard • Смиљанов",
  "w300": "⚡ Хибрид",
  "w301": "Формат",
  "w302": "Тема",
  "w303": "Број записи",
  "w304": "📖 Генерирај библиографија",
  "w305": "👑 Смиљанов реф.",
  "w306": "✅ Верификација",
  "w307": "🔍 Анотирана",
  "w308": "📖 Генерирај библиографија",
  "w309": "📋 Копирај",
  "w310": "Агент Уредник NEW",
  "w311": "Уредување • Полирање • Финален слој",
  "w312": "⚡ Хибрид",
  "w313": "Тип на уредување",
  "w314": "Комплетно уредување",
  "w315": "Структурно",
  "w316": "Јазично/стилско",
  "w317": "Конзистентност",
  "w318": "Проток и транзиции",
  "w319": "Финален преглед",
  "w320": "Ниво на интервенција",
  "w321": "Лесно (само јасност)",
  "w322": "Средно (структура + јазик)",
  "w323": "Длабоко (целосна преработка)",
  "w324": "Текст за уредување",
  "w325": "✍️ Комплетно уредување",
  "w326": "📝 Забелешки за промени",
  "w327": "🌊 Подобри проток",
  "w328": "🎓 Академско полирање",
  "w329": "✍️ Залепи текст за уредување",
  "w330": "📋 Копирај",
  "w331": "Агент Рецензент NEW",
  "w332": "Академска рецензија • Вердикт • Препораки",
  "w333": "⚡ Хибрид",
  "w334": "Тип на рецензија",
  "w335": "Целосна рецензија",
  "w336": "Оценка на теза",
  "w337": "Методологија",
  "w338": "Научен придонес",
  "w339": "Стандард",
  "w340": "Научно списание",
  "w341": "Конференција",
  "w342": "Докторска дисертација",
  "w343": "Монографија",
  "w344": "Труд / Текст за рецензија",
  "w345": "🧐 Рецензирај",
  "w346": "⚡ Брза рецензија",
  "w347": "✅ Силни страни",
  "w348": "⚖️ Финален вердикт",
  "w349": "🧐 Залепи труд за академска рецензија",
  "w350": "📋 Копирај",
  "w351": "Агент Плагијат NEW",
  "w352": "Интегритет • Атрибуција • Оригиналност",
  "w353": "⚡ Хибрид",
  "w354": "Тип на проверка",
  "w355": "Целосна проверка",
  "w356": "Проверка на атрибуција",
  "w357": "Само-плагијат",
  "w358": "Парафраза без атрибуција",
  "w359": "Бази за проверка",
  "w360": "Сите бази",
  "w361": "Академски (Scholar, JSTOR)",
  "w362": "Текст за проверка",
  "w363": "🔍 Провери интегритет",
  "w364": "📌 Провери атрибуција",
  "w365": "📊 Извештај",
  "w366": "🔧 Предложи поправки",
  "w367": "🔍 Залепи текст за проверка на интегритет",
  "w368": "📋 Копирај",
  "w369": "Соопштенија • Статии • Комуникации",
  "w370": "⚡ Хибрид",
  "w371": "Тип",
  "w372": "Соопштение за медиуми",
  "w373": "Академска статија",
  "w374": "WPA Blog пост",
  "w375": "Билтен",
  "w376": "Официјална најава",
  "w377": "Социјални мрежи пакет",
  "w378": "Интервју одговори",
  "w379": "Јазик",
  "w380": "Македонски",
  "w381": "МК + EN",
  "w382": "Тон",
  "w383": "Формален",
  "w384": "Академски",
  "w385": "Институционален",
  "w386": "Медиумски",
  "w387": "Тема / Содржина / Пораки",
  "w388": "📰 Генерирај",
  "w389": "📱 Социјален пакет",
  "w390": "🎯 Наслов пакет",
  "w391": "🌍 Преведи",
  "w392": "📰 Внеси тема и генерирај медиумски материјал",
  "w393": "📋 Копирај",
  "w394": "Санде AI — Виртуелен Асистент",
  "w395": "„Протоколот е апсолутен.\" — Доц. д-р Санде Смиљанов",
  "w396": "⚡ Хибрид",
  "w397": "Прашање / Барање до Санде AI",
  "w398": "Формат на одговор",
  "w399": "Академски одговор",
  "w400": "Практичен водич",
  "w401": "Дефиниција + објаснување",
  "w402": "Лекциски материјал",
  "w403": "Поглавје за книга",
  "w404": "Протоколарна белешка",
  "w405": "Должина",
  "w406": "Краток (200-300 зб)",
  "w407": "Средно (500-800 зб)",
  "w408": "Долг (1000-1500 зб)",
  "w409": "Полн (2000+ зб)",
  "w410": "👑 Прашај Санде AI",
  "w411": "📚 Напиши поглавје",
  "w412": "🎓 Предавање",
  "w413": "⚜️ Доктрина",
  "w414": "🎩 Протоколарна белешка",
  "w415": "👑 Прашај го Санде AI — виртуелниот асистент на WPA",
  "w416": "📋 Копирај",
  "w417": "🔮 Прошири",
  "w418": "🌍 Преведи EN",
  "w419": "Статус",
  "w420": "Активен",
  "w421": "Агент",
  "w422": "🏛️ Архитект",
  "w423": "AI Мотор",
  "w424": "Верзија",
  "w425": "⚪ Нема",
  "w426": "⚪ Нема",
  "w427": "Агенти",
  "w428": "17 / 17 активни",
  "w429": "Брзи акции",
  "w430": "🧠🏛️ Ментор-Архитект",
  "w431": "🏛️ Анализа концепт",
  "w432": "📐 Генерирај структура",
  "w433": "🎩 Протоколарен советувач",
  "w434": "👑 Смиљанов цитати",
  "w435": "🚀 Подигни текст",
  "w436": "🧐 Рецензирај",
  "w437": "🔍 Провери плагијат",
  "w438": "📰 Соопштение",
  "w439": "📖 Смиљанов — Брзи цитати",
  "w440": "APA: Смиљанов, С. (2021). Дипломатијата, протоколот и безбедноста. ISBN 978-608-66168-3-0",
  "w441": "Дипломатијата, протоколот и безбедноста.",
  "w442": "Дигитална ера.",
  "w443": "Doc: Smiljanov, S. (2021). Улогата на протоколот и одбранбената дипломатија... Дисертација, УКИМ.",
  "w444": "Дисертација, УКИМ.",
  "w445": "Историја на сесијата",
  "w446": "Нема записи.",
  "w447": "⚜️ WPA Доктрина",
  "w448": "\"Преговарањето е опционално. Протоколот е апсолутен.\"",
  "w449": "— Доц. д-р Санде Смиљанов",
  "w450": "💾 Зачувани документи0",
  "w451": "⬇️ Сите",
  "w452": "🗑️ Бриши",
  "w453": "Нема зачувани документи.Кликни 💾 по генерирање.",
  "w454": "🔗 Автоматски синџир",
  "w455": "Избери работен тек и WPAWS автоматски ќе ги повика агентите по ред.",
  "w456": "📄 Нов научен труд",
  "w457": "📚 Монографија",
  "w458": "🎩 Протоколарен документ",
  "w459": "🧐 Рецензија на труд",
  "w460": "📰 Медиумска комуникација",
  "w461": "🔑 API Клучеви",
  "w462": "Чуваат се само локално во прелистувачот. Никогаш не се испраќаат на надворешни сервери.",
  "w463": "Зачувај",
  "w464": "Откажи",
  "w465": "Избриши клучеви",
  "w466": "Агент Ментор-Архитект NEW",
  "w467": "Врховен надзор • Конзистентност • Финален вердикт",
  "w468": "⚡ Хибрид",
  "w469": "⚙️ Локален",
  "w470": "Излези од агенти (залепи ги овде)",
  "w471": "🧠🏛️ Check chain",
  "w472": "📊 Конзистентност",
  "w473": "⚠️ Ризици",
  "w474": "⚖️ Финален вердикт",
  "w475": "🧠🏛️ Залепи излези од агенти и кликни Провери синџир",
  "w476": "📋 Копирај",
  "w477": "💾 Зачувај",
  "wph1": "пр. Одбранбената дипломатија и безбедноста на РСМ",
  "wph2": "Опишете ја главната хипотеза, истражувачките прашања и очекуваниот придонес...",
  "wph3": "пр. Дипломатскиот протокол и Виенска конвенција",
  "wph4": "Залепи постоечка структура или остави празно за генерирање...",
  "wph5": "пр. Дипломатијата, протоколот и безбедноста",
  "wph6": "пр. WPA Publishing",
  "wph7": "Главна теза, содржина, целна публика и научен придонес...",
  "wph8": "1. Вовед\n2. Протоколот низ историјата\n3. Дипломатски церемонијал\n4. Безбедност и протокол\n5. Заклучок",
  "wph9": "Главни аргументи, примери, цитати и точки кои мора да ги содржи поглавјето...",
  "wph10": "пр. протокол и дипломатија",
  "wph11": "пр. протокол, протоколарен ред, Смиљанов...",
  "wph12": "пр. 'Кои се главните аргументи?' или 'Извлечи цитати за Виенска конвенција'...",
  "wph13": "пр. Пресеансот во дипломатскиот протокол",
  "wph14": "Тезата и воведните аргументи...",
  "wph15": "Главните аргументи и анализата...",
  "wph16": "Синтезата и финалните согледувања...",
  "wph17": "протокол, протоколарен ред, дипломатија...",
  "wph18": "пр. 'Протоколот обезбедува ред и предвидливост'",
  "wph19": "пр. Дипломатски протокол при официјална државна посета",
  "wph20": "Главните теми, аргументи и пораки на презентацијата...",
  "wph21": "Опишете ја конкретната ситуација, учесниците, нивниот ранг и специфичните протоколарни прашања...",
  "wph22": "Опишете ја дипломатската ситуација, актерите, целите и специфичните аналитички прашања...",
  "wph23": "Опишете ја безбедносната ситуација, актерите, заканите и специфичните прашања...",
  "wph24": "Залепи го текстот кој треба да биде преработен...",
  "wph25": "пр. протокол и дипломатија",
  "wph26": "Залепи го текстот кој треба да биде уреден. Агентот Уредник ќе направи структурна, јазична и стилска обработка...",
  "wph27": "Залепи го трудот, поглавјето или текстот за академска рецензија...",
  "wph28": "Залепи го трудот или пасусите за проверка на академски интегритет и оригиналност...",
  "wph29": "Темата, настанот, клучните пораки или содржината за генерирање...",
  "wph30": "пр. 'Кои се основните правила на протоколот при официјална државна посета?' или 'Напиши поглавје за одбранбената дипломатија'...",
  "wph31": "Залепи ги излезите од 2-3 агенти. Ментор-Архитект ќе провери:\n\n--- АГЕНТ 1: Архитект ---\n[теза, методологија...]\n\n--- АГЕНТ 2: Структура ---\n[поглавја...]\n\n--- АГЕНТ 3: Уредник ---\n[уреден текст...]",

  /* Topbar */
  tbSub:'World Protocol Academy — 16 агенти + Export + Меморија + Дијалог + Синџир + Web',
  tbBack:'← Академија', tbPlan:'Бесплатен', tbWeb:'🌐 Web',
  tbDialog:'💬 Дијалог', tbApiKey:'🔑 API Клуч', tbMemory:'💾 Меморија',
  tbUILabel:'UI', tbAILabel:'AI',
  /* Agent nav */
  agArchitect:'Архитект',agStructure:'Структура',agBook:'Книга',
  agAnalyze:'Анализа',agSemantic:'Семантика',agPPP:'PPP',
  agProtocol:'Протокол',agDiplomacy:'Дипломатија',agSecurity:'Безбедност',
  agStylist:'Стилист',agCitations:'Цитати',agEditor:'Уредник',
  agReviewer:'Рецензент',agPlagiat:'Плагијат',agPress:'WPA Press',agSande:'Санде AI',
  /* Agent titles */
  ttArchitect:'Агент Архитект — Осмислување',
  ttStructure:'Агент Структура — Организација',
  ttBook:'Агент Книга — Целосна Изработка',
  ttAnalyze:'Агент Анализа — Книги и Документи',
  ttSemantic:'Агент Семантика — Архитектура',
  ttPPP:'Агент PPP — Презентации',
  ttProtocol:'Агент Протокол — Експерт',
  ttDiplomacy:'Агент Дипломатија — Анализа',
  ttSecurity:'Агент Безбедност — Одбрана',
  ttStylist:'Агент Стилист — Јазик',
  ttCitations:'Агент Цитати — Библиографија',
  ttEditor:'Агент Уредник',ttReviewer:'Агент Рецензент',
  ttPlagiat:'Агент Плагијат',ttPress:'WPA Press',
  ttSande:'Санде AI — Виртуелен Асистент',
  /* Sidebar */
  sbStatus:'Статус сесија',sbActive:'Активен',sbAgent:'Агент',
  sbAI:'AI Мотор',sbVersion:'Верзија',sbClaude:'Claude API',
  sbGPT:'GPT-4o API',sbAgents:'Агенти',
  sbQuick:'Брзи акции',sbCites:'Смиљанов — Брзи цитати',
  sbHistory:'Историја на сесијата',sbHistEmpty:'Нема записи.',
  sbDoctrine:'WPA Доктрина',
  sbDoctrineText:'"Преговарањето е опционално. Протоколот е апсолутен."',
  sbDoctrineAuthor:'— Доц. д-р Санде Смиљанов',
  sbMemTitle:'Зачувани документи',sbMemEmpty:'Нема зачувани документи.',
  sbChainTitle:'Автоматски синџир',
  sbChainDesc:'Избери работен тек и WPAWS автоматски ќе ги повика агентите по ред.',
  /* Empty states */
  emArchitect:'🏛️ Внеси тема и кликни Генерирај',
  emStructure:'📐 Внеси тема и генерирај структура',
  emBook:'📚 Пополни ги деталите за книгата',
  emAnalyze:'🔬 Прикачи книга/документ за анализа',
  emSemantic:'🧠 Внеси ги деловите за семантичка анализа',
  emPPP:'📊 Внеси детали и генерирај презентација',
  emProtocol:'🎩 Внеси детали за протоколарен советувач',
  emDiplomacy:'🌍 Внеси ситуација за дипломатска анализа',
  emSecurity:'🛡️ Внеси ситуација за безбедносна анализа',
  emStylist:'✨ Залепи текст за стилска преработка',
  emCitations:'📖 Генерирај библиографија',
  emEditor:'✍️ Залепи текст за уредување',
  emReviewer:'🧐 Залепи труд за академска рецензија',
  emPlagiat:'🔍 Залепи текст за проверка на интегритет',
  emPress:'📰 Внеси тема и генерирај медиумски материјал',
  emSande:'👑 Прашај го Санде AI — виртуелниот асистент на WPA',
  /* Modal */
  modalTitle:'🔑 API Клучеви',
  modalDesc:'Чуваат се само локално во прелистувачот. Никогаш не се испраќаат на надворешни сервери.',
  modalSave:'Зачувај',modalCancel:'Откажи',modalClear:'Избриши клучеви',
  /* Buttons & export */
  btnCopy:'📋 Копирај',btnExpand:'🔮 Прошири',btnSave:'💾 Зачувај',
  expLabel:'Извези:',expWord:'📘 Word/RTF',expPDF:'🖨️ PDF',
  expTXT:'📄 TXT',expMD:'📝 Markdown',
  /* Chain names */
  chainPaper:'📄 Нов научен труд',chainMono:'📚 Монографија',
  chainProto:'🎩 Протоколарен документ',
  chainReview:'🧐 Рецензија на труд',chainPress:'📰 Медиумска комуникација',
  /* Toast */
    toastReady:'WPAWS 11.1.7 — PPP локален мотор подготвен! 17 агенти активни.',
  toastGenerating:'Генерирање...',toastDone:'Готово!',
  toastCopied:'Копирано!',toastSaved:'Зачувано!',
};

const WPA_UI_EN = {
  "aiHybrid": "Hybrid",
  "aiLocal": "Local",
  "statusActive": "Active",
  "statusMissing": "None",
  "dialogOnShort": "Dialogue ON",
  "dialogShort": "Dialogue",
  "apiKey": "API key",
  "demoTag": "[Demo]",
  "demoEnterKey": "Enter an API key for real generation.",
  "tKeysSaved": "API keys saved!",
  "tDelKeysQ": "Delete all API keys?",
  "tKeysDeleted": "Keys deleted",
  "tGenerating": "Generating…",
  "tGenerating2": "Generating…",
  "tLocalMode": "Local mode on — the Worker returned no response",
  "tError": "Error",
  "tUploadFirst": "Upload a book/document first!",
  "tAnalysisDone": "Analysis complete!",
  "tEnterTopic": "Enter a topic!",
  "tSemanticDone": "Semantic analysis ready!",
  "tFileRemoved": "File removed",
  "tCopied": "Copied!",
  "tCopyError": "Copy error",
  "tNoContentExport": "No generated content to export!",
  "tExpTxt": "Exported to TXT!",
  "tExpMd": "Exported to Markdown!",
  "tExpWord": "Exported — open with Microsoft Word!",
  "tExpPdf": "Open → Print → Save as PDF!",
  "tNoSave": "No content to save!",
  "tSavedMem": "Saved to memory!",
  "tDocRestored": "Document restored!",
  "tDeleted": "Deleted",
  "tDelDocsQ": "Delete all saved documents?",
  "tMemCleared": "Memory cleared",
  "tMemSidebar": "Memory — see the sidebar",
  "tDialogOnLong": "Dialogue mode on — continue the conversation!",
  "tDialogOff": "Dialogue mode off",
  "tChainRunning": "Chain in progress…",
  "tWebOnLong": "Web search on — used for current sources!",
  "tWebOffLong": "Web search off",
  "tReady90": "WPAWS 9.0 — ready!",
  "tPppDone": "PPP ready",
  "tDone": "Done!",
  "tSaved": "Saved!",
  "tRestored": "Restored!",
  "tNoDocs": "No documents",
  "tExported": "Exported!",
  "tKeysSaved2": "Keys saved!",
  "tWebOn": "Web on",
  "tWebOff": "Web off",
  "tDialogOn": "Dialogue mode on",
  "tDialogOff2": "Dialogue off",
  "tChainStarting": "Starting chain…",
  "tChainDoneBang": "Chain complete!",
  "tNoExport": "No content to export!",
  "tUploaded": "Uploaded: ",
  "tSlides": " slides",
  "aiLanguageChanged": "AI reply language",
  "tDoneLc": "done!",
  "tChainStarted": "Chain started",
  "tChainFinished": "Chain finished",
  "tExportedN1": "Exported ",
  "tExportedN2": " documents!",
  "tPppShown": "✅ PPP preview shown: ",
  "tEnter": "Enter",
  "wToastReady117": "WPAWS 11.1.7 – 17 agents ready!",

  "wNoSlides": "No slides",
  "wGenPPP": "Generate a PPP.",
  "wMemEmptyHtml": "No saved documents.<br>Click 💾 after generating.",
  "wNoMemToast": "No saved documents!",

  "w1": "This interface is a development prototype. API providers, engine names and configuration fields are shown for testing and integration planning only. Production availability depends on final deployment, security review and active provider configuration.",
  "w2": "World Protocol Academy — WPAWS 11.1.7 · 17 agents + PPP Local Engine + Export + Memory + Dialogue + Chain + Web",
  "w3": "💬 Dialogue",
  "w4": "🔑 API Key",
  "w5": "💾 Memory0",
  "w6": "🏛️Architect",
  "w7": "Architect",
  "w8": "📐Structure",
  "w9": "Structure",
  "w10": "📚Book",
  "w11": "Book",
  "w12": "🔬Analysis",
  "w13": "Analysis",
  "w14": "🧠Semantics",
  "w15": "Semantics",
  "w16": "🎩Protocol",
  "w17": "Protocol",
  "w18": "🌍Diplomacy",
  "w19": "Diplomacy",
  "w20": "🛡️Security",
  "w21": "Security",
  "w22": "✨Stylist",
  "w23": "Stylist",
  "w24": "📖Citations",
  "w25": "Citations",
  "w26": "✍️EditorNEW",
  "w27": "Editor",
  "w28": "🧐ReviewerNEW",
  "w29": "Reviewer",
  "w30": "🔍PlagiarismNEW",
  "w31": "Plagiarism",
  "w32": "👑Sande AI",
  "w33": "Sande AI",
  "w34": "🧠🏛️Mentor-ArchitectNEW",
  "w35": "Mentor-Architect",
  "w36": "Architect Agent — Conception",
  "w37": "Concept • Thesis • Methodology",
  "w38": "⚡ Hybrid",
  "w39": "⚙️ Local",
  "w40": "Document type",
  "w41": "Scientific paper",
  "w42": "Monograph",
  "w43": "Conference paper",
  "w44": "Strategic report",
  "w45": "Dissertation",
  "w46": "Title / Topic",
  "w47": "Main idea / Hypothesis / Concept",
  "w48": "🏛️ Complete analysis",
  "w49": "🧠 Analyse concept",
  "w50": "📝 Generate thesis",
  "w51": "🔑 Keywords",
  "w52": "🏛️ Enter a topic and click Generate",
  "w53": "📋 Copy",
  "w54": "🔮 Expand",
  "w55": "→ Structure",
  "w56": "Structure Agent — Organisation",
  "w57": "Hierarchy • Chapters • Logic",
  "w58": "⚡ Hybrid",
  "w59": "Document topic",
  "w60": "Number of chapters",
  "w61": "3 chapters",
  "w62": "5 chapters",
  "w63": "7 chapters",
  "w64": "10 chapters",
  "w65": "Existing structure (for expansion / optimisation)",
  "w66": "📐 Generate structure",
  "w67": "➕ Expand",
  "w68": "⚡ Optimise",
  "w69": "📄 With descriptions",
  "w70": "📐 Enter a topic and generate a structure",
  "w71": "📋 Copy",
  "w72": "→ Write by structure",
  "w73": "Book Agent — Full Production",
  "w74": "Monographs • Chapters • Publishing",
  "w75": "⚡ Hybrid",
  "w76": "⚙️ Settings",
  "w77": "✍️ Write",
  "w78": "📖 Bibliography",
  "w79": "🔍 Index",
  "w80": "📤 Final output",
  "w81": "Book title",
  "w82": "Author",
  "w83": "Publisher",
  "w84": "Type",
  "w85": "Monograph",
  "w86": "Handbook",
  "w87": "Textbook",
  "w88": "Collection",
  "w89": "Book description / Abstract",
  "w90": "Chapter structure",
  "w91": "📋 Generate a full plan",
  "w92": "📚 Full book",
  "w93": "📝 Synopsis for publisher",
  "w94": "📚 Fill in the book details",
  "w95": "📋 Copy",
  "w96": "Chapter",
  "w97": "1. Introduction",
  "w98": "2. Theoretical framework",
  "w99": "3. Analysis",
  "w100": "4. Discussion",
  "w101": "5. Conclusion",
  "w102": "Length",
  "w103": "~800 words",
  "w104": "~1500 words",
  "w105": "~3000 words",
  "w106": "~5000 words",
  "w107": "Writing style",
  "w108": "Sande style",
  "w109": "Strictly academic",
  "w110": "Narrative",
  "w111": "Key points for the chapter",
  "w112": "✍️ Write a chapter",
  "w113": "📈 Expand",
  "w114": "👑 Sande style",
  "w115": "🔍 Review",
  "w116": "✍️ Choose a chapter and key points",
  "w117": "📋 Copy",
  "w118": "📈 Expand",
  "w119": "👑 Sande style",
  "w120": "Format",
  "w121": "Topic",
  "w122": "Number of records",
  "w123": "📖 Generate bibliography",
  "w124": "👑 Smiljanov ref.",
  "w125": "🔍 Annotated",
  "w126": "📖 Generate bibliography",
  "w127": "📋 Copy",
  "w128": "Index type",
  "w129": "Subject index",
  "w130": "Name index",
  "w131": "Both",
  "w132": "Terms / names (optional)",
  "w133": "🔍 Generate index",
  "w134": "📖 Glossary of terms",
  "w135": "🔤 List of abbreviations",
  "w136": "🔍 Generate an index or glossary",
  "w137": "📋 Copy",
  "w138": "Full book",
  "w139": "All sections",
  "w140": "400–500 words",
  "w141": "Synopsis",
  "w142": "For publisher",
  "w143": "📤 Choose the final output",
  "w144": "📋 Copy",
  "w145": "Analysis Agent — Books and Documents",
  "w146": "PDF analysis • Extraction • Synthesis",
  "w147": "Drag a PDF/TXT/MD here or click to uploadMax 3 files · 5MB per file",
  "w148": "Max 3 files · 5MB per file",
  "w149": "Question / Focus of the analysis",
  "w150": "Analysis mode",
  "w151": "General analysis",
  "w152": "Citation extraction",
  "w153": "Thematic analysis",
  "w154": "Deep summary",
  "w155": "Comparative analysis",
  "w156": "Key terms",
  "w157": "🔬 Analyse",
  "w158": "📖 Extract citations",
  "w159": "🎯 Topics",
  "w160": "📄 Summary",
  "w161": "🔬 Upload a book/document for analysis",
  "w162": "📋 Copy",
  "w163": "Semantics Agent — Architecture",
  "w164": "Arc • Coherence • Logic",
  "w165": "Paper topic",
  "w166": "① Introduction",
  "w167": "② Development / Plot",
  "w168": "③ Conclusion",
  "w169": "Key concepts",
  "w170": "Logical thread",
  "w171": "🧠 Analyse the arc",
  "w172": "🔍 Find gaps",
  "w173": "🗺️ Concept map",
  "w174": "📊 Coherence",
  "w175": "🧠 Enter the sections for semantic analysis",
  "w176": "📋 Copy",
  "w177": "PPP Agent — Presentations",
  "w178": "Slides • Speaker notes • Q&A",
  "w179": "⚙️ Create",
  "w180": "👁️ Preview",
  "w181": "🎤 Notes & Q&A",
  "w182": "Presentation title",
  "w183": "Author",
  "w184": "Type",
  "w185": "Academic",
  "w186": "Institutional",
  "w187": "Training",
  "w188": "Number of slides",
  "w189": "Content / Key points",
  "w190": "📊 Generate slides",
  "w191": "🎯 All slides",
  "w192": "📋 Structure",
  "w193": "📊 Enter details and generate a presentation",
  "w194": "📋 Copy",
  "w195": "Slide title",
  "w196": "First point",
  "w197": "Second point",
  "w198": "Third point",
  "w199": "← Previous",
  "w200": "Next →",
  "w201": "Duration (minutes)",
  "w202": "Format",
  "w203": "Detailed notes",
  "w204": "Short notes",
  "w205": "🎤 Speaker notes",
  "w206": "❓ Q&A preparation",
  "w207": "🎤 Generate speaker notes or Q&A",
  "w208": "📋 Copy",
  "w209": "Protocol Agent — Expert",
  "w210": "Vienna Convention • Precedence • Ceremonial",
  "w211": "⚡ Hybrid",
  "w212": "Request type",
  "w213": "State visit",
  "w214": "Official visit",
  "w215": "International conference",
  "w216": "State ceremony",
  "w217": "Seating order",
  "w218": "Order of precedence list",
  "w219": "Flag protocol",
  "w220": "VIP protection",
  "w221": "Aspect",
  "w222": "Analysis",
  "w223": "Checklist",
  "w224": "Common mistakes",
  "w225": "Vienna Convention",
  "w226": "Situation details / Question",
  "w227": "🎩 Analyse",
  "w228": "✅ Checklist",
  "w229": "⚖️ Vienna Convention",
  "w230": "⚠️ Common mistakes",
  "w231": "🏆 Order of precedence list",
  "w232": "🎩 Enter details for the protocol advisor",
  "w233": "📋 Copy",
  "w234": "Diplomacy Agent — Analysis",
  "w235": "International relations • Strategy • Defence",
  "w236": "⚡ Hybrid",
  "w237": "Diplomatic aspect",
  "w238": "Bilateral relations",
  "w239": "Multilateral diplomacy",
  "w240": "Defence diplomacy",
  "w241": "Diplomatic protocol",
  "w242": "Crisis diplomacy",
  "w243": "Economic diplomacy",
  "w244": "Organisational framework",
  "w245": "Bilateral",
  "w246": "UN",
  "w247": "NATO",
  "w248": "EU",
  "w249": "OSCE",
  "w250": "Situation / Topic for analysis",
  "w251": "🌍 Diplomatic analysis",
  "w252": "♟️ Strategy",
  "w253": "📜 Historical precedents",
  "w254": "🛡️ Defence diplomacy",
  "w255": "🌍 Enter a situation for diplomatic analysis",
  "w256": "📋 Copy",
  "w257": "Security Agent — Defence",
  "w258": "SWOT • Risks • Defence diplomacy",
  "w259": "⚡ Hybrid",
  "w260": "Analysis type",
  "w261": "SWOT analysis",
  "w262": "Risk assessment",
  "w263": "Security threat",
  "w264": "VIP protection protocol",
  "w265": "Defence diplomacy",
  "w266": "Level",
  "w267": "National",
  "w268": "Regional",
  "w269": "International",
  "w270": "Situation / Context",
  "w271": "🛡️ Security analysis",
  "w272": "⚠️ Risk matrix",
  "w273": "🎯 Defence diplomacy",
  "w274": "👤 VIP protocol",
  "w275": "🛡️ Enter a situation for security analysis",
  "w276": "📋 Copy",
  "w277": "Stylist Agent — Language",
  "w278": "Rewriting • Readability • Sande style",
  "w279": "⚡ Hybrid",
  "w280": "STYLE:",
  "w281": "👑 Sande",
  "w282": "🎓 Academic",
  "w283": "🌍 Diplomatic",
  "w284": "🏛️ Institutional",
  "w285": "⚔️ NATO standard",
  "w286": "Audience profile",
  "w287": "Academic audience",
  "w288": "Diplomatic corps",
  "w289": "Institutional body",
  "w290": "General public",
  "w291": "Text to rewrite",
  "w292": "✍️ Rewrite",
  "w293": "🚀 Level up",
  "w294": "📖 Readability analysis",
  "w295": "👑 Sande voice",
  "w296": "✨ Paste text for stylistic rewriting",
  "w297": "📋 Copy",
  "w298": "Citations Agent — Bibliography",
  "w299": "APA • Chicago • Harvard • Smiljanov",
  "w300": "⚡ Hybrid",
  "w301": "Format",
  "w302": "Topic",
  "w303": "Number of records",
  "w304": "📖 Generate bibliography",
  "w305": "👑 Smiljanov ref.",
  "w306": "✅ Verification",
  "w307": "🔍 Annotated",
  "w308": "📖 Generate bibliography",
  "w309": "📋 Copy",
  "w310": "Editor Agent NEW",
  "w311": "Editing • Polishing • Final layer",
  "w312": "⚡ Hybrid",
  "w313": "Editing type",
  "w314": "Complete editing",
  "w315": "Structural",
  "w316": "Language / style",
  "w317": "Consistency",
  "w318": "Flow and transitions",
  "w319": "Final review",
  "w320": "Intervention level",
  "w321": "Light (clarity only)",
  "w322": "Medium (structure + language)",
  "w323": "Deep (full rewrite)",
  "w324": "Text to edit",
  "w325": "✍️ Complete editing",
  "w326": "📝 Change notes",
  "w327": "🌊 Improve flow",
  "w328": "🎓 Academic polishing",
  "w329": "✍️ Paste text to edit",
  "w330": "📋 Copy",
  "w331": "Reviewer Agent NEW",
  "w332": "Academic review • Verdict • Recommendations",
  "w333": "⚡ Hybrid",
  "w334": "Review type",
  "w335": "Full review",
  "w336": "Thesis assessment",
  "w337": "Methodology",
  "w338": "Scholarly contribution",
  "w339": "Standard",
  "w340": "academic journal",
  "w341": "Conference",
  "w342": "Doctoral dissertation",
  "w343": "Monograph",
  "w344": "Paper / Text for review",
  "w345": "🧐 Review",
  "w346": "⚡ Quick review",
  "w347": "✅ Strengths",
  "w348": "⚖️ Final verdict",
  "w349": "🧐 Paste a paper for academic review",
  "w350": "📋 Copy",
  "w351": "Plagiarism Agent NEW",
  "w352": "Integrity • Attribution • Originality",
  "w353": "⚡ Hybrid",
  "w354": "Check type",
  "w355": "Full check",
  "w356": "Attribution check",
  "w357": "Self-plagiarism",
  "w358": "Paraphrase without attribution",
  "w359": "Verification databases",
  "w360": "All databases",
  "w361": "Academic (Scholar, JSTOR)",
  "w362": "Text to check",
  "w363": "🔍 Check integrity",
  "w364": "📌 Check attribution",
  "w365": "📊 Report",
  "w366": "🔧 Suggest fixes",
  "w367": "🔍 Paste text for an integrity check",
  "w368": "📋 Copy",
  "w369": "Releases • Articles • Communications",
  "w370": "⚡ Hybrid",
  "w371": "Type",
  "w372": "Press release",
  "w373": "Academic article",
  "w374": "WPA Blog post",
  "w375": "Bulletin",
  "w376": "Official announcement",
  "w377": "Social media pack",
  "w378": "Interview answers",
  "w379": "Language",
  "w380": "Macedonian",
  "w381": "MK + EN",
  "w382": "Tone",
  "w383": "Formal",
  "w384": "Academic",
  "w385": "Institutional",
  "w386": "Media",
  "w387": "Topic / Content / Messages",
  "w388": "📰 Generate",
  "w389": "📱 Social pack",
  "w390": "🎯 Title pack",
  "w391": "🌍 Translate",
  "w392": "📰 Enter a topic and generate media material",
  "w393": "📋 Copy",
  "w394": "Sande AI — Virtual Assistant",
  "w395": "\"Protocol is absolute.\" — Sande Smiljanov, Ph.D.",
  "w396": "⚡ Hybrid",
  "w397": "Question / Request to Sande AI",
  "w398": "Answer format",
  "w399": "Academic answer",
  "w400": "Practical guide",
  "w401": "Definition + explanation",
  "w402": "Lecture material",
  "w403": "Book chapter",
  "w404": "Protocol note",
  "w405": "Length",
  "w406": "Short (200–300 w)",
  "w407": "Medium (500–800 w)",
  "w408": "Long (1000–1500 w)",
  "w409": "Full (2000+ w)",
  "w410": "👑 Ask Sande AI",
  "w411": "📚 Write a chapter",
  "w412": "🎓 Lecture",
  "w413": "⚜️ Doctrine",
  "w414": "🎩 Protocol note",
  "w415": "👑 Ask Sande AI — the virtual assistant of WPA",
  "w416": "📋 Copy",
  "w417": "🔮 Expand",
  "w418": "🌍 Translate EN",
  "w419": "Status",
  "w420": "Active",
  "w421": "Agent",
  "w422": "🏛️ Architect",
  "w423": "AI Engine",
  "w424": "Version",
  "w425": "⚪ None",
  "w426": "⚪ None",
  "w427": "Agents",
  "w428": "17 / 17 active",
  "w429": "Quick actions",
  "w430": "🧠🏛️ Mentor-Architect",
  "w431": "🏛️ Analyse concept",
  "w432": "📐 Generate structure",
  "w433": "🎩 Protocol advisor",
  "w434": "👑 Smiljanov citations",
  "w435": "🚀 Elevate text",
  "w436": "🧐 Review",
  "w437": "🔍 Check plagiarism",
  "w438": "📰 Press release",
  "w439": "📖 Smiljanov — Quick citations",
  "w440": "APA: Smiljanov, S. (2021). Diplomacy, Protocol and Security. ISBN 978-608-66168-3-0",
  "w441": "Diplomacy, protocol and security.",
  "w442": "The digital era.",
  "w443": "Doc: Smiljanov, S. (2021). The role of protocol and defence diplomacy… Dissertation, UKIM.",
  "w444": "Dissertation, UKIM.",
  "w445": "Session history",
  "w446": "No records.",
  "w447": "⚜️ WPA Doctrine",
  "w448": "\"Negotiation is optional. Protocol is absolute.\"",
  "w449": "— Sande Smiljanov, Ph.D.",
  "w450": "💾 Saved documents0",
  "w451": "⬇️ All",
  "w452": "🗑️ Delete",
  "w453": "No saved documents.Click 💾 after generating.",
  "w454": "🔗 Automatic chain",
  "w455": "Choose a workflow and WPAWS will call the agents in order automatically.",
  "w456": "📄 New scientific paper",
  "w457": "📚 Monograph",
  "w458": "🎩 Protocol document",
  "w459": "🧐 Paper review",
  "w460": "📰 Media communication",
  "w461": "🔑 API Keys",
  "w462": "Stored only locally in the browser. Never sent to external servers.",
  "w463": "Save",
  "w464": "Cancel",
  "w465": "Delete keys",
  "w466": "Mentor-Architect Agent NEW",
  "w467": "Supreme oversight • Consistency • Final verdict",
  "w468": "⚡ Hybrid",
  "w469": "⚙️ Local",
  "w470": "Agent outputs (paste them here)",
  "w471": "🧠🏛️ Check chain",
  "w472": "📊 Consistency",
  "w473": "⚠️ Risks",
  "w474": "⚖️ Final verdict",
  "w475": "🧠🏛️ Paste agent outputs and click Check chain",
  "w476": "📋 Copy",
  "w477": "💾 Save",
  "wph1": "e.g. Defence diplomacy and the security of the RNM",
  "wph2": "Describe the main hypothesis, the research questions and the expected contribution…",
  "wph3": "e.g. Diplomatic protocol and the Vienna Convention",
  "wph4": "Paste an existing structure or leave empty to generate…",
  "wph5": "e.g. Diplomacy, Protocol and Security",
  "wph6": "e.g. WPA Publishing",
  "wph7": "Main thesis, content, target audience and scholarly contribution…",
  "wph8": "1. Introduction\n2. Protocol through history\n3. Diplomatic ceremonial\n4. Security and protocol\n5. Conclusion",
  "wph9": "Main arguments, examples, citations and points the chapter must contain…",
  "wph10": "e.g. protocol and diplomacy",
  "wph11": "e.g. protocol, order of precedence, Smiljanov…",
  "wph12": "e.g. 'What are the main arguments?' or 'Extract citations on the Vienna Convention'…",
  "wph13": "e.g. Precedence in diplomatic protocol",
  "wph14": "The thesis and the introductory arguments…",
  "wph15": "The main arguments and the analysis…",
  "wph16": "The synthesis and the final insights…",
  "wph17": "protocol, order of precedence, diplomacy…",
  "wph18": "e.g. 'Protocol ensures order and predictability'",
  "wph19": "e.g. Diplomatic protocol during an official state visit",
  "wph20": "The main themes, arguments and messages of the presentation…",
  "wph21": "Describe the specific situation, the participants, their rank and the specific protocol questions…",
  "wph22": "Describe the diplomatic situation, the actors, the goals and the specific analytical questions…",
  "wph23": "Describe the security situation, the actors, the threats and the specific questions…",
  "wph24": "Paste the text to be rewritten…",
  "wph25": "e.g. protocol and diplomacy",
  "wph26": "Paste the text to be edited. The Editor agent will perform structural, language and style processing…",
  "wph27": "Paste the paper, chapter or text for academic review…",
  "wph28": "Paste the paper or paragraphs to check academic integrity and originality…",
  "wph29": "The topic, the event, the key messages or the content to generate…",
  "wph30": "e.g. 'What are the basic rules of protocol during an official state visit?' or 'Write a chapter on defence diplomacy'…",
  "wph31": "Paste the outputs of 2–3 agents. The Mentor-Architect will check:\n\n--- AGENT 1: Architect ---\n[thesis, methodology…]\n\n--- AGENT 2: Structure ---\n[chapters…]\n\n--- AGENT 3: Editor ---\n[edited text…]",

  tbSub:'World Protocol Academy — 16 agents + Export + Memory + Dialog + Chain + Web',
  tbBack:'← Academy',tbPlan:'Free',tbWeb:'🌐 Web',
  tbDialog:'💬 Dialog',tbApiKey:'🔑 API Key',tbMemory:'💾 Memory',
  agArchitect:'Architect',agStructure:'Structure',agBook:'Book',
  agAnalyze:'Analysis',agSemantic:'Semantics',agPPP:'PPP',
  agProtocol:'Protocol',agDiplomacy:'Diplomacy',agSecurity:'Security',
  agStylist:'Stylist',agCitations:'Citations',agEditor:'Editor',
  agReviewer:'Reviewer',agPlagiat:'Plagiarism',agPress:'WPA Press',agSande:'Sande AI',
  ttArchitect:'Agent Architect — Conceptualisation',
  ttStructure:'Agent Structure — Organisation',
  ttBook:'Agent Book — Full Production',
  ttAnalyze:'Agent Analysis — Books & Documents',
  ttSemantic:'Agent Semantics — Architecture',
  ttPPP:'Agent PPP — Presentations',
  ttProtocol:'Agent Protocol — Expert',
  ttDiplomacy:'Agent Diplomacy — Analysis',
  ttSecurity:'Agent Security — Defence',
  ttStylist:'Agent Stylist — Language',
  ttCitations:'Agent Citations — Bibliography',
  ttEditor:'Agent Editor',ttReviewer:'Agent Reviewer',
  ttPlagiat:'Agent Plagiarism',ttPress:'WPA Press',
  ttSande:'Sande AI — Virtual Assistant',
  sbStatus:'Session Status',sbActive:'Active',sbAgent:'Agent',
  sbAI:'AI Engine',sbVersion:'Version',sbClaude:'Claude API',
  sbGPT:'GPT-4o API',sbAgents:'Agents',
  sbQuick:'Quick Actions',sbCites:'Smiljanov — Quick Citations',
  sbHistory:'Session History',sbHistEmpty:'No records.',
  sbDoctrine:'WPA Doctrine',
  sbDoctrineText:'"Negotiation is optional. Protocol is absolute."',
  sbDoctrineAuthor:'— Sande Smiljanov, Ph.D.',
  sbMemTitle:'Saved Documents',sbMemEmpty:'No saved documents.',
  sbChainTitle:'Auto Chain',
  sbChainDesc:'Select a workflow and WPAWS will automatically call agents in order.',
  emArchitect:'🏛️ Enter topic and click Generate',
  emStructure:'📐 Enter topic and generate structure',
  emBook:'📚 Fill in book details',
  emAnalyze:'🔬 Upload book/document for analysis',
  emSemantic:'🧠 Enter sections for semantic analysis',
  emPPP:'📊 Enter details and generate presentation',
  emProtocol:'🎩 Enter details for protocol advisor',
  emDiplomacy:'🌍 Enter situation for diplomatic analysis',
  emSecurity:'🛡️ Enter situation for security analysis',
  emStylist:'✨ Paste text for stylistic rework',
  emCitations:'📖 Generate bibliography',
  emEditor:'✍️ Paste text for editing',
  emReviewer:'🧐 Paste paper for academic review',
  emPlagiat:'🔍 Paste text for integrity check',
  emPress:'📰 Enter topic and generate media material',
  emSande:'👑 Ask Sande AI — the virtual assistant of WPA',
  modalTitle:'🔑 API Keys',
  modalDesc:'Stored locally in your browser only. Never sent to external servers.',
  modalSave:'Save',modalCancel:'Cancel',modalClear:'Delete keys',
  btnCopy:'📋 Copy',btnExpand:'🔮 Expand',btnSave:'💾 Save',
  expLabel:'Export:',expWord:'📘 Word/RTF',expPDF:'🖨️ PDF',
  expTXT:'📄 TXT',expMD:'📝 Markdown',
  chainPaper:'📄 New research paper',chainMono:'📚 Monograph',
  chainProto:'🎩 Protocol document',
  chainReview:'🧐 Paper review',chainPress:'📰 Media communication',
  toastReady:'WPAWS 11.1.7 — PPP Local Engine ready! 17 agents active.',
  toastGenerating:'Generating...',toastDone:'Done!',
  toastCopied:'Copied!',toastSaved:'Saved!',
};

/* Partial overrides for other languages — extends EN */
const WPA_UI_OVERRIDES = {
  de:{
    tbBack:'← Akademie',tbPlan:'Kostenlos',
    agArchitect:'Architekt',agStructure:'Struktur',agBook:'Buch',
    agAnalyze:'Analyse',agSemantic:'Semantik',agProtocol:'Protokoll',
    agDiplomacy:'Diplomatie',agSecurity:'Sicherheit',agStylist:'Stilist',
    agCitations:'Zitate',agEditor:'Redakteur',agReviewer:'Gutachter',
    agPlagiat:'Plagiat',agPress:'WPA Presse',agSande:'Sande KI',
    sbDoctrineText:'"Verhandlung ist optional. Protokoll ist absolut."',
    toastReady:'WPAWS 9.0 — bereit!',
  },
  fr:{
    tbBack:'← Académie',tbPlan:'Gratuit',
    agArchitect:'Architecte',agProtocol:'Protocole',agDiplomacy:'Diplomatie',
    agSecurity:'Sécurité',agStylist:'Styliste',agEditor:'Rédacteur',
    agReviewer:'Réviseur',agPress:'WPA Presse',agSande:'Sande IA',
    sbDoctrineText:'"La négociation est optionnelle. Le protocole est absolu."',
  },
  it:{
    tbBack:'← Accademia',tbPlan:'Gratuito',
    agArchitect:'Architetto',agProtocol:'Protocollo',agDiplomacy:'Diplomazia',
    sbDoctrineText:'"La negoziazione è opzionale. Il protocollo è assoluto."',
  },
  es:{
    tbBack:'← Academia',tbPlan:'Gratis',
    agArchitect:'Arquitecto',agProtocol:'Protocolo',agDiplomacy:'Diplomacia',
    sbDoctrineText:'"La negociación es opcional. El protocolo es absoluto."',
  },
  pt:{
    tbBack:'← Academia',tbPlan:'Gratuito',
    agProtocol:'Protocolo',agDiplomacy:'Diplomacia',
    sbDoctrineText:'"A negociação é opcional. O protocolo é absoluto."',
  },
  sq:{
    tbBack:'← Akademia',tbPlan:'Falas',
    agProtocol:'Protokolli',agDiplomacy:'Diplomacia',
    sbDoctrineText:'"Negocimi është opsional. Protokolli është absolut."',
  },
  tr:{
    tbBack:'← Akademi',tbPlan:'Ücretsiz',
    agProtocol:'Protokol',agDiplomacy:'Diplomasi',
    sbDoctrineText:'"Müzakere isteğe bağlıdır. Protokol mutlaktır."',
  },
  hr:{
    tbBack:'← Akademija',tbPlan:'Besplatno',
    agProtocol:'Protokol',agDiplomacy:'Diplomacija',
    sbDoctrineText:'"Pregovori su opcijski. Protokol je apsolutan."',
  },
  bs:{
    tbBack:'← Akademija',tbPlan:'Besplatno',
    agProtocol:'Protokol',agDiplomacy:'Diplomatija',
    sbDoctrineText:'"Pregovori su opcionalni. Protokol je apsolutan."',
  },
  sl:{
    tbBack:'← Akademija',tbPlan:'Brezplačno',
    agProtocol:'Protokol',agDiplomacy:'Diplomacija',
    sbDoctrineText:'"Pogajanja so neobvezna. Protokol je absoluten."',
  },
  ru:{
    tbBack:'← Академия',tbPlan:'Бесплатно',
    agArchitect:'Архитектор',agProtocol:'Протокол',agDiplomacy:'Дипломатия',
    agSecurity:'Безопасность',agStylist:'Стилист',agEditor:'Редактор',
    agReviewer:'Рецензент',agPress:'WPA Пресс',agSande:'Санде ИИ',
    sbDoctrineText:'"Переговоры необязательны. Протокол абсолютен."',
  },
  ar:{
    tbBack:'← الأكاديمية',tbPlan:'مجاني',
    agArchitect:'المهندس',agStructure:'الهيكل',agBook:'الكتاب',
    agAnalyze:'التحليل',agProtocol:'البروتوكول',agDiplomacy:'الدبلوماسية',
    agSecurity:'الأمن',agStylist:'الأسلوب',agEditor:'المحرر',
    agReviewer:'المراجع',agPlagiat:'الانتحال',agPress:'صحافة WPA',agSande:'سانده AI',
    sbDoctrineText:'"التفاوض اختياري. البروتوكول مطلق."',
  },
  zh:{
    tbBack:'← 学院',tbPlan:'免费',
    agProtocol:'礼宾',agDiplomacy:'外交',
    sbDoctrineText:'"谈判是可选的。礼宾是绝对的。"',
  },
};

/* --- LANGUAGE STATE --- */
/* TWO SEPARATE STATES — never mix them */
var _uiLang = 'mk';   /* Controls UI text language */
var _aiLang  = 'mk';  /* Controls AI answer language — sent to Worker */

/* --- UI LOOKUP FUNCTION --- */
function ui(key) {
  if (_uiLang === 'mk') return WPA_UI_MK[key] || '';
  if (_uiLang === 'en') return WPA_UI_EN[key] || WPA_UI_MK[key] || '';
  var ov = WPA_UI_OVERRIDES[_uiLang] || {};
  if (ov[key] !== undefined) return ov[key];
  /* Fallback: Cyrillic → MK base, others → EN base */
  var reg = WPA_REGISTRY[_uiLang];
  var base = (reg && reg.script === 'Cyrl') ? WPA_UI_MK : WPA_UI_EN;
  return base[key] || WPA_UI_MK[key] || '';
}

/* WPA terminology lookup */
function wpaTerm(termKey) {
  var t = WPA_TERMS[_uiLang] || WPA_TERMS[_uiLang === 'mk' ? 'en' : 'mk'];
  return (WPA_TERMS[_uiLang] && WPA_TERMS[_uiLang][termKey])
    ? WPA_TERMS[_uiLang][termKey]
    : WPA_TERMS.mk[termKey] || termKey;
}

/* --- SET UI LANGUAGE (independent of AI) --- */
function setUILang(lang) {
  if (lang !== 'mk' && lang !== 'en') lang = 'mk';   /* Phase 1: MK/EN only */
  _uiLang = lang;
  try { localStorage.setItem('wpaws_ui_lang', lang); localStorage.setItem('wpa.language', lang); } catch (e) {}
  document.documentElement.lang = lang;
  var sel = document.getElementById('uiLang');
  if (sel && sel.querySelector('option[value="'+lang+'"]')) sel.value = lang;
  /* The shared wpa-translator.js engine handles ALL static interface text via data-i18n. */
  if (window.WPASetLanguage) window.WPASetLanguage(lang);
  /* Re-render the few JS-rendered, ui()-driven dynamic bits in the new language. */
  try { if (typeof renderMemory === 'function') renderMemory(); } catch (e) {}
  try { if (typeof renderPPPPreview === 'function') renderPPPPreview(); } catch (e) {}
}

/* --- SET AI LANGUAGE (independent of UI) --- */
function setAILang(lang) {
  if (!WPA_REGISTRY[lang]) lang = 'mk';
  _aiLang = lang;
  curLang  = lang;  /* keep curLang in sync for buildSys() */
  localStorage.setItem('wpaws_ai_lang', lang);
  var sel = document.getElementById('aiLang');
  if (sel && sel.querySelector('option[value="'+lang+'"]')) sel.value = lang;
  var reg = WPA_REGISTRY[lang] || {};
  toast('💬', (reg.native || lang) + ' — ' + ui('aiLanguageChanged'));
}

/* Legacy alias — now routes to setUILang */
function setLang(lang) { setUILang(lang); }

/* --- EXTENDED applyUITranslations — full sidebar coverage --- */
function uiText(k){ return ui(k); }
function applyGenericUI() { /* removed — static UI is handled by wpa-translator.js (data-i18n) */ }
function applyUITranslations() {
  /* All static interface text is translated by the shared wpa-translator.js engine via data-i18n.
     This thin wrapper just re-applies the current language (covers any post-render callers). */
  if (window.WPASetLanguage) window.WPASetLanguage(_uiLang || 'mk');
}

/* ============================================================
   MISSING FUNCTIONS — appended to complete the system
   ============================================================ */

/* --- APPLY PLACEHOLDERS --- */
function applyPlaceholders() {
  var ph = {
    mk: {
      topic:'пр. Одбранбената дипломатија и безбедноста на РСМ',
      concept:'Опишете ја главната хипотеза, истражувачките прашања и очекуваниот придонес...',
      stopic:'пр. Дипломатскиот протокол и Виенска конвенција',
      strtext:'Залепи постоечка структура или остави празно за генерирање...',
      bkTitle:'пр. Дипломатијата, протоколот и безбедноста',
      bkAbstract:'Главна теза, содржина, целна публика и научен придонес...',
      bkBibTopic:'пр. протокол и дипломатија',
      bkIdxTerms:'пр. протокол, протоколарен ред, Смиљанов...',
      pppTitle:'пр. Дипломатски протокол при официјална државна посета',
      pppContent:'Главните теми, аргументи и пораки на презентацијата...',
      analyzeQ:"пр. 'Кои се главните аргументи?' или 'Извлечи цитати за Виенска конвенција'...",
      semTopic:'пр. Пресеансот во дипломатскиот протокол',
      semIntro:'Тезата и воведните аргументи...',
      semDev:'Главните аргументи и анализата...',
      semConc:'Синтезата и финалните согледувања...',
      semConcepts:'протокол, протоколарен ред, дипломатија...',
      protDet:'Опишете ја конкретната ситуација, учесниците, нивниот ранг и специфичните протоколарни прашања...',
      dipDet:'Опишете ја дипломатската ситуација, актерите, целите и специфичните аналитички прашања...',
      secDet:'Опишете ја безбедносната ситуација, актерите, заканите и специфичните прашања...',
      stText:'Залепи го текстот кој треба да биде преработен...',
      ctTopic:'пр. протокол и дипломатија',
      edText:'Залепи го текстот кој треба да биде уреден. Агентот Уредник ќе направи структурна, јазична и стилска обработка...',
      revText:'Залепи го трудот, поглавјето или текстот за академска рецензија...',
      plagText:'Залепи го трудот или пасусите за проверка на академски интегритет и оригиналност...',
      prContent:'Темата, настанот, клучните пораки или содржината за генерирање...',
      saiq:"пр. 'Кои се основните правила на протоколот при официјална државна посета?' или 'Напиши поглавје за одбранбената дипломатија'...",
      bkKeyPoints:'Главни аргументи, примери, цитати и точки кои мора да ги содржи поглавјето...',
    },
    en: {
      topic:'e.g. Defence diplomacy and security of RSM',
      concept:'Describe the main hypothesis, research questions and expected contribution...',
      stopic:'e.g. Diplomatic protocol and Vienna Convention',
      strtext:'Paste existing structure or leave blank to generate...',
      bkTitle:'e.g. Diplomacy, Protocol and Security',
      bkAbstract:'Main thesis, content, target audience and scientific contribution...',
      protDet:'Describe the specific situation, participants, their rank and protocol questions...',
      dipDet:'Describe the diplomatic situation, actors, objectives and analytical questions...',
      secDet:'Describe the security situation, actors, threats and specific questions...',
      stText:'Paste the text to be reworked...',
      edText:'Paste the text to be edited...',
      revText:'Paste the paper, chapter or text for academic review...',
      plagText:'Paste the paper or passages for academic integrity check...',
      saiq:"e.g. 'What are the basic rules of protocol at an official state visit?'",
      bkKeyPoints:'Main arguments, examples, citations and points the chapter must contain...',
    },
  };
  var lang = (typeof _uiLang !== 'undefined') ? _uiLang : 'mk';
  var map = (lang === 'mk') ? ph.mk : (ph[lang] || ph.en);
  var base = (lang === 'mk') ? ph.mk : ph.en;
  Object.keys(base).forEach(function(id) {
    var el = document.getElementById(id);
    if (!el || (el.tagName !== 'INPUT' && el.tagName !== 'TEXTAREA')) return;
    var val = (map && map[id]) ? map[id] : base[id];
    if (val) el.placeholder = val;
  });
}

/* --- APPLY BUTTONS --- */
function applyButtons() {
  document.querySelectorAll('.export-label').forEach(function(el) {
    var v = ui('expLabel'); if (v) el.textContent = v;
  });
  document.querySelectorAll('.exp-btn.docx').forEach(function(el) {
    var v = ui('expWord'); if (v) el.innerHTML = v;
  });
  document.querySelectorAll('.exp-btn.pdf').forEach(function(el) {
    var v = ui('expPDF'); if (v) el.innerHTML = v;
  });
  document.querySelectorAll('.exp-btn.txt').forEach(function(el) {
    var v = ui('expTXT'); if (v) el.innerHTML = v;
  });
  document.querySelectorAll('.exp-btn.md').forEach(function(el) {
    var v = ui('expMD'); if (v) el.innerHTML = v;
  });
}

/* --- INIT BOTH LANGUAGE STATES --- */

/* keep wpaws dynamic ui() strings in sync when the engine switches language */
document.addEventListener('wpa:lang-changed', function (e) {
  var l = e && e.detail && e.detail.lang; if (l !== 'mk' && l !== 'en') return;
  if (_uiLang !== l) {
    _uiLang = l;
    try { localStorage.setItem('wpaws_ui_lang', l); } catch (e2) {}
    try { if (typeof renderMemory === 'function') renderMemory(); } catch (e2) {}
    try { if (typeof renderPPPPreview === 'function') renderPPPPreview(); } catch (e2) {}
  }
});

function initLangs() {
  var savedUI = '';
  var savedAI = '';
  try {
    savedUI = localStorage.getItem('wpaws_ui_lang') || 'mk';
    savedAI = localStorage.getItem('wpaws_ai_lang') || 'mk';
  } catch(e) { savedUI = 'mk'; savedAI = 'mk'; }
  try { savedUI = localStorage.getItem('wpa.language') || savedUI; } catch(e) {}
  if (savedUI !== 'mk' && savedUI !== 'en') savedUI = 'mk';   /* Phase 1: MK/EN only */
  if (!WPA_REGISTRY[savedAI]) savedAI = 'mk';
  _uiLang = savedUI;
  /* Set AI lang first — no UI updates */
  _aiLang = savedAI;
  if (typeof curLang !== 'undefined') curLang = savedAI;
  var aiSel = document.getElementById('aiLang');
  if (aiSel && aiSel.querySelector('option[value="'+savedAI+'"]')) aiSel.value = savedAI;
  /* Set UI lang — triggers applyUITranslations */
  setUILang(savedUI);
}

window.WPA_API_BASE = 'https://wpa-virtual-sande-v35-1-production.worldprotocolacademy.workers.dev';

const DOC_FIRST_AGENTS = new Set(['reviewer','editor','stylist','plagiat']);

// ═══════════════════════════════════════════
// WPAWS 9.0 MASTER EDITION — ENGINE
// 16 агенти • Claude API + GPT-4o • Local fallback
// ═══════════════════════════════════════════

const V = 'WPAWS-9.0-Integrated';
const CLAUDE_MODEL = 'claude-sonnet-4-20250514';
const GPT_MODEL = 'gpt-4o';

// State
let curAgent = 'architect';
var curStyle = 'sande';
let curLang = 'mk';
var aiModes = {}; // per-agent AI mode
var pppSlides = [], pppIdx = 0;
let uploadedBooks = [];
let history = [];
var busy = false;

// ─── KEYS ───
function getCK(){ return localStorage.getItem('wpaws_claude_key')||''; }
function getGK(){ return localStorage.getItem('wpaws_gpt_key')||''; }
  /* openModal() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */
  /* closeModal() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */
  /* saveKeys() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */
function clearKeys(){
  if(!confirm(ui('tDelKeysQ'))) return;
  localStorage.removeItem('wpaws_claude_key'); localStorage.removeItem('wpaws_gpt_key');
  document.getElementById('claudeIn').value=''; document.getElementById('gptIn').value='';
  updateKeyStatus(); toast('🗑️',ui('tKeysDeleted'));
}
  /* updateKeyStatus() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

// ─── AGENT NAVIGATION ───
// ─── AGENT NAMES ───
var AGENT_NAMES = {
  architect: '🏛️ Архитект',
  structure: '📐 Структура',
  book: '📚 Книга',
  analyze: '🔬 Анализа',
  semantic: '🧠 Семантика',
  ppp: '📊 PPP',
  protocol: '🎩 Протокол',
  diplomacy: '🌍 Дипломатија',
  security: '🛡️ Безбедност',
  stylist: '✨ Стилист',
  citations: '📖 Цитати',
  editor: '✍️ Уредник',
  reviewer: '🧐 Рецензент',
  plagiat: '🔍 Плагијат',
  press: '📰 WPA Press',
  sandeai: '👑 Санде AI',
  mentor: '🧠🏛️ Ментор-Архитект'
};
  /* swA() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

// ─── TAB SWITCHING ───
function swTab(ns, tab, el){
  const parent=el.closest('.panel');
  parent.querySelectorAll('.ttab').forEach(t=>t.classList.remove('active'));
  el.classList.add('active');
  const prefix = ns==='ppp'?'ppptab-':'bktab-';
  parent.querySelectorAll('.tpanel').forEach(p=>p.classList.remove('active'));
  const target=document.getElementById(prefix+tab);
  if(target) target.classList.add('active');
}

// ─── AI MODE ───
  /* setAI() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */
function setSt(s,btn){ curStyle=s; document.querySelectorAll('.ssb').forEach(b=>b.classList.remove('active')); if(btn)btn.classList.add('active'); }

// ─── API CALLS ───
function getApiBase(){
  return (window.WPA_API_BASE || '').replace(/\/$/, '');
}

async function callWorkerAsk(system, prompt, maxTokens=2000, engine='auto', agentMode='default'){
  const base = getApiBase();
  if(!base) throw new Error('WPA_API_BASE не е поставен.');

  const payload = {
    message:  prompt,
    lang:     (typeof _aiLang !== 'undefined') ? _aiLang : curLang,
    aiLang:   (typeof _aiLang !== 'undefined') ? _aiLang : curLang,
    rawLang:  (typeof _aiLang !== 'undefined') ? _aiLang : curLang,
    history: [
      { role: 'assistant', content: system }
    ],
    quality: '3layer_academic',
    engine,
    max_tokens: maxTokens,
    web_search: !!window.webSearchOn,
    agent_mode: agentMode || 'default'
  };

  // Guard: Worker MAX_MESSAGE_LENGTH = 700
  if(payload.message && payload.message.length > 680){
    throw new Error('WPAWS_INPUT_TOO_LONG: public /ask is limited to 680 characters; use the governed long-document workflow instead.');
  }
  const res = await fetch(`${base}/ask`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload)
  });

  const data = await res.json().catch(() => ({}));
  if(!res.ok || !data.ok){
    throw new Error(data?.error || `Worker грешка ${res.status}`);
  }

  window._lastWebSources = Array.isArray(data.sources) ? data.sources : [];
  return data.answer || '';
}

  /* callClaude() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block below */

  /* callGPT() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block below */

function smartTokens(agent, action){
  const big=['full','full_doc','chapter','write','full_slides','full_paper','lecture','book','analyse-deep','expand','sande_style','full_book'];
  const med=['analyze','architect','structure','review','abstract','generate','rewrite'];
  const act=(action||'').toLowerCase();
  if(big.some(a=>act.includes(a))) return 3500;
  if(med.some(a=>act.includes(a))) return 1800;
  return 900;
}

// ─── SYSTEM PROMPTS ───
  /* buildSys() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block below */

// ─── BUILD PROMPTS ───
function v(id){ const el=document.getElementById(id); return el?(el.value||el.innerText||'').trim():''; }
function rTxt(id){ const el=document.getElementById(id); return el?el.innerText.replace(/📋 Копирај|Копирај/g,'').trim():''; }

function buildP(agent, action){
  if(agent === 'mentor'){
  const input = v('mentorInput') || 'нема излези';
  if(action === 'full') return `[МЕНТОР-АРХИТЕКТ] Провери ги следните излези од агенти:\n\n${input}\n\nЗАДОЛЖИТЕЛНА СТРУКТУРА:\n1. ОПШТА ОЦЕНКА\n2. СИЛНИ СТРАНИ\n3. СЛАБОСТИ\n4. РИЗИЦИ\n5. УСОГЛАСЕНОСТ СО WPA ДОКТРИНА\n6. ШТО МОРА ДА СЕ ПОПРАВИ\n7. ФИНАЛНА ПРЕПОРАКА: одобри/доработи/одбиј`;
  if(action === 'consistency') return `[МЕНТОР-АРХИТЕКТ] Провери ја конзистентноста:\n\n${input}\n\nДали има противречности? Дали логиката е кохерентна?`;
  if(action === 'risks') return `[МЕНТОР-АРХИТЕКТ] Идентификувај ги ризиците:\n\n${input}\n\nРизици: протоколарни, академски, институционални.`;
  if(action === 'verdict') return `[МЕНТОР-АРХИТЕКТ] Дај финален вердикт:\n\n${input}\n\nВердикт: ОДОБРИ / ДОРАБОТИ / ОДБИЈ + образложение.`;
}
  const topic = v('topic')||v('stopic')||v('semTopic')||v('bkTitle')||v('pppTitle')||v('saiq')||'[тема]';
  const prompts = {
    // ARCHITECT
    'architect-analyze': `Анализирај го следниот академски концепт:\nТема: ${v('topic')}\nИдеја/Хипотеза: ${v('concept')}\nТип: ${v('docType')}\n\nДај: 1) Оценка на концептот, 2) Предложена главна теза, 3) 3-4 истражувачки прашања, 4) 8-12 клучни зборови, 5) Препорачана методологија.`,
    'architect-thesis': `Генерирај 3 конкретни академски тези за темата: "${v('topic')}"\nКонцепт: ${v('concept')}\n\nЗа секоја теза дај: формулација, образложение и очекуван придонес.`,
    'architect-full': `Направи КОМПЛЕТНА академска анализа:\nТема: ${v('topic')}\nКонцепт: ${v('concept')}\nТип: ${v('docType')}\n\nВклучи: главна теза, 3 истражувачки прашања, методологија, предложена структура (5-7 поглавија), очекувани придонеси, 5-8 релевантни извори.`,
    'architect-keywords': `Генерирај листа на 15-20 академски клучни зборови за:\nТема: ${v('topic')}\nКонцепт: ${v('concept')}\n\nСортирај по важност. Вклучи и англиски еквиваленти.`,
    'architect-expand_result': `Прошири ја следната академска анализа со повеќе детали:\n\n${rTxt('r-architect')}`,
    // STRUCTURE
    'structure-generate': `Генерирај детална академска структура за:\n"${v('stopic')||v('topic')}"\nБрој на поглавија: ${v('schapters')}\n\nВклучи: ВОВЕД со потпоглавија, ${v('schapters')} главни поглавија со 3-5 потпоглавија секое, ЗАКЛУЧОК, БИБЛИОГРАФИЈА, ПРИЛОЗИ, ПРЕДМЕТЕН ИНДЕКС, ИМЕНСКИ ИНДЕКС. За секое потпоглавје дај краток опис.`,
    'structure-expand': `Прошири ја следната структура со детални потпоглавија и описи:\n\n${v('strtext')}`,
    'structure-optimize': `Оптимизирај ја следната структура — подобри логиката, хиерархијата и редоследот:\n\n${v('strtext')}`,
    'structure-with_summaries': `Генерирај структура со описи за секое поглавје:\n"${v('stopic')||v('topic')}"\n\nЗа секое поглавје и потпоглавје дај краток опис (2-3 реченици) на содржината.`,
    'structure-full_doc_from_structure': `Напиши целосен документ врз основа на следната структура:\n\n${v('strtext')}\n\nТема: ${v('stopic')||v('topic')}`,
    // BOOK
    'book-plan': `Целосен издавачки план за книгата:\nНаслов: ${v('bkTitle')}\nАвтор: ${v('bkAuthor')}\nИздавач: ${v('bkPublisher')}\nТип: ${v('bkType')}\nОпис: ${v('bkAbstract')}\nСтруктура: ${v('bkChapters')}\n\nВклучи: апстракт 200зб, детална содржина, клучни аргументи, целна публика, научен придонес, препорачана должина.`,
    'book-write': `Напиши поглавје: "${v('bkChapterSel')}"\nКнига: "${v('bkTitle')}"\nАвтор: ${v('bkAuthor')}\nДолжина: ~${v('bkLength')} зборови\nСтил: ${v('bkStyle')}\nКлучни точки: ${v('bkKeyPoints')}\n\nСтруктура: вовед во поглавјето, главна содржина со аргументи, заклучни забелешки.`,
    'book-expand': `Прошири го следното поглавје со повеќе академска длабочина, аргументи и примери:\n\n${rTxt('r-book-write')||v('bkKeyPoints')}`,
    'book-sande_style': `Преработи го следниот текст во стилот на Доц. д-р Санде Смиљанов — авторитетен, елоквентен, академски прецизен:\n\n${rTxt('r-book-write')||v('bkKeyPoints')}`,
    'book-critique': `Направи критичка рецензија на следното поглавје:\n\n${rTxt('r-book-write')||v('bkKeyPoints')}\n\nОцени: теза, аргументација, методологија, јазик, придонес.`,
    'book-biblio': `Генерирај библиографија во ${v('bkCitFmt')} за темата: "${v('bkBibTopic')}"\nБрој на записи: ${v('bkBibNum')}\n\nВклучи: книги, научни трудови, конференциски труда, документи. Секој запис комплетен.`,
    'book-smiljanov_refs': `Подготви библиографски записи во ${v('bkCitFmt')} според официјалниот регистар /bibliography/ и /data/bibliography-public.json. Академска библиографија: [[WPA:academic]] записи. Не измислувај ISBN/DOI; означи недостапен извор.`,
    'book-annotate': `Генерирај анотирана библиографија (${v('bkBibNum')} записи) во ${v('bkCitFmt')} за темата: "${v('bkBibTopic')}"\n\nЗа секој запис: библиографски податоци + анотација 50-80 зб.`,
    'book-index': `Генерирај ${v('bkIdxType')} за книгата: "${v('bkTitle')}"\nТермини/имиња: ${v('bkIdxTerms')||'протокол, протоколарен ред, дипломатија, Смиљанов...'}\n\nАлфабетски редослед, 40-60 записи со упатувања на страни.`,
    'book-glossary': `Генерирај речник на поими за протокол и дипломатија. 30 термини со прецизни академски дефиниции. Вклучи: протоколарен ред, агреман, дипломатски кор, персона нон грата, акредитивни писма...`,
    'book-abbrev': `Генерирај листа на кратенки за протокол и дипломатија. 25 кратенки со полни форми на македонски и англиски.`,
    'book-full_doc': `Напиши целосна книга:\nНаслов: "${v('bkTitle')}"\nАвтор: ${v('bkAuthor')}\nТип: ${v('bkType')}\nОпис: ${v('bkAbstract')}\n\nВклучи: Насловна страница, Предговор (~400зб), Содржина, Вовед (~800зб), 3 главни поглавија (~600зб секое), Заклучок (~500зб), Библиографија (15 записи).`,
    'book-exec_summary': `Executive Summary (400-500 зборови) за книгата:\n"${v('bkTitle')}" од ${v('bkAuthor')}\n\nВклучи: цел на книгата, главни аргументи, клучни наоди, препораки.`,
    'book-synopsis': `Синопсис за издавач (250-300 зб) за книгата:\n"${v('bkTitle')}" од ${v('bkAuthor')}\n\nТема, главен придонес, целна публика, компаративна предност.`,
    // PPP
    'ppp-generate': `Генерирај презентација:\nНаслов: ${v('pppTitle')}\nАвтор: ${v('pppAuthor')}\nТип: ${v('pppType')}\nСодржина: ${v('pppContent')}\nБрој слајдови: ${v('pppSlides')}\n\nФОРМАТ ЗАДОЛЖИТЕЛНО:\n[СЛАЈД 1: НАСЛОВ НА СЛАЈДОТ]\n• Прва точка\n• Втора точка\n• Трета точка\n\n[СЛАЈД 2: СЛЕДЕН НАСЛОВ]\n...\n\nВклучи: насловен слајд, слајд содржина, ${parseInt(v('pppSlides'))-2} содржински слајдови, заклучен слајд.`,
    'ppp-full_slides': `Генерирај СИТЕ слајдови за: "${v('pppTitle')}"\nАвтор: ${v('pppAuthor')}\nБрој: ${v('pppSlides')}\nСодржина: ${v('pppContent')}\n\nФОРМАТ: [СЛАЈД N: НАСЛОВ]\n• точка 1\n• точка 2\n• точка 3`,
    'ppp-outline': `Структура на презентација "${v('pppTitle')}" — ${v('pppSlides')} слајдови. Наслов и 3 клучни точки за секој.`,
    'ppp-speaker_notes': `Говорни белешки за презентацијата: "${v('pppTitle')}"\nАвтор: ${v('pppAuthor')}\nВкупно траење: ${v('pppDuration')} минути\n\nЗа секој слајд: вовед, главни точки, транзиција, временски рок.`,
    'ppp-qa_prep': `10 прашања и детални одговори за презентацијата: "${v('pppTitle')}"\nТема: ${v('pppContent')}\n\nСтручни академски одговори за секое прашање.`,
    'ppp-elevator': `Elevator Pitch (2 минути, 250-280 зборови) за: "${v('pppTitle')}"\nТема: ${v('pppContent')}\n\nУбедлив, академски прецизен.`,
    // PROTOCOL
    'protocol-analyze': `Направи детална протоколарна анализа:\nТип: ${v('protType')}\nАспект: ${v('protAspect')}\nДетали: ${v('protDet')}\n\nВклучи: применливи правила, редослед на приоритети, референци на Виенска конвенција, потенцијални грешки, практични препораки.`,
    'protocol-checklist': `Генерирај протоколарна чеклиста за: ${v('protType')}\nДетали: ${v('protDet')}\n\nОрганизирај по фази: пред настанот, за време на настанот, по настанот. Конкретни ставки.`,
    'protocol-viena': `Анализирај ги применливите членови на Виенска конвенција 1961 за:\n${v('protType')}: ${v('protDet')}\n\nЦитирај конкретни членови (мem број) и нивна практична примена.`,
    'protocol-errors': `Наведи 10 најчести протоколарни грешки при: ${v('protType')}\nКонтекст: ${v('protDet')}\n\nЗа секоја грешка: опис, последица, правилна постапка.`,
    'protocol-precedence_list': `Генерирај протоколарен ред листа за: ${v('protDet')}\nТип настан: ${v('protType')}\n\nПо ранг, со образложение за секоја позиција.`,
    // DIPLOMACY
    'diplomacy-analyze': `Направи дипломатска анализа:\nАспект: ${v('dipAsp')}\nРамка: ${v('dipOrg')}\nСитуација: ${v('dipDet')}\n\nВклучи: контекст, клучни актери, правна рамка, стратешки опции, препораки.`,
    'diplomacy-strategy': `Развиј дипломатска стратегија за:\n${v('dipDet')}\nОпфат: ${v('dipOrg')}\n\nЦели, инструменти, ризици, алтернативи, временска рамка.`,
    'diplomacy-historical': `Наведи 3-5 историски дипломатски преседани релевантни за:\n${v('dipDet')}\n\nЗа секој: контекст, паралели со денешноста, лекции.`,
    'diplomacy-defence': `Анализирај го аспектот на одбранбена дипломатија за:\n${v('dipDet')}\n\nПринципи, инструменти, меѓународни норми, препораки.`,
    // SECURITY
    'security-analyze': `Безбедносна анализа:\nТип: ${v('secType')}\nНиво: ${v('secLevel')}\nСитуација: ${v('secDet')}\n\nВклучи SWOT, клучни актери, правна рамка, препораки.`,
    'security-risk': `Матрица на ризици за:\n${v('secDet')}\nНиво: ${v('secLevel')}\n\nЗа секој ризик: опис, веројатност (1-5), влијание (1-5), митигациски мерки.`,
    'security-defensive': `Анализа на одбранбена дипломатија:\n${v('secDet')}\n\nПринципи, инструменти, меѓународни стандарди, практични препораки.`,
    'security-vip': `Протокол за VIP заштита:\n${v('secDet')}\n\nПроцедури, безбедносни зони, координација, временска матрица.`,
    // STYLIST
    'stylist-rewrite': `[DOCUMENT-FIRST MODE] Преработи го следниот текст директно во профил: ${v('stProfile')}, стил: ${curStyle}\n\n${v('stText')}\n\nВрати ја преработената верзија на текстот — не коментари за него.`,
    'stylist-elevate': `[DOCUMENT-FIRST MODE] Подигни го следниот текст до највисоко академско ниво — Санде Смиљанов стил:\n\n${v('stText')}\n\nВрати ја подигнатата верзија директно. Авторитетен, елоквентен, институционален тон.`,
    'stylist-readability': `[DOCUMENT-FIRST MODE] Анализирај ја читливоста и стилот на следниот текст:\n\n${v('stText')}\n\nОцени: јасност, структура, академски тон, флуидност. Конкретни препораки за подобрување. Работи директно на приложениот текст.`,
    'stylist-sande_voice': `[DOCUMENT-FIRST MODE] Преработи го следниот текст ЦЕЛОСНО во гласот и стилот на Доц. д-р Санде Смиљанов:\n\n${v('stText')}\n\nАвторитетен, елоквентен, прецизен, институционален. Врати ја преработената верзија директно.`,
    // CITATIONS
    'citations-generate': `Генерирај академска библиографија во ${v('ctFmt')} за темата: "${v('ctTopic')}"\nБрој на записи: ${v('ctNum')}\n\nВклучи разновидни извори: книги, трудови, конференциски материјали, онлајн извори. Секој запис комплетен.`,
    'citations-smiljanov': `Подготви библиографски записи во ${v('ctFmt')} според официјалниот регистар /bibliography/ и /data/bibliography-public.json. Академска библиографија: [[WPA:academic]] записи. Не измислувај ISBN/DOI; означи недостапен извор.`,
    'citations-verify': `Направи верификација на цитатите за темата: "${v('ctTopic')}"\n\nПровери во: COBISS, Google Scholar, ORCID. Предложи корекции за нецелосни записи.`,
    'citations-annotate': `Генерирај анотирана библиографија (${v('ctNum')} записи) во ${v('ctFmt')} за: "${v('ctTopic')}"\n\nЗа секој запис: запис + анотација 60-80 зборови.`,
    // EDITOR (NEW)
    'editor-full': `[DOCUMENT-FIRST MODE] Направи КОМПЛЕТНО уредување на следниот текст (ниво: ${v('edLevel')}):\n\n${v('edText')}\n\nУредувај директно — предложи подобрена верзија на текстот. Обработи: структура, аргументација, јазик, стил, конзистентност, академски тон. Ако текстот е краток, примени ги истите принципи на она што постои.`,
    'editor-track_changes': `[DOCUMENT-FIRST MODE] Предложи конкретни промени за следниот текст. За секоја промена наведи: ОРИГИНАЛ → ПРЕДЛОГ + образложение:\n\n${v('edText')}\n\nРаботи директно на приложениот текст. Ако е краток, примени ги принципите на она што постои.`,
    'editor-improve_flow': `[DOCUMENT-FIRST MODE] Подобри го протокот и транзициите во следниот текст:\n\n${v('edText')}\n\nРаботи директно на текстот. Осигури плавен премин меѓу параграфите. Предложи подобрена верзија, не само коментари.`,
    'editor-academic_polish': `[DOCUMENT-FIRST MODE] Направи финално академско полирање на следниот текст:\n\n${v('edText')}\n\nФокус: академска терминологија, прецизност, формалност, елеганција. Предложи полирана верзија на текстот директно.`,
    // REVIEWER (NEW)
    'reviewer-full': `[DOCUMENT-FIRST MODE] Направи целосна академска рецензија (${v('revType')}) по стандард ${v('revStandard')} на следниот текст:\n\n${v('revText')}\n\nЗАДОЛЖИТЕЛНА СТРУКТУРА (10 дела):\n1. ОЦЕНКА НА ТЕМАТА — значење, актуелност, релевантност\n2. ТЕЗА — јасност, прецизност, оригиналност (оцена 1–10)\n3. СТРУКТУРА — логика, хиерархија, кохерентност (оцена 1–10)\n4. АРГУМЕНТАЦИЈА — сила, поткрепеност, убедливост (оцена 1–10)\n5. МЕТОДОЛОГИЈА — примереност, доследност, научна строгост (оцена 1–10)\n6. ЈАЗИК И СТИЛ — академски тон, прецизност, читливост (оцена 1–10)\n7. СИЛНИ СТРАНИ — конкретни позитивни елементи\n8. СЛАБОСТИ — конкретни недостатоци\n9. КОНКРЕТНИ ПРЕПОРАКИ — акциони точки за подобрување\n10. ФИНАЛЕН ВЕРДИКТ — Прифати / Прифати со ревизија / Одбиј со отворена покана / Одбиј + образложение`,
    'reviewer-quick': `[DOCUMENT-FIRST MODE] Брза рецензија (1 страница) за следниот текст:\n\n${v('revText')}\n\nСтруктура:\n1. КРАТКА ОЦЕНКА — 2–3 реченици за темата и нејзиниот потенцијал\n2. 3 СЛАБОСТИ — конкретни, со образложение\n3. 3 ПРЕПОРАКИ — конкретни акциони точки\n4. ВЕРДИКТ — Прифати / Прифати со ревизија / Одбиј со покана / Одбиј`,
    'reviewer-strengths': `[DOCUMENT-FIRST MODE] Наведи ги силните страни и придонесите на следниот текст:\n\n${v('revText')}\n\nСтруктурирај по категории: теза, аргументација, стил, оригиналност, научен придонес. За секоја категорија — конкретен позитивен елемент со образложение.`,
    'reviewer-verdict': `[DOCUMENT-FIRST MODE] Дај финален рецензентски вердикт за следниот текст:\n\n${v('revText')}\n\nВердикт (избери едно): Прифати / Прифати со ревизија / Одбиј со отворена покана / Одбиј.\nОбразложи со: главен аргумент за вердиктот, 2–3 клучни слабости или предности, услов за ревизија ако е применливо.`,
    // PLAGIAT (NEW)
    'plagiat-full': `[DOCUMENT-FIRST MODE] Провери го академскиот интегритет на следниот текст (тип: ${v('plagType')}):\n\n${v('plagText')}\n\nИдентификувај: делови кои бараат атрибуција, потенцијален плагијат, несоодветни парафрази. Дај проценета оригиналност (%). Работи директно на приложениот текст — не бараш WPA KB. Користи внимателен јазик каде не можеш да потврдиш со сигурност.`,
    'plagiat-attribution': `[DOCUMENT-FIRST MODE] Провери ја атрибуцијата во следниот текст:\n\n${v('plagText')}\n\nЗа секое тврдење без изворна атрибуција предложи како да се атрибуира. Работи директно на приложениот текст.`,
    'plagiat-report': `[DOCUMENT-FIRST MODE] Генерирај извештај за академски интегритет на следниот текст:\n\n${v('plagText')}\n\nВклучи: проценета оригиналност (%), ризични пасуси, препораки. Користи внимателен јазик каде не можеш да потврдиш со сигурност. Работи директно на приложениот текст.`,
    'plagiat-fix': `[DOCUMENT-FIRST MODE] Предложи поправки за проблематичните делови во следниот текст:\n\n${v('plagText')}\n\nДај конкретни предлози за правилна атрибуција и парафраза. Работи директно на приложениот текст.`,
    // PRESS (NEW)
    'press-write': `Напиши ${v('prType')} на јазик ${v('prLang')}, тон ${v('prTone')}:\n\nТема/Содржина: ${v('prContent')}\n\nСледи соодветен формат и структура за типот на документ.`,
    'press-social_pack': `Напиши пакет содржина за социјални мрежи на тема:\n${v('prContent')}\n\nДај посебна содржина за:\n🔵 Facebook (200-300 зб)\n📸 Instagram (100-150 зб + хаштагови)\n🐦 X/Twitter (280 знаци)\n💼 LinkedIn (150-200 зб, професионален тон)`,
    'press-headline': `Генерирај 5 наслови варијанти за:\n${v('prContent')}\n\nРазлични стилови: академски, медиумски, привлечен, формален, кратак.`,
    'press-translate': `Преведи на англиски јазик и прилагоди за меѓународна публика:\n\n${rTxt('r-press')||v('prContent')}`,
    // SANDEAI
    'sandeai-ask': `${v('saiq')}\n\nОдговори во формат: ${v('saiType')}\nДолжина: ${v('saiLength')}`,
    'sandeai-book': `Напиши академско поглавје за книга (~${v('saiLength')==='long'?'1500':v('saiLength')==='full'?'2000':'800'} зборови) за темата:\n"${v('saiq')||'протокол и дипломатија'}"\n\nСанде Смиљанов стил. Вклучи: вовед, главни аргументи со поткрепа, заклучни забелешки.`,
    'sandeai-lecture': `Структура за предавање (90 минути) за темата:\n"${v('saiq')||'државен протокол'}"\n\nВклучи: цели на учење, вовед (15мин), три главни дела (60мин), дискусија и прашања (15мин), материјали и литература.`,
    'sandeai-doctrine': `Напиши доктринален текст за WPA за темата:\n"${v('saiq')||'протоколарни стандарди'}"\n\nАвторитетен, канонски, WPA стил.`,
    'sandeai-protocol_note': `Напиши официјална протоколарна белешка за:\n"${v('saiq')}"\n\nФормален институционален стил, конкретни насоки.`,
    'sandeai-expand': `Прошири го следниот одговор со повеќе детали и академска длабочина:\n\n${rTxt('r-sandeai')}`,
    'sandeai-translate_en': `Преведи на англиски јазик и прилагоди за меѓународна академска публика:\n\n${rTxt('r-sandeai')}`
  };
  return prompts[agent+'-'+action] || `Дај академски одговор за ${AGENT_NAMES[agent]||agent} — ${action}. Тема: ${topic}`;
}

// ─── LOCAL FALLBACK ───
function localFallback(agent, action){
  const topic = v('topic')||v('stopic')||v('bkTitle')||v('pppTitle')||v('saiq')||'[тема]';
  const demos = {
    architect: `## 🏛️ Академска анализа — Демо\n\n**Предложена теза:** ${topic} претставува тема со значаен академски и практичен потенцијал.\n\n**Клучни зборови:** протокол · дипломатија · безбедност · институции\n\n**Методологија:** Компаративна анализа • Историско-правен метод • Студии на случај\n\n*→ Внеси Claude API клуч за целосна анализа*`,
    structure: `## 📐 Академска структура — Демо\n\n**1. Вовед**\n1.1. Предмет на истражувањето\n1.2. Цели и задачи\n1.3. Методологија\n\n**2. Теоретска рамка**\n2.1. Концептуални основи\n2.2. Преглед на литература\n\n**3. Анализа**\n3.1. Главни наоди\n3.2. Дискусија\n\n**4. Заклучок**\n\n**5. Библиографија**\n\n*→ Внеси Claude API клуч за детална структура*`,
    protocol: `## 🎩 Протоколарна анализа — Демо\n\n**Клучни правила:**\n• Почитување на рангот и протоколарен редот\n• Јасен редослед на движење и седење\n• Согласена временска матрица\n\n**Виенска конвенција 1961:**\nЧлен 14 — Класи на шефови на мисии\nЧлен 18 — Ред на акредитирање\n\n*→ Внеси Claude API клуч за детална анализа*`,
    default: `## ${AGENT_NAMES[agent]||agent} — Демо\n\nОвде ќе биде генерираниот материјал.\n\n*→ Внеси Claude API клуч за вистинско генерирање*`
  };
  return demos[agent]||demos.default;
}

// ─── BOX ID RESOLVER ───
function getBoxId(agent, action){
  if(agent==='book'){
    if(['plan','full_doc','exec_summary','synopsis'].includes(action)) return 'r-book-output';
    if(['write','expand','sande_style','critique'].includes(action)) return 'r-book-write';
    if(['biblio','smiljanov_refs','annotate'].includes(action)) return 'r-book-biblio';
    if(['index','glossary','abbrev'].includes(action)) return 'r-book-index';
    return 'r-book-setup';
  }
  if(agent==='ppp'){
    if(['speaker_notes','qa_prep','elevator'].includes(action)) return 'r-ppp-notes';
    return 'r-ppp-create';
  }
  return 'r-'+agent;
}

function getPBar(agent, action){
  if(agent==='book'){
    if(['write','expand','sande_style','critique'].includes(action)) return 'p-book-write';
    if(['biblio','smiljanov_refs','annotate'].includes(action)) return 'p-book-biblio';
    if(['index','glossary','abbrev'].includes(action)) return 'p-book-index';
    if(['plan','full_doc','exec_summary','synopsis'].includes(action)) return 'p-book-output';
    return 'p-book-setup';
  }
  if(agent==='ppp') return ['speaker_notes','qa_prep','elevator'].includes(action)?'p-ppp-notes':'p-ppp-create';
  return 'p-'+agent;
}

// ─── MAIN CC FUNCTION ───
  /* cc() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

// ─── ANALYZE (special) ───
  /* runAnalyze() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

// ─── SEMANTIC (special) ───
  /* runSemantic() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

// ─── QUICK ACTION ───
function qa(agent, action){
  swA(agent, null);
  setTimeout(()=>cc(agent,action),250);
}

// ─── PPP SLIDES ───
function parsePPPSlides(txt){
  pppSlides=[];
  const matches=[...txt.matchAll(/\[СЛАЈД\s*\d+:\s*([^\]]+)\]([\s\S]*?)(?=\[СЛАЈД|\Z)/gi)];
  matches.forEach(m=>pppSlides.push({title:m[1].trim(),body:m[2].trim().split('\n').filter(l=>l.trim()).map(l=>l.replace(/^[•\-\*]\s*/,''))}));
  if(!pppSlides.length) pppSlides=[{title:'Слајд 1',body:['Содржина...']},{title:'Слајд 2',body:['Точка 1','Точка 2']}];
  pppIdx=0;
}
  /* buildPPPList() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */
function renderSlide(){
  const d=document.getElementById('slideDisplay'); const c=document.getElementById('slideCtr');
  if(!d||!pppSlides.length)return;
  const s=pppSlides[pppIdx];
  const title=document.createElement('h2');
  title.textContent=String(s.title||'');
  const list=document.createElement('ul');
  (Array.isArray(s.body)?s.body:[]).forEach(function(line){
    const li=document.createElement('li');
    li.textContent=String(line||'');
    list.appendChild(li);
  });
  d.replaceChildren(title,list);
  if(c) c.textContent=`${pppIdx+1}/${pppSlides.length}`;
  document.querySelectorAll('.slide-pill').forEach((p,i)=>p.classList.toggle('active',i===pppIdx));
}
  /* navSlide() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */
function goSlide(i){ pppIdx=i; renderSlide(); }

// ─── FILE HANDLING ───
function handleDrop(e){ e.preventDefault(); document.getElementById('dropZone').classList.remove('drag-over'); handleFiles(e.dataTransfer.files); }
function handleFiles(files){
  const allowed=['pdf','txt','md'];
  Array.from(files).filter(f=>allowed.includes(f.name.split('.').pop().toLowerCase())&&f.size<5*1024*1024).slice(0,3-uploadedBooks.length).forEach(file=>{
    const reader=new FileReader();
    reader.onload=e=>{
      let text=file.name.toLowerCase().endsWith('.pdf')?extractPDF(e.target.result):e.target.result;
      uploadedBooks.push({name:file.name,text:text.slice(0,12000),size:file.size});
      renderFiles(); toast('📂',ui('tUploaded')+file.name);
    };
    file.name.toLowerCase().endsWith('.pdf')?reader.readAsBinaryString(file):reader.readAsText(file,'utf-8');
  });
}
function extractPDF(bin){
  let txt='';
  try{
    (bin.match(/BT[\s\S]*?ET/g)||[]).forEach(b=>{
      (b.match(/\(([^)]+)\)\s*Tj/g)||[]).forEach(t=>txt+=t.replace(/\(|\)\s*Tj/g,'')+' ');
    });
    if(txt.trim().length<50) txt=(bin.match(/[\x20-\x7E]{5,}/g)||[]).filter(s=>s.includes(' ')).join(' ');
  }catch(e){txt='[PDF прикачен]';}
  return txt.trim()||'[PDF содржина прикачена]';
}
function renderFiles(){
  const list=document.getElementById('fileList');
  if(!list)return;
  list.innerHTML=uploadedBooks.map((b,i)=>`
    <div class="file-item">
      <span style="font-size:1.3rem">${b.name.endsWith('.pdf')?'📕':'📄'}</span>
      <div style="flex:1">
        <div class="file-item-name">${b.name}</div>
        <div class="file-item-meta">${Math.round(b.size/1024)}KB</div>
      </div>
      <button class="file-rm" onclick="removeFile(${i})">×</button>
    </div>`).join('');
  document.getElementById('dropZone').style.display=uploadedBooks.length>=3?'none':'block';
}
function removeFile(i){ uploadedBooks.splice(i,1); renderFiles(); toast('🗑️',ui('tFileRemoved')); }
function getBookTxt(){ return uploadedBooks.map((b,i)=>`=== ДОКУМЕНТ ${i+1}: ${b.name} ===\n\n${b.text}`).join('\n\n'); }

// ─── MARKDOWN FORMATTER ───
function fmt(text){
  if(!text)return'';
  let h=text
    .replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;')
    .replace(/^### (.+)$/gm,'<h3>$1</h3>')
    .replace(/^## (.+)$/gm,'<h2>$1</h2>')
    .replace(/^# (.+)$/gm,'<h1>$1</h1>')
    .replace(/\*\*(.+?)\*\*/g,'<strong>$1</strong>')
    .replace(/\*(.+?)\*/g,'<em>$1</em>')
    .replace(/`([^`]+)`/g,'<code>$1</code>')
    .replace(/^> (.+)$/gm,'<blockquote>$1</blockquote>')
    .replace(/^---$/gm,'<hr>')
    .replace(/^\d+\.\s(.+)$/gm,'<li style="list-style-type:decimal;margin-left:20px">$1</li>')
    .replace(/^[•\-\*]\s(.+)$/gm,'<li>$1</li>');
  h=h.replace(/(<li[^>]*>[\s\S]*?<\/li>\n?)+/g,m=>`<ul>${m}</ul>`);
  h=h.split('\n\n').map(p=>{
    p=p.trim();
    if(!p)return'';
    if(/^<(h[1-6]|ul|blockquote|hr)/.test(p))return p;
    return`<p>${p.replace(/\n/g,'<br>')}</p>`;
  }).join('\n');
  return h;
}

// ─── COPY ───
  /* copyR() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block below */

// ─── HISTORY ───
function addHistory(agent, action, preview){
  history.unshift({agent,action,preview,time:new Date().toLocaleTimeString('mk')});
  if(history.length>12) history.pop();
  const list=document.getElementById('histList');
  if(!list)return;
  list.innerHTML=history.map(h=>`
    <div class="hitem">
      <div class="hitem-ag">${AGENT_NAMES[h.agent]||h.agent} · ${h.action}</div>
      <div class="hitem-tx">${h.preview}...</div>
      <div class="hitem-ti">${h.time}</div>
    </div>`).join('');
}

// ─── TOAST ───
  /* toast() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

// ─── LANG: setUILang/setAILang/setLang defined in WPA_MULTILINGUAL_SYSTEM above ───

// ════════════════════════════════════════════
// FEATURE 1: EXPORT (TXT, MD, DOCX-like, PDF)
// ════════════════════════════════════════════
function getActiveOutput(){
  const boxes=['r-architect','r-structure','r-book-write','r-book-setup','r-book-biblio','r-book-index','r-book-output','r-analyze','r-semantic','r-ppp-create','r-ppp-notes','r-protocol','r-diplomacy','r-security','r-stylist','r-citations','r-editor','r-reviewer','r-plagiat','r-press','r-sandeai'];
  for(const id of boxes){
    const el=document.getElementById(id);
    if(el&&el.innerText&&el.innerText.length>50&&!el.querySelector('.rbox-empty')&&!el.querySelector('.thinking')) return {id,el,text:el.innerText.replace(/📋 Копирај|Копирај/g,'').trim()};
  }
  return null;
}

  /* exportAs() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block below */

function escRTF(s){ return (s||'').replace(/\\/g,'\\\\').replace(/\{/g,'\\{').replace(/\}/g,'\\}').replace(/[^\x00-\x7F]/g,c=>`\\u${c.charCodeAt(0)}?`); }

function downloadText(content, filename, mime){
  const blob=new Blob([content],{type:mime+';charset=utf-8'});
  const a=document.createElement('a');
  a.href=URL.createObjectURL(blob);
  a.download=filename;
  document.body.appendChild(a);
  a.click();
  setTimeout(()=>{URL.revokeObjectURL(a.href);a.remove();},1500);
}

function addExportBar(boxId){
  const existing=document.getElementById('exp-'+boxId);
  if(existing) return;
  const el=document.getElementById(boxId);
  if(!el) return;
  const bar=document.createElement('div');
  bar.className='export-bar';
  bar.id='exp-'+boxId;
  bar.innerHTML=`<span class="export-label">📤 Извези:</span>
    <button class="exp-btn docx" onclick="exportAs('docx')">📘 Word/RTF</button>
    <button class="exp-btn pdf" onclick="exportAs('pdf')">🖨️ PDF Print</button>
    <button class="exp-btn txt" onclick="exportAs('txt')">📄 TXT</button>
    <button class="exp-btn md" onclick="exportAs('md')">📝 Markdown</button>
    <button class="exp-btn" onclick="saveToMemory()" style="margin-left:auto;border-color:var(--gold);color:var(--gold);background:rgba(200,168,75,.08)">💾 Зачувај</button>`;
  el.parentNode.insertBefore(bar, el.nextSibling);
}

// ════════════════════════════════════════════
// FEATURE 2: PERSISTENT MEMORY
// ════════════════════════════════════════════
var MEM_KEY='wpaws_memory_v9';
function loadMemory(){ try{ return JSON.parse(localStorage.getItem(MEM_KEY)||'[]'); }catch(e){ return []; } }
function saveMemoryStore(arr){ localStorage.setItem(MEM_KEY, JSON.stringify(arr)); }

  /* saveToMemory() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

  /* renderMemory() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

function restoreFromMemory(id){
  const mem=loadMemory();
  const entry=mem.find(m=>m.id===id);
  if(!entry)return;
  swA(entry.agent, null);
  setTimeout(()=>{
    const boxId=getBoxId(entry.agent,'restore');
    const el=document.getElementById(boxId)||document.getElementById('r-'+entry.agent);
    if(el){
      el.innerHTML=entry.html||fmt(entry.content);
      addExportBar(el.id);
      const oaEl=document.getElementById('oa-'+entry.agent);
      if(oaEl) oaEl.style.display='flex';
    }
    toast('📂',ui('tDocRestored'));
  },300);
}

function deleteMemory(id){
  const mem=loadMemory().filter(m=>m.id!==id);
  saveMemoryStore(mem);
  renderMemory();
  toast('🗑️',ui('tDeleted'));
}

function clearAllMemory(){
  if(!confirm(ui('tDelDocsQ')))return;
  localStorage.removeItem(MEM_KEY);
  renderMemory();
  toast('🗑️',ui('tMemCleared'));
}

  /* exportAllMemory() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

  /* openMemoryPanel() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block below */

// ════════════════════════════════════════════
// FEATURE 3: DIALOG MODE (Iterative conversation)
// ════════════════════════════════════════════
var dialogOpen=false;
var dialogHistory=[];
var webSearchOn=false;

function toggleGlobalDialog(){
  dialogOpen=!dialogOpen;
  const btn=document.getElementById('globalDialog');
  btn.classList.toggle('active',dialogOpen);
  btn.textContent=dialogOpen?'💬 '+ui('dialogOnShort'):'💬 '+ui('dialogShort');
  // Show/hide dialog wrap for current active rbox
  const activeBoxId=getBoxId(curAgent,'dialog');
  ensureDialogWrap(activeBoxId);
  toast(dialogOpen?'💬':'✖️',dialogOpen?ui('tDialogOnLong'):ui('tDialogOff'));
}

function ensureDialogWrap(boxId){
  const rbox=document.getElementById(boxId)||document.getElementById('r-'+curAgent);
  if(!rbox)return;
  const existWrap=document.getElementById('dlg-'+boxId);
  if(dialogOpen&&!existWrap){
    const wrap=document.createElement('div');
    wrap.className='dialog-wrap open';
    wrap.id='dlg-'+boxId;
    wrap.innerHTML=`
      <div class="dialog-msgs" id="dlgmsgs-${boxId}"></div>
      <div class="dialog-inp-row">
        <input class="dialog-inp" id="dlginp-${boxId}" placeholder="Продолжи, прашај, побарај промена..." onkeydown="if(event.key==='Enter')sendDialog('${boxId}')"/>
        <button class="dialog-send" onclick="sendDialog('${boxId}')">➤</button>
      </div>`;
    rbox.parentNode.insertBefore(wrap,rbox.nextSibling);
    // Seed dialog with current content
    const currentContent=rbox.innerText.slice(0,300);
    if(currentContent.length>50){
      dialogHistory=[{role:'assistant',content:currentContent}];
      addDialogMsg(boxId,'bot','Документот е генериран. Можеш да побараш промени, проширувања или нови делови.');
    }
  } else if(!dialogOpen&&existWrap){
    existWrap.remove();
    dialogHistory=[];
  }
}

function addDialogMsg(boxId, role, text){
  const msgs=document.getElementById('dlgmsgs-'+boxId);
  if(!msgs)return;
  const div=document.createElement('div');
  div.className=`dmsg ${role}`;
  const avatar=document.createElement('div');
  avatar.className='dmsg-av';
  avatar.textContent=role==='bot'?'⚜️':'👤';
  const bubble=document.createElement('div');
  bubble.className='dmsg-bub';
  String(text||'').split('\n').forEach(function(line,index){
    if(index) bubble.appendChild(document.createElement('br'));
    bubble.appendChild(document.createTextNode(line));
  });
  div.append(avatar,bubble);
  msgs.appendChild(div);
  msgs.scrollTop=msgs.scrollHeight;
}

async function sendDialog(boxId){
  const inp=document.getElementById('dlginp-'+boxId);
  if(!inp)return;
  const msg=inp.value.trim();
  if(!msg)return;
  inp.value='';
  addDialogMsg(boxId,'user',msg);

  // Build conversation history
  dialogHistory.push({role:'user',content:msg});
  const rbox=document.getElementById(boxId)||document.getElementById('r-'+curAgent);
  const currentDoc=rbox?rbox.innerText.slice(0,2000):'';

  const sys=buildSys(curAgent)+`\n\nКОНТЕКСТ НА ДОКУМЕНТОТ:\n${currentDoc}\n\nОдговори на барањето на корисникот. Ако бара промена во документот, направи ја и прикажи го само изменетиот дел. Ако бара нов дел, додади го.`;
  const prompt=`Конверзациска историја:\n${dialogHistory.slice(-6).map(h=>`${h.role==='user'?'Корисник':'Асистент'}: ${h.content}`).join('\n')}\n\nТековно барање: ${msg}`;

  addDialogMsg(boxId,'bot','...');
  const msgs=document.getElementById('dlgmsgs-'+boxId);
  const lastMsg=msgs?.lastChild;

  try{
    let result=null;
    result = await callClaude(sys,prompt,1200);
    if(!result) result='Worker не врати одговор во дијалог режим.';

    if(lastMsg) lastMsg.querySelector('.dmsg-bub').innerHTML=result.replace(/\n/g,'<br>');
    dialogHistory.push({role:'assistant',content:result});

    // Update main doc if user asked for a change
    if(rbox&&result.length>80){
      rbox.innerHTML=rbox.innerHTML+'<hr><div style="border-left:3px solid var(--gold);padding-left:12px;margin-top:10px">'+fmt(result)+'</div>';
    }
  }catch(e){
    if(lastMsg) lastMsg.querySelector('.dmsg-bub').textContent=ui('tError')+': '+e.message;
  }
}

// ════════════════════════════════════════════
// FEATURE 4: AUTO-CHAIN WORKFLOWS
// ════════════════════════════════════════════
const CHAINS={
  new_paper:{
    name:'📄 Нов научен труд',
    steps:[
      {agent:'architect',action:'full',label:'🏛️ Архитект'},
      {agent:'structure',action:'generate',label:'📐 Структура'},
      {agent:'book',action:'write',label:'📚 Пишувај'},
      {agent:'editor',action:'full',label:'✍️ Уредник'},
      {agent:'reviewer',action:'full',label:'🧐 Рецензент'},
      {agent:'plagiat',action:'full',label:'🔍 Плагијат'}
    ]
  },
  monograph:{
    name:'📚 Монографија',
    steps:[
      {agent:'architect',action:'full',label:'🏛️ Архитект'},
      {agent:'book',action:'plan',label:'📚 План'},
      {agent:'book',action:'write',label:'✍️ Поглавје'},
      {agent:'stylist',action:'sande_voice',label:'✨ Санде стил'},
      {agent:'citations',action:'smiljanov',label:'📖 Цитати'},
      {agent:'plagiat',action:'full',label:'🔍 Плагијат'}
    ]
  },
  protocol_doc:{
    name:'🎩 Протоколарен документ',
    steps:[
      {agent:'protocol',action:'analyze',label:'🎩 Анализа'},
      {agent:'editor',action:'academic_polish',label:'✍️ Полирање'},
      {agent:'press',action:'write',label:'📰 Медиумска верзија'}
    ]
  },
  review_paper:{
    name:'🧐 Рецензија',
    steps:[
      {agent:'plagiat',action:'full',label:'🔍 Плагијат'},
      {agent:'reviewer',action:'full',label:'🧐 Рецензент'},
      {agent:'editor',action:'track_changes',label:'✍️ Забелешки'}
    ]
  },
  press_release:{
    name:'📰 Медиумска комуникација',
    steps:[
      {agent:'sandeai',action:'ask',label:'👑 Санде AI'},
      {agent:'press',action:'write',label:'📰 Соопштение'},
      {agent:'stylist',action:'elevate',label:'✨ Стилист'},
      {agent:'press',action:'social_pack',label:'📱 Социјален пакет'}
    ]
  }
};

let chainRunning=false;
let currentChain=null;
let chainStepIdx=0;

async function startChain(chainId){
  if(chainRunning){toast('⏳',ui('tChainRunning'));return;}
  const chain=CHAINS[chainId];
  if(!chain)return;
  currentChain=chain;
  chainStepIdx=0;
  chainRunning=true;

  const statusEl=document.getElementById('chainStatus');
  const barEl=document.getElementById('chainBar');
  const logEl=document.getElementById('chainLog');
  if(statusEl) statusEl.style.display='block';

  // Render chain bar
  if(barEl){
    barEl.innerHTML='<span class="chain-label">🔗 Тек:</span>'+
      chain.steps.map((s,i)=>`<span class="chain-step" id="cstep-${i}">${s.label}</span>${i<chain.steps.length-1?'<span class="chain-arr">→</span>':''}`).join('');
  }

  toast('🔗',ui('tChainStarted')+': '+chain.name);

  for(let i=0;i<chain.steps.length;i++){
    const step=chain.steps[i];
    chainStepIdx=i;

    // Update UI
    chain.steps.forEach((_,j)=>{
      const el=document.getElementById('cstep-'+j);
      if(!el)return;
      el.className='chain-step'+(j<i?' cs-done':j===i?' cs-run':'');
    });
    if(logEl) logEl.textContent=`⏳ Чекор ${i+1}/${chain.steps.length}: ${step.label}...`;

    // Switch to agent
    swA(step.agent, null);
    await new Promise(r=>setTimeout(r,400));

    // Run
    await cc(step.agent, step.action);
    await new Promise(r=>setTimeout(r,800));

    // Auto-save to memory
    saveToMemory();
  }

  // Mark all done
  chain.steps.forEach((_,j)=>{
    const el=document.getElementById('cstep-'+j);
    if(el) el.className='chain-step cs-done';
  });
  if(logEl) logEl.textContent=`✅ Синџирот е завршен! ${chain.steps.length} чекори извршени.`;
  chainRunning=false;
  toast('✅',ui('tChainFinished')+': '+chain.name);
}

// ════════════════════════════════════════════
// FEATURE 5: WEB SEARCH (via Claude with tools)
// ════════════════════════════════════════════
  /* toggleWebSearch() legacy WPAWS 9.0 definition removed — superseded by WPAWS 11.1.7 block */

async function callClaudeWithWebSearch(system, prompt, maxTokens=2000){
  const key=getCK();
  if(!key) return null;
  const res=await fetch('https://api.anthropic.com/v1/messages',{
    method:'POST',
    headers:{'Content-Type':'application/json','x-api-key':key,'anthropic-version':'2023-06-01',/* direct-browser removed */},
    body:JSON.stringify({
      model:CLAUDE_MODEL,
      max_tokens:maxTokens,
      system,
      tools:[{type:'web_search_20250305',name:'web_search'}],
      messages:[{role:'user',content:prompt}]
    })
  });
  if(!res.ok){const e=await res.json().catch(()=>({}));throw new Error(e?.error?.message||'Claude Web Search грешка');}
  const data=await res.json();
  // Extract text and sources
  let text='', sources=[];
  for(const block of (data.content||[])){
    if(block.type==='text') text+=block.text;
    if(block.type==='tool_result'){
      try{
        const parsed=JSON.parse(block.content?.[0]?.text||'[]');
        if(Array.isArray(parsed)) sources=parsed.slice(0,4).map(r=>r.url||r.title||'').filter(Boolean);
      }catch(e){}
    }
  }
  return {text, sources};
}

function showWebSources(boxId, sources){
  if(!sources||!sources.length)return;
  const existing=document.getElementById('wsrc-'+boxId);
  if(existing) existing.remove();
  const el=document.getElementById(boxId);
  if(!el)return;
  const div=document.createElement('div');
  div.className='web-sources';
  div.id='wsrc-'+boxId;
  div.innerHTML=`<div class="web-src-title">🌐 Веб извори</div>`+
    sources.map(s=>`<div class="web-src-item">${s}</div>`).join('');
  el.parentNode.insertBefore(div,el.nextSibling);
}

// ─── INIT ───
document.addEventListener('DOMContentLoaded',()=>{
  updateKeyStatus();
  initLangs();
  renderMemory();
  toast('⚜️',(typeof ui==='function'?ui('toastReady'):null)||ui('tReady90'));
});
</script>
  <!-- =========================================================
     WPAWS PPP Local Engine Patch v11.1.3
     Keeps WPAWS 9.0 large file.
     Fixes PPP generation, preview, next/previous and notes.
     Insert after main </script> and before final </body>
     ========================================================= -->

<script id="wpaws-ppp-local-engine-v1113">
(function(){
  "use strict";

  function $(id){
    return document.getElementById(id);
  }

  function esc(text){
    return String(text || "")
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;");
  }

  function val(id, fallback){
    var el = $(id);
    if(!el) return fallback || "";
    return String(el.value || el.textContent || fallback || "").trim();
  }

  function safeToast(icon, msg){
    try{
      if(typeof toast === "function"){
        toast(icon || "📊", msg || ui('tPppDone'));
      }
    }catch(e){}
  }

  function safeFmt(text){
    try{
      if(typeof fmt === "function") return fmt(text);
    }catch(e){}
    return "<pre style=\"white-space:pre-wrap\">" + esc(text) + "</pre>";
  }

  function ensurePPPOptions(){
    var sel = $("pppSlides");
    if(!sel) return;

    ["24", "30", "40", "50"].forEach(function(n){
      if(!sel.querySelector('option[value="' + n + '"]')){
        var opt = document.createElement("option");
        opt.value = n;
        opt.textContent = n;
        sel.appendChild(opt);
      }
    });
  }

  function slideCount(action){
    ensurePPPOptions();

    var n = parseInt(val("pppSlides", "12"), 10);

    if(action === "full_slides" && n < 20) n = 20;
    if(!n || n < 8) n = 12;
    if(n > 60) n = 60;

    return n;
  }

  function splitIdeas(text){
    var clean = String(text || "")
      .replace(/\s+/g, " ")
      .trim();

    var parts = clean
      .split(/[.!?;:]\s+/)
      .map(function(x){ return x.trim(); })
      .filter(function(x){ return x.length > 20; });

    if(parts.length < 6){
      parts = [
        "Протоколот создава ред, достоинство, предвидливост и институционална сигурност.",
        "Дипломатијата бара јасна комуникација, контролирана форма и правилно претставување.",
        "World Protocol Academy го поврзува академското знаење со практична професионална примена.",
        "Јавниот настап мора да има јасна теза, стабилна структура и прецизна порака.",
        "Институционалната комуникација бара дисциплина, точност, одговорност и професионален стил.",
        "Презентацијата треба да заврши со јасни заклучоци, препораки и простор за прашања."
      ];
    }

    return parts;
  }

  function makeDeck(action){
    var title = val("pppTitle", "WPA презентација");
    var author = val("pppAuthor", "Доц. д-р Санде Смиљанов | WPA");
    var type = val("pppType", "academic");
    var content = val("pppContent", "");
    var count = slideCount(action);
    var ideas = splitIdeas(content);

    var themeTitles = [
      "Контекст",
      "Главна теза",
      "Цели на презентацијата",
      "Институционална рамка",
      "Протоколарна логика",
      "Дипломатска димензија",
      "Комуникациска дисциплина",
      "Безбедносна чувствителност",
      "Академски пристап",
      "Практична примена",
      "Клучни поими",
      "Ризици и грешки",
      "WPA методологија",
      "Професионални стандарди",
      "Оперативни чекори",
      "Препораки",
      "Институционална корист",
      "Q&A подготовка"
    ];

    var deck = [];

    deck.push({
      title: title,
      body: [
        "Автор: " + author,
        "World Protocol Academy",
        "Тип: " + type
      ],
      notes: "Отвори со достоинствен тон. Објасни ја целта на презентацијата и постави ја главната теза."
    });

    deck.push({
      title: "Содржина",
      body: [
        "Контекст и главна теза",
        "Клучни аргументи и структура",
        "Протоколарна, дипломатска и институционална примена",
        "Заклучоци, препораки и Q&A"
      ],
      notes: "Кратко најави ја логиката на презентацијата. Не навлегувај во детали во овој слајд."
    });

    for(var i = 2; i < count - 1; i++){
      var idea = ideas[(i - 2) % ideas.length];
      var stitle = themeTitles[(i - 2) % themeTitles.length];

      deck.push({
        title: stitle,
        body: [
          idea,
          "Клучна порака: ред, јасност и институционална предвидливост.",
          "Практична примена: контролирана структура, точен јазик и професионален настап."
        ],
        notes: "Објасни ја поентата преку пример. Поврзи ја темата со WPA доктрината и со практичната примена."
      });
    }

    deck.push({
      title: "Заклучок",
      body: [
        "Главната теза е заокружена во јасна професионална порака.",
        "Презентацијата може да се користи за обука, академска сесија или институционален настап.",
        "Следен чекор: проверка на белешките, Q&A и финален извоз."
      ],
      notes: "Заврши мирно, авторитетно и кратко. Повикај на прашања и дискусија."
    });

    return deck.slice(0, count);
  }

  function setDeck(deck){
    try{ pppSlides = deck; }catch(e){ window.pppSlides = deck; }
    try{ pppIdx = 0; }catch(e){ window.pppIdx = 0; }
  }

  function getDeck(){
    try{
      if(Array.isArray(pppSlides)) return pppSlides;
    }catch(e){}
    return Array.isArray(window.pppSlides) ? window.pppSlides : [];
  }

  function getIndex(){
    try{
      if(typeof pppIdx === "number") return pppIdx;
    }catch(e){}
    return window.pppIdx || 0;
  }

  function setIndex(i){
    var deck = getDeck();
    if(!deck.length) i = 0;
    if(i < 0) i = 0;
    if(i >= deck.length) i = deck.length - 1;

    try{ pppIdx = i; }catch(e){ window.pppIdx = i; }
    window.pppIdx = i;
  }

  function activatePPPTab(tabName){
    var panelIds = ["ppptab-create", "ppptab-preview", "ppptab-notes"];

    panelIds.forEach(function(id){
      var el = $(id);
      if(el) el.classList.toggle("active", id === "ppptab-" + tabName);
    });

    var tabs = document.querySelectorAll("#sp-ppp .ttab");
    tabs.forEach(function(tab){
      var text = tab.textContent || "";
      var active =
        (tabName === "create" && /Создај/.test(text)) ||
        (tabName === "preview" && /Преглед/.test(text)) ||
        (tabName === "notes" && /Белешки|Notes|Q&A/.test(text));

      tab.classList.toggle("active", active);
    });
  }

  function renderSlideLocal(){
    var deck = getDeck();

    if(!deck.length){
      deck = makeDeck("generate");
      setDeck(deck);
    }

    var idx = getIndex();
    if(idx < 0 || idx >= deck.length) idx = 0;
    setIndex(idx);

    var slide = deck[idx];
    var display = $("slideDisplay");
    var counter = $("slideCtr");
    var list = $("slideList");

    if(display){
      display.innerHTML =
        "<h2>" + esc(slide.title) + "</h2>" +
        "<ul>" +
        (slide.body || []).map(function(item){
          return "<li>" + esc(item) + "</li>";
        }).join("") +
        "</ul>";
    }

    if(counter){
      counter.textContent = (idx + 1) + "/" + deck.length;
    }

    if(list){
      list.innerHTML = deck.map(function(s, i){
        return '<div class="slide-pill' + (i === idx ? " active" : "") + '" data-ppp-local-slide="' + i + '">' +
          (i + 1) + ". " + esc(s.title) +
          "</div>";
      }).join("");
    }
  }

  function outputDeckSummary(deck){
    var box = $("r-ppp-create");
    if(!box) return;

    box.innerHTML =
      "<h2>📊 PPP презентација генерирана</h2>" +
      "<p><strong>Вкупно слајдови:</strong> " + deck.length + "</p>" +
      "<p><strong>Статус:</strong> Прегледот е подготвен. Кликни „Преглед“ или користи Следен / Претходен.</p>" +
      "<ol>" +
      deck.map(function(s){
        return "<li>" + esc(s.title) + "</li>";
      }).join("") +
      "</ol>";

    var oa = $("oa-ppp-create");
    if(oa) oa.style.display = "flex";

    try{ addExportBar("r-ppp-create"); }catch(e){}
  }

  function outputOutline(deck){
    var box = $("r-ppp-create");
    if(!box) return;

    var text = "## 📋 PPP структура\n\n" + deck.map(function(s, i){
      return (i + 1) + ". " + s.title + "\n   - " + (s.body || []).join("\n   - ");
    }).join("\n\n");

    box.innerHTML = safeFmt(text);

    var oa = $("oa-ppp-create");
    if(oa) oa.style.display = "flex";

    try{ addExportBar("r-ppp-create"); }catch(e){}
  }

  function outputNotes(action){
    var deck = getDeck();

    if(!deck.length){
      deck = makeDeck("generate");
      setDeck(deck);
    }

    var box = $("r-ppp-notes");
    if(!box) return;

    var title = val("pppTitle", "WPA презентација");
    var duration = val("pppDuration", "45");

    var text = "";

    if(action === "qa_prep"){
      text += "## ❓ Q&A подготовка — " + title + "\n\n";
      text += "1. Која е главната цел на презентацијата?\n";
      text += "   - Да се објасни темата преку јасна институционална и протоколарна логика.\n\n";
      text += "2. Зошто протоколот е важен?\n";
      text += "   - Затоа што создава ред, достоинство, предвидливост и доверба.\n\n";
      text += "3. Како WPA пристапот се разликува?\n";
      text += "   - Со структура, академска основа, практична примена и AI-поддржана методологија.\n\n";
      text += "4. Кој е практичниот резултат?\n";
      text += "   - Подобра подготовка за јавен, институционален и професионален настап.\n\n";
      text += "5. Кој е заклучокот?\n";
      text += "   - Протоколот не е формалност, туку систем на институционална интелигенција.\n";
    }else if(action === "elevator"){
      text += "## ⚡ Elevator Pitch — " + title + "\n\n";
      text += "World Protocol Academy ја третира оваа тема како дел од поширока професионална култура на ред, достоинство и институционална предвидливост. ";
      text += "Презентацијата покажува дека протоколот, дипломатијата и јавната комуникација не се одделни полиња, туку поврзани дисциплини што создаваат кредибилност. ";
      text += "Целта е слушателот да добие јасна структура, практични насоки и силна завршна порака: професионалниот настап започнува со подготовка, а подготовката започнува со протокол.";
    }else{
      text += "## 🎤 Говорни белешки — " + title + "\n\n";
      text += "**Вкупно траење:** " + duration + " минути\n\n";

      deck.forEach(function(s, i){
        text += "### Слајд " + (i + 1) + ": " + s.title + "\n";
        text += "- Главна порака: " + ((s.body && s.body[0]) ? s.body[0] : "Објасни ја темата јасно.") + "\n";
        text += "- Белешка за говорник: " + (s.notes || "Поврзи го слајдот со претходниот и најави го следниот.") + "\n\n";
      });
    }

    box.innerHTML = safeFmt(text);

    var oa = $("oa-ppp-notes");
    if(oa) oa.style.display = "flex";

    try{ addExportBar("r-ppp-notes"); }catch(e){}

    activatePPPTab("notes");
  }

  function setPPPStatus(deck){
    try{
      var meta = $("m-ppp");
      if(meta){
        meta.innerHTML =
          "<span>📊 " + deck.length + " слајдови</span>" +
          "<span>⚙️ PPP Local Engine · legacy compatibility v11.1.3</span>" +
          "<span>✅ Завршено</span>";
      }
    }catch(e){}

    try{
      var agent = $("sb-agent");
      if(agent) agent.textContent = "📊 PPP";
    }catch(e){}
  }

  function runPPP(action){
    ensurePPPOptions();

    if(action === "speaker_notes" || action === "qa_prep" || action === "elevator"){
      outputNotes(action);
      safeToast("🎤", "PPP notes/Q&A готово");
      return;
    }

    var deck = makeDeck(action);
    setDeck(deck);
    renderSlideLocal();
    setPPPStatus(deck);

    if(action === "outline"){
      outputOutline(deck);
      activatePPPTab("create");
      safeToast("📋", "PPP структура готова: " + deck.length + " слајдови");
      return;
    }

    outputDeckSummary(deck);
    activatePPPTab("preview");
    safeToast("📊", "PPP готово: " + deck.length + " слајдови");
  }

  window.renderSlide = function(){
    renderSlideLocal();
  };

  window.buildPPPList = function(){
    renderSlideLocal();
  };

  window.navSlide = function(dir){
    var deck = getDeck();

    if(!deck.length){
      deck = makeDeck("generate");
      setDeck(deck);
    }

    setIndex(getIndex() + Number(dir || 0));
    renderSlideLocal();
  };

  window.goSlide = function(i){
    setIndex(Number(i || 0));
    renderSlideLocal();
  };

  window.parsePPPSlides = function(text){
    var slides = [];
    var source = String(text || "");
    var re = /\[СЛАЈД\s*\d+\s*:\s*([^\]]+)\]([\s\S]*?)(?=\[СЛАЈД\s*\d+\s*:|$)/gi;
    var m;

    while((m = re.exec(source))){
      slides.push({
        title: m[1].trim(),
        body: m[2]
          .split(/\n+/)
          .map(function(x){ return x.replace(/^[•\-\*]\s*/, "").trim(); })
          .filter(Boolean)
      });
    }

    if(!slides.length){
      slides = makeDeck("generate");
    }

    setDeck(slides);
    return slides;
  };

  var oldCc = window.cc;

  window.cc = async function(agent, action){
    if(agent === "ppp"){
      runPPP(action || "generate");
      return;
    }

    if(typeof oldCc === "function"){
      return oldCc.apply(this, arguments);
    }
  };

  document.addEventListener("click", function(e){
    var pill = e.target.closest && e.target.closest("[data-ppp-local-slide]");
    if(pill){
      e.preventDefault();
      window.goSlide(parseInt(pill.getAttribute("data-ppp-local-slide"), 10));
    }
  });

  document.addEventListener("DOMContentLoaded", function(){
    ensurePPPOptions();
  });

})();
</script>
  <!-- =========================================================
     WPAWS PPP Preview Bridge v11.1.6
     Fixes: PPP says 50 slides, but preview remains 0/0
     Safe to paste before final </body>
     ========================================================= -->

<script id="wpaws-ppp-preview-bridge-v1116">
(function(){
  "use strict";

  function $(id){
    return document.getElementById(id);
  }

  function esc(s){
    return String(s || "").replace(/[&<>"']/g, function(c){
      return {
        "&":"&amp;",
        "<":"&lt;",
        ">":"&gt;",
        '"':"&quot;",
        "'":"&#39;"
      }[c];
    });
  }

  function getSlides(){
    if(Array.isArray(window.pppSlides) && window.pppSlides.length){
      return window.pppSlides;
    }

    try{
      if(Array.isArray(pppSlides) && pppSlides.length){
        return pppSlides;
      }
    }catch(e){}

    return [];
  }

  function syncSlides(slides){
    if(!Array.isArray(slides)) slides = [];

    window.pppSlides = slides;

    try{
      pppSlides = slides;
    }catch(e){}

    if(typeof window.pppIdx !== "number"){
      window.pppIdx = 0;
    }

    try{
      if(typeof pppIdx !== "number") pppIdx = 0;
    }catch(e){}
  }

  function getIndex(){
    if(typeof window.pppIdx === "number") return window.pppIdx;

    try{
      if(typeof pppIdx === "number") return pppIdx;
    }catch(e){}

    return 0;
  }

  function setIndex(i){
    var slides = getSlides();

    if(!slides.length) i = 0;
    if(i < 0) i = 0;
    if(slides.length && i >= slides.length) i = slides.length - 1;

    window.pppIdx = i;

    try{
      pppIdx = i;
    }catch(e){}
  }

  function renderPPPPreview(){
    var slides = getSlides();

    var display = $("slideDisplay");
    var counter = $("slideCtr");
    var list = $("slideList");
    var sideSlides = $("sideSlides");

    if(!slides.length){
      if(display){
        display.innerHTML = "<h2 data-i18n=\"wNoSlides\">"+ui('wNoSlides')+"</h2><ul><li data-i18n=\"wGenPPP\">"+ui('wGenPPP')+"</li></ul>";
      }
      if(counter) counter.textContent = "0/0";
      if(list) list.innerHTML = "";
      if(sideSlides) sideSlides.textContent = "0";
      return;
    }

    syncSlides(slides);

    var idx = getIndex();
    if(idx < 0 || idx >= slides.length) idx = 0;
    setIndex(idx);

    var slide = slides[idx] || {};
    var body = slide.body || slide.bullets || ["Содржина..."];

    if(display){
      display.innerHTML =
        "<h2>" + esc(slide.title || ("Слајд " + (idx + 1))) + "</h2>" +
        "<ul>" +
        body.map(function(b){
          return "<li>" + esc(b) + "</li>";
        }).join("") +
        "</ul>";
    }

    if(counter){
      counter.textContent = (idx + 1) + "/" + slides.length;
    }

    if(list){
      list.innerHTML = slides.map(function(s, i){
        return '<div class="slide-pill ' + (i === idx ? "active" : "") + '" data-wpaws-slide="' + i + '">' +
          (i + 1) + ". " + esc(s.title || ("Слајд " + (i + 1))) +
        "</div>";
      }).join("");
    }

    if(sideSlides){
      sideSlides.textContent = String(slides.length);
    }
  }

  window.renderSlide = renderPPPPreview;

  window.navSlide = function(dir){
    var slides = getSlides();

    if(!slides.length){
      renderPPPPreview();
      return;
    }

    setIndex(getIndex() + Number(dir || 0));
    renderPPPPreview();
  };

  window.goSlide = function(i){
    setIndex(Number(i || 0));
    renderPPPPreview();
  };

  var oldGeneratePPP = window.generatePPP;

  window.generatePPP = function(){
    var result;

    if(typeof oldGeneratePPP === "function"){
      result = oldGeneratePPP.apply(this, arguments);
    }

    setTimeout(function(){
      var slides = getSlides();

      if(slides.length){
        syncSlides(slides);
        setIndex(0);
        renderPPPPreview();

        if(typeof window.showTab === "function"){
          window.showTab("preview");
        }

        if(typeof window.setStatus === "function"){
          window.setStatus("PPP preview готово: " + slides.length + " слајдови");
        }

        if(typeof window.toast === "function"){
          window.toast(ui('tPppShown') + slides.length + ui('tSlides'));
        }
      }
    }, 120);

    return result;
  };

  document.addEventListener("click", function(e){
    var pill = e.target.closest && e.target.closest("[data-wpaws-slide]");
    if(pill){
      e.preventDefault();
      setIndex(parseInt(pill.getAttribute("data-wpaws-slide"), 10));
      renderPPPPreview();
    }
  });

  function fixLabels(){
    var title = document.querySelector(".title");
    if(title){
      title.innerHTML = 'WPAWS 11.1.7 <span style="color:var(--gold);font-size:13px">Canonical · 17 Executive Agents</span>';
    }

    document.querySelectorAll(".srow").forEach(function(row){
      var txt = row.textContent || "";
      var spans = row.querySelectorAll("span");
      if(spans.length < 2) return;

      if(txt.indexOf("Верзија") !== -1){
        spans[1].textContent = "WPAWS 11.1.7";
      }
    });
  }

  function boot(){
    fixLabels();
    renderPPPPreview();
  }

  document.addEventListener("DOMContentLoaded", boot);

  if(document.readyState !== "loading"){
    boot();
  }

})();
</script>
  <script>
// ============================================================
// WPAWS 11.1.7 – 17 АГЕНТИ + МЕНТОР-АРХИТЕКТ
// World Protocol Academy | Доц. д-р Санде Смиљанов
// Доктрина: "Преговарањето е опционално. Протоколот е апсолутен."
// ============================================================

window.WPA_API_BASE = 'https://wpa-virtual-sande-v35-1-production.worldprotocolacademy.workers.dev';

// ========== STATE ==========
if(typeof curAgent==="undefined"){window.curAgent="architect";} curAgent = 'architect';
if(typeof curLang==="undefined"){window.curLang="mk";} curLang = 'mk';
curStyle = 'sande';
aiModes = {};
busy = false;
webSearchOn = false;
pppSlides = [], pppIdx = 0;
dialogOpen = false;
dialogHistory = [];

// ========== HELPER FUNCTIONS ==========
function $(id) { return document.getElementById(id); }
function v(id) { const el = $(id); return el ? (el.value || '').trim() : ''; }
function rTxt(id) { const el = $(id); return el ? el.innerText.replace(/📋 Копирај|Копирај/g,'').trim() : ''; }

function toast(icon, msg) {
    const t = document.createElement('div');
    t.className = 'toast';
    const iconSpan=document.createElement('span');
    iconSpan.textContent=String(icon||'');
    const msgSpan=document.createElement('span');
    msgSpan.textContent=String(msg||'');
    t.append(iconSpan,msgSpan);
    document.body.appendChild(t);
    setTimeout(() => t.remove(), 3500);
}

function copyR(id) {
    const el = $(id);
    if (el) {
        navigator.clipboard.writeText(el.innerText);
        toast('📋', ui('tCopied'));
    }
}

function escapeHtml(text) {
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

function fmt(text) {
    if (!text) return '<div class="rbox-empty">Нема содржина</div>';
    let h = escapeHtml(text).replace(/\n/g, '<br>');
    h = h.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>');
    h = h.replace(/^### (.+)$/gm, '<h3>$1</h3>');
    h = h.replace(/^## (.+)$/gm, '<h2>$1</h2>');
    h = h.replace(/^# (.+)$/gm, '<h1>$1</h1>');
    return h;
}

// ========== AGENT NAMES ==========
AGENT_NAMES = {
    architect: '🏛️ Архитект', structure: '📐 Структура', book: '📚 Книга',
    analyze: '🔬 Анализа', semantic: '🧠 Семантика', ppp: '📊 PPP',
    protocol: '🎩 Протокол', diplomacy: '🌍 Дипломатија', security: '🛡️ Безбедност',
    stylist: '✨ Стилист', citations: '📖 Цитати', editor: '✍️ Уредник',
    reviewer: '🧐 Рецензент', plagiat: '🔍 Плагијат', press: '📰 WPA Press',
    sandeai: '👑 Санде AI', mentor: '🧠🏛️ Ментор-Архитект'
};

// ========== NAVIGATION ==========
function swA(agent, btn) {
    document.querySelectorAll('.sp').forEach(p => p.classList.remove('active'));
    document.querySelectorAll('.abt').forEach(b => b.classList.remove('active'));
    const panel = $(`sp-${agent}`);
    if (panel) panel.classList.add('active');
    if (btn) btn.classList.add('active');
    curAgent = agent;
    const sb = $('sb-agent');
    if (sb) sb.textContent = AGENT_NAMES[agent] || agent;
}

function setAI(btn, mode, agent) {
    const bar = btn.closest('.aibar');
    if (bar) bar.querySelectorAll('.aibtn').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
    aiModes[agent || curAgent] = mode;
    const labels = { claude: '🔵 Claude', hybrid: '⚡ '+ui('aiHybrid'), gpt: '🟢 GPT-4o', local: '⚙️ '+ui('aiLocal') };
    const sb = $('sb-ai');
    if (sb) sb.textContent = labels[mode] || mode;
    const pill = $('aiPillTxt');
    if (pill) pill.textContent = mode === 'claude' ? 'Claude Sonnet' : mode === 'gpt' ? 'GPT-4o' : mode === 'hybrid' ? 'Claude + GPT' : 'Локален';
}

function qa(agent, action) {
    swA(agent, null);
    setTimeout(() => cc(agent, action), 200);
}

// ========== API CALLS ==========
function getApiBase() { return (window.WPA_API_BASE || '').replace(/\/$/, ''); }

async function callWorkerAsk(system, prompt, maxTokens = 2000, engine = 'claude') {
    const base = getApiBase();
    if (!base) throw new Error('WPA_API_BASE не е поставен.');
    const payload = {
        message: prompt, lang: curLang, aiLang: curLang,
        history: [{ role: 'assistant', content: system }],
        quality: 'academic', engine, max_tokens: maxTokens, web_search: webSearchOn
    };
    if (payload.message && payload.message.length > 680) throw new Error('WPAWS_INPUT_TOO_LONG: public /ask is limited to 680 characters; use the governed long-document workflow instead.');
    const res = await fetch(`${base}/ask`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    });
    const data = await res.json().catch(() => ({}));
    if (!res.ok || !data.ok) throw new Error(data?.error || (ui('tError')+' '+res.status));
    return data.answer || '';
}

async function callClaude(sys, prompt, tokens) { return callWorkerAsk(sys, prompt, tokens, 'claude'); }
async function callGPT(sys, prompt, tokens) { return callWorkerAsk(sys, prompt, tokens, 'gpt'); }

// ========== SYSTEM PROMPTS ==========
function buildSys(agent) {
    const lang = curLang === 'mk' ? 'македонски јазик' : curLang === 'en' ? 'English' : 'македонски';
    const doctrine = '"Преговарањето е опционално. Протоколот е апсолутен."';
    let spec = '';
    if (agent === 'architect') spec = 'Осмислуваш научни трудови, тези и методологии.';
    if (agent === 'mentor') spec = 'Ти си врховен агент. Проверуваш излези од агенти: точност, логика, стил, ризик, усогласеност со WPA доктрина.';
    if (agent === 'protocol') spec = 'Специјалист за државен протокол, Виенска конвенција 1961, протоколарен ред, ред на седење.';
    if (agent === 'stylist') spec = 'Преработуваш текст во академски, Санде Смиљанов стил.';
    if (agent === 'reviewer') spec = 'Академски рецензент. Оценуваш теза, структура, аргументација, методологија, јазик.';
    return `Ти си ${AGENT_NAMES[agent]}, AI агент на World Protocol Academy. Доктрина: ${doctrine} Одговарај на ${lang}. ${spec}`;
}

// ========== BUILD PROMPTS ==========
function buildP(agent, action) {
    // MENTOR AGENT
    if (agent === 'mentor') {
        const input = v('mentorInput') || 'нема излези';
        if (action === 'full') return `[МЕНТОР-АРХИТЕКТ] Провери ги следните излези од агенти:\n\n${input}\n\nЗАДОЛЖИТЕЛНА СТРУКТУРА:\n1. ОПШТА ОЦЕНКА\n2. СИЛНИ СТРАНИ\n3. СЛАБОСТИ\n4. РИЗИЦИ\n5. УСОГЛАСЕНОСТ СО WPA ДОКТРИНА\n6. ШТО МОРА ДА СЕ ПОПРАВИ\n7. ФИНАЛНА ПРЕПОРАКА: одобри/доработи/одбиј`;
        if (action === 'consistency') return `[МЕНТОР-АРХИТЕКТ] Провери ја конзистентноста:\n\n${input}\n\nДали има противречности? Дали логиката е кохерентна?`;
        if (action === 'risks') return `[МЕНТОР-АРХИТЕКТ] Идентификувај ги ризиците:\n\n${input}\n\nРизици: протоколарни, академски, институционални.`;
        if (action === 'verdict') return `[МЕНТОР-АРХИТЕКТ] Дај финален вердикт:\n\n${input}\n\nВердикт: ОДОБРИ / ДОРАБОТИ / ОДБИЈ + образложение.`;
    }
    
    // ARCHITECT
    if (agent === 'architect') {
        if (action === 'full') return `Направи комплетна академска анализа:\nТема: ${v('topic')}\nКонцепт: ${v('concept')}\nТип: ${v('docType')}\n\nВклучи: главна теза, 3 истражувачки прашања, методологија, предложена структура, очекувани придонеси.`;
        if (action === 'analyze') return `Анализирај го концептот:\nТема: ${v('topic')}\nКонцепт: ${v('concept')}\n\nОцени ја изводливоста.`;
        if (action === 'thesis') return `Генерирај 3 тези за:\nТема: ${v('topic')}\nКонцепт: ${v('concept')}`;
        if (action === 'keywords') return `Генерирај 10-15 клучни зборови за:\nТема: ${v('topic')}\nКонцепт: ${v('concept')}`;
    }
    
    // STRUCTURE
    if (agent === 'structure') return `Генерирај академска структура за:\n"${v('stopic') || v('topic')}"\nВклучи: Вовед, 3-5 главни поглавја со потточки, Заклучок, Библиографија.`;
    
    // PROTOCOL
    if (agent === 'protocol') return `Протоколарна анализа на:\n${v('protDet') || 'Опишете ја ситуацијата'}\n\nВклучи: 1. ГРЕШКАТА 2. ПРАВИЛНАТА ПОСТАПКА 3. ПОСЛЕДИЦАТА. Доктрина: "Преговарањето е опционално. Протоколот е апсолутен."`;
    
    // STYLIST
    if (agent === 'stylist') return `[DOCUMENT-FIRST] Преработи го следниот текст во академски, Санде Смиљанов стил:\n\n${v('stText') || 'Залепи текст'}\n\nВрати ја само преработената верзија.`;
    
    // REVIEWER
    if (agent === 'reviewer') return `[DOCUMENT-FIRST] Рецензирај го следниот труд:\n\n${v('revText') || 'Залепи труд'}\n\nСтруктура: 1.Оценка на темата 2.Теза 3.Структура 4.Аргументација 5.Методологија 6.Јазик 7.Силни страни 8.Слабости 9.Препораки 10.Вердикт.`;
    
    // EDITOR
    if (agent === 'editor') return `[DOCUMENT-FIRST] Уреди го следниот текст:\n\n${v('edText') || 'Залепи текст'}\n\nПодобри структура, јазик и стил. Врати ја уредената верзија.`;
    
    // PLAGIAT
    if (agent === 'plagiat') return `[DOCUMENT-FIRST] Провери го интегритетот на текстот:\n\n${v('plagText') || 'Залепи текст'}\n\nИдентификувај сомнителни фрази. Користи внимателен јазик.`;
    
    // PRESS
    if (agent === 'press') return `Напиши медиумско соопштение за:\n${v('prContent') || 'Внеси тема'}\n\nФормат: наслов, водечки параграф (кој, што, кога, зошто), тело, заклучок. Макс 250 збора.`;
    
    // SANDE AI
    if (agent === 'sandeai') return `Одговори како Доц. д-р Санде Смиљанов на прашањето:\n${v('saiq') || 'Внеси прашање'}\n\nКраток, директен, протоколарен одговор. Заврши со цитат од доктрината.`;
    
    // BOOK
    if (agent === 'book') return `Напиши дел од книга:\nНаслов: ${v('bkTitle') || 'WPA книга'}\n\nВклучи: вовед, главна содржина, заклучок.`;
    
    // ANALYSIS
    if (agent === 'analyze') return `Анализирај го следниот текст:\n${v('analyzeQ') || 'Внесете текст'}`;
    
    // SEMANTIC
    if (agent === 'semantic') return `Семантичка анализа на:\n${v('semTopic') || 'Внесете текст'}\n\nИзвлечи главно значење, клучни поими и противречности.`;
    
    // PPP
    if (agent === 'ppp') return `Генерирај презентација:\nНаслов: ${v('pppTitle') || 'WPA презентација'}\n\nНаправи 10-12 слајдови во формат: [СЛАЈД N: НАСЛОВ]\n• Точка 1\n• Точка 2`;
    
    // DIPLOMACY
    if (agent === 'diplomacy') return `Дипломатска анализа на:\n${v('dipDet') || 'Опишете ја ситуацијата'}\n\nСтатус на односи, ризици, препораки.`;
    
    // SECURITY
    if (agent === 'security') return `Безбедносна анализа на:\n${v('secDet') || 'Опишете ја ситуацијата'}\n\nРизици, веројатност, последици, мерки.`;
    
    // CITATIONS
    if (agent === 'citations') return `Генерирај библиографија за темата:\n${v('ctTopic') || 'протокол и дипломатија'}\n\nВо APA формат, 10-15 записи.`;
    
    return `Генерирај одговор за ${AGENT_NAMES[agent]}. Тема: ${v('topic') || '[тема]'}`;
}

// ========== MAIN CC FUNCTION ==========
async function cc(agent, action) {
    if (busy) { toast('⏳', ui('tGenerating')); return; }
    busy = true;
    
    const rboxId = `r-${agent}`;
    const pbarId = `p-${agent}`;
    const rbox = $(rboxId);
    const pbar = $(pbarId);
    
    if (!rbox) { busy = false; return; }
    
    const mode = aiModes[agent] || 'claude';
    const sys = buildSys(agent);
    const prompt = buildP(agent, action);
    
    rbox.innerHTML = `<div class="thinking">${mode === 'claude' ? '🔵' : mode === 'gpt' ? '🟢' : '⚡'} <strong>Генерирање...</strong><div class="dots"><span></span><span></span><span></span></div></div>`;
    if (pbar) pbar.style.width = '55%';
    
    try {
        let result = null;
        if (mode === 'claude') result = await callClaude(sys, prompt, 2000);
        else if (mode === 'gpt') result = await callGPT(sys, prompt, 2000);
        else if (mode === 'hybrid') {
            result = await callClaude(sys, prompt, 2000);
            const enriched = await callGPT('Подобри го стилот и додај протоколарна прецизност.', result, 1000);
            if (enriched) result += '\n\n---\n⚡ Хибрид полирање:\n\n' + enriched;
        }
        
        if (!result) result = (ui('demoTag')+' '+AGENT_NAMES[agent]+' – '+ui('demoEnterKey'));
        
        rbox.innerHTML = fmt(result);
        if (pbar) pbar.style.width = '100%';
        
        const oa = $(`oa-${agent}`);
        if (oa) oa.style.display = 'flex';
        
        toast('✅', ui('tDone'));
        setTimeout(() => { if (pbar) pbar.style.width = '0%'; }, 1200);
    } catch (err) {
        rbox.innerHTML = fmt('❌ '+ui('tError')+': '+err.message);
        toast('❌', err.message.slice(0, 60));
        if (pbar) pbar.style.width = '0%';
    } finally {
        busy = false;
    }
}

// ========== MEMORY FUNCTIONS ==========
MEM_KEY = 'wpaws_memory_v9';

function loadMemory() {
    try { return JSON.parse(localStorage.getItem(MEM_KEY) || '[]'); } catch (e) { return []; }
}

function saveMemoryStore(arr) { localStorage.setItem(MEM_KEY, JSON.stringify(arr)); }

function saveToMemory() {
    const rbox = $(`r-${curAgent}`);
    if (!rbox || (rbox.innerText.includes('Внеси')||rbox.innerText.includes('Enter')||rbox.innerText.trim().length<15) || rbox.innerText.includes('Грешка')) {
        toast('⚠️', ui('tNoSave'));
        return;
    }
    const mem = loadMemory();
    mem.unshift({
        id: Date.now(),
        agent: curAgent,
        agentName: AGENT_NAMES[curAgent],
        content: rbox.innerText,
        date: new Date().toLocaleString()
    });
    if (mem.length > 30) mem.splice(30);
    saveMemoryStore(mem);
    renderMemory();
    toast('💾', ui('tSaved'));
}

function renderMemory() {
    const mem = loadMemory();
    const list = $('memoryList');
    if (!list) return;
    const count = mem.length;
    document.querySelectorAll('.mem-count-badge').forEach(el => el.textContent = count);
    if (!mem.length) {
        list.innerHTML = '<div class="mem-empty">'+ui('wMemEmptyHtml')+'</div>';
        return;
    }
    list.innerHTML = mem.map(m => `
        <div class="mem-item" onclick="restoreMemory(${m.id})" style="padding:8px;background:var(--surf2);border-radius:8px;margin-bottom:6px;cursor:pointer">
            <div><strong>${m.agentName}</strong> <span style="font-size:10px;color:var(--dim)">${m.date}</span></div>
            <div style="font-size:11px;color:var(--muted)">${m.content.slice(0, 80)}...</div>
        </div>
    `).join('');
}

function restoreMemory(id) {
    const mem = loadMemory();
    const entry = mem.find(m => m.id === id);
    if (entry) {
        swA(entry.agent, null);
        setTimeout(() => {
            const rbox = $(`r-${entry.agent}`);
            if (rbox) rbox.innerHTML = fmt(entry.content);
        }, 200);
        toast('📂', ui('tRestored'));
    }
}

function exportAllMemory() {
    const mem = loadMemory();
    if (!mem.length) { toast('⚠️', ui('tNoDocs')); return; }
    const content = mem.map(m => `${m.date}\n${m.agentName}\n${m.content}\n${'='.repeat(50)}\n`).join('');
    const blob = new Blob([content], { type: 'text/plain' });
    const a = document.createElement('a');
    a.href = URL.createObjectURL(blob);
    a.download = `wpaws_memory_${Date.now()}.txt`;
    a.click();
    URL.revokeObjectURL(a.href);
    toast('📤', ui('tExported'));
}

function openMemoryPanel() { $('memoryCard')?.scrollIntoView({ behavior: 'smooth' }); }

// ========== KEY FUNCTIONS ==========
function openModal() {
    try { localStorage.removeItem('wpaws_claude_key'); localStorage.removeItem('wpaws_gpt_key'); } catch (_) {}
    const m = $('keyModal');
    if (m) { m.setAttribute('aria-hidden', 'true'); m.classList.remove('open'); }
    toast('🔒', 'Browser API keys are disabled. WPAWS uses only approved server-side adapters.');
}
function closeModal() { const m = $('keyModal'); if (m) m.classList.remove('open'); }
function saveKeys() {
    const ck = $('claudeIn')?.value.trim();
    const gk = $('gptIn')?.value.trim();
    if (ck) { console.warn('[WPAWS] Browser Claude keys are disabled; use approved server-side adapters.'); }
    if (gk) { console.warn('[WPAWS] Browser GPT keys are disabled; use approved server-side adapters.'); }
    closeModal();
    toast('✅', ui('tKeysSaved2'));
}
function updateKeyStatus() {
    const ck = localStorage.getItem('wpaws_claude_key');
    const gk = localStorage.getItem('wpaws_gpt_key');
    const sbC = $('sb-ckey');
    const sbG = $('sb-gkey');
    if (sbC) sbC.textContent = ck ? '🔵 '+ui('statusActive') : '⚪ '+ui('statusMissing');
    if (sbG) sbG.textContent = gk ? '🟢 '+ui('statusActive') : '⚪ '+ui('statusMissing');
    const keyBtn = $('keyBtn');
    if (keyBtn) keyBtn.textContent = (ck || gk) ? '🔑 API ✓' : '🔑 '+ui('apiKey');
}

// ========== WEB SEARCH ==========
function toggleWebSearch() {
    webSearchOn = !webSearchOn;
    const btn = $('webToggle');
    if (btn) {
        btn.classList.toggle('on', webSearchOn);
        btn.textContent = webSearchOn ? '🌐 Web ON' : '🌐 Web';
    }
    toast(webSearchOn ? '🌐' : '✖️', webSearchOn ? ui('tWebOn') : ui('tWebOff'));
}

// ========== DIALOG ==========
function toggleGlobalDialog() {
    dialogOpen = !dialogOpen;
    const btn = $('globalDialog');
    if (btn) {
        btn.classList.toggle('active', dialogOpen);
        btn.textContent = dialogOpen ? '💬 Дијалог ON' : '💬 Дијалог';
    }
    toast(dialogOpen ? '💬' : '✖️', dialogOpen ? ui('tDialogOn') : ui('tDialogOff2'));
}

// ========== LANGUAGE ==========
// Canonical setUILang/setAILang are defined once in the WPAWS i18n SYSTEM above
// (new translator: _uiLang/_aiLang, storage 'wpaws_ui_lang'/'wpaws_ai_lang',
// updates visible UI text). The old duplicate functions that only toasted and
// wrote a stale 'wpaws_lang' key were removed so they no longer override it.

// ========== PPP SLIDES (основна) ==========
function parsePPPSlides(txt) {
    const slides = [];
    const matches = [...txt.matchAll(/\[СЛАЈД\s*\d+:\s*([^\]]+)\]([\s\S]*?)(?=\[СЛАЈД|\Z)/gi)];
    matches.forEach(m => slides.push({ title: m[1].trim(), body: m[2].split('\n').filter(l => l.trim()).map(l => l.replace(/^[•\-\*]\s*/, '')) }));
    if (!slides.length) slides.push({ title: 'Слајд 1', body: ['Содржина...'] });
    return slides;
}

// ========== STYLE ==========
function setSt(style, btn) {
    curStyle = style;
    document.querySelectorAll('.ssb').forEach(b => b.classList.remove('active'));
    if (btn) btn.classList.add('active');
}

// ========== QUICK ACTIONS ==========
function startChain(chainId) {
    const chains = {
        new_paper: ['architect', 'structure', 'editor', 'reviewer'],
        monograph: ['architect', 'book', 'stylist', 'citations'],
        protocol_doc: ['protocol', 'editor', 'press'],
        review_paper: ['plagiat', 'reviewer', 'editor'],
        press_release: ['sandeai', 'press', 'stylist']
    };
    const chain = chains[chainId];
    if (!chain) return;
    toast('🔗', ui('tChainStarting'));
    let idx = 0;
    function runNext() {
        if (idx >= chain.length) { toast('✅', ui('tChainDoneBang')); return; }
        const agent = chain[idx];
        swA(agent, null);
        setTimeout(() => {
            cc(agent, 'full');
            setTimeout(() => { idx++; runNext(); }, 3000);
        }, 500);
    }
    runNext();
}

// ========== RUN ANALYZE ==========
async function runAnalyze(mode) {
    const rbox = $('r-analyze');
    if (!rbox) return;
    rbox.innerHTML = '<div class="thinking">🔬 <strong>Анализирање...</strong><div class="dots"><span></span><span></span><span></span></div></div>';
    try {
        const result = await callClaude('Анализирај го текстот.', v('analyzeQ') || 'Текст за анализа', 1500);
        rbox.innerHTML = fmt(result || 'Анализата е завршена.');
    } catch (err) {
        rbox.innerHTML = fmt(`❌ Грешка: ${err.message}`);
    }
}

// ========== RUN SEMANTIC ==========
async function runSemantic(mode) {
    const rbox = $('r-semantic');
    if (!rbox) return;
    rbox.innerHTML = '<div class="thinking">🧠 <strong>Семантичка анализа...</strong><div class="dots"><span></span><span></span><span></span></div></div>';
    try {
        const result = await callClaude('Направи семантичка анализа.', v('semTopic') || 'Текст за анализа', 1500);
        rbox.innerHTML = fmt(result || 'Анализата е завршена.');
    } catch (err) {
        rbox.innerHTML = fmt(`❌ Грешка: ${err.message}`);
    }
}

// ========== CHAIN RUN ==========
function chainRun() { startChain('new_paper'); }

// ========== PPP FUNCTIONS ==========
function buildPPPList() {}
function renderSlide() {}
function navSlide(dir) {}
function goSlide(i) {}

// ========== EXPORT ==========
function exportAs(format) {
    const rbox = $(`r-${curAgent}`);
    if (!rbox || rbox.innerText.includes('Внеси')) { toast('⚠️', ui('tNoExport')); return; }
    const content = rbox.innerText;
    const blob = new Blob([content], { type: 'text/plain' });
    const a = document.createElement('a');
    a.href = URL.createObjectURL(blob);
    a.download = `wpaws_${curAgent}_${Date.now()}.${format === 'txt' ? 'txt' : 'md'}`;
    a.click();
    URL.revokeObjectURL(a.href);
    toast('📤', ui('tExported'));
}

// ========== INIT ==========
document.addEventListener('DOMContentLoaded', () => {
    renderMemory();
    updateKeyStatus();
    /* Language is initialised once by initLangs() (reads wpaws_ui_lang / wpaws_ai_lang). */
    toast('⚜️', ui('wToastReady117'));
});

// Глобални експорти
window.cc = cc;
window.swA = swA;
window.setAI = setAI;
window.qa = qa;
window.copyR = copyR;
window.saveToMemory = saveToMemory;
window.openModal = openModal;
window.closeModal = closeModal;
window.saveKeys = saveKeys;
window.toggleWebSearch = toggleWebSearch;
window.toggleGlobalDialog = toggleGlobalDialog;
window.setUILang = setUILang;
window.setAILang = setAILang;
window.openMemoryPanel = openMemoryPanel;
window.exportAllMemory = exportAllMemory;
window.startChain = startChain;
window.runAnalyze = runAnalyze;
window.runSemantic = runSemantic;
window.chainRun = chainRun;
window.exportAs = exportAs;
window.setSt = setSt;
</script>


<script defer src="/wpaws/institutional-knowledge-overlay-v11.1.7.js?v=20260927"></script>\n<script defer="" src="../wpa-translator.js?v=3.0"></script>
</body></html>