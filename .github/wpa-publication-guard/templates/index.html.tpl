<!DOCTYPE html><html lang="mk" data-wpa-page="index"><head>
<script defer src="/scripts/wpa-analytics.js?v=20260909-2"></script>
<meta charset="UTF-8">
<meta name="google" content="notranslate">
<meta name="google-site-verification" content="rJy6kmqcyxuq-qV-QxBOJcSgaleKxoJwf9j_1ZBk3Lw">
<meta name="google-site-verification" content="UUh5yj4E39lIl7w6hzn2THf6noPhSxXyFqO88mJyppY">
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<title data-i18n="meta.title">World Protocol Academy | Протокол и дипломатија</title>
<meta name="description" content="World Protocol Academy — independent digital research, authorial, analytical, professional and educational platform for protocol, diplomacy, public communication and security studies, with Protocolometry, WPAWS, Virtual Sande and human-governed AI workflows." data-i18n-attr="content:meta.description">
<meta name="keywords" content="World Protocol Academy, WPA Institute, Protocolometry, WPAWS, Virtual Sande, protocol, diplomacy, public communication, security studies, AI governance, provenance, human authority, HARP-6, research, analytics, publications, WPA-PN-009" data-i18n-attr="content:meta.keywords">
<meta name="author" content="Доц. д-р Санде Смиљанов">
<meta property="og:title" content="World Protocol Academy" data-i18n-attr="content:meta.ogtitle">
<meta property="og:description" content="Independent digital research, authorial, analytical, professional and educational platform with Protocolometry, WPAWS, Virtual Sande and human-governed AI workflows." data-i18n-attr="content:meta.ogdesc">
<meta property="og:type" content="website">
<meta property="og:url" content="https://worldprotocolacademy.mk/">
<meta property="og:image" content="https://worldprotocolacademy.mk/logo.png">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="https://worldprotocolacademy.mk/logo.png" type="image/png">
<link rel="canonical" href="https://worldprotocolacademy.mk/">
<link rel="manifest" href="https://worldprotocolacademy.mk/manifest.json">

<style>
/* ============================================================
   WPA IMPERIAL PROTOCOL — Design System v3.0
   Deep Navy × Warm Gold × Cream × Architectural precision
   ============================================================ */
:root{
  --navy:   #0d1f3c;
  --navy2:  #162947;
  --navy3:  #1e3a5f;
  --gold:   #c9a84c;
  --goldd:  #a8873a;
  --goldl:  #e8d49a;
  --goldf:  #f4e8c1;
  --cream:  #f8f4ee;
  --cream2: #f0ead8;
  --white:  #ffffff;
  --text:   #1a1a2e;
  --muted:  #5a6677;
  --line:   #d8cdb8;
  --sh:     0 4px 24px rgba(13,31,60,.10);
  --shm:    0 12px 48px rgba(13,31,60,.16);
  --shl:    0 24px 80px rgba(13,31,60,.22);
  --r:      3px;
  --r2:     8px;
  --max:    1280px;
  --fd:     Georgia, 'Times New Roman', serif;
  --fp:     Georgia, 'Times New Roman', serif;
  --fb:     system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
}

*{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth}
body{font-family:var(--fb);background:var(--cream);color:var(--text);line-height:1.65;-webkit-font-smoothing:antialiased}
a{color:inherit;text-decoration:none}
img{display:block;max-width:100%}
h1,h2,h3,h4,h5{font-family:var(--fd);font-weight:600;line-height:1.1}

#tbar{position:fixed;top:0;left:0;height:2px;background:linear-gradient(90deg,var(--gold),var(--goldl));width:0;z-index:99999;transition:width .4s ease,opacity .3s;opacity:0;pointer-events:none}
#tbar.on{opacity:1}

.container{width:min(var(--max),calc(100% - 40px));margin:0 auto}
.wpa-audio-engine-section{
    margin:48px 0;
    padding:0 20px;
  }

  .wpa-audio-engine-card{
    max-width:1100px;
    margin:0 auto;
    padding:32px 28px;
    border-radius:20px;
    background:linear-gradient(135deg, #0f172a 0%, #162033 55%, #1d2b45 100%);
    color:#ffffff;
    border:1px solid rgba(255,255,255,0.08);
    box-shadow:0 18px 50px rgba(0,0,0,0.22);
  }

  .wpa-audio-engine-badge{
    display:inline-block;
    margin-bottom:14px;
    padding:8px 12px;
    border-radius:999px;
    font-size:12px;
    font-weight:700;
    letter-spacing:0.4px;
    background:rgba(212,177,104,0.16);
    color:#d4b168;
    border:1px solid rgba(212,177,104,0.28);
  }

  .wpa-audio-engine-card h2{
    margin:0 0 12px;
    font-size:32px;
    line-height:1.15;
  }

  .wpa-audio-engine-card p{
    margin:0;
    max-width:850px;
    font-size:17px;
    line-height:1.7;
    color:rgba(255,255,255,0.86);
  }

  .wpa-audio-engine-actions{
    display:flex;
    flex-wrap:wrap;
    gap:12px;
    margin-top:22px;
  }

  .wpa-audio-engine-btn{
    display:inline-flex;
    align-items:center;
    justify-content:center;
    min-height:48px;
    padding:0 18px;
    border-radius:12px;
    text-decoration:none;
    font-weight:700;
    transition:all 0.2s ease;
  }

  .wpa-audio-engine-btn.primary{
    background:#d4b168;
    color:#0f172a;
  }

  .wpa-audio-engine-btn.primary:hover{
    background:#e0bf7a;
    transform:translateY(-1px);
  }

  .wpa-audio-engine-btn.secondary{
    background:rgba(255,255,255,0.06);
    color:#ffffff;
    border:1px solid rgba(255,255,255,0.12);
  }

  .wpa-audio-engine-btn.secondary:hover{
    background:rgba(255,255,255,0.1);
    transform:translateY(-1px);
  }

  @media (max-width: 768px){
    .wpa-audio-engine-card{
      padding:24px 20px;
    }

    .wpa-audio-engine-card h2{
      font-size:26px;
    }

    .wpa-audio-engine-card p{
      font-size:15px;
    }

    .wpa-audio-engine-btn{
      width:100%;
    }
  }
/* ANNOUNCE BAR */
.announce{background:var(--navy);color:rgba(255,255,255,.85);font-size:12.5px;font-family:var(--fb);padding:9px 0;letter-spacing:.3px;border-bottom:1px solid rgba(201,168,76,.25)}
.announce-inner{display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap}
.announce strong{color:var(--goldl);font-weight:600}
.announce a{color:var(--goldl);text-decoration:underline;text-underline-offset:2px}

/* HEADER */
header{position:sticky;top:0;z-index:1000;background:rgba(248,244,238,.97);backdrop-filter:blur(16px) saturate(1.4);border-bottom:1px solid var(--line);box-shadow:0 1px 0 rgba(201,168,76,.12)}
.nav{display:flex;align-items:center;gap:20px;padding:14px 0}
.brand{display:flex;align-items:center;gap:14px;flex:0 0 auto;text-decoration:none}
.brand-logo{width:52px;height:52px;border-radius:var(--r2);background:var(--navy);display:flex;align-items:center;justify-content:center;box-shadow:var(--sh);flex-shrink:0;overflow:hidden}
.brand-logo img{width:44px;height:44px;object-fit:contain}
.brand-text h1{color:var(--navy);font-size:18px;font-weight:700;line-height:1.1;letter-spacing:-.3px}
.brand-text p{font-size:11px;color:var(--muted);margin-top:3px;font-family:var(--fb);font-weight:400;letter-spacing:.2px}
.nav-center{flex:1;display:flex;align-items:center;justify-content:center}
.site-nav ul{list-style:none;display:flex;align-items:center;flex-wrap:wrap;gap:2px 4px}
.site-nav a{color:var(--navy);font-size:12px;font-weight:500;white-space:nowrap;padding:5px 10px;border-radius:var(--r2);transition:all .18s;letter-spacing:.2px}
.site-nav a:hover{color:var(--goldd);background:rgba(201,168,76,.08)}
.nav-right{display:flex;align-items:center;gap:10px;flex-shrink:0}
.menu-toggle{display:none;border:1px solid var(--line);background:transparent;color:var(--navy);border-radius:var(--r2);padding:8px 12px;font-weight:600;font-family:var(--fb);cursor:pointer;font-size:13px}
.lang-sw{display:flex;align-items:center;gap:6px;padding:6px 10px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);box-shadow:var(--sh)}
.lang-sw label{color:var(--navy);font-size:10.5px;font-weight:700;text-transform:uppercase;letter-spacing:.6px}
.lang-sw select{border:none;outline:none;padding:3px 4px;font-size:12.5px;font-family:var(--fb);color:var(--navy);background:transparent;cursor:pointer}
/* BUTTONS */
.btn{display:inline-flex;align-items:center;justify-content:center;gap:8px;border:1px solid transparent;border-radius:var(--r);padding:14px 28px;font-weight:600;font-family:var(--fb);font-size:13.5px;letter-spacing:.4px;text-transform:uppercase;transition:all .22s;cursor:pointer;white-space:nowrap}
.btn-gold{background:var(--gold);color:var(--navy);border-color:var(--gold)}
.btn-gold:hover{background:var(--goldd);border-color:var(--goldd);transform:translateY(-1px);box-shadow:0 8px 32px rgba(201,168,76,.35)}
.btn-navy{background:var(--navy);color:var(--white);border-color:var(--navy)}
.btn-navy:hover{background:var(--navy2);transform:translateY(-1px);box-shadow:var(--shm)}
.btn-ghost{background:transparent;color:var(--white);border-color:rgba(255,255,255,.4)}
.btn-ghost:hover{background:rgba(255,255,255,.1);border-color:rgba(255,255,255,.7)}
.btn-outline{background:transparent;color:var(--navy);border-color:var(--line)}
.btn-outline:hover{border-color:var(--gold);color:var(--goldd)}
.btn-sm{padding:10px 20px;font-size:12px}

/* HERO */
.hero{background:var(--navy);position:relative;overflow:hidden;padding:100px 0 90px;isolation:isolate}
.hero::before{content:'';position:absolute;inset:0;background-image:linear-gradient(rgba(201,168,76,.06) 1px,transparent 1px),linear-gradient(90deg,rgba(201,168,76,.06) 1px,transparent 1px);background-size:80px 80px;pointer-events:none}
.hero::after{content:'';position:absolute;top:-20%;right:-10%;width:600px;height:600px;background:radial-gradient(circle,rgba(201,168,76,.15) 0%,transparent 70%);pointer-events:none}
.hero-eyebrow{display:inline-flex;align-items:center;gap:10px;margin-bottom:28px;padding:7px 16px;border:1px solid rgba(201,168,76,.35);border-radius:var(--r);background:rgba(201,168,76,.08);color:var(--goldl);font-size:11px;font-weight:600;text-transform:uppercase;letter-spacing:1.2px;font-family:var(--fb)}
.hero-eyebrow::before{content:'◆';font-size:8px;color:var(--gold)}
.hero h2{font-family:var(--fp);font-size:clamp(38px,5vw,68px);font-weight:700;line-height:1.04;letter-spacing:-.5px;color:var(--white);margin-bottom:24px;max-width:760px}
.hero h2 em{color:var(--goldl);font-style:italic}
.hero-sub{color:rgba(255,255,255,.72);font-size:17px;font-weight:300;margin-bottom:40px;max-width:640px;line-height:1.7}
.hero-actions{display:flex;flex-wrap:wrap;gap:12px;margin-bottom:56px}
.hero-rule{width:60px;height:2px;background:var(--gold);margin-bottom:32px}
.hero-stats{display:grid;grid-template-columns:repeat(4,auto);gap:40px;width:fit-content}
.stat-num{font-family:var(--fp);font-size:40px;font-weight:700;color:var(--goldl);line-height:1}
.stat-label{font-size:11px;color:rgba(255,255,255,.55);text-transform:uppercase;letter-spacing:.8px;margin-top:4px;font-weight:400}
.hero-aside{padding:32px;border:1px solid rgba(201,168,76,.25);border-radius:var(--r2);background:rgba(255,255,255,.04);backdrop-filter:blur(4px)}
.hero-aside h3{font-family:var(--fd);color:var(--goldl);font-size:20px;margin-bottom:20px;letter-spacing:.3px}
.hero-pillars{list-style:none;display:grid;gap:12px}
.hero-pillars li{padding:13px 16px;border-left:2px solid var(--gold);background:rgba(201,168,76,.06);color:rgba(255,255,255,.85);font-size:13.5px;line-height:1.5}
.hero-pillars li strong{color:var(--goldl);display:block;font-size:11px;text-transform:uppercase;letter-spacing:.5px;margin-bottom:2px;font-family:var(--fb)}
.hero-grid{display:grid;grid-template-columns:1.15fr .85fr;gap:60px;align-items:center;position:relative;z-index:1}

/* SECTION SYSTEM */
section{padding:88px 0}
.accent{background:var(--cream2);border-top:1px solid var(--line);border-bottom:1px solid var(--line)}
.dark-section{background:var(--navy);color:var(--white)}

.section-label{display:inline-flex;align-items:center;gap:8px;font-size:10.5px;font-weight:700;text-transform:uppercase;letter-spacing:1.2px;color:var(--goldd);font-family:var(--fb);margin-bottom:12px}
.section-label::before{content:'';width:24px;height:1px;background:var(--gold)}
.section-title{font-family:var(--fp);font-size:clamp(28px,3.5vw,44px);font-weight:700;color:var(--navy);line-height:1.08;margin-bottom:16px;letter-spacing:-.3px}
.dark-section .section-title{color:var(--white)}
.section-lead{color:var(--muted);font-size:17px;font-weight:300;max-width:720px;line-height:1.7}
.dark-section .section-lead{color:rgba(255,255,255,.65)}
.sh{margin-bottom:48px}

/* GRIDS */
.g2{display:grid;grid-template-columns:repeat(2,1fr);gap:24px}
.g3{display:grid;grid-template-columns:repeat(3,1fr);gap:24px}
.g4{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}

/* CARDS */
.card{height:100%;padding:28px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);box-shadow:var(--sh);transition:transform .22s,box-shadow .22s,border-color .22s;position:relative;overflow:hidden}
.card::before{content:'';position:absolute;top:0;left:0;right:0;height:2px;background:linear-gradient(90deg,var(--gold),transparent);opacity:0;transition:opacity .22s}
.card:hover{transform:translateY(-4px);box-shadow:var(--shm);border-color:rgba(201,168,76,.3)}
.card:hover::before{opacity:1}
.card-kicker{font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1px;color:var(--goldd);font-family:var(--fb);margin-bottom:10px;display:block}
.card h4{font-family:var(--fd);font-size:21px;color:var(--navy);margin-bottom:10px;line-height:1.2}
.card p{color:var(--muted);font-size:14px;line-height:1.65}
.card-list{list-style:none;display:grid;gap:7px;margin-top:14px}
.card-list li{font-size:13.5px;color:var(--muted);padding:8px 12px;background:var(--cream);border-radius:var(--r);border-left:2px solid var(--goldl)}
.card-link{display:inline-flex;align-items:center;gap:6px;margin-top:16px;color:var(--goldd);font-size:13px;font-weight:600;font-family:var(--fb)}
.card-link::after{content:'→';transition:transform .18s}
.card-link:hover::after{transform:translateX(4px)}
.card-level{border-top:3px solid var(--gold)}
.card-level .level-badge{display:inline-block;padding:4px 12px;background:var(--navy);color:var(--goldl);font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:.8px;border-radius:2px;margin-bottom:14px;font-family:var(--fb)}
.platform-card{padding:28px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);box-shadow:var(--sh);transition:transform .22s,box-shadow .22s}
.platform-card:hover{transform:translateY(-3px);box-shadow:var(--shm)}
.platform-card h4{font-family:var(--fd);font-size:20px;color:var(--navy);margin-bottom:10px}
.platform-card p{color:var(--muted);font-size:14px}

/* PUBLICATIONS */
.pub-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
.pub-card{border-radius:var(--r2);overflow:hidden;background:var(--white);border:1px solid var(--line);box-shadow:var(--sh);transition:transform .22s,box-shadow .22s}
.pub-card:hover{transform:translateY(-4px);box-shadow:var(--shm)}
.pub-cover{aspect-ratio:3/4;background:linear-gradient(135deg,var(--navy2),var(--navy3));display:flex;align-items:center;justify-content:center;padding:20px;position:relative;overflow:hidden}
.pub-cover::after{content:'';position:absolute;bottom:0;left:0;right:0;height:40%;background:linear-gradient(transparent,rgba(201,168,76,.15))}
.pub-cover img{width:100%;height:100%;object-fit:cover;position:absolute;inset:0}
.pub-cover .pub-spine{font-family:var(--fp);font-size:15px;color:var(--goldl);text-align:center;line-height:1.3;position:relative;z-index:1}
.pub-body{padding:16px}
.pub-body h4{font-family:var(--fd);font-size:16px;color:var(--navy);margin-bottom:6px;line-height:1.3}
.pub-body p{color:var(--muted);font-size:13px;margin-bottom:12px}
.pub-body a{color:var(--goldd);font-size:13px;font-weight:600}
/* LATEST WPA PROTOCOL NOTE */
.wpa-latest-pn{margin:0 0 30px;padding:30px;border:2px solid var(--gold);border-radius:var(--r2);background:linear-gradient(135deg,#071326,var(--navy),var(--navy2));color:var(--white);box-shadow:var(--shm);position:relative;overflow:hidden}
.wpa-latest-pn::before{content:'';position:absolute;inset:0;background-image:linear-gradient(rgba(232,212,154,.05) 1px,transparent 1px),linear-gradient(90deg,rgba(232,212,154,.05) 1px,transparent 1px);background-size:58px 58px;pointer-events:none}
.wpa-latest-pn>*{position:relative;z-index:1}
.wpa-latest-pn-grid{display:grid;grid-template-columns:1fr auto;gap:28px;align-items:center}
.wpa-latest-pn-kicker{font-size:10.5px;font-weight:800;text-transform:uppercase;letter-spacing:1.15px;color:var(--goldl);font-family:var(--fb);margin-bottom:9px}
.wpa-latest-pn h4{font-family:var(--fp);font-size:clamp(24px,3vw,36px);color:var(--white);line-height:1.15;margin-bottom:7px}
.wpa-latest-pn-en{font-family:var(--fd);font-size:18px;font-style:italic;color:var(--goldl);line-height:1.35;margin-bottom:14px}
.wpa-latest-pn p{max-width:850px;color:rgba(255,255,255,.76);font-size:14.5px;line-height:1.7}
.wpa-latest-pn-meta{display:flex;flex-wrap:wrap;gap:8px;margin-top:16px}
.wpa-latest-pn-meta span{display:inline-flex;padding:5px 10px;border:1px solid rgba(232,212,154,.35);border-radius:999px;color:var(--goldl);font-size:11px;font-weight:700}
.wpa-latest-pn-actions{display:flex;flex-direction:column;gap:10px;min-width:210px}
@media(max-width:760px){.wpa-latest-pn{padding:24px 20px}.wpa-latest-pn-grid{grid-template-columns:1fr}.wpa-latest-pn-actions{min-width:0}.wpa-latest-pn-actions .btn{width:100%}}


/* PRICING */
.pricing-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;margin-bottom:32px}
.price-card{padding:28px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);box-shadow:var(--sh);display:flex;flex-direction:column;gap:14px;transition:transform .22s}
.price-card:hover{transform:translateY(-3px)}
.price-card.featured{border:2px solid var(--gold);background:linear-gradient(160deg,#fffdf6,#fff);box-shadow:0 16px 64px rgba(201,168,76,.2)}
.price-badge{display:inline-block;padding:5px 14px;background:var(--navy);color:var(--goldl);font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:.8px;border-radius:2px;width:fit-content;font-family:var(--fb)}
.price-card.featured .price-badge{background:var(--gold);color:var(--navy)}
.price-card h4{font-family:var(--fd);font-size:21px;color:var(--navy)}
.price-amount{font-family:var(--fp);font-size:36px;font-weight:700;color:var(--navy);line-height:1}
.price-amount span{font-family:var(--fb);font-size:14px;font-weight:400;color:var(--muted)}
.price-text{color:var(--muted);font-size:13.5px;line-height:1.6;flex:1}
.price-list{list-style:none;display:grid;gap:7px}
.price-list li{font-size:13px;color:var(--text);padding-left:18px;position:relative}
.price-list li::before{content:'✓';position:absolute;left:0;color:var(--goldd);font-weight:700}
.price-btn{width:100%;justify-content:center;padding:12px 20px;font-size:13px;margin-top:auto;border-radius:var(--r)}

/* PRESENCE */
.plinks{display:grid;gap:8px;margin-top:14px}
.plink{display:flex;align-items:center;justify-content:space-between;gap:12px;padding:12px 16px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);color:var(--navy);font-weight:500;font-size:14px;box-shadow:var(--sh);transition:border-color .18s,transform .18s}
.plink:hover{border-color:var(--gold);transform:translateX(3px)}
.plink span:last-child{color:var(--goldd);font-size:12px}

/* AUTHOR / PLATFORM CREATOR */
.platform-creator-grid{display:grid;grid-template-columns:1fr 1.3fr;gap:48px;align-items:start}
.platform-creator-photo{border-radius:var(--r2);overflow:hidden;border:2px solid var(--line);box-shadow:var(--shm)}
.platform-creator-photo img{width:100%;aspect-ratio:4/5;object-fit:cover;display:block;background:var(--cream2)}
.platform-creator-title{color:var(--goldd);font-size:14px;font-weight:500;margin-bottom:20px;font-family:var(--fb)}
.platform-creator-content p{color:var(--muted);font-size:15px;line-height:1.75;margin-bottom:14px}
.doctrine{margin-top:20px;padding:20px 24px;border-left:3px solid var(--gold);background:var(--cream);border-radius:0 var(--r2) var(--r2) 0}
.doctrine p{font-family:var(--fp);font-style:italic;font-size:19px;color:var(--navy);line-height:1.5;margin:0}
.doctrine small{display:block;margin-top:8px;font-size:12px;color:var(--muted);font-family:var(--fb);font-style:normal}

/* CTA BAND */
.cta-band{padding:60px;background:var(--navy);border-radius:var(--r2);position:relative;overflow:hidden}
.cta-band::before{content:'';position:absolute;inset:0;background-image:linear-gradient(rgba(201,168,76,.05) 1px,transparent 1px),linear-gradient(90deg,rgba(201,168,76,.05) 1px,transparent 1px);background-size:60px 60px}
.cta-band h3{font-family:var(--fp);font-size:clamp(26px,3vw,40px);color:var(--white);margin-bottom:14px;position:relative}
.cta-band p{color:rgba(255,255,255,.7);margin-bottom:28px;font-size:16px;font-weight:300;max-width:640px;position:relative}
.cta-band .btn-actions{display:flex;flex-wrap:wrap;gap:12px;position:relative}

/* FAQ */
.faq-item{padding:24px 26px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);box-shadow:var(--sh)}
.faq-num{font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:.8px;color:var(--goldd);font-family:var(--fb);margin-bottom:8px}
.faq-q{font-family:var(--fd);font-size:18px;color:var(--navy);margin-bottom:10px;line-height:1.3}
.faq-a{color:var(--muted);font-size:14px;line-height:1.65}

/* BIBLIOGRAPHY */
.bib-entry{padding:18px 20px;border-left:3px solid var(--gold);background:var(--white);border-radius:0 var(--r2) var(--r2) 0;border:1px solid var(--line);border-left-width:3px;border-left-color:var(--gold);margin-bottom:12px}
.bib-num{font-size:10px;font-weight:700;color:var(--goldd);font-family:var(--fb);text-transform:uppercase;letter-spacing:.8px;margin-bottom:4px}
.bib-title{font-family:var(--fd);font-size:16px;color:var(--navy);line-height:1.3;margin-bottom:6px}
.bib-meta{font-size:13px;color:var(--muted);line-height:1.6}
.bib-tag{display:inline-block;padding:2px 10px;background:var(--navy);color:var(--goldl);font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:.5px;border-radius:2px;font-family:var(--fb);margin-top:6px}

/* POLICY BOX */
.policy-box{padding:24px 26px;border:1px solid rgba(201,168,76,.3);border-radius:var(--r2);background:linear-gradient(160deg,var(--navy),var(--navy2));color:var(--white)}
.policy-rule{font-size:13.5px;color:rgba(255,255,255,.82);padding:8px 12px;border-left:2px solid var(--gold);background:rgba(255,255,255,.05);margin-bottom:8px}

/* FOOTER */
.footer{background:#060f1e;color:rgba(255,255,255,.7);padding:64px 0 28px;margin-top:0}
.footer-top{display:grid;grid-template-columns:1.4fr 1fr 1fr 1fr 1fr;gap:40px;margin-bottom:48px}
.footer-brand .footer-brand-title{font-family:var(--fp);font-size:20px;color:var(--white);margin-bottom:12px}
.footer-brand p{font-size:13.5px;line-height:1.75;color:rgba(255,255,255,.55)}
.footer-col .footer-col-title{font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:1px;color:var(--goldl);margin-bottom:14px;font-family:var(--fb)}
.footer-col ul{list-style:none;display:grid;gap:8px}
.footer-col a{font-size:13.5px;color:rgba(255,255,255,.55);transition:color .18s}
.footer-col a:hover{color:var(--goldl)}
.footer-divider{height:1px;background:rgba(255,255,255,.07);margin-bottom:24px}
.footer-bottom{display:flex;align-items:center;justify-content:space-between;gap:16px;flex-wrap:wrap;padding-top:8px}
.footer-bottom p{font-size:13px;color:rgba(255,255,255,.45);letter-spacing:.2px}
.footer-bottom a{color:rgba(255,255,255,.5);transition:color .18s}
.footer-bottom a:hover{color:var(--goldl)}

.pill{display:inline-flex;align-items:center;padding:6px 14px;border:1px solid var(--line);border-radius:999px;background:var(--white);color:var(--navy);font-size:12px;font-weight:500;font-family:var(--fb)}
.hub-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:24px;margin-bottom:40px}
.hub{padding:28px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);box-shadow:var(--sh);transition:transform .22s}
.hub:hover{transform:translateY(-3px)}
.hub h4{font-family:var(--fd);font-size:22px;color:var(--navy);margin-bottom:8px}
.hub p{color:var(--muted);font-size:14px;margin-bottom:14px}
.hub .pills{display:flex;flex-wrap:wrap;gap:8px;margin-bottom:12px}
.hub-link{color:var(--goldd);font-weight:600;font-size:13.5px;font-family:var(--fb)}



/* ============================================================
   WPA FINAL CORE DOCUMENTS HUB — visible homepage strategy links
   ============================================================ */
.wpa-core-docs-hub{
  margin:0 0 34px;
  padding:30px;
  border:2px solid var(--gold);
  border-radius:var(--r2);
  background:linear-gradient(135deg,#071326,#0d1f3c,#162947);
  color:var(--white);
  box-shadow:var(--shm);
  position:relative;
  overflow:hidden;
}
.wpa-core-docs-hub::before{
  content:'';
  position:absolute;
  inset:0;
  background-image:linear-gradient(rgba(232,212,154,.055) 1px,transparent 1px),linear-gradient(90deg,rgba(232,212,154,.055) 1px,transparent 1px);
  background-size:56px 56px;
  pointer-events:none;
}
.wpa-core-docs-hub > *{position:relative;z-index:1}
.wpa-core-docs-kicker{font-size:10.5px;font-weight:800;text-transform:uppercase;letter-spacing:1.2px;color:var(--goldl);font-family:var(--fb);margin-bottom:8px}
.wpa-core-docs-hub h3{font-family:var(--fp);font-size:clamp(26px,3.2vw,40px);color:var(--white);margin-bottom:10px;line-height:1.12}
.wpa-core-docs-hub p{color:rgba(255,255,255,.72);font-size:15px;line-height:1.7;max-width:900px;margin-bottom:22px}
.wpa-core-docs-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:16px}
.wpa-core-doc-card{display:block;height:100%;padding:20px 18px;border:1px solid rgba(232,212,154,.42);border-radius:var(--r2);background:rgba(248,244,238,.96);color:var(--navy);transition:transform .18s,background .18s,border-color .18s;text-decoration:none}
.wpa-core-doc-card:hover{transform:translateY(-3px);background:#fff;border-color:var(--gold)}
.wpa-core-doc-icon{font-size:28px;line-height:1;margin-bottom:10px}
.wpa-core-doc-card strong{display:block;font-family:var(--fd);font-size:19px;color:var(--navy);line-height:1.15;margin-bottom:7px}
.wpa-core-doc-card span{display:block;color:var(--muted);font-size:13px;line-height:1.55;margin-bottom:12px;font-weight:400}
.wpa-core-doc-card em{font-style:normal;color:var(--goldd);font-weight:800;font-size:12px;text-transform:uppercase;letter-spacing:.04em}
@media(max-width:980px){.wpa-core-docs-grid{grid-template-columns:repeat(2,1fr)}}
@media(max-width:560px){.wpa-core-docs-hub{padding:22px 18px}.wpa-core-docs-grid{grid-template-columns:1fr}}

/* MATRIX BAND */
.matrix-band{background:linear-gradient(135deg,#0a1828,#0d1f3c,#162947);border:1px solid rgba(201,168,76,.2);border-radius:var(--r2);padding:36px 40px;position:relative;overflow:hidden;margin-bottom:0}
.matrix-band::before{content:'';position:absolute;inset:0;background-image:linear-gradient(rgba(201,168,76,.04) 1px,transparent 1px),linear-gradient(90deg,rgba(201,168,76,.04) 1px,transparent 1px);background-size:60px 60px}
.matrix-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:16px;position:relative;z-index:1}
.matrix-item{padding:16px;border-left:2px solid rgba(201,168,76,.4);background:rgba(255,255,255,.04)}
.matrix-item strong{display:block;font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:.8px;color:var(--goldl);font-family:var(--fb);margin-bottom:4px}
.matrix-item span{font-size:13px;color:rgba(255,255,255,.72)}

/* BOT */
.bot-wrap{position:fixed;right:24px;bottom:24px;z-index:99999;font-family:var(--fb)}
.bot-toggle{width:64px;height:64px;border:none;border-radius:50%;background:linear-gradient(135deg,var(--navy),var(--navy2));color:var(--goldl);font-size:24px;cursor:pointer;box-shadow:0 8px 32px rgba(13,31,60,.35),0 0 0 3px rgba(201,168,76,.2);transition:transform .22s,box-shadow .22s;display:flex;align-items:center;justify-content:center;background-image:url(https://worldprotocolacademy.mk/logo.png);background-size:40px 40px;background-repeat:no-repeat;background-position:center}
.bot-toggle:hover{transform:scale(1.06);box-shadow:0 12px 48px rgba(13,31,60,.45),0 0 0 4px rgba(201,168,76,.35)}
.bot-toggle svg{width:26px;height:26px;fill:none;stroke:var(--goldl);stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round;display:none}
.bot-panel{display:none;flex-direction:column;position:relative;z-index:100000;width:400px;max-width:calc(100vw - 24px);height:600px;max-height:80vh;margin-bottom:12px;border-radius:12px;overflow:hidden;background:var(--white);box-shadow:0 24px 80px rgba(13,31,60,.28),0 0 0 1px rgba(201,168,76,.15)}
.bot-panel.open{display:flex}
.bot-hd{display:flex;align-items:center;justify-content:space-between;gap:10px;padding:16px 18px;background:linear-gradient(135deg,var(--navy),var(--navy2));color:var(--white);border-bottom:1px solid rgba(201,168,76,.2)}
.bot-title{font-weight:700;font-size:15px;letter-spacing:.2px;font-family:var(--fd)}
.bot-sub{margin-top:2px;font-size:11.5px;opacity:.75;font-family:var(--fb);font-weight:400}
.bot-close{border:none;background:rgba(255,255,255,.1);color:rgba(255,255,255,.8);font-size:18px;cursor:pointer;width:28px;height:28px;border-radius:50%;display:flex;align-items:center;justify-content:center;transition:background .18s}
.bot-close:hover{background:rgba(255,255,255,.2);color:var(--white)}
.bot-tb{display:flex;align-items:center;gap:8px;padding:10px 12px;border-bottom:1px solid rgba(0,0,0,.06);background:#fafafa}
.bot-tb select{border:1px solid var(--line);border-radius:var(--r2);background:var(--white);padding:7px 10px;font-size:12.5px;font-family:var(--fb);color:var(--navy);outline:none;cursor:pointer}
.bot-tb button{border:1px solid var(--line);border-radius:var(--r2);background:var(--white);padding:7px 12px;font-size:12.5px;font-family:var(--fb);cursor:pointer;color:var(--navy);transition:background .18s}
.bot-tb button:hover{background:var(--cream)}
.bot-tb button:disabled{opacity:.55;cursor:not-allowed}
.bot-status{margin-left:auto;color:var(--muted);font-size:11px;white-space:nowrap}
.bot-msgs{flex:1;overflow-y:auto;padding:16px 14px;background:#f7f8fa;display:flex;flex-direction:column;gap:12px}
.bmsg{display:flex}
.bmsg.user{justify-content:flex-end}
.bbub{max-width:88%;padding:12px 14px;border-radius:10px;font-size:14px;line-height:1.6;word-break:break-word}
.bmsg.bot .bbub{background:var(--white);border:1px solid rgba(0,0,0,.08);color:var(--text);box-shadow:0 1px 4px rgba(0,0,0,.06)}
.bmsg.user .bbub{background:var(--navy);color:var(--white)}
.bbub p{margin:0 0 6px 0}
.bbub p:last-child{margin-bottom:0}
.bmeta{margin-top:6px;color:var(--muted);font-size:11px}
.bot-ft{padding:12px;border-top:1px solid rgba(0,0,0,.07);background:var(--white)}
.bot-ir{display:flex;gap:8px}
.bot-inp{flex:1;border:1px solid var(--line);border-radius:var(--r2);padding:11px 14px;font-size:14px;outline:none;font-family:var(--fb);transition:border-color .18s;background:var(--cream);color:var(--text)}
.bot-inp:focus{border-color:var(--gold);background:var(--white)}
.bot-inp:disabled{opacity:.6}
.bot-send{border:none;border-radius:var(--r2);background:linear-gradient(135deg,var(--navy),var(--navy2));color:var(--goldl);font-weight:700;padding:0 18px;cursor:pointer;font-family:var(--fb);font-size:13px;transition:opacity .18s}
.bot-send:hover{opacity:.88}
.bot-send:disabled{opacity:.5;cursor:not-allowed}
.bot-note{margin-top:8px;color:var(--muted);font-size:11px;line-height:1.5}

/* RESPONSIVE */
@media(max-width:1180px){
  .hero-grid,.platform-creator-grid{grid-template-columns:1fr}
  .footer-top{grid-template-columns:1fr 1fr 1fr}
  .pub-grid,.pricing-grid,.g4{grid-template-columns:repeat(2,1fr)}
  .matrix-grid{grid-template-columns:repeat(2,1fr)}
}
@media(max-width:860px){
  .meetings-grid{grid-template-columns:1fr!important}

  .nav{flex-wrap:wrap}
  .nav-center{order:3;width:100%;overflow-x:auto}
  .site-nav ul{flex-wrap:nowrap;padding-bottom:4px}
  .menu-toggle{display:inline-flex}
  .nav-center{display:none}
  .nav-center.open{display:flex}
  .g2,.g3{grid-template-columns:1fr}
  .hub-grid{grid-template-columns:1fr}
  .cta-band,.matrix-band{padding:36px 28px}
}
@media(max-width:640px){
  .hero{padding:64px 0 56px}
  .hero h2{font-size:36px}
  .hero-stats{grid-template-columns:repeat(2,auto);gap:24px}
  .pub-grid,.pricing-grid,.g4{grid-template-columns:1fr}
  .bot-wrap{right:16px;bottom:16px}
  .bot-panel{width:calc(100vw - 32px);height:75vh}
  .footer-top{grid-template-columns:1fr 1fr}
  .matrix-grid{grid-template-columns:1fr 1fr}
}
@media(max-width:420px){
  .footer-top{grid-template-columns:1fr}
  .hero-stats{grid-template-columns:1fr 1fr}
}
@media(max-width:900px){
  #symbols-lab [style*="repeat(4,1fr)"]{grid-template-columns:repeat(2,1fr)!important}
}
@media(max-width:560px){
  #symbols-lab [style*="repeat(4,1fr)"]{grid-template-columns:1fr!important}
  #symbols-lab [style*="repeat(3,1fr)"]{grid-template-columns:1fr!important}
}

/* ── JUMP MENU (spec E) ── */
.jump-menu-bar{display:flex;flex-wrap:wrap;gap:7px;padding:10px 0}
.jump-menu-bar-label{font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:.8px;color:var(--muted);align-self:center;margin-right:4px}
.jmp{display:inline-block;padding:4px 12px;border:1px solid var(--line);border-radius:20px;color:var(--text);font-size:11px;font-weight:600;text-decoration:none;background:var(--white);transition:background .18s,border-color .18s}
.jmp:hover{background:var(--cream2);border-color:var(--gold);text-decoration:none}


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



/* WPA v3 brand visibility fix */
.brand-text h1{line-height:1.08;font-size:17px}
.brand-text h1 .wpa-brand-en{display:block;font-size:.78em;color:var(--goldd);letter-spacing:.02em;margin-top:2px}
.brand-text p{max-width:360px;line-height:1.25}
@media(max-width:760px){.brand-text h1{font-size:15px}.brand-text p{font-size:10px;max-width:280px}}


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
   WPA v9 BILINGUAL BRAND VISIBILITY LOCK
   Macedonian and English names are forced onto separate lines.
   The English name can no longer overlay or visually cover the
   Macedonian name on desktop or mobile.
   ============================================================ */
.wpa-test-phase-header.wpa-bilingual-locked{
  position:relative !important;
  z-index:1002 !important;
  display:block !important;
  width:100% !important;
  overflow:visible !important;
  background:linear-gradient(135deg,#071326,#0d1f3c,#162947) !important;
  color:#f8f4ee !important;
  border-bottom:1px solid rgba(201,168,76,.45) !important;
  padding:14px 18px !important;
  text-align:center !important;
  font-family:system-ui,-apple-system,BlinkMacSystemFont,'Segoe UI',Arial,sans-serif !important;
  box-shadow:0 4px 22px rgba(0,0,0,.18) !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-header-inner{
  max-width:1120px !important;
  margin:0 auto !important;
  display:flex !important;
  flex-direction:column !important;
  align-items:center !important;
  justify-content:center !important;
  gap:5px !important;
  overflow:visible !important;
}
.wpa-test-phase-header.wpa-bilingual-locked span,
.wpa-test-phase-header.wpa-bilingual-locked div{
  position:static !important;
  transform:none !important;
  float:none !important;
  clear:both !important;
  max-width:100% !important;
  overflow:visible !important;
  white-space:normal !important;
  text-overflow:clip !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-brand-lines,
.wpa-test-phase-header.wpa-bilingual-locked .wpa-institute-lines,
.wpa-test-phase-header.wpa-bilingual-locked .wpa-status-line{
  display:flex !important;
  flex-direction:column !important;
  align-items:center !important;
  justify-content:center !important;
  gap:2px !important;
  width:100% !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-name-mk{
  display:block !important;
  color:#f5e6b8 !important;
  font-size:15px !important;
  font-weight:950 !important;
  letter-spacing:.105em !important;
  text-transform:uppercase !important;
  line-height:1.28 !important;
  z-index:2 !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-name-en{
  display:block !important;
  color:#e8d49a !important;
  font-size:12px !important;
  font-weight:850 !important;
  letter-spacing:.12em !important;
  text-transform:uppercase !important;
  line-height:1.28 !important;
  margin-top:1px !important;
  z-index:1 !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-inst-mk{
  display:block !important;
  color:rgba(248,244,238,.9) !important;
  font-size:12px !important;
  font-weight:750 !important;
  line-height:1.42 !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-inst-en{
  display:block !important;
  color:rgba(248,244,238,.72) !important;
  font-size:11.2px !important;
  font-style:italic !important;
  line-height:1.42 !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-platform-line{
  display:block !important;
  color:rgba(248,244,238,.78) !important;
  font-size:11.4px !important;
  line-height:1.45 !important;
  margin-top:2px !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-status-line{
  margin-top:5px !important;
  padding:7px 14px !important;
  border:1px solid rgba(232,212,154,.42) !important;
  background:rgba(201,168,76,.10) !important;
  border-radius:999px !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-status-mk{
  display:block !important;
  color:#e8d49a !important;
  font-size:14px !important;
  font-weight:950 !important;
  letter-spacing:.08em !important;
  text-transform:uppercase !important;
  line-height:1.35 !important;
}
.wpa-test-phase-header.wpa-bilingual-locked .wpa-status-en{
  display:block !important;
  color:#f5e6b8 !important;
  font-size:11.5px !important;
  font-weight:850 !important;
  letter-spacing:.075em !important;
  text-transform:uppercase !important;
  line-height:1.35 !important;
}
.brand-text h1,
.brand-name,
.topbar-brand{
  white-space:normal !important;
  overflow:visible !important;
  text-overflow:clip !important;
}
.brand-text h1 .wpa-brand-mk,
.brand-text h1 .wpa-brand-en,
.brand-name .wpa-brand-mk,
.brand-name .wpa-brand-en{
  display:block !important;
  white-space:normal !important;
  overflow:visible !important;
  line-height:1.12 !important;
}
.brand-text h1 .wpa-brand-mk,
.brand-name .wpa-brand-mk{color:var(--cream,#fbf8ee) !important;font-weight:800 !important;}
.brand-text h1 .wpa-brand-en,
.brand-name .wpa-brand-en{color:var(--gold-soft,#e3c878) !important;font-size:.82em !important;margin-top:2px !important;}
@media(max-width:640px){
  .wpa-test-phase-header.wpa-bilingual-locked{padding:11px 10px !important;}
  .wpa-test-phase-header.wpa-bilingual-locked .wpa-name-mk{font-size:12px !important;letter-spacing:.055em !important;}
  .wpa-test-phase-header.wpa-bilingual-locked .wpa-name-en{font-size:10px !important;letter-spacing:.065em !important;}
  .wpa-test-phase-header.wpa-bilingual-locked .wpa-inst-mk,
  .wpa-test-phase-header.wpa-bilingual-locked .wpa-inst-en{font-size:10px !important;}
  .wpa-test-phase-header.wpa-bilingual-locked .wpa-status-mk{font-size:11px !important;letter-spacing:.04em !important;}
  .wpa-test-phase-header.wpa-bilingual-locked .wpa-status-en{font-size:9.5px !important;letter-spacing:.04em !important;}
}



/* ============================================================
   WPA BILINGUAL NO-OVERLAP LOCK v10
   Purpose: Macedonian and English names are never rendered in the same line.
   ============================================================ */
.wpa-test-phase-header.wpa-bilingual-no-overlap-v10{
  display:block !important;
  width:100% !important;
  height:auto !important;
  min-height:0 !important;
  overflow:visible !important;
  position:relative !important;
  z-index:1005 !important;
  padding:16px 16px 15px !important;
  background:linear-gradient(135deg,#071326,#0d1f3c,#162947) !important;
  color:#f8f4ee !important;
  text-align:center !important;
  border-bottom:1px solid rgba(201,168,76,.45) !important;
  box-shadow:0 4px 22px rgba(0,0,0,.18) !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-header-inner-v10,
.wpa-bilingual-no-overlap-v10 .wpa-brand-lines-v10,
.wpa-bilingual-no-overlap-v10 .wpa-institute-lines-v10,
.wpa-bilingual-no-overlap-v10 .wpa-platform-lines-v10,
.wpa-bilingual-no-overlap-v10 .wpa-status-line-v10{
  display:flex !important;
  flex-direction:column !important;
  align-items:center !important;
  justify-content:flex-start !important;
  width:100% !important;
  max-width:1180px !important;
  margin-left:auto !important;
  margin-right:auto !important;
  height:auto !important;
  min-height:0 !important;
  overflow:visible !important;
  position:static !important;
  transform:none !important;
  white-space:normal !important;
  word-break:normal !important;
  overflow-wrap:anywhere !important;
  clear:both !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-brand-lines-v10{gap:3px !important;margin:0 0 9px !important;}
.wpa-bilingual-no-overlap-v10 .wpa-institute-lines-v10{gap:3px !important;margin:0 0 7px !important;}
.wpa-bilingual-no-overlap-v10 .wpa-platform-lines-v10{gap:2px !important;margin:0 0 9px !important;}
.wpa-bilingual-no-overlap-v10 .wpa-status-line-v10{
  gap:3px !important;
  margin-top:2px !important;
  padding:8px 14px !important;
  border:1px solid rgba(232,212,154,.42) !important;
  border-radius:999px !important;
  background:rgba(201,168,76,.10) !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-row-mk,
.wpa-bilingual-no-overlap-v10 .wpa-row-en,
.brand-text h1 .wpa-brand-mk,
.brand-text h1 .wpa-brand-en,
.brand-name .wpa-brand-mk,
.brand-name .wpa-brand-en,
.wpa-stack-brand .wpa-brand-mk,
.wpa-stack-brand .wpa-brand-en,
.wpa-stack-institute .wpa-inst-mk,
.wpa-stack-institute .wpa-inst-en{
  display:block !important;
  width:100% !important;
  max-width:100% !important;
  height:auto !important;
  min-height:0 !important;
  clear:both !important;
  float:none !important;
  position:static !important;
  transform:none !important;
  white-space:normal !important;
  overflow:visible !important;
  text-align:center !important;
  text-decoration:none !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-name-mk{
  color:#f5e6b8 !important;
  font-weight:950 !important;
  font-size:clamp(15px,2.2vw,22px) !important;
  line-height:1.35 !important;
  letter-spacing:.08em !important;
  text-transform:uppercase !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-name-en{
  color:#e8d49a !important;
  font-weight:800 !important;
  font-size:clamp(11px,1.45vw,14px) !important;
  line-height:1.45 !important;
  letter-spacing:.09em !important;
  text-transform:uppercase !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-inst-mk{
  color:rgba(248,244,238,.92) !important;
  font-weight:750 !important;
  font-size:clamp(11.5px,1.55vw,14px) !important;
  line-height:1.45 !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-inst-en{
  color:rgba(248,244,238,.76) !important;
  font-style:italic !important;
  font-size:clamp(10.5px,1.35vw,12.5px) !important;
  line-height:1.45 !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-platform-lines-v10 .wpa-row-mk,
.wpa-bilingual-no-overlap-v10 .wpa-platform-lines-v10 .wpa-row-en{
  color:rgba(248,244,238,.75) !important;
  font-size:clamp(10.5px,1.25vw,12px) !important;
  line-height:1.45 !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-status-mk{
  color:#f5e6b8 !important;
  font-weight:950 !important;
  font-size:clamp(12px,1.75vw,16px) !important;
  line-height:1.45 !important;
  letter-spacing:.07em !important;
  text-transform:uppercase !important;
}
.wpa-bilingual-no-overlap-v10 .wpa-status-en{
  color:#e8d49a !important;
  font-weight:850 !important;
  font-size:clamp(9.5px,1.2vw,12px) !important;
  line-height:1.45 !important;
  letter-spacing:.065em !important;
  text-transform:uppercase !important;
}
.brand,
.nav .brand{
  align-items:flex-start !important;
  height:auto !important;
  min-height:0 !important;
  overflow:visible !important;
}
.brand-text,
.brand-name{
  display:flex !important;
  flex-direction:column !important;
  align-items:flex-start !important;
  justify-content:flex-start !important;
  gap:2px !important;
  height:auto !important;
  min-height:0 !important;
  max-width:min(520px,70vw) !important;
  overflow:visible !important;
  white-space:normal !important;
}
.brand-text h1{
  display:flex !important;
  flex-direction:column !important;
  align-items:flex-start !important;
  gap:2px !important;
  line-height:1.25 !important;
  height:auto !important;
  min-height:0 !important;
  overflow:visible !important;
  white-space:normal !important;
}
.brand-text h1 .wpa-brand-mk,
.brand-name .wpa-brand-mk,
.wpa-stack-brand .wpa-brand-mk{
  color:var(--cream,#fbf8ee) !important;
  font-weight:850 !important;
  font-size:clamp(15px,1.65vw,21px) !important;
  line-height:1.25 !important;
  text-align:left !important;
}
.brand-text h1 .wpa-brand-en,
.brand-name .wpa-brand-en,
.wpa-stack-brand .wpa-brand-en{
  color:var(--gold-soft,#e3c878) !important;
  font-weight:700 !important;
  font-size:clamp(11px,1.15vw,15px) !important;
  line-height:1.25 !important;
  margin-top:2px !important;
  text-align:left !important;
}
.wpa-stack-brand,
.wpa-stack-institute{
  display:flex !important;
  flex-direction:column !important;
  align-items:flex-start !important;
  gap:2px !important;
  line-height:1.25 !important;
}
.wpa-stack-brand .wpa-brand-mk,
.wpa-stack-brand .wpa-brand-en,
.wpa-stack-institute .wpa-inst-mk,
.wpa-stack-institute .wpa-inst-en{
  text-align:left !important;
}
.announce strong.wpa-stack-brand,
.topbar .wpa-stack-institute,
.topbar-brand.wpa-stack-brand{
  display:flex !important;
  flex-direction:column !important;
  align-items:flex-start !important;
  gap:2px !important;
  line-height:1.28 !important;
  white-space:normal !important;
  height:auto !important;
  overflow:visible !important;
}
.topbar-brand.wpa-stack-brand{align-items:flex-end !important;}
@media(max-width:760px){
  .brand-text,.brand-name{max-width:calc(100vw - 120px) !important;}
  .brand-text h1 .wpa-brand-mk,.brand-name .wpa-brand-mk{font-size:14px !important;}
  .brand-text h1 .wpa-brand-en,.brand-name .wpa-brand-en{font-size:11px !important;}
  .announce strong.wpa-stack-brand,.topbar .wpa-stack-institute,.topbar-brand.wpa-stack-brand{align-items:center !important;text-align:center !important;width:100% !important;}
}


/* ============================================================
   WPA v11 HIGH-CONTRAST BILINGUAL VISIBILITY FIX
   Macedonian name is intentionally gold-background / navy-text.
   English name is secondary, smaller and visually separated.
   ============================================================ */
.wpa-test-phase-header{
  background:linear-gradient(135deg,#06101f,#0d1f3c,#142642) !important;
  color:#f8f4ee !important;
  border-bottom:2px solid rgba(232,212,154,.70) !important;
  padding:14px 16px 15px !important;
  text-align:center !important;
  overflow:visible !important;
}
.wpa-test-phase-header strong{
  display:block !important;
  margin:0 auto 8px !important;
  color:inherit !important;
  line-height:1.25 !important;
}
.wpa-test-phase-header .wpa-name-mk{
  display:inline-block !important;
  color:#071326 !important;
  background:#e8d49a !important;
  border:1px solid rgba(255,255,255,.32) !important;
  border-radius:999px !important;
  padding:5px 14px !important;
  font-size:14.5px !important;
  font-weight:950 !important;
  letter-spacing:.08em !important;
  text-transform:uppercase !important;
  line-height:1.25 !important;
  box-shadow:0 3px 14px rgba(0,0,0,.22) !important;
  white-space:normal !important;
  max-width:100% !important;
}
.wpa-test-phase-header .wpa-name-en{
  display:block !important;
  color:#f8f4ee !important;
  background:transparent !important;
  margin-top:6px !important;
  font-size:11.2px !important;
  font-weight:800 !important;
  letter-spacing:.11em !important;
  text-transform:uppercase !important;
  line-height:1.3 !important;
  opacity:.88 !important;
  white-space:normal !important;
}
.wpa-test-phase-header .wpa-inst-mk{
  display:block !important;
  color:#ffffff !important;
  font-size:12.2px !important;
  font-weight:850 !important;
  line-height:1.45 !important;
  margin-top:7px !important;
  opacity:.98 !important;
  white-space:normal !important;
}
.wpa-test-phase-header .wpa-inst-en{
  display:block !important;
  color:#e8d49a !important;
  font-size:10.8px !important;
  font-style:italic !important;
  font-weight:650 !important;
  line-height:1.45 !important;
  margin-top:2px !important;
  opacity:.92 !important;
  white-space:normal !important;
}
.wpa-test-phase-header .wpa-platform-line{
  display:block !important;
  color:rgba(248,244,238,.78) !important;
  font-size:10.8px !important;
  line-height:1.45 !important;
  margin-top:7px !important;
  white-space:normal !important;
}
.wpa-test-phase-header .wpa-status-line{
  display:inline-block !important;
  margin:9px auto 0 !important;
  padding:7px 14px !important;
  border:1px solid rgba(232,212,154,.50) !important;
  border-radius:999px !important;
  background:rgba(201,168,76,.12) !important;
  max-width:100% !important;
}
.wpa-test-phase-header .wpa-status-mk{
  display:block !important;
  color:#e8d49a !important;
  font-size:13.2px !important;
  font-weight:950 !important;
  letter-spacing:.08em !important;
  text-transform:uppercase !important;
  line-height:1.3 !important;
}
.wpa-test-phase-header .wpa-status-en{
  display:block !important;
  color:#ffffff !important;
  font-size:10.5px !important;
  font-weight:800 !important;
  letter-spacing:.075em !important;
  text-transform:uppercase !important;
  line-height:1.3 !important;
  margin-top:2px !important;
  opacity:.82 !important;
}

/* Header/logo brand: Macedonian primary, English secondary */
.brand-name .wpa-brand-mk,
.brand-text .wpa-brand-mk,
.topbar-brand .wpa-brand-mk{
  display:block !important;
  color:#e8d49a !important;
  font-weight:950 !important;
  line-height:1.12 !important;
  white-space:normal !important;
}
.brand-name .wpa-brand-en,
.brand-text .wpa-brand-en,
.topbar-brand .wpa-brand-en{
  display:block !important;
  color:#ffffff !important;
  font-weight:750 !important;
  line-height:1.12 !important;
  opacity:.84 !important;
  margin-top:2px !important;
  white-space:normal !important;
}
.topbar-brand{
  display:inline-block !important;
  white-space:normal !important;
  line-height:1.25 !important;
  text-align:right !important;
}

@media(max-width:640px){
  .wpa-test-phase-header{padding:12px 10px 13px !important}
  .wpa-test-phase-header .wpa-name-mk{
    font-size:11.8px !important;
    letter-spacing:.045em !important;
    padding:5px 10px !important;
    border-radius:14px !important;
  }
  .wpa-test-phase-header .wpa-name-en{
    font-size:9.8px !important;
    letter-spacing:.055em !important;
  }
  .wpa-test-phase-header .wpa-inst-mk{
    font-size:10.6px !important;
  }
  .wpa-test-phase-header .wpa-inst-en,
  .wpa-test-phase-header .wpa-platform-line{
    font-size:9.6px !important;
  }
  .wpa-test-phase-header .wpa-status-mk{
    font-size:10.8px !important;
    letter-spacing:.045em !important;
  }
  .wpa-test-phase-header .wpa-status-en{
    font-size:9.2px !important;
    letter-spacing:.045em !important;
  }
  .topbar-brand{text-align:left !important}
}


/* ============================================================
   WPA v12 HEADER + NAVIGATION VISIBILITY FIX
   Fixes the exact header/menu area where white letters were hard to see.
   Makes the main WPA header dark, separates MK/EN brand lines, and
   gives menu items visible gold/cream surfaces instead of white-on-light.
   ============================================================ */

/* Main dark header zones */
.header,
.site-header,
.main-header,
.wpa-header,
.nav-wrap,
nav,
.topbar,
.bib-hero,
.bib-footer{
  background-color:#071326 !important;
}

/* Brand/logo block: readable on every page */
.brand,
.logo,
.site-logo,
.brand-text,
.topbar-brand{
  color:#f8f4ee !important;
  text-shadow:none !important;
  overflow:visible !important;
  white-space:normal !important;
}
.brand-mark{
  color:#071326 !important;
  background:#e8d49a !important;
  border-color:#e8d49a !important;
  font-weight:950 !important;
}
.brand-name,
.brand-name *,
.site-title,
.site-title *,
.logo-text,
.logo-text *{
  color:#f8f4ee !important;
  text-shadow:none !important;
}

/* Macedonian brand must be visibly primary */
.wpa-brand-mk,
.brand-name .wpa-brand-mk,
.brand-text .wpa-brand-mk,
.topbar-brand .wpa-brand-mk,
.site-title .wpa-brand-mk{
  display:block !important;
  color:#071326 !important;
  background:#e8d49a !important;
  border-radius:999px !important;
  padding:4px 10px !important;
  font-weight:950 !important;
  line-height:1.22 !important;
  letter-spacing:.02em !important;
  white-space:normal !important;
  max-width:100% !important;
}

/* English brand is visible, but secondary */
.wpa-brand-en,
.brand-name .wpa-brand-en,
.brand-text .wpa-brand-en,
.topbar-brand .wpa-brand-en,
.site-title .wpa-brand-en{
  display:block !important;
  color:#f8f4ee !important;
  background:transparent !important;
  margin-top:4px !important;
  font-weight:750 !important;
  line-height:1.22 !important;
  opacity:.90 !important;
  white-space:normal !important;
  max-width:100% !important;
}

/* Navigation links: no more white-on-light. */
.nav-links,
.menu,
.menu-links,
.nav-menu,
.main-menu,
.navbar-nav{
  background:#071326 !important;
  color:#f8f4ee !important;
}
.nav-links a,
.menu a,
.menu-links a,
.nav-menu a,
.main-menu a,
.navbar-nav a,
nav a:not(.brand):not(.back-link):not(.btn){
  color:#071326 !important;
  background:#f8f4ee !important;
  border:1px solid rgba(232,212,154,.55) !important;
  border-radius:999px !important;
  padding:7px 12px !important;
  font-weight:850 !important;
  text-shadow:none !important;
  box-shadow:0 2px 10px rgba(0,0,0,.12) !important;
}
.nav-links a:hover,
.menu a:hover,
.menu-links a:hover,
.nav-menu a:hover,
.main-menu a:hover,
.navbar-nav a:hover,
nav a:not(.brand):not(.back-link):not(.btn):hover{
  color:#071326 !important;
  background:#e8d49a !important;
  border-color:#e8d49a !important;
}

/* Mobile opened menu: dark container, light/gold pills */
body.wpa-menu-open .wpa-mobile-nav-target,
body.wpa-mobile-ready.wpa-menu-open .wpa-mobile-nav-target{
  background:#071326 !important;
  color:#f8f4ee !important;
  border:2px solid rgba(232,212,154,.70) !important;
  box-shadow:0 22px 60px rgba(0,0,0,.55) !important;
}
body.wpa-mobile-ready .wpa-mobile-nav-target a,
body.wpa-mobile-ready .wpa-mobile-nav-target button,
body.wpa-menu-open .wpa-mobile-nav-target a,
body.wpa-menu-open .wpa-mobile-nav-target button{
  color:#071326 !important;
  background:#f8f4ee !important;
  border:1px solid rgba(232,212,154,.65) !important;
  text-shadow:none !important;
  font-weight:900 !important;
}
body.wpa-mobile-ready .wpa-mobile-nav-target a:hover,
body.wpa-mobile-ready .wpa-mobile-nav-target button:hover,
body.wpa-menu-open .wpa-mobile-nav-target a:hover,
body.wpa-menu-open .wpa-mobile-nav-target button:hover{
  color:#071326 !important;
  background:#e8d49a !important;
  border-color:#e8d49a !important;
}

/* Language label/select area */
label,
.lang-label,
.language-label{
  color:#e8d49a !important;
}
select,
#langSelect,
#instLangSelect{
  color:#071326 !important;
  background:#f8f4ee !important;
  border:1px solid #e8d49a !important;
  font-weight:800 !important;
}

/* Top test header remains strong and readable */
.wpa-test-phase-header .wpa-name-mk{
  color:#071326 !important;
  background:#e8d49a !important;
}
.wpa-test-phase-header .wpa-name-en{
  color:#f8f4ee !important;
}

/* On mobile, stack everything clearly */
@media(max-width:860px){
  nav,
  .nav-wrap nav,
  .header,
  .site-header,
  .main-header{
    background:#071326 !important;
    color:#f8f4ee !important;
  }
  .brand,
  .logo,
  .site-logo{
    width:100% !important;
    align-items:flex-start !important;
  }
  .brand-text,
  .logo-text,
  .site-title{
    width:100% !important;
    color:#f8f4ee !important;
  }
  .nav-links a,
  .menu a,
  .menu-links a,
  .nav-menu a,
  .main-menu a,
  .navbar-nav a,
  nav a:not(.brand):not(.back-link):not(.btn){
    display:block !important;
    width:100% !important;
    margin:4px 0 !important;
    text-align:left !important;
    color:#071326 !important;
    background:#f8f4ee !important;
  }
  .wpa-brand-mk,
  .brand-name .wpa-brand-mk,
  .brand-text .wpa-brand-mk{
    display:inline-block !important;
    font-size:13px !important;
    letter-spacing:.01em !important;
    border-radius:14px !important;
  }
  .wpa-brand-en,
  .brand-name .wpa-brand-en,
  .brand-text .wpa-brand-en{
    font-size:11px !important;
  }
}


/* ============================================================
   WPA v13 — FINAL OVERRIDE: ACTUAL CLASS TARGETS
   Patches index.html: bare <header>, .site-nav a, .brand-text
   ============================================================ */

/* 1. Make the sticky header dark navy */
header:not(.hero):not(.bib-hero) {
  background: #071326 !important;
  border-bottom: 2px solid rgba(232,212,154,.60) !important;
  box-shadow: 0 2px 18px rgba(0,0,0,.32) !important;
  backdrop-filter: none !important;
}

/* 2. Brand text on dark header — cream/gold */
header:not(.hero) .brand-text h1,
header:not(.hero) .brand-text p {
  color: #f8f4ee !important;
  text-shadow: none !important;
}

/* 3. MK brand: gold pill, navy text — primary */
header:not(.hero) .brand-text h1 .wpa-brand-mk {
  display: block !important;
  color: #071326 !important;
  background: #e8d49a !important;
  border-radius: 999px !important;
  padding: 3px 10px !important;
  font-size: clamp(13px,1.5vw,18px) !important;
  font-weight: 900 !important;
  letter-spacing: .02em !important;
  line-height: 1.3 !important;
  white-space: normal !important;
  width: fit-content !important;
  max-width: 100% !important;
}

/* 4. EN brand: cream, smaller, secondary */
header:not(.hero) .brand-text h1 .wpa-brand-en {
  display: block !important;
  color: #e8d49a !important;
  background: transparent !important;
  font-size: clamp(10px,1.1vw,13px) !important;
  font-weight: 600 !important;
  letter-spacing: .04em !important;
  line-height: 1.3 !important;
  margin-top: 4px !important;
  opacity: .90 !important;
  padding: 0 !important;
  border-radius: 0 !important;
}

/* 5. Brand subtitle / institute line on header */
header:not(.hero) .brand-text p {
  color: rgba(248,244,238,.75) !important;
  font-size: 10.5px !important;
  line-height: 1.35 !important;
  margin-top: 3px !important;
}

/* 6. Nav links: navy text on cream pills */
header:not(.hero) .site-nav a {
  color: #071326 !important;
  background: rgba(248,244,238,.92) !important;
  border: 1px solid rgba(232,212,154,.50) !important;
  border-radius: 999px !important;
  padding: 5px 11px !important;
  font-weight: 700 !important;
  font-size: 11.5px !important;
  text-shadow: none !important;
  box-shadow: 0 1px 6px rgba(0,0,0,.15) !important;
  transition: background .16s, color .16s !important;
}
header:not(.hero) .site-nav a:hover {
  background: #e8d49a !important;
  color: #071326 !important;
  border-color: #e8d49a !important;
}

/* 7. Menu toggle button on dark header */
header:not(.hero) .menu-toggle {
  background: rgba(248,244,238,.92) !important;
  color: #071326 !important;
  border-color: rgba(232,212,154,.60) !important;
  font-weight: 800 !important;
}

/* 8. Mobile: opened nav panel dark */
header:not(.hero) .nav-center.open {
  background: #071326 !important;
  border-top: 2px solid rgba(232,212,154,.60) !important;
  padding: 10px 0 12px !important;
}

/* 9. Lang selector on dark header */
header:not(.hero) .lang-sw {
  background: rgba(248,244,238,.10) !important;
  border-color: rgba(232,212,154,.55) !important;
}
header:not(.hero) .lang-sw label {
  color: #e8d49a !important;
}
header:not(.hero) .lang-sw select {
  color: #f8f4ee !important;
  background: transparent !important;
}

/* 10. Brand logo container on dark header */
header:not(.hero) .brand-logo {
  background: rgba(232,212,154,.18) !important;
  border: 1px solid rgba(232,212,154,.35) !important;
}

/* Mobile adjustments */
@media(max-width:860px){
  header:not(.hero):not(.bib-hero) {
    background: #071326 !important;
  }
  header:not(.hero) .brand-text h1 .wpa-brand-mk {
    font-size: 13px !important;
    padding: 2px 8px !important;
  }
  header:not(.hero) .brand-text h1 .wpa-brand-en {
    font-size: 10px !important;
  }
  header:not(.hero) .site-nav a {
    font-size: 11px !important;
    padding: 5px 9px !important;
  }
}



/* ============================================================
   WPA v13 ELEGANT HEADER + NAV + BUTTONS
   Purpose: remove the "kitsch" pill-button look while keeping
   Macedonian / English header text readable and dignified.
   ============================================================ */

/* Main header/nav surface: dark, calm, institutional */
.header,
.site-header,
.main-header,
.wpa-header,
.nav-wrap,
.site-nav,
.navbar,
.topbar{
  background:#071326 !important;
  color:#f8f4ee !important;
  border-bottom:1px solid rgba(201,168,76,.34) !important;
  box-shadow:0 6px 22px rgba(7,19,38,.18) !important;
}

/* Brand area: no flashy badges; MK primary, EN secondary */
.brand,
.logo,
.site-logo,
.brand-text,
.topbar-brand{
  color:#f8f4ee !important;
  text-shadow:none !important;
  overflow:visible !important;
  white-space:normal !important;
}

.brand-mark,
.brand-logo{
  background:#071326 !important;
  border:1px solid rgba(201,168,76,.70) !important;
  box-shadow:none !important;
}

.brand-mark,
.brand-logo,
.brand-mark *,
.brand-logo *{
  color:#e8d49a !important;
}

/* Macedonian brand: strong gold text, not a large pill */
.wpa-brand-mk,
.brand-name .wpa-brand-mk,
.brand-text .wpa-brand-mk,
.topbar-brand .wpa-brand-mk,
.site-title .wpa-brand-mk,
.logo-text .wpa-brand-mk{
  display:block !important;
  color:#e8d49a !important;
  background:transparent !important;
  border:none !important;
  border-radius:0 !important;
  padding:0 !important;
  font-family:inherit !important;
  font-weight:850 !important;
  letter-spacing:.015em !important;
  line-height:1.16 !important;
  white-space:normal !important;
  max-width:100% !important;
  text-shadow:none !important;
}

/* English brand: smaller and calmer */
.wpa-brand-en,
.brand-name .wpa-brand-en,
.brand-text .wpa-brand-en,
.topbar-brand .wpa-brand-en,
.site-title .wpa-brand-en,
.logo-text .wpa-brand-en{
  display:block !important;
  color:rgba(248,244,238,.88) !important;
  background:transparent !important;
  border:none !important;
  padding:0 !important;
  margin-top:3px !important;
  font-weight:600 !important;
  letter-spacing:.025em !important;
  line-height:1.14 !important;
  white-space:normal !important;
  max-width:100% !important;
  text-shadow:none !important;
}

/* Header notice remains clear, but less flashy */
.wpa-test-phase-header{
  background:linear-gradient(135deg,#06101f,#0d1f3c,#142642) !important;
  color:#f8f4ee !important;
  border-bottom:1px solid rgba(201,168,76,.42) !important;
  padding:12px 16px 13px !important;
  text-align:center !important;
  box-shadow:0 4px 18px rgba(0,0,0,.18) !important;
}
.wpa-test-phase-header .wpa-name-mk{
  display:block !important;
  color:#e8d49a !important;
  background:transparent !important;
  border:none !important;
  border-radius:0 !important;
  padding:0 !important;
  font-size:13.5px !important;
  font-weight:900 !important;
  letter-spacing:.075em !important;
  text-transform:uppercase !important;
  line-height:1.28 !important;
}
.wpa-test-phase-header .wpa-name-en{
  display:block !important;
  color:rgba(248,244,238,.86) !important;
  background:transparent !important;
  margin-top:3px !important;
  font-size:10.8px !important;
  font-weight:700 !important;
  letter-spacing:.09em !important;
  text-transform:uppercase !important;
  line-height:1.26 !important;
}
.wpa-test-phase-header .wpa-inst-mk{
  display:block !important;
  color:#f8f4ee !important;
  font-size:11.6px !important;
  font-weight:700 !important;
  line-height:1.42 !important;
  margin-top:6px !important;
}
.wpa-test-phase-header .wpa-inst-en{
  display:block !important;
  color:rgba(232,212,154,.82) !important;
  font-size:10.5px !important;
  font-style:italic !important;
  font-weight:500 !important;
  line-height:1.42 !important;
  margin-top:2px !important;
}
.wpa-test-phase-header .wpa-platform-line{
  display:block !important;
  color:rgba(248,244,238,.66) !important;
  font-size:10.4px !important;
  line-height:1.4 !important;
  margin-top:6px !important;
}
.wpa-test-phase-header .wpa-status-line{
  display:inline-block !important;
  margin:8px auto 0 !important;
  padding:5px 12px !important;
  border:1px solid rgba(201,168,76,.40) !important;
  border-radius:3px !important;
  background:rgba(201,168,76,.07) !important;
  max-width:100% !important;
}
.wpa-test-phase-header .wpa-status-mk{
  display:block !important;
  color:#e8d49a !important;
  font-size:12.2px !important;
  font-weight:850 !important;
  letter-spacing:.06em !important;
  text-transform:uppercase !important;
  line-height:1.25 !important;
}
.wpa-test-phase-header .wpa-status-en{
  display:block !important;
  color:rgba(248,244,238,.80) !important;
  font-size:9.7px !important;
  font-weight:650 !important;
  letter-spacing:.06em !important;
  text-transform:uppercase !important;
  line-height:1.25 !important;
  margin-top:2px !important;
}

/* Navigation: elegant text links, no cream pills, no heavy shadows */
.nav-links,
.site-nav ul,
.menu,
.menu-links,
.nav-menu,
.main-menu,
.navbar-nav{
  background:transparent !important;
  color:#f8f4ee !important;
  gap:4px 6px !important;
}

.nav-links a,
.site-nav a,
.menu a,
.menu-links a,
.nav-menu a,
.main-menu a,
.navbar-nav a,
nav a:not(.brand):not(.back-link):not(.btn){
  color:rgba(248,244,238,.86) !important;
  background:transparent !important;
  border:1px solid transparent !important;
  border-radius:3px !important;
  padding:6px 9px !important;
  font-weight:600 !important;
  font-size:12px !important;
  letter-spacing:.018em !important;
  text-shadow:none !important;
  box-shadow:none !important;
  text-transform:none !important;
  transition:color .18s ease, border-color .18s ease, background .18s ease !important;
}

.nav-links a:hover,
.site-nav a:hover,
.menu a:hover,
.menu-links a:hover,
.nav-menu a:hover,
.main-menu a:hover,
.navbar-nav a:hover,
nav a:not(.brand):not(.back-link):not(.btn):hover{
  color:#e8d49a !important;
  background:rgba(201,168,76,.075) !important;
  border-color:rgba(201,168,76,.34) !important;
  transform:none !important;
}

/* CTA buttons: refined rectangles, not decorative capsules */
.btn,
button,
.share-btn,
.bib-link-btn,
.topbar-icon-btn,
.jump-link,
.wpa-audio-engine-btn,
.wpa-humanism-button{
  border-radius:3px !important;
  box-shadow:none !important;
  text-shadow:none !important;
}

.btn,
.btn-primary,
.btn-gold,
.btn-navy,
.btn-outline,
.btn-ghost{
  min-height:auto !important;
  padding:11px 20px !important;
  font-size:12.4px !important;
  font-weight:750 !important;
  letter-spacing:.045em !important;
  border-radius:3px !important;
  box-shadow:none !important;
  transform:none !important;
  text-transform:uppercase !important;
}

.btn-primary,
.btn-gold{
  background:#c9a84c !important;
  color:#071326 !important;
  border:1px solid #c9a84c !important;
}

.btn-navy{
  background:#071326 !important;
  color:#f8f4ee !important;
  border:1px solid rgba(201,168,76,.45) !important;
}

.btn-outline,
.btn-ghost{
  background:transparent !important;
  color:inherit !important;
  border:1px solid rgba(201,168,76,.45) !important;
}

.btn:hover,
.btn-primary:hover,
.btn-gold:hover,
.btn-navy:hover,
.btn-outline:hover,
.btn-ghost:hover{
  box-shadow:none !important;
  transform:none !important;
  filter:none !important;
  background:#e8d49a !important;
  color:#071326 !important;
  border-color:#e8d49a !important;
}

/* Jump/share/bibliography small links: calm, readable */
.jump-link,
.share-btn,
.bib-link-btn{
  background:transparent !important;
  color:inherit !important;
  border:1px solid rgba(201,168,76,.36) !important;
  padding:5px 10px !important;
  border-radius:3px !important;
}
.jump-link:hover,
.share-btn:hover,
.bib-link-btn:hover{
  background:rgba(201,168,76,.09) !important;
  color:#c9a84c !important;
  border-color:rgba(201,168,76,.62) !important;
}

/* Mobile menu: dark panel with refined links */
body.wpa-mobile-ready .wpa-mobile-nav-target,
body.wpa-mobile-ready.wpa-menu-open .wpa-mobile-nav-target,
body.wpa-menu-open .wpa-mobile-nav-target{
  background:#071326 !important;
  color:#f8f4ee !important;
  border:1px solid rgba(201,168,76,.45) !important;
  border-radius:8px !important;
  box-shadow:0 18px 46px rgba(0,0,0,.45) !important;
}
body.wpa-mobile-ready .wpa-mobile-nav-target a,
body.wpa-mobile-ready .wpa-mobile-nav-target button,
body.wpa-menu-open .wpa-mobile-nav-target a,
body.wpa-menu-open .wpa-mobile-nav-target button{
  color:rgba(248,244,238,.90) !important;
  background:transparent !important;
  border:1px solid rgba(201,168,76,.18) !important;
  border-radius:4px !important;
  box-shadow:none !important;
  font-weight:700 !important;
}
body.wpa-mobile-ready .wpa-mobile-nav-target a:hover,
body.wpa-mobile-ready .wpa-mobile-nav-target button:hover,
body.wpa-menu-open .wpa-mobile-nav-target a:hover,
body.wpa-menu-open .wpa-mobile-nav-target button:hover{
  color:#e8d49a !important;
  background:rgba(201,168,76,.08) !important;
  border-color:rgba(201,168,76,.42) !important;
}

.menu-toggle,
.wpa-mobile-menu-button{
  background:#071326 !important;
  color:#e8d49a !important;
  border:1px solid rgba(201,168,76,.55) !important;
  border-radius:3px !important;
  box-shadow:none !important;
}

/* Language selector */
.lang-sw,
select,
#langSelect,
#instLangSelect{
  background:#071326 !important;
  color:#e8d49a !important;
  border:1px solid rgba(201,168,76,.42) !important;
  box-shadow:none !important;
  border-radius:3px !important;
}
.lang-sw label,
label,
.lang-label,
.language-label{
  color:#e8d49a !important;
}

/* Mobile tuning */
@media(max-width:860px){
  .brand,
  .logo,
  .site-logo{
    width:100% !important;
    align-items:flex-start !important;
  }
  .nav-links a,
  .site-nav a,
  .menu a,
  .menu-links a,
  .nav-menu a,
  .main-menu a,
  .navbar-nav a,
  nav a:not(.brand):not(.back-link):not(.btn){
    width:auto !important;
    display:block !important;
    margin:2px 0 !important;
    padding:8px 10px !important;
  }
}

@media(max-width:640px){
  .wpa-test-phase-header{padding:11px 10px 12px !important}
  .wpa-test-phase-header .wpa-name-mk{font-size:11.6px !important;letter-spacing:.045em !important}
  .wpa-test-phase-header .wpa-name-en{font-size:9.4px !important;letter-spacing:.055em !important}
  .wpa-test-phase-header .wpa-inst-mk{font-size:10.4px !important}
  .wpa-test-phase-header .wpa-inst-en,
  .wpa-test-phase-header .wpa-platform-line{font-size:9.3px !important}
  .wpa-test-phase-header .wpa-status-mk{font-size:10.4px !important;letter-spacing:.04em !important}
  .wpa-test-phase-header .wpa-status-en{font-size:8.9px !important;letter-spacing:.04em !important}
}


/* ============================================================
   WPA PROTOCOLOMETRY BUTTON CLEAN PATCH v1.1
   Protocolometry appears only as a polished normal button.
   No top card. No floating button.
   ============================================================ */
.wpa-protocolometry-main-btn,
a.wpa-protocolometry-main-btn{
  display:inline-flex !important;
  align-items:center !important;
  justify-content:center !important;
  gap:9px !important;
  padding:13px 22px !important;
  border-radius:999px !important;
  border:1px solid rgba(232,212,154,.95) !important;
  background:linear-gradient(135deg,#c9a84c,#e8d49a) !important;
  color:#071326 !important;
  font-weight:950 !important;
  letter-spacing:.045em !important;
  text-decoration:none !important;
  text-transform:uppercase !important;
  box-shadow:0 10px 28px rgba(13,31,60,.24), inset 0 1px 0 rgba(255,255,255,.35) !important;
  transition:transform .18s ease, box-shadow .18s ease, filter .18s ease !important;
}
.wpa-protocolometry-main-btn:hover,
a.wpa-protocolometry-main-btn:hover{
  transform:translateY(-2px) !important;
  filter:saturate(1.08) !important;
  box-shadow:0 14px 38px rgba(13,31,60,.30), 0 0 0 3px rgba(201,168,76,.22) !important;
}
.wpa-protocolometry-main-btn .wpa-protocolometry-icon{
  font-size:1.12em !important;
  line-height:1 !important;
}
@media(max-width:640px){
  .wpa-protocolometry-main-btn,
  a.wpa-protocolometry-main-btn{
    width:100% !important;
    padding:12px 16px !important;
    font-size:12px !important;
  }
}

</style>

<script type="application/ld+json">{"@context":"https://schema.org","@type":"WebSite","name":"Светска академија за протокол — World Protocol Academy","alternateName":"World Protocol Academy","url":"https://worldprotocolacademy.mk/","logo":"https://worldprotocolacademy.mk/logo.png","description":"Независна дигитална образовна, истражувачка и авторска платформа во развојна, тест и пробна фаза — 2026."}</script>
<style>

/* ============================================================
   WPA INDEX v15 — MACEDONIAN BRAND RESTORE + FIELD TAGLINE FIX
   Fixes home header: Macedonian WPA name is visible in the main
   brand area and the subtitle is protocol/diplomacy/PR/security/
   communication studies, not "professional preparedness".
   ============================================================ */
[translate="no"], [data-no-i18n="true"]{unicode-bidi:isolate !important;}

/* Only one canonical test-phase header */
.wpa-test-phase-header:not(.wpa-home-fixed){display:none !important;}
.wpa-test-phase-header.wpa-home-fixed{
  display:block !important; width:100% !important; position:relative !important; z-index:1002 !important;
  background:linear-gradient(135deg,#06101f,#0d1f3c,#142642) !important;
  color:#f8f4ee !important; border-bottom:1px solid rgba(201,168,76,.46) !important;
  padding:13px 16px 14px !important; text-align:center !important;
  box-shadow:0 4px 18px rgba(0,0,0,.20) !important;
}
.wpa-test-phase-header.wpa-home-fixed span{display:block !important; white-space:normal !important;}
.wpa-test-phase-header .wpa-name-mk{color:#e8d49a !important;font-size:14px !important;font-weight:900 !important;letter-spacing:.075em !important;text-transform:uppercase !important;line-height:1.28 !important;}
.wpa-test-phase-header .wpa-name-en{color:rgba(248,244,238,.86) !important;font-size:10.8px !important;font-weight:700 !important;letter-spacing:.09em !important;text-transform:uppercase !important;line-height:1.26 !important;margin-top:2px !important;}
.wpa-test-phase-header .wpa-inst-mk{color:#fff !important;font-size:11.8px !important;font-weight:750 !important;line-height:1.42 !important;margin-top:5px !important;}
.wpa-test-phase-header .wpa-inst-en{color:rgba(232,212,154,.84) !important;font-size:10.4px !important;font-style:italic !important;line-height:1.38 !important;margin-top:1px !important;}
.wpa-test-phase-header .wpa-platform-line{margin-top:6px !important;}
.wpa-test-phase-header .wpa-platform-mk{color:rgba(248,244,238,.76) !important;font-size:10.4px !important;line-height:1.35 !important;}
.wpa-test-phase-header .wpa-platform-en{color:rgba(248,244,238,.62) !important;font-size:10.1px !important;line-height:1.35 !important;}
.wpa-test-phase-header .wpa-status-line{display:inline-block !important;margin:8px auto 0 !important;padding:5px 12px !important;border:1px solid rgba(201,168,76,.38) !important;border-radius:3px !important;background:rgba(201,168,76,.07) !important;max-width:100% !important;}
.wpa-test-phase-header .wpa-status-mk{color:#e8d49a !important;font-size:12.4px !important;font-weight:850 !important;letter-spacing:.06em !important;text-transform:uppercase !important;line-height:1.25 !important;}
.wpa-test-phase-header .wpa-status-en{color:rgba(248,244,238,.80) !important;font-size:9.8px !important;font-weight:650 !important;letter-spacing:.06em !important;text-transform:uppercase !important;line-height:1.25 !important;margin-top:2px !important;}

/* Main home header brand: Macedonian name restored and protected */
.brand-text,
.brand-text *{text-shadow:none !important;}
.brand-text .wpa-home-brand-title,
.brand-text h1{
  display:block !important; line-height:1.12 !important; margin:0 !important; color:#f8f4ee !important;
}
.brand-text .wpa-brand-mk{
  display:block !important; color:#e8d49a !important; background:transparent !important; border:none !important;
  padding:0 !important; font-weight:900 !important; font-size:18px !important; letter-spacing:.01em !important; line-height:1.12 !important;
}
.brand-text .wpa-brand-en{
  display:block !important; color:rgba(248,244,238,.88) !important; background:transparent !important; border:none !important;
  padding:0 !important; margin-top:3px !important; font-weight:650 !important; font-size:13px !important; letter-spacing:.02em !important; line-height:1.12 !important;
}
.brand-text .wpa-home-brand-sub,
.brand-text p.wpa-home-brand-sub{
  display:block !important; color:rgba(248,244,238,.74) !important; margin-top:6px !important;
  font-size:11.2px !important; font-weight:600 !important; line-height:1.30 !important; letter-spacing:.02em !important;
  max-width:390px !important;
}

/* Announce bar: stop English duplication and old founder wording */
.announce .wpa-stack-brand{display:inline-block !important;margin-right:8px !important;vertical-align:middle !important;}
.announce .wpa-stack-brand .wpa-brand-mk{display:block !important;color:#e8d49a !important;font-weight:850 !important;line-height:1.15 !important;}
.announce .wpa-stack-brand .wpa-brand-en{display:block !important;color:rgba(248,244,238,.82) !important;font-weight:600 !important;font-size:.86em !important;line-height:1.12 !important;margin-top:2px !important;}

/* Preserve elegant menu style */
.site-nav a{color:rgba(248,244,238,.86) !important;background:transparent !important;border:1px solid transparent !important;border-radius:3px !important;box-shadow:none !important;}
.site-nav a:hover{color:#e8d49a !important;background:rgba(201,168,76,.075) !important;border-color:rgba(201,168,76,.34) !important;}

@media(max-width:760px){
  .brand-text .wpa-brand-mk{font-size:14px !important;}
  .brand-text .wpa-brand-en{font-size:11px !important;}
  .brand-text .wpa-home-brand-sub{font-size:10px !important;max-width:280px !important;}
}

</style>
<style>

/* ============================================================
   WPA v16 HERO ACTIONS VISIBILITY + DISCREET BACKGROUND WATERMARK
   Fixes the exact hero buttons that were too invisible after the
   elegant header/button pass. Keeps them readable, not kitschy.
   ============================================================ */

/* Direct background watermark: discreet protective mark */
body::before{
  content:"WPA · СВЕТСКА АКАДЕМИЈА ЗА ПРОТОКОЛ · TEST PHASE 2026" !important;
  position:fixed !important;
  inset:-18% !important;
  z-index:0 !important;
  pointer-events:none !important;
  display:flex !important;
  align-items:center !important;
  justify-content:center !important;
  font-family:Georgia,'Times New Roman',serif !important;
  font-size:clamp(26px,5.4vw,78px) !important;
  font-weight:800 !important;
  letter-spacing:.14em !important;
  text-transform:uppercase !important;
  color:#0d1f3c !important;
  opacity:.026 !important;
  transform:rotate(-28deg) !important;
  white-space:nowrap !important;
}
body > *{position:relative;z-index:1}

/* Hero buttons: clear institutional buttons, not decorative capsules */
.hero .hero-actions{
  display:flex !important;
  flex-wrap:wrap !important;
  gap:10px !important;
  align-items:center !important;
  margin-top:26px !important;
  position:relative !important;
  z-index:5 !important;
}
.hero .hero-actions .btn{
  display:inline-flex !important;
  align-items:center !important;
  justify-content:center !important;
  min-height:42px !important;
  padding:11px 18px !important;
  border-radius:4px !important;
  font-family:var(--fb,system-ui,-apple-system,BlinkMacSystemFont,'Segoe UI',Arial,sans-serif) !important;
  font-size:12px !important;
  line-height:1.15 !important;
  font-weight:800 !important;
  letter-spacing:.035em !important;
  text-transform:uppercase !important;
  text-decoration:none !important;
  opacity:1 !important;
  visibility:visible !important;
  box-shadow:none !important;
  transform:none !important;
  backdrop-filter:none !important;
}
.hero .hero-actions .btn-gold,
.hero .hero-actions .btn-primary{
  color:#071326 !important;
  background:#e8d49a !important;
  border:1px solid #e8d49a !important;
}
.hero .hero-actions .btn-ghost,
.hero .hero-actions .btn-outline,
.hero .hero-actions .btn-navy{
  color:#f8f4ee !important;
  background:rgba(7,19,38,.58) !important;
  border:1px solid rgba(232,212,154,.58) !important;
}
.hero .hero-actions .btn:hover,
.hero .hero-actions .btn:focus-visible{
  color:#071326 !important;
  background:#f8f4ee !important;
  border-color:#f8f4ee !important;
  outline:2px solid rgba(232,212,154,.35) !important;
  outline-offset:2px !important;
}
.hero .hero-actions .btn span[style*="font-size:9px"]{
  color:inherit !important;
  opacity:.78 !important;
  border-color:currentColor !important;
  border-radius:3px !important;
  padding:1px 5px !important;
}

/* Keep brand and requested discipline line visible */
.wpa-home-brand-sub,
.brand-text p,
.brand-sub{
  color:rgba(248,244,238,.78) !important;
  opacity:1 !important;
}
.wpa-home-brand-title .wpa-brand-mk,
.brand-name .wpa-brand-mk,
.wpa-stack-brand .wpa-brand-mk{
  display:block !important;
  color:#e8d49a !important;
  font-weight:900 !important;
}
.wpa-home-brand-title .wpa-brand-en,
.brand-name .wpa-brand-en,
.wpa-stack-brand .wpa-brand-en{
  display:block !important;
  color:rgba(248,244,238,.88) !important;
  font-weight:650 !important;
  margin-top:2px !important;
}

@media(max-width:640px){
  .hero .hero-actions{gap:8px !important}
  .hero .hero-actions .btn{
    width:100% !important;
    justify-content:center !important;
    text-align:center !important;
    padding:12px 14px !important;
    font-size:11.2px !important;
    white-space:normal !important;
  }
  body::before{
    font-size:clamp(22px,9vw,46px) !important;
    letter-spacing:.08em !important;
    opacity:.022 !important;
  }
}

</style>

<style>
/* ============================================================
   WPA FINAL MAIN INDEX — GOLD/YELLOW TEXT VISIBILITY FIX
   Purpose: on the main homepage, replace low-contrast white header
   and navigation lettering with WPA gold/yellow where needed.
   Added after all previous CSS so it wins the cascade.
   ============================================================ */
:root{
  --wpa-visible-gold:#e8d49a;
  --wpa-visible-gold-strong:#f4e8c1;
}

/* Main top test-phase identity */
.wpa-test-phase-header .wpa-name-mk,
.wpa-test-phase-header .wpa-name-en,
.wpa-test-phase-header .wpa-status-mk,
.wpa-test-phase-header .wpa-status-en{
  color:var(--wpa-visible-gold) !important;
}
.wpa-test-phase-header .wpa-inst-mk,
.wpa-test-phase-header .wpa-inst-en,
.wpa-test-phase-header .wpa-platform-mk,
.wpa-test-phase-header .wpa-platform-en,
.wpa-test-phase-header .wpa-platform-line{
  color:var(--wpa-visible-gold-strong) !important;
}

/* Announcement bar and main brand */
.announce,
.announce span,
.announce div{
  color:var(--wpa-visible-gold-strong) !important;
}
.announce strong,
.announce .wpa-brand-mk,
.announce .wpa-brand-en,
.brand-text .wpa-brand-mk,
.brand-text .wpa-brand-en,
.brand-text .wpa-home-brand-sub{
  color:var(--wpa-visible-gold) !important;
}

/* Main navigation */
header:not(.hero) .site-nav a,
.site-nav a,
.nav-links a,
nav a:not(.brand):not(.back-link):not(.btn){
  color:var(--wpa-visible-gold) !important;
}
header:not(.hero) .site-nav a:hover,
.site-nav a:hover,
.nav-links a:hover,
nav a:not(.brand):not(.back-link):not(.btn):hover{
  color:#071326 !important;
  background:var(--wpa-visible-gold) !important;
  border-color:var(--wpa-visible-gold) !important;
}

/* Header utility controls */
.lang-sw label,
.lang-sw select,
.menu-toggle{
  color:var(--wpa-visible-gold) !important;
}
.lang-sw select option{
  color:#071326 !important;
  background:#f8f4ee !important;
}

/* Hero text and ghost buttons that were too pale */
.hero,
.hero .hero-eyebrow,
.hero .hero-sub,
.hero .hero-sub strong,
.hero .hero-sub em{
  color:var(--wpa-visible-gold-strong) !important;
}
.hero h2,
.hero h2 em{
  color:var(--wpa-visible-gold) !important;
}
.hero .hero-actions .btn-ghost,
.hero .hero-actions .btn-outline,
.hero .hero-actions .btn-navy{
  color:var(--wpa-visible-gold) !important;
  border-color:rgba(232,212,154,.72) !important;
  background:rgba(7,19,38,.72) !important;
}
.hero .hero-actions .btn-ghost:hover,
.hero .hero-actions .btn-outline:hover,
.hero .hero-actions .btn-navy:hover{
  color:#071326 !important;
  background:var(--wpa-visible-gold) !important;
  border-color:var(--wpa-visible-gold) !important;
}

/* Mobile menu */
body.wpa-mobile-ready .wpa-mobile-nav-target a,
body.wpa-menu-open .wpa-mobile-nav-target a,
body.wpa-mobile-ready .wpa-mobile-nav-target button,
body.wpa-menu-open .wpa-mobile-nav-target button{
  color:var(--wpa-visible-gold) !important;
}
body.wpa-mobile-ready .wpa-mobile-nav-target a:hover,
body.wpa-menu-open .wpa-mobile-nav-target a:hover,
body.wpa-mobile-ready .wpa-mobile-nav-target button:hover,
body.wpa-menu-open .wpa-mobile-nav-target button:hover{
  color:#071326 !important;
  background:var(--wpa-visible-gold) !important;
}
</style>
<script defer src="/scripts/wpa-performance.js?v=20261127-owner-gateway-1"></script>
<link rel="stylesheet" href="/styles/wpa-home-emergency-readability.css?v=6.0" data-wpa-style="semantic-contrast-v6">
<meta name="wpa-academic-quality-standard" content="/data/wpa-academic-quality-standard.json">
<link rel="alternate" type="application/json" href="/data/wpa-public-evidence-index.json" title="WPA Public Evidence Index">
<link rel="alternate" type="application/json" href="/data/wpa-canonical-version-manifest.json" title="WPA Canonical Version Manifest">
<link rel="stylesheet" href="/wpa-public-entry-layer.css?v=1.0" id="wpa-public-entry-layer-css">
<script defer src="/scripts/wpa-public-entry-layer.js?v=1.0" id="wpa-public-entry-layer-js"></script>
<link rel="stylesheet" href="/styles/wpa-longpage-performance.css?v=20260831-1">
  <script defer src="/scripts/wpa-canonical-language-select.js?v=20260919-1"></script>
</head>
<body id="top" data-page="index">

<div class="wpa-test-phase-header wpa-home-fixed" role="note" aria-label="WPA development and test phase notice" translate="no" data-no-i18n="true">
  <strong><span class="wpa-name-mk">СВЕТСКА АКАДЕМИЈА ЗА ПРОТОКОЛ</span></strong>
  <span class="wpa-inst-mk">Институт за протокол, дипломатија, односи со јавноста, безбедност, комуникологија и вештачка интелигенција</span>

  <span class="wpa-platform-line"><span class="wpa-platform-mk">Независна дигитална образовна, истражувачка и авторска платформа</span></span>
  <span class="wpa-status-line"><span class="wpa-status-mk">РАЗВОЈНА, ТЕСТ И ПРОБНА ФАЗА — 2026</span></span>
</div>


<div id="tbar"></div>

<!-- ANNOUNCE BAR -->
<div class="announce" translate="no" data-no-i18n="true">
  <div class="container announce-inner">
    <div><strong class="wpa-stack-brand"><span class="wpa-brand-mk">Светска академија за протокол</span></strong><span> независна дигитална образовна, истражувачка и авторска платформа во развојна, тест и пробна фаза — 2026.</span></div>
    <div>Истражување · Докази · Протоколометрија · WPAWS · Virtual Sande · ВИ под човечко управување</div>
  </div>
</div>

<!-- HEADER -->
<header>
  <div class="container nav">
    <a href="#top" class="brand">
      <div class="brand-logo">
        <picture class="wpa-picture"><source srcset="https://worldprotocolacademy.mk/logo.webp" type="image/webp"><img src="https://worldprotocolacademy.mk/logo.png" alt="WPA" onerror="this.style.display='none';this.parentElement.textContent='WPA'" decoding="async" loading="eager" fetchpriority="high" width="512" height="512"></picture>
      </div>
      <div class="brand-text" translate="no" data-no-i18n="true">
        <h1 class="wpa-home-brand-title"><span class="wpa-brand-mk">Светска академија за протокол</span></h1>
        <p class="wpa-home-brand-sub">Протокол · Дипломатија · Односи со јавноста · Безбедност · Комуникологија · Вештачка интелигенција</p>
      </div>
    </a>
    <div class="nav-center" id="siteNav">
      <nav class="site-nav" aria-label="Главна навигација" data-wpa-nav="home-20260826">
<ul>
<li><a href="#about">За WPA</a></li>
<li><a href="programmes.html">Програми и сертификација</a></li>
<li><a href="bibliography/">Истражување и публикации</a></li>
<li><a href="institute.html">Institute и методологија</a></li>
<li><a href="tools/wpa-five-engines.html">Алатки и ресурси</a></li>
<li><a href="governance-and-status.html">Доверба и контакт</a></li>
</ul>
</nav>
    </div>
    <div class="nav-right">
      <button type="button" class="menu-toggle" id="mToggle" data-i18n="menuBtn">Мени</button>
      <div class="lang-sw" translate="no" data-no-i18n="true">
        <label for="pageLang">🌐 Јазик</label>
        <select id="pageLang" aria-label="Select WPA language" title="WPA Languages" data-wpa-safe-language-select="home">
          <option value="">Languages</option>
          <option value="mk">🇲🇰 Македонски</option>
          <option value="en">🇬🇧 English</option>
          <option value="fr">🇫🇷 Français</option>
        </select>
        <a href="https://worldprotocolacademy.mk/languages/" style="margin-left:8px;color:#e8d49a;font-weight:800;font-size:12px;text-decoration:none;white-space:nowrap;">Languages hub</a>
      </div>
    </div>
  </div>
</header>

<main>

<!-- ═══════════════════════════════════════════════════════
     HERO
     ═══════════════════════════════════════════════════════ -->
<section class="hero">
  <div class="container hero-grid">
    <div>
      <div class="hero-eyebrow" data-i18n="eyebrow"><span class="wpa-stack-brand"><span class="wpa-brand-mk">Светска академија за протокол</span></span><span>Тест фаза 2026</span></div>
      <h2>Светска академија за протокол</h2>
      <p class="hero-sub" data-i18n="heroP"><strong>Институт за протокол, дипломатија, односи со јавноста, безбедност, комуникологија и вештачка интелигенција</strong><br><br>Независна дигитална образовна, истражувачка и авторска платформа. Во фаза на развој, тестирање и пилот-примена — 2026.</p>
      <div class="hero-actions wpa-public-entry-actions" data-wpa-entry-v1="true">
        <a href="#wpa-quick-start-learn" class="btn btn-gold">Учење</a>
        <a href="#wpa-quick-start-research" class="btn btn-gold">Истражување</a>
        <a href="#wpa-quick-start-institutional" class="btn btn-gold">Институционално</a>
      </div>
      <a class="wpa-hero-signature-link" href="/protocolometry-center.html">📐 Центар за протоколометрија · методолошки центар</a>
      <div class="hero-rule"></div>
      <div class="hero-stats">
        <div><div class="stat-num">[[WPA:academic]]</div><div class="stat-label" data-i18n="a_hero.4">Публикации</div></div>
        <div><div class="stat-num">[[WPA:papers]]</div><div class="stat-label" data-i18n="a_hero.5">Научни трудови</div></div>
        <div><div class="stat-num">25+</div><div class="stat-label" data-i18n="a_hero.6">Години искуство</div></div>
        <div><div class="stat-num">2</div><div class="stat-label" data-i18n="a_hero.7">Основни јазици · македонски + англиски</div></div>
      </div>
    </div>
    <aside class="hero-aside">
      <h3 data-i18n="heroCardH3">WPA Основна архитектура</h3>
      <ul class="hero-pillars">
        <li data-i18n="hl1"><strong>Академски слој</strong>програми, модули и структурирани нивоа на учење</li>
        <li data-i18n="hl2"><strong>Сертификациски патеки — во развој</strong>оценување, прогресија и структурирани патеки; официјално издавање сертификати не е активно</li>
        <li data-i18n="hl3"><strong>ВИ слој</strong>Virtual Sande, прашања и одговори, ревизија</li>
        <li data-i18n="hl4"><strong>Публикации</strong>книги, трудови и авторитет поткрепен со истражување</li>
        <li data-i18n="hl5"><strong>Институционален</strong>министерства, амбасади, универзитети</li>
        <li data-i18n="hl6"><strong>Тренерски слој</strong>обука за обучувачи и консултантско ниво</li>
        <li data-i18n="hl7"><strong>Слој за одржливост</strong>членство, партнерски придобивки и одржлива логика на раст</li>
      </ul>
    </aside>
  </div>
</section>

<section id="wpa-quick-start" aria-label="WPA Quick Start">
  <div class="container">
    <div class="wpa-quick-start-head">
      <span class="wpa-quick-start-kicker">WPA Брз почеток</span>
      <h3>Три јасни патеки низ WPA</h3>
      <p>Изберете според вашата цел. Целосната академска, техничка и институционална архитектура останува достапна под овие јавни влезови.</p>
    </div>
    <div class="wpa-quick-start-grid">
      <article class="wpa-entry-card" id="wpa-quick-start-learn">
        <h4>Учење</h4>
        <p>Програми, професионален развој и транспарентна сертификациска рамка.</p>
        <div class="wpa-entry-links"><a href="/programmes.html">Програми</a><a href="/certification.html">Сертификација</a><a href="/student-desk/">Студентско биро</a></div>
      </article>
      <article class="wpa-entry-card" id="wpa-quick-start-research">
        <h4>Истражување</h4>
        <p>Публикации, Протоколометрија, академско пребарување и WPA Journal.</p>
        <div class="wpa-entry-links"><a href="/protocolometry-center.html">Протоколометрија</a><a href="/papers.html">Публикации</a><a href="/journal/">WPA Journal</a><a href="/tools/academic-search-hub/">Academic Search Hub</a></div>
      </article>
      <article class="wpa-entry-card" id="wpa-quick-start-institutional">
        <h4>Институционално</h4>
        <p>Услуги и материјали за институции, дипломатски средини, академии и професионални тимови.</p>
        <div class="wpa-entry-links"><a href="/wpa-services.html">Институционални услуги</a><a href="/wpa-briefings.html">Кратки стручни извештаи</a><a href="/wpa-one-page-service-profile.html">Институционален профил</a><a href="/partnerships/">Партнерства</a></div>
      </article>
    </div>
    <details class="wpa-advanced-entry">
      <summary>Напредна WPA технологија</summary>
      <div class="wpa-advanced-entry-links"><a href="/wpa-metrics-status.html">Канонски метрики и статус</a><a href="/wpaws/index.html">WPAWS</a><a href="#ai">Virtual Sande</a><a href="/tools/wpa-five-engines.html">WPA Five Engines</a><a href="/data/wpa-human-governed-agentic-institution-model.json">HGAIM</a><a href="/data/wpa-institutional-operating-architecture.json">Техничка архитектура</a></div>
    </details>
  </div>
</section>

<section data-wpa-stress-test="20260826" aria-label="WPA Protocol Stress-Test public demo" style="padding:48px 0;background:#fff;border-top:1px solid var(--line);border-bottom:1px solid var(--line)">
  <div class="container">
    <div style="display:grid;grid-template-columns:1.15fr .85fr;gap:28px;align-items:center;padding:28px;border:1px solid var(--line);border-left:4px solid var(--gold);border-radius:var(--r2);box-shadow:var(--sh)">
      <div>
        <div class="section-label">Доказ за вредност · Јавно демо</div>
        <h3 class="section-title" style="margin-bottom:12px">WPA Protocol Stress-Test · 3 минути</h3>
        <p class="section-lead" style="margin-bottom:18px">Три протоколарни нарушувања, три одлуки: предвремено пристигнување, погрешно поставено знаме и недостапен овластен толкувач. Демо-резултатот ја покажува WPA логиката за континуитет, симболички интегритет и комуникациски авторитет.</p>
        <a class="btn btn-gold" href="/wpa-protocol-stress-test.html">Започни го Stress-Test →</a>
      </div>
      <div style="padding:20px;background:var(--navy);color:#fff;border-radius:var(--r2)">
        <strong style="display:block;color:var(--goldl);margin-bottom:8px">Човекот одлучува. ВИ може да подготви.</strong>
        <p style="font-size:13px;line-height:1.65;color:rgba(255,255,255,.72);margin:0">Без регистрација · Без лични податоци · Без тврдење за сертификат · Детерминистичко образовно демо · Човечката одговорност останува конечна.</p>
      </div>
    </div>
  </div>
</section>

<!-- ═══════════════════════════════════════════════════════
     WPA — CENTRAL MATRIX-GUIDE BAND
     ═══════════════════════════════════════════════════════ -->
<section class="dark-section" style="padding:40px 0;background:var(--navy)">
  <div class="container">
    <div style="text-align:center;margin-bottom:28px;position:relative;z-index:1">
      <div style="font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1.4px;color:var(--goldl);font-family:var(--fb);margin-bottom:8px" data-i18n="a_top.20">◆ WPA Централна матрица-водилка ◆</div>
      <p style="color:rgba(255,255,255,.65);font-size:15px;font-weight:300;max-width:800px;margin:0 auto;line-height:1.7" data-i18n="a_top.2">
        Светска академија за протокол — World Protocol Academy е централна матрица-водилка за целокупната платформа — за програмите, обуките, сертификатите, Virtual Sande, лабораториите, изданијата, question-bank логиката и идниот институционален развој.
      </p>
    </div>
    <div class="matrix-band">
      <div class="matrix-grid">
        <div class="matrix-item"><strong data-i18n="a_top.3">Програми и нивоа</strong><span data-i18n="a_top.4">Основно → Професионално → Напредно → Обука за обучувачи</span></div>
        <div class="matrix-item"><strong data-i18n="a_top.5">Сертификација</strong><span data-i18n="a_top.6">Логика на оценување · Сериска верификација · дигитални записи за завршување, по активирање на системот</span></div>
        <div class="matrix-item"><strong data-i18n="a_top.7">Virtual Sande AI</strong><span data-i18n="a_top.8">Банка на прашања · Логика на атрибуција · Образовни одговори</span></div>
        <div class="matrix-item"><strong data-i18n="a_top.9">WPA Labs</strong><span data-i18n="a_top.10">Протоколарни симболи · Дипломатска анализа · WPAWS</span></div>
        <div class="matrix-item"><strong data-i18n="a_top.11">Публикации</strong><span data-i18n="a_top.12">[[WPA:books]] монографии и прирачници · [[WPA:dissertation]] дисертација · [[WPA:papers]] труд и прилог · [[WPA:academic]] вкупно</span></div>
        <div class="matrix-item"><strong data-i18n="a_top.13">Professional English</strong><span data-i18n="a_top.14">Протоколарен · Дипломатски · Институционален · Конференциски</span></div>
        <div class="matrix-item"><strong data-i18n="a_top.15">Институционален слој</strong><span data-i18n="a_top.16">Министерства · Амбасади · Универзитети · Тимови</span></div>
        <div class="matrix-item"><strong data-i18n="a_top.17">Авторство и извори</strong><span data-i18n="a_top.18">Уредувачка интелектуална сопственост · Стандард за парафразирање · Политика за атрибуција</span></div>
      </div>
    </div>
  </div>
</section>

<!-- ═══════════════════════════════════════════════════════
     NEW CORE PAGES
     ═══════════════════════════════════════════════════════ -->

<!-- JUMP MENU (spec E) -->
<div style="background:var(--cream2);border-bottom:1px solid var(--line);padding:8px 0">
  <div class="container">
    <nav class="jump-menu-bar" aria-label="Брза навигација">
      <span class="jump-menu-bar-label">Прескокни на:</span>
      <a class="jmp" href="#programmes">Програми</a>
      <a class="jmp" href="#certification">Сертификација</a>
      <a class="jmp" href="#publications">Публикации</a>
      <a class="jmp" href="#about">Институт</a>
      <a class="jmp" href="#pricing-contact">Контакт</a>
      <a class="jmp" href="wpa-services.html">Услуги</a>
      <a class="jmp" href="wpa-briefings.html">Брифинзи</a>
    </nav>
  </div>
</div>
<section id="core-pages" class="accent">
  <div class="container">
    <div class="wpa-core-docs-hub" aria-label="WPA Core Documents Hub">
      <div class="wpa-core-docs-kicker">⚜️ WPA центар за клучни документи</div>
      <h3>Главна WPA, Стратегија, Главна стратегија и WPA-BIB-001</h3>
      <p>Централен и јасно видлив влез кон основните институционални документи на World Protocol Academy. Секое копче е самостоен линк — без вгнездени линкови, без скриен текст и без 404 намери.</p>
      <div class="wpa-core-docs-grid">
        <a class="wpa-core-doc-card" href="https://worldprotocolacademy.mk/">
          <div class="wpa-core-doc-icon">🏠</div>
          <strong>Главна WPA</strong>
          <span>Почетна страница на World Protocol Academy.</span>
          <em>Отвори Главна WPA →</em>
        </a>
        <a class="wpa-core-doc-card" href="https://worldprotocolacademy.mk/strategy/">
          <div class="wpa-core-doc-icon">🗺</div>
          <strong>WPA Патоказ за имплементација</strong>
          <span>Оперативна патека за институционален развој 2026–2030.</span>
          <em>Отвори Roadmap →</em>
        </a>
        <a class="wpa-core-doc-card" href="https://worldprotocolacademy.mk/strategy/master-strategy-2026-2030.html">
          <div class="wpa-core-doc-icon">📘</div>
          <strong>WPA Главна стратегија</strong>
          <span>Основачка стратегија: протоколот како социолошка дисциплина.</span>
          <em>Отвори Master Strategy →</em>
        </a>
        <a class="wpa-core-doc-card" href="https://worldprotocolacademy.mk/bibliography/">
          <div class="wpa-core-doc-icon">📚</div>
          <strong>WPA-BIB-001</strong>
          <span>Официјална библиографија и публикациска основа на WPA.</span>
          <em>Отвори Библиографија →</em>
        </a>
      </div>
    </div>
    <div class="g4">
      <div class="card">
        <span class="card-kicker" data-i18n="a_core_pages.3">Програмска архитектура</span>
        <h4 data-i18n="a_core_pages.4">Страница за програми</h4>
        <p data-i18n="a_core_pages.5">Целосна WPA programme architecture: нивоа, програмски семејства, tracks, assessment logic, membership path и формати на обука.</p>
        <ul class="card-list">
          <li data-i18n="a_core_pages.6">Основно → Професионално → Напредно → Обука за обучувачи</li>
          <li data-i18n="a_core_pages.7">Програмски семејства и водечки патеки</li>
          <li data-i18n="a_core_pages.8">Оценување, сертификација и формати</li>
        </ul>
        <a class="card-link" href="programmes.html" data-i18n="a_core_pages.9">Отвори programmes.html</a>
      </div>
      <div class="card">
        <span class="card-kicker" data-i18n="a_core_pages.10">Логика на сертификација</span>
        <h4 data-i18n="a_core_pages.11">Страница за сертификација</h4>
        <p data-i18n="a_core_pages.12">Четири WPA сертификати, прагови на успех, опсези на резултати, FAQ логика и идниот модел за сериска / QR верификација.</p>
        <ul class="card-list">
          <li data-i18n="a_core_pages.13">4 јасни нивоа на сертификати</li>
          <li data-i18n="a_core_pages.14">Pass · Distinction · High Distinction</li>
          <li data-i18n="a_core_pages.15">Сертификациска структура подготвена за верификација</li>
        </ul>
        <a class="card-link" href="certification.html" data-i18n="a_core_pages.16">Отвори certification.html</a>
      </div>
      <div class="card">
        <span class="card-kicker" data-i18n="a_core_pages.17">Членство и пристап</span>
        <h4 data-i18n="a_core_pages.18">Страница WPA Card</h4>
        <p data-i18n="a_core_pages.19">WPA Card како слој за идентитет, членство, QR верификација и пристап што ги поврзува програмите, сертификатите и идните партнерски бенефити.</p>
        <ul class="card-list">
          <li data-i18n="a_core_pages.20">WPA Free · Pro · Academic Pro · Institutional</li>
          <li data-i18n="a_core_pages.21">Логика на верификација со QR како прв чекор</li>
          <li data-i18n="a_core_pages.22">Слој за пристап, статус и идни придобивки</li>
        </ul>
        <a class="card-link" href="wpa-card.html" data-i18n="a_core_pages.23">Отвори wpa-card.html</a>
      </div>
      <div class="card">
        <span class="card-kicker" data-i18n="a_core_pages.24">Логика за партнерства и раст</span>
        <h4 data-i18n="a_core_pages.25">Партнерства и членски придобивки</h4>
        <p data-i18n="a_core_pages.26">Страницата Партнерства и членски придобивки ја поврзува WPA Card логиката со 17+3 партнерскиот модел (етички модел на монетизација · партнерски екосистем · ненаметлив приход), членски придобивки, континуирана вредност и одржлив раст на платформата.</p>
        <ul class="card-list">
          <li data-i18n="a_core_pages.27">17+3 партнерска архитектура</li>
          <li data-i18n="a_core_pages.28">Членски придобивки и континуирана вредност</li>
          <li data-i18n="a_core_pages.29">Институционална логика и логика на раст</li>
        </ul>
        <a class="card-link" href="passive-revenue.html" data-i18n="a_core_pages.30">Отвори passive-revenue.html</a>
      </div>
    </div>
    <div style="margin-top:24px;padding:20px 24px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);box-shadow:var(--sh)">
      <p style="font-family:var(--fd);font-style:italic;font-size:16px;color:var(--navy);line-height:1.6;margin:0" data-i18n-html="a_core_pages.31">Овие четири страници не се одделни острови. Тие го сочинуваат јавниот квадрат на WPA: <strong>Програми → Сертификација → WPA Card → Партнерства и членски придобивки</strong>.</p>
    </div>
  </div>
</section>


<!-- ═══════════════════════════════════════════════════════
     WPA INSTITUTIONAL SERVICES & BRIEFINGS
     ═══════════════════════════════════════════════════════ -->
<section id="wpa-institutional-services" class="accent">
  <div class="container">
    <div class="sh">
      <div class="section-label">WPA Services Layer</div>
      <h3 class="section-title">Институционални услуги, брифинзи и советодавна WPA понуда.</h3>
      <p class="section-lead">Овој слој ја поврзува академската основа на WPA со практична институционална вредност: executive protocol training, diplomatic protocol advisory, PSPI assessments, protocol audits и public-source visual statecraft briefings.</p>
    </div>
    <div class="g3">
      <div class="card">
        <span class="card-kicker">Институционални услуги</span>
        <h4>Услуги</h4>
        <p>Премиум институционални услуги за дипломатски, јавни, академски и организациски средини: обуки, советување, протоколарни ревизии и PSPI assessment.</p>
        <a class="card-link" href="wpa-services.html">Отвори WPA Services</a>
      </div>
      <div class="card">
        <span class="card-kicker">Извршни брифинзи</span>
        <h4>Briefings / Брифинзи</h4>
        <p>Специјализирани брифинзи базирани на WPA Working Papers: China Protocol Corpus, Plan B, Dress Code, Ceremonial Diplomacy, Summit Geometry и Visual Statecraft.</p>
        <a class="card-link" href="wpa-briefings.html">Отвори WPA Briefings</a>
      </div>
      <div class="card">
        <span class="card-kicker">Институционален профил</span>
        <h4>Едностраничен институционален профил</h4>
        <p>Краток, елегантен профил што може да се испраќа до институции, академии, think tanks, амбасади и потенцијални партнери како професионална WPA визит-карта.</p>
        <a class="card-link" href="wpa-one-page-service-profile.html">Отвори Институционален профил</a>
      </div>
    </div>
  </div>
</section>

<!-- ═══════════════════════════════════════════════════════
     PLATFORM
     ═══════════════════════════════════════════════════════ -->
<section id="platform" class="accent">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="platformLabel">WPA Платформа</div>
      <h3 class="section-title" data-i18n="platformH3">Централен влез во дигиталната архитектура на WPA.</h3>
      <p class="section-lead" data-i18n="platformP">WPA е програмската куќа и дигиталната рамка. Во неа влегуваат WPAWS, Protocol Symbols Lab и поддржувачките модули.</p>
    </div>
    <div class="g2" style="margin-bottom:20px">
      <div class="platform-card" style="border-left:3px solid var(--gold)">
        <div class="card-kicker" data-i18n="a_platform.21">Главна куќа</div>
        <h4 data-i18n="a_platform.1">World Protocol Academy</h4>
        <p data-i18n="a_platform.2">WPA е програмската куќа и дигиталната рамка која ги носи сите слоеви. Програми, сертификација, AI, публикации, институционална обука и дигитална архитектура под еден академски покрив.</p>
        <ul class="card-list" style="margin-top:14px">
          <li data-i18n="a_platform.3">Независна дигитална образовна и авторска платформа во развој</li>
          <li data-i18n="a_platform.4">Мултислоен образовен систем</li>
          <li data-i18n="a_platform.5">Креирана и уредувана од авторот, со 25+ години институционално искуство</li>
        </ul>
      </div>
      <div class="platform-card" style="border-left:3px solid var(--gold)">
        <div class="card-kicker" data-i18n="a_platform.22">Платформски слој</div>
        <h4 data-i18n="a_platform.6">WPAWS — Работен мотор</h4>
        <p data-i18n="a_platform.7">WPAWS (Систем за академско пишување на World Protocol Academy) е академскиот работен простор на WPA. Шест модули: Доктрина, истражување, протокол, дипломатија, настава, печат.</p>
        <ul class="card-list" style="margin-top:14px">
          <li data-i18n="a_platform.8">Academic writing и истражувачки алатки</li>
          <li data-i18n="a_platform.9">Virtual Sande во академски режим</li>
          <li data-i18n="a_platform.10">Банка на прашања и мотор за оценување</li>
        </ul>
        <a class="card-link" href="https://worldprotocolacademy.mk/wpaws/index.html" data-i18n="a_platform.11">Отвори WPAWS</a>
      </div>
    </div>
    <div class="g3">
      <div class="platform-card">
        <div class="card-kicker" data-i18n="a_platform.23">Специјализиран потсистем</div>
        <h4 data-i18n="a_platform.12">Protocol Symbols Lab</h4>
        <p data-i18n="a_platform.13">Строго фактографски модул за знамиња, химни, грбови, географија и протоколарни симболи. Верифицирана база, zero-hallucination target and verification standard — not an absolute guarantee.</p>
        <a class="card-link" href="wpaws/protocol-symbols/" data-i18n="a_platform.14">Отвори Protocol Symbols Lab</a>
      </div>
      <div class="platform-card">
        <div class="card-kicker" data-i18n="a_platform.24">Институционален слој</div>
        <h4 data-i18n="a_platform.15">Институционални партнерства</h4>
        <p data-i18n="a_platform.16">Посебна порта за универзитети, библиотеки, дипломатски академии и потенцијални стратешки институционални соработници на WPA.</p>
        <a class="card-link" href="partnerships/index.html" data-i18n="a_platform.17">Отвори Partnerships</a>
      </div>
      <div class="platform-card">
        <div class="card-kicker" data-i18n="a_platform.25">Публикациски слој</div>
        <h4 data-i18n="a_platform.18">Книги и трудови</h4>
        <p data-i18n="a_platform.19">[[WPA:books]] монографии и прирачници, [[WPA:dissertation]] докторска дисертација и [[WPA:papers]] научен труд и прилог ([[WPA:academic]] вкупно). Интелектуалното јадро и академскиот авторитет на World Protocol Academy.</p>
        <a class="card-link" href="https://worldprotocolacademy.mk/papers.html" data-i18n="a_platform.20">Отвори Papers</a>
      </div>
    </div>
  </div>
</section>

<!-- Protocol Symbols Lab Preview -->
<section id="symbols-lab" class="accent">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="a_symbols_lab.13">WPA · Лабораторија за протоколарни симболи · Верифицирана база</div>
      <h3 class="section-title" data-i18n-html="a_symbols_lab.1">Знамиња. Химни. Грбови. <em style="font-style:italic;color:var(--goldd)">Само верифицирани факти.</em></h3>
      <p class="section-lead" data-i18n="a_symbols_lab.2">Структурирана протоколарна база со верифицирани записи за државни симболи — официјална протоколарна база на World Protocol Academy.</p>
    </div>
    <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:16px;margin-bottom:28px">
      <div class="platform-card" style="border-top:3px solid var(--gold)"><div class="card-kicker" data-i18n="a_symbols_lab.14">Знамиња</div><h4 data-i18n="a_symbols_lab.3">Знамиња и грбови</h4><p style="font-size:13.5px;color:var(--muted);margin-top:8px;line-height:1.6" data-i18n="a_symbols_lab.4">Верифицирани описи: бои, симболи, орел на знаме наспроти орел само на грб.</p></div>
      <div class="platform-card" style="border-top:3px solid var(--gold)"><div class="card-kicker" data-i18n="a_symbols_lab.15">Химни</div><h4 data-i18n="a_symbols_lab.5">Химни и инструментални</h4><p style="font-size:13.5px;color:var(--muted);margin-top:8px;line-height:1.6" data-i18n="a_symbols_lab.6">Официјални наслови и верификација: кои химни се официјално инструментални.</p></div>
      <div class="platform-card" style="border-top:3px solid var(--gold)"><div class="card-kicker" data-i18n="a_symbols_lab.16">Грбови</div><h4 data-i18n="a_symbols_lab.7">Грбови и државни печати</h4><p style="font-size:13.5px;color:var(--muted);margin-top:8px;line-height:1.6" data-i18n="a_symbols_lab.8">Прецизни описи на грбови, разграничени од симболите на знамиња.</p></div>
      <div class="platform-card" style="border-top:3px solid var(--gold)"><div class="card-kicker" data-i18n="a_symbols_lab.17">географија</div><h4 data-i18n="a_symbols_lab.9">Главни градови · континенти</h4><p style="font-size:13.5px;color:var(--muted);margin-top:8px;line-height:1.6" data-i18n="a_symbols_lab.10">Верифицирани главни градови и континентална припадност за сите 197 записи.</p></div>
    </div>
    <div style="text-align:center">
      <a href="wpaws/protocol-symbols/index.html" class="btn btn-gold" style="font-size:14px;padding:16px 36px" data-i18n="a_symbols_lab.11">Отвори ја Лабораторијата за протоколарни симболи →</a>
      <p style="margin-top:12px;font-size:12px;color:var(--muted);font-family:var(--fb)" data-i18n="a_symbols_lab.12">197 записи · 95 суверени држави · 9 територии/други ентитети · WPA модул за знаење за протоколарни симболи</p>
    </div>
  </div>
</section>

<!-- ═══════════════════════════════════════════════════════
     ABOUT
     ═══════════════════════════════════════════════════════ -->
<section id="about">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="aboutLabel">За WPA</div>
      <h3 class="section-title" data-i18n="aboutH3">Нов стандард во образованието за протокол.</h3>
      <p class="section-lead" data-i18n="aboutP">Светска академија за протокол — World Protocol Academy е замислена како премиум хибрид меѓу образовна и авторска платформа, центар за сертификација, платформа за AI-поддржано учење, публикациски центар и институционален советодавен модел.</p>
    </div>
    <div class="g3">
      <div class="card"><span class="card-kicker" data-i18n="about1Kick">Академска тежина</span><h4 data-i18n="about1H4">Авторитет поткрепен со истражување</h4><p data-i18n="about1P">[[WPA:books]] монографии и прирачници, [[WPA:dissertation]] докторска дисертација, [[WPA:papers]] научен труд и прилог — [[WPA:academic]] академски публикации, со посебен WPA Zenodo корпус.</p></div>
      <div class="card"><span class="card-kicker" data-i18n="about2Kick">Професионална релевантност</span><h4 data-i18n="about2H4">Институционална применливост</h4><p data-i18n="about2P">Создадена за министерства, амбасади, протоколарни службеници, јавни институции и извршни лица.</p></div>
      <div class="card"><span class="card-kicker" data-i18n="about3Kick">Дигитална иновација</span><h4 data-i18n="about3H4">AI, тестирање и современо учење</h4><p data-i18n="about3P">Virtual Sande, структурирано оценување, иден мотор со 2000 прашања и интелигентни патеки за ревизија.</p></div>
    </div>
  </div>
</section>

<section id="wpa-manifest" class="accent">
  <div class="container">
    <div style="display:grid;grid-template-columns:1.1fr .9fr;gap:56px;align-items:start">
      <div>
        <div class="sh">
          <div class="section-label" data-i18n="a_wpa_manifest.14">WPA Манифест</div>
          <h3 class="section-title" data-i18n="a_wpa_manifest.1">Што е Светска академија за протокол — World Protocol Academy</h3>
        </div>
        <p style="font-size:17px;font-weight:300;color:var(--muted);line-height:1.75;margin-bottom:20px" data-i18n="a_wpa_manifest.2">
          Светска академија за протокол — World Protocol Academy е независна дигитална образовна и авторска платформа во развој, посветена на протокол, дипломатија, безбедност, институционална комуникација, јавна појава и професионална подготвеност. WPA го спојува академскиот пристап, применетата практика, структурираното учење, сертификацијата и AI-поддржаната образовна логика во една кохерентна институционална архитектура.
        </p>
        <p style="font-size:15.5px;color:var(--muted);line-height:1.75;margin-bottom:18px" data-i18n="a_wpa_manifest.3">
          Нашата цел не е симболично присуство, туку мерлива професионална подготвеност. Затоа WPA работи со јасно структурирани програми, практични задачи, сценарио-базирано учење, оценување, верификација и постепена прогресија на знаење и компетенции.
        </p>
        <p style="font-size:15.5px;color:var(--muted);line-height:1.75;margin-bottom:18px" data-i18n="a_wpa_manifest.4">
          WPA не се претставува како државна дипломатска академија или универзитетска институција што доделува академски степени. Таа се позиционира како независна дигитална образовна, истражувачка и авторска платформа во развојна, тест и пробна фаза — 2026 за професионално, извршно и институционално образование, со сопствен систем на certificate programmes, training pathways и јавна интелектуална основа.
        </p>
        <p style="font-size:15.5px;color:var(--muted);line-height:1.75;margin-bottom:24px" data-i18n="a_wpa_manifest.5">
          Во рамките на WPA, протоколот не се третира само како церемонија, туку како поредок, подготвеност, институционална интелигенција, дисциплина на комуникација и кредибилна јавна репрезентација.
        </p>
        <div class="doctrine" style="margin-top:0">
          <p style="font-size:17px" data-i18n="a_wpa_manifest.6">Светска академија за протокол — World Protocol Academy гради сериозна, современа и меѓународно ориентирана образовна платформа со структура, достоинство и јасна насока.</p>
        </div>
      </div>
      <div>
        <div class="card" style="border-top:3px solid var(--gold)">
          <div class="card-kicker" data-i18n="a_wpa_manifest.15">Позиционирање на WPA</div>
          <h4 style="margin-bottom:16px" data-i18n="a_wpa_manifest.7">Институционално-образовна платформа во развој</h4>
          <ul class="card-list">
            <li data-i18n-html="a_wpa_manifest.8"><strong style="color:var(--goldd)">Независна образовна платформа</strong> — не државна дипломатска академија</li>
            <li data-i18n-html="a_wpa_manifest.9"><strong style="color:var(--goldd)">Независна образовна платформа</strong> — не универзитет, не издава академски степени</li>
            <li data-i18n-html="a_wpa_manifest.10"><strong style="color:var(--goldd)">Certificate Programmes</strong> — структурирани professional pathways</li>
            <li data-i18n-html="a_wpa_manifest.11"><strong style="color:var(--goldd)">AI-поддржана платформа</strong> — Virtual Sande, assessment, верификација</li>
            <li data-i18n-html="a_wpa_manifest.12"><strong style="color:var(--goldd)">Академски авторитет</strong> — [[WPA:academic]] публикации ([[WPA:books]] монографии и прирачници, [[WPA:dissertation]] дисертација, [[WPA:papers]] труд и прилог), 25+ год. искуство</li>
            <li data-i18n-html="a_wpa_manifest.13"><strong style="color:var(--goldd)">Non-degree professional education</strong> — за извршни и институционални средини</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- WHO -->
<section id="who">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="whoLabel">За кого е WPA</div>
      <h3 class="section-title" data-i18n="whoH3">Од протоколарни професионалци до пошироки јавни и професионални улоги.</h3>
    </div>
    <div class="g3">
      <div class="card"><h4 data-i18n="who1H4">Институции и јавен сервис</h4><ul class="card-list"><li data-i18n="a_who.1">Министерства и јавни институции</li><li data-i18n="a_who.2">Протоколарни единици и кабинетски тимови</li><li data-i18n="a_who.3">Амбасади и дипломатски мисии</li><li data-i18n="a_who.4">Канцеларии за меѓународна соработка</li><li data-i18n="a_who.5">Општини и извршни канцеларии</li></ul></div>
      <div class="card"><h4 data-i18n="who2H4">Професионални и извршни улоги</h4><ul class="card-list"><li data-i18n="a_who.6">Извршни лица и раководен кадар</li><li data-i18n="a_who.7">Професионалци за односи со јавност</li><li data-i18n="a_who.8">Организатори на настани и конференции</li><li data-i18n="a_who.9">Тимови за корпоративна репрезентација</li><li data-i18n="a_who.10">Професионалци во угостителство и front-facing услуги</li></ul></div>
      <div class="card"><h4 data-i18n="who3H4">Поширока публика за учење</h4><ul class="card-list"><li data-i18n="a_who.11">Студенти и млади професионалци</li><li data-i18n="a_who.12">Универзитети и академски кадар</li><li data-i18n="a_who.13">Идни тренери и консултанти</li><li data-i18n="a_who.14">Поединци за развој во бон-тон и етикеција</li><li data-i18n="a_who.15">Професионалци за формални и јавни улоги</li></ul></div>
    </div>
  </div>
</section>

<section id="programmes" class="accent">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="a_programmes.13">Структура на обука</div>
      <h3 class="section-title" data-i18n="a_programmes.1">Четири нивоа. Една кохерентна WPA програмска рамка.</h3>
      <p class="section-lead" data-i18n="a_programmes.2">WPA работи со четири јасно структурирани нивоа на обука и сертификација. Тие не претставуваат универзитетски студиски циклуси, туку професионални certificate programmes и training pathways со постепена прогресија, оценување и верификација.</p>
    </div>
    <div class="g4">
      <div class="card card-level">
        <div class="level-badge" data-i18n="a_programmes.14">Основна сертификациска програма</div>
        <h4 data-i18n="a_programmes.3">Foundation</h4>
        <p data-i18n="a_programmes.4">Основно ниво за протокол, бонтон, етикеција, јавна појава, прв впечаток, институционално однесување и темелна професионална ориентација.</p>
      </div>
      <div class="card card-level">
        <div class="level-badge" data-i18n="a_programmes.15">Професионална сертификациска програма</div>
        <h4 data-i18n="a_programmes.5">Professional</h4>
        <p data-i18n="a_programmes.6">Средно професионално ниво за државен и дипломатски протокол, официјални посети, церемонии, комуникација, институционална репрезентација и практична примена.</p>
      </div>
      <div class="card card-level">
        <div class="level-badge" data-i18n="a_programmes.16">Напредна сертификациска програма</div>
        <h4 data-i18n="a_programmes.7">Advanced</h4>
        <p data-i18n="a_programmes.8">Напредно ниво за безбедност, мултилатерална подготвеност, стратешка репрезентација, координација, јавна дисциплина и професионална одговорност во сложени средини.</p>
      </div>
      <div class="card card-level">
        <div class="level-badge" data-i18n="a_programmes.17">Патека Обука за обучувачи / консултанти</div>
        <h4 data-i18n="a_programmes.9">Train-the-Trainer</h4>
        <p data-i18n="a_programmes.10">Специјализирано ниво за идни обучувачи, консултанти и носители на знаење, со фокус на методологија, структурирана испорака, протоколарна педагогија, assessment standards и етичка наставна практика.</p>
      </div>
    </div>
    <div style="margin-top:24px;padding:18px 24px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);display:flex;align-items:center;gap:16px;flex-wrap:wrap">
      <p style="font-family:var(--fd);font-style:italic;font-size:16px;color:var(--navy);line-height:1.5;flex:1" data-i18n="a_programmes.11">
        Овие четири нивоа создаваат WPA certification ladder: од основна подготвеност до напредна професионална и обучувачка зрелост.
      </p>
      <span style="font-size:11px;color:var(--muted);font-family:var(--fb);max-width:260px;line-height:1.55" data-i18n="a_programmes.12">
        ⚠ WPA нивоата не се додипломски, магистерски или докторски степени — тоа се структурирани професионални сертификациски програми.
      </span>
    </div>
  </div>
</section>

<!-- PROGRAMME FAMILIES -->
<section id="families">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="famLabel">Програмски семејства</div>
      <h3 class="section-title" data-i18n="famH3">Интегрирани столбови на учење на WPA.</h3>
    </div>
    <div class="g2">
      <div class="card"><h4 data-i18n="fam1H4">Протокол, дипломатија и институционален поредок</h4><ul class="card-list"><li data-i18n="a_families.1">Основи на протокол и државен протокол</li><li data-i18n="a_families.2">Дипломатски протокол и официјални посети</li><li data-i18n="a_families.3">Ред на предимство, седење, знамиња и симболи</li><li data-i18n="a_families.4">Мултилатерален и воен протокол</li></ul></div>
      <div class="card"><h4 data-i18n="fam2H4">Комуникација, односи со јавност и јавна појава</h4><ul class="card-list"><li data-i18n="a_families.5">Официјално обраќање и формален говор</li><li data-i18n="a_families.6">Протоколарна и институционална комуникација</li><li data-i18n="a_families.7">Медиумско однесување и јавна репрезентација</li><li data-i18n="a_families.8">Извршна самодоверба и комуникациска стратегија</li></ul></div>
      <div class="card"><h4 data-i18n="fam3H4">Бон-тон, етикеција и професионално однесување</h4><ul class="card-list"><li data-i18n="a_families.9">Лично однесување и прв впечаток</li><li data-i18n="a_families.10">Трпезариска култура и социјална етикеција</li><li data-i18n="a_families.11">Деловен бон-тон и работно место</li></ul></div>
      <div class="card"><h4 data-i18n="fam4H4">Безбедност, подготвеност и напреден професионализам</h4><ul class="card-list"><li data-i18n="a_families.12">Протокол и безбедносна координација</li><li data-i18n="a_families.13">Подготвеност за посети на високо ниво</li><li data-i18n="a_families.14">Протокол на конференции и самити</li><li data-i18n="a_families.15">Train-the-Trainer методологија</li></ul></div>
    </div>
  </div>
</section>

<section id="professional-english" class="dark-section" style="position:relative;overflow:hidden">
  <div style="position:absolute;inset:0;background-image:linear-gradient(rgba(201,168,76,.05) 1px,transparent 1px),linear-gradient(90deg,rgba(201,168,76,.05) 1px,transparent 1px);background-size:80px 80px;pointer-events:none"></div>
  <div class="container" style="position:relative;z-index:1">
    <div style="display:grid;grid-template-columns:1.1fr .9fr;gap:56px;align-items:start">
      <div>
        <div class="sh">
          <div class="section-label" style="color:var(--goldl)" data-i18n="a_professional_english.18">Professional English</div>
          <h3 class="section-title" data-i18n="a_professional_english.1">Професионален англиски за протокол, дипломатија и институционална комуникација</h3>
          <p class="section-lead" data-i18n="a_professional_english.2">Овој WPA модул е наменет за професионален англиски јазик во протоколарни, дипломатски, институционални и јавни комуникациски контексти. Тој не е класичен general English курс, туку специјализиран programme track за јасно, контролирано и кредибилно изразување во професионална средина.</p>
        </div>
        <p style="color:rgba(255,255,255,.72);font-size:15.5px;line-height:1.75;margin-bottom:18px" data-i18n="a_professional_english.3">
          Модулот опфаќа email комуникација, состаноци, конференции, говорни настапи, moderation, институционални понуди, formal follow-up, дипломатски формулации и професионални rescue phrases за ситуации под притисок.
        </p>
        <p style="color:rgba(255,255,255,.72);font-size:15.5px;line-height:1.75;margin-bottom:28px" data-i18n="a_professional_english.4">
          Пристапот на WPA е едноставен: краток, јасен, дисциплиниран и институционално соодветен англиски. Наместо импровизација, модулот развива сигурно користење на модели, формулации, template logic и сценарио-базирана примена.
        </p>
        <div style="padding:18px 22px;border-left:3px solid var(--gold);background:rgba(201,168,76,.08);border-radius:0 var(--r2) var(--r2) 0">
          <p style="font-family:var(--fp);font-style:italic;font-size:16px;color:var(--goldl);line-height:1.5;margin:0" data-i18n="a_professional_english.5">
            Целта на модулот е да развие професионална подготвеност за јавно, институционално и меѓународно комуницирање на англиски јазик.
          </p>
        </div>
      </div>
      <div>
        <div style="font-size:10.5px;font-weight:700;text-transform:uppercase;letter-spacing:1px;color:var(--goldl);font-family:var(--fb);margin-bottom:16px" data-i18n="a_professional_english.19">Што содржи модулот</div>
        <div style="display:grid;gap:10px">
          <div style="padding:14px 16px;border-left:2px solid var(--gold);background:rgba(255,255,255,.05);border-radius:0 var(--r2) var(--r2) 0"><strong style="display:block;font-size:13px;color:var(--goldl);margin-bottom:2px" data-i18n="a_professional_english.6">Protocol English</strong><span style="font-size:13px;color:rgba(255,255,255,.62)" data-i18n="a_professional_english.7">Формулации за протоколарни ситуации</span></div>
          <div style="padding:14px 16px;border-left:2px solid var(--gold);background:rgba(255,255,255,.05);border-radius:0 var(--r2) var(--r2) 0"><strong style="display:block;font-size:13px;color:var(--goldl);margin-bottom:2px" data-i18n="a_professional_english.8">Diplomatic English</strong><span style="font-size:13px;color:rgba(255,255,255,.62)" data-i18n="a_professional_english.9">Дипломатски јазик и формална комуникација</span></div>
          <div style="padding:14px 16px;border-left:2px solid var(--gold);background:rgba(255,255,255,.05);border-radius:0 var(--r2) var(--r2) 0"><strong style="display:block;font-size:13px;color:var(--goldl);margin-bottom:2px" data-i18n="a_professional_english.10">Institutional Email English</strong><span style="font-size:13px;color:rgba(255,255,255,.62)" data-i18n="a_professional_english.11">Институционална email комуникација</span></div>
          <div style="padding:14px 16px;border-left:2px solid var(--gold);background:rgba(255,255,255,.05);border-radius:0 var(--r2) var(--r2) 0"><strong style="display:block;font-size:13px;color:var(--goldl);margin-bottom:2px" data-i18n="a_professional_english.12">Conference and Moderation English</strong><span style="font-size:13px;color:rgba(255,255,255,.62)" data-i18n="a_professional_english.13">Конференциски и модераторски јазик</span></div>
          <div style="padding:14px 16px;border-left:2px solid var(--gold);background:rgba(255,255,255,.05);border-radius:0 var(--r2) var(--r2) 0"><strong style="display:block;font-size:13px;color:var(--goldl);margin-bottom:2px" data-i18n="a_professional_english.14">Public Presence English</strong><span style="font-size:13px;color:rgba(255,255,255,.62)" data-i18n="a_professional_english.15">Јазик за јавна и медиумска репрезентација</span></div>
          <div style="padding:14px 16px;border-left:2px solid var(--gold);background:rgba(255,255,255,.05);border-radius:0 var(--r2) var(--r2) 0"><strong style="display:block;font-size:13px;color:var(--goldl);margin-bottom:2px" data-i18n="a_professional_english.16">Executive Response and Recovery Phrases</strong><span style="font-size:13px;color:rgba(255,255,255,.62)" data-i18n="a_professional_english.17">Одговори и rescue phrases под притисок</span></div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- FORMATS -->
<section id="formats" class="accent">
  <div class="container">
    <div class="sh"><div class="section-label" data-i18n="fmtLabel">Формати на обука</div><h3 class="section-title" data-i18n="fmtH3">Флексибилна испорака, сериозна структура.</h3></div>
    <div class="g4">
      <div class="card"><h4 data-i18n="fmt1H4">Онлајн во живо</h4><p data-i18n="fmt1P">Структурирани виртуелни сесии и masterclass формати.</p></div>
      <div class="card"><h4 data-i18n="fmt2H4">Самостојно темпо</h4><p data-i18n="fmt2P">Независни дигитални модули со AI-водена ревизија.</p></div>
      <div class="card"><h4 data-i18n="fmt3H4">Интензиви во живо</h4><p data-i18n="fmt3P">Фокусирани executive-style програми.</p></div>
      <div class="card"><h4 data-i18n="fmt4H4">Институционални групи</h4><p data-i18n="fmt4P">Прилагодени обуки за министерства, амбасади и тимови.</p></div>
    </div>
  </div>
</section>

<section id="sessions" class="accent">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="a_sessions.12">Онлајн средби</div>
      <h3 class="section-title" data-i18n="a_sessions.1">Онлајн средби и академски сесии</h3>
      <p class="section-lead" data-i18n="a_sessions.2">За консултации, онлајн сесии, институционални состаноци и координација.</p>
    </div>
    <div class="g3">
      <a href="https://meet.google.com/" target="_blank" rel="noopener" style="text-decoration:none;display:block;height:100%">
        <div class="card" style="height:100%;cursor:pointer">
          <div style="display:flex;align-items:center;gap:12px;margin-bottom:12px">
            <div style="width:40px;height:40px;border-radius:8px;background:var(--navy);display:flex;align-items:center;justify-content:center;flex-shrink:0">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="var(--goldl)" stroke-width="1.8" stroke-linecap="round"><path d="M15 10l4.55-2.97A1 1 0 0121 8v8a1 1 0 01-1.45.89L15 14M3 8a2 2 0 012-2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2V8z"></path></svg>
            </div>
            <h4 style="font-family:var(--fd);font-size:20px;color:var(--navy)" data-i18n="a_sessions.3">Google Meet</h4>
          </div>
          <p style="color:var(--muted);font-size:14px;line-height:1.65" data-i18n="a_sessions.4">Академски сесии, кратки брифинзи, индивидуални консултации</p>
          <span style="display:inline-flex;align-items:center;gap:4px;margin-top:14px;color:var(--goldd);font-size:13px;font-weight:600;font-family:var(--fb)" data-i18n="a_sessions.5">Отвори Meet →</span>
        </div>
      </a>
      <a href="https://zoom.us/" target="_blank" rel="noopener" style="text-decoration:none;display:block;height:100%">
        <div class="card" style="height:100%;cursor:pointer">
          <div style="display:flex;align-items:center;gap:12px;margin-bottom:12px">
            <div style="width:40px;height:40px;border-radius:8px;background:var(--navy);display:flex;align-items:center;justify-content:center;flex-shrink:0">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="var(--goldl)" stroke-width="1.8" stroke-linecap="round"><path d="M15 10l4.55-2.97A1 1 0 0121 8v8a1 1 0 01-1.45.89L15 14M3 8a2 2 0 012-2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2V8z"></path></svg>
            </div>
            <h4 style="font-family:var(--fd);font-size:20px;color:var(--navy)" data-i18n="a_sessions.6">Zoom</h4>
          </div>
          <p style="color:var(--muted);font-size:14px;line-height:1.65" data-i18n="a_sessions.7">Групни masterclass, вебинари, сертификациски часови</p>
          <span style="display:inline-flex;align-items:center;gap:4px;margin-top:14px;color:var(--goldd);font-size:13px;font-weight:600;font-family:var(--fb)" data-i18n="a_sessions.8">Отвори Zoom →</span>
        </div>
      </a>
      <a href="https://www.webex.com/" target="_blank" rel="noopener" style="text-decoration:none;display:block;height:100%">
        <div class="card" style="height:100%;cursor:pointer">
          <div style="display:flex;align-items:center;gap:12px;margin-bottom:12px">
            <div style="width:40px;height:40px;border-radius:8px;background:var(--navy);display:flex;align-items:center;justify-content:center;flex-shrink:0">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="var(--goldl)" stroke-width="1.8" stroke-linecap="round"><path d="M15 10l4.55-2.97A1 1 0 0121 8v8a1 1 0 01-1.45.89L15 14M3 8a2 2 0 012-2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2V8z"></path></svg>
            </div>
            <h4 style="font-family:var(--fd);font-size:20px;color:var(--navy)" data-i18n="a_sessions.9">Webex</h4>
          </div>
          <p style="color:var(--muted);font-size:14px;line-height:1.65" data-i18n="a_sessions.10">Институционални и корпоративни средини, формален формат</p>
          <span style="display:inline-flex;align-items:center;gap:4px;margin-top:14px;color:var(--goldd);font-size:13px;font-weight:600;font-family:var(--fb)" data-i18n="a_sessions.11">Отвори Webex →</span>
        </div>
      </a>
    </div>
  </div>
</section>

<!-- ═══════════════════════════════════════════════════════
     CERTIFICATION
     ═══════════════════════════════════════════════════════ -->
<!-- WPA INSTITUTIONAL GATEWAY 2026-08-26 START -->
<section id="wpa-institutional-gateway" class="accent">
<div class="container">
<div class="sh"><div class="section-label">Институционална мапа</div><h3 class="section-title">Еден WPA влез. Јасни институционални слоеви.</h3><p class="section-lead">Главната WPA е јавниот влез за програми, услуги и ресурси. WPA Institute е истражувачкиот, методолошкиот и аналитичкиот слој; WPA Journal е уредувачкиот публикациски слој; програмите и Student Desk се професионалниот слој за учење.</p></div>
<div class="g4">
<div class="card"><h4>WPA Institute</h4><p>Истражување · методологија · Протоколометрија · институционална анализа.</p><a class="card-link" href="institute.html">Отвори Institute →</a><br><a class="card-link" href="institute.html#charter">Повелба на Институтот →</a></div>
<div class="card"><h4>Докази и споредбена рамка</h4><p>Официјална библиографија, Главна листа и транспарентни патеки за исправка и докази.</p><a class="card-link" href="bibliography/">Библиографија →</a><br><a class="card-link" href="wpa-global-institutions-master-list.html">Главна листа →</a></div>
<div class="card"><h4>OPC 2027 · Ohrid</h4><p>Следниот конференциски циклус на WPA Institute е во подготовка; датумот и финалното место остануваат предмет на посебна потврда.</p><a class="card-link" href="/opc2027/">OPC 2027 →</a></div>
<div class="card"><h4>Учење и пристап</h4><p>Програмите, рамката за професионална сертификација и WPA Card имаат сопствени јавни страници.</p><a class="card-link" href="programmes.html">Програми →</a><br><a class="card-link" href="wpa-card.html">WPA Card →</a></div>
</div>
</div>
</section>
<!-- WPA INSTITUTIONAL GATEWAY 2026-08-26 END -->
<section id="certification">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="certLabel">Сертификација</div>
      <h3 class="section-title" data-i18n="certH3">Учење со доказ, прогресија и кредибилитет.</h3>
      <p class="section-lead" data-i18n="certP">WPA сертификацијата е замислена како структурирана професионална скала — не само присуство, туку мерлива подготвеност.</p>
    </div>
    <div class="g4">
      <div class="card"><h4 data-i18n="cert1H4">Foundation Certificate</h4><p data-i18n="cert1P">Фундаменти на протокол, етикеција, бон-тон и институционално однесување.</p></div>
      <div class="card"><h4 data-i18n="cert2H4">Professional Certificate</h4><p data-i18n="cert2P">Државен и дипломатски протокол, официјални посети и формална координација.</p></div>
      <div class="card"><h4 data-i18n="cert3H4">Advanced Certificate</h4><p data-i18n="cert3P">Протокол, безбедност, комуникација и мултилатерална подготвеност.</p></div>
      <div class="card"><h4 data-i18n="cert4H4">Trainer / Consultant</h4><p data-i18n="cert4P">Идни обучувачи и напредни едукатори во протокол.</p><ul style="list-style:none;margin-top:12px;display:grid;gap:6px"><li><a class="card-link" href="https://worldprotocolacademy.mk/protocol-professional-track.html" data-i18n="a_certification.1">Protocol Track</a></li><li><a class="card-link" href="https://worldprotocolacademy.mk/communication-presence-track.html" data-i18n="a_certification.2">Communication Track</a></li><li><a class="card-link" href="https://worldprotocolacademy.mk/institutional-diplomatic-track.html" data-i18n="a_certification.3">Institutional Track</a></li></ul></div>
    </div>
    <p style="margin-top:16px;font-size:13px;color:var(--muted)" data-i18n="certDisclaimer">Идната WPA сертификација ќе вклучува правила за оценување, сериски број, идентитет, верификација, корекција и повлекување. Официјалното издавање сè уште не е активно.</p>
    <div style="display:flex;flex-wrap:wrap;gap:12px;margin-top:18px">
      <a href="certification.html" class="btn btn-outline btn-sm" data-i18n="a_certification.4">Отвори целосна Страница за сертификација</a>
      <a href="programme-quality-standard.html" class="btn btn-outline btn-sm">Programme Quality Standard</a>
      <a href="wpa-card.html" class="btn btn-outline btn-sm" data-i18n="a_certification.5">Отвори Страница WPA Card</a>
    </div>
  </div>
</section>

<section id="cert-faq" class="accent">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="a_cert_faq.15">Сертификати и признавање</div>
      <h3 class="section-title" data-i18n="a_cert_faq.1">Сертификација, верификација и институционална јасност</h3>
      <p class="section-lead" data-i18n="a_cert_faq.2">Во моментов WPA не издава официјални сертификати. Објавената сертификациска рамка е во развој. Идните WPA сертификати нема да бидат универзитетски степени, професионални лиценци или автоматски државно/академски признати записи.</p>
    </div>
    <div class="g2">
      <div class="faq-item"><div class="faq-num" data-i18n="a_cert_faq.16">Прашање 01</div><h4 class="faq-q" data-i18n="a_cert_faq.3">Дали WPA програмите се додипломски, последипломски или докторски студии?</h4><p class="faq-a" data-i18n="a_cert_faq.4">Не. WPA програмите не се универзитетски студиски циклуси и не се претставуваат како bachelor, master или doctorate degrees. Светска академија за протокол — World Protocol Academy е независна дигитална образовна, истражувачка и авторска платформа во развојна, тест и пробна фаза — 2026 и професионална платформа која нуди structured non-degree professional education, certification pathways и institutional training.</p></div>
      <div class="faq-item"><div class="faq-num" data-i18n="a_cert_faq.17">Прашање 02</div><h4 class="faq-q" data-i18n="a_cert_faq.5">Тогаш што претставуваат WPA програмите?</h4><p class="faq-a" data-i18n="a_cert_faq.6">WPA програмите се професионални non-degree патеки во развој со дефинирана структура, исходи од учењето, правила за оценување и практична примена. Официјалната сертификација се активира само по исполнување на governance, identity, privacy и verification контролите.</p></div>
      <div class="faq-item"><div class="faq-num" data-i18n="a_cert_faq.18">Прашање 03</div><h4 class="faq-q" data-i18n="a_cert_faq.7">Како да се разберат четирите WPA нивоа?</h4><p class="faq-a" data-i18n="a_cert_faq.8">Канонската професионална прогресија е Foundation, Professional, Advanced и Trainer / Consultant. Тоа е non-degree професионална патека, а не формален универзитетски degree system.</p></div>
      <div class="faq-item"><div class="faq-num" data-i18n="a_cert_faq.19">Прашање 04</div><h4 class="faq-q" data-i18n="a_cert_faq.9">Дали WPA сертификатите се признаени во светот?</h4><p class="faq-a" data-i18n="a_cert_faq.10">WPA не тврди автоматско светско, државно или академско признавање. Идните сертификати се замислени како независни професионални записи за завршена WPA програма и оценување; нивното признавање зависи од секоја надворешна институција, работодавач, регулатор или јурисдикција.</p></div>
      <div class="faq-item"><div class="faq-num" data-i18n="a_cert_faq.20">Прашање 05</div><h4 class="faq-q" data-i18n="a_cert_faq.11">Што му кажува WPA сертификатот на работодавач или партнер?</h4><p class="faq-a" data-i18n="a_cert_faq.12">По активирање на системот, валидно издаден WPA сертификат ќе потврдува завршување на соодветна програма и оценување според објавени правила. Тој нема да претставува академски степен, професионална лиценца или гаранција за надворешно признавање.</p></div>
      <div class="faq-item"><div class="faq-num" data-i18n="a_cert_faq.21">Прашање 06</div><h4 class="faq-q" data-i18n="a_cert_faq.13">Дали WPA ќе има систем за верификација?</h4><p class="faq-a" data-i18n="a_cert_faq.14">Планиран е verification модел со сериски број, идентитет, programme traceability, correction/revocation и минимален јавен verification record. Официјалното издавање и јавниот registry остануваат неактивни додека тие контроли не бидат реално имплементирани и одобрени преку Human Gate.</p></div>
    </div>
  </div>
</section>

<!-- AI -->
<section id="ai" class="accent">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="aiLabel">AI протокол асистент</div>
      <h3 class="section-title" data-i18n="aiH3">Virtual Sande — ментор, коуч и протоколарен советник.</h3>
       <div class="wpa-ai-command-card" style="margin:24px 0;padding:22px;border:1px solid rgba(212,175,55,.45);border-radius:18px;background:linear-gradient(135deg,rgba(18,18,24,.96),rgba(45,32,12,.92));box-shadow:0 14px 35px rgba(0,0,0,.25);">
  <div style="font-size:13px;letter-spacing:.12em;text-transform:uppercase;color:#d4af37;margin-bottom:8px;" data-i18n="a_ai.10">
    НОВО · WPA ВИ ЛАБОРАТОРИЈА
  </div>

  <h3 style="margin:0 0 10px;font-size:26px;color:#fff;" data-i18n="a_ai.1">
    WPA команден центар со повеќе AI системи
  </h3>

  <p style="margin:0 0 18px;color:#e8e0c8;line-height:1.6;" data-i18n="a_ai.2">
    Едно командно место за споредба на повеќе AI советници, анализа на одговори и создавање WPA консензус.
  </p>

  <a href="https://worldprotocolacademy.mk/ai/" target="_blank" rel="noopener" style="display:inline-block;padding:12px 18px;border-radius:999px;background:#d4af37;color:#111;font-weight:800;text-decoration:none;" data-i18n="a_ai.3">
    Отвори WPA команден центар со повеќе AI системи →
  </a>
</div>
      <p class="section-lead" data-i18n="aiP">ВИ слојот на WPA е создаден да поддржи учење, ревизија, протоколарни сценарија и самопроценка.</p>
       <div class="ai-command-center-link">
  <h3 data-i18n="a_ai.4">WPA команден центар со повеќе AI системи</h3>
  <p data-i18n="a_ai.5">Едно командно место за споредба на повеќе AI советници и создавање WPA консензус.</p>
  <a href="https://worldprotocolacademy.mk/ai/" target="_blank" rel="noopener" data-i18n="a_ai.6">
    Отвори WPA команден центар со повеќе AI системи
  </a>
</div>
    </div>
    <div class="g4">
      <div class="card"><span class="card-kicker" data-i18n="ai1Kick">Мод 1</span><h4 data-i18n="ai1H4">Учи</h4><p data-i18n="ai1P">Дефиниции, структурирани објаснувања и академско водење.</p></div>
      <div class="card"><span class="card-kicker" data-i18n="ai2Kick">Мод 2</span><h4 data-i18n="ai2H4">Вежбај</h4><p data-i18n="ai2P">Мини-тестови, прашања за вежбање и испитни подготовки.</p></div>
      <div class="card"><span class="card-kicker" data-i18n="ai3Kick">Мод 3</span><h4 data-i18n="ai3H4">Советувај</h4><p data-i18n="ai3P">Насоки за седење, протоколарен ред, посети и формално однесување.</p></div>
      <div class="card"><span class="card-kicker" data-i18n="ai4Kick">Мод 4</span><h4 data-i18n="ai4H4">Коуч</h4><p data-i18n="ai4P">Поддршка за јавно говорење, камера и институционални пораки.</p></div>
    </div>
    <div style="margin-top:20px;padding:24px 28px;border:1px solid rgba(201,168,76,.35);border-radius:var(--r2);background:linear-gradient(135deg,var(--navy),var(--navy2));display:flex;align-items:center;justify-content:space-between;gap:20px;flex-wrap:wrap">
      <div><div style="font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1px;color:var(--goldl);font-family:var(--fb);margin-bottom:6px" data-i18n="a_ai.11">Специјализиран AI модул</div><h4 style="font-family:var(--fp);font-size:22px;color:var(--white);margin-bottom:6px" data-i18n="a_ai.7">Protocol Symbols Lab</h4><p style="color:rgba(255,255,255,.65);font-size:14px;max-width:560px" data-i18n="a_ai.8">Строго фактографски модул за знамиња, химни, грбови и протоколарни симболи. Zero-hallucination target and verification standard — not an absolute guarantee.</p></div>
      <a href="wpaws/protocol-symbols/" class="btn btn-gold" style="flex-shrink:0" data-i18n="a_ai.9">Отвори Protocol Symbols Lab</a>
    </div>
  </div>
</section>

<section id="institutional">
  <div class="container">
    <div class="sh"><div class="section-label" data-i18n="instLabel">Институционална обука</div><h3 class="section-title" data-i18n="instH3">Структурирана, прилагодена и извршно подготвена.</h3></div>
    <div class="g4">
      <div class="card"><h4 data-i18n="inst1H4">Структурирани институционални програми</h4><p data-i18n="inst1P">Подолги модуларни процеси за протоколарни тимови, институции и организирани групи.</p></div>
      <div class="card"><h4 data-i18n="inst2H4">Извршни брифинзи</h4><p data-i18n="inst2P">Кратка, фокусирана и високо ниво подготовка за функционери, шефови на кабинети, говорници и домаќини.</p></div>
      <div class="card"><h4 data-i18n="inst3H4">Годишни советодавни партнерства</h4><p data-i18n="inst3P">Континуирана поддршка, протоколарни насоки, брифинзи и прилагоден институционален развој.</p></div>
      <div class="card"><h4 data-i18n="inst4H4">Дигитални пакети за учење</h4><p data-i18n="inst4P">Прилагодени материјали, квизови, AI поддршка и протоколарни алатки за професионални средини.</p></div>
    </div>
  </div>
</section>

<!-- PRICING -->
<section id="pricing">
  <div class="container">
    <div class="sh"><div class="section-label" data-i18n="pricingLabel">Пристап и членство</div><h3 class="section-title" data-i18n="pricingH3">Изберете го нивото што одговара на вашата патека.</h3><p class="muted" data-i18n="plannedAccessNote">Цените и наплатата ќе бидат активирани само по воспоставување соодветна правна, платежна и етичка рамка.</p></div>
    <div class="pricing-grid">
      <div class="price-card"><div class="price-badge" data-i18n="a_pricing.21">Бесплатно</div><h4 data-i18n="pr1H4">Основен пристап</h4><div class="price-amount" data-i18n="priceFree">Бесплатно</div><p class="price-text" data-i18n="pr1Text">За основни дефиниции, кратки одговори и вовед во протокол.</p><ul class="price-list"><li data-i18n="a_pricing.1">Кратки одговори од бот</li><li data-i18n="a_pricing.2">Основни лекции и поими</li><li data-i18n="a_pricing.3">Преглед на патеките за учење</li></ul><a class="btn btn-outline price-btn" href="#about" data-i18n="pr1Btn">Започни бесплатно</a></div>
      <div class="price-card featured"><div class="price-badge" data-i18n="a_pricing.22">WPA Pro</div><h4 data-i18n="pr2H4">Професионално ниво</h4><div class="price-amount" data-i18n="pricePlanned">Планирано</div><p class="price-text" data-i18n="pr2Text">За подлабоки одговори, premium lessons и напредна подготовка.</p><ul class="price-list"><li data-i18n="a_pricing.5">Подолги и попрецизни одговори</li><li data-i18n="a_pricing.6">Премиум лекции</li><li data-i18n="a_pricing.7">Сценарија за вежбање</li></ul><a class="btn btn-gold price-btn" href="mailto:worldprotocolacademy@gmail.com?subject=WPA%20Pro%20Membership" data-i18n="pr2Btn">Контактирај за Pro</a></div>
      <div class="price-card"><div class="price-badge" data-i18n="a_pricing.23">Academic Pro</div><h4 data-i18n="pr3H4">Академско ниво</h4><div class="price-amount" data-i18n="pricePlanned">Планирано</div><p class="price-text" data-i18n="pr3Text">За студенти, истражувачи и сериозна академска подготовка.</p><ul class="price-list"><li data-i18n="a_pricing.9">Напредни патеки за учење</li><li data-i18n="a_pricing.10">Подготовка за сертификати</li><li data-i18n="a_pricing.11">Академски Virtual Sande</li></ul><a class="btn btn-outline price-btn" href="mailto:worldprotocolacademy@gmail.com?subject=WPA%20Academic%20Pro" data-i18n="pr3Btn">Контактирај за Academic</a></div>
      <div class="price-card"><div class="price-badge" data-i18n="a_pricing.24">Институционално</div><h4 data-i18n="pr4H4">Извршно / Институционално</h4><div class="price-amount" style="font-size:26px" data-i18n="a_pricing.25">По договор</div><p class="price-text" data-i18n="pr4Text">За министерства, амбасади, универзитети и извршни тимови.</p><ul class="price-list"><li data-i18n="a_pricing.12">Прилагодени пакети за обука</li><li data-i18n="a_pricing.13">Meet / Zoom / Webex</li><li data-i18n="a_pricing.14">Годишни партнерства</li></ul><a class="btn btn-navy price-btn" href="mailto:worldprotocolacademy@gmail.com?subject=WPA%20Institutional%20Inquiry" data-i18n="pr4Btn">Побарај понуда</a></div>
    </div>
    <div style="padding:28px 30px;border:1px solid var(--line);border-radius:var(--r2);background:var(--white);box-shadow:var(--sh)">
      <div style="display:flex;align-items:center;justify-content:space-between;gap:16px;flex-wrap:wrap;margin-bottom:20px">
        <div>
          <div class="section-label" style="margin-bottom:6px" data-i18n="a_pricing.26">Начини на плаќање</div>
          <h4 style="font-family:var(--fd);font-size:20px;color:var(--navy)" data-i18n="a_pricing.15">Планирани пристапни нивоа</h4>
        </div>
        <a href="mailto:worldprotocolacademy@gmail.com" class="btn btn-outline btn-sm" data-i18n="a_pricing.16">Изрази интерес →</a>
      </div>
      <p class="price-text" data-i18n="paymentPlannedNote">Платежните методи ќе бидат објавени по активирање на правната и платежната рамка. Моментално нема активен линк за плаќање.</p>
      <p id="pricing-contact" style="font-size:13px;color:var(--muted);padding-top:14px;border-top:1px solid var(--line)" data-i18n-html="a_pricing_contact.1">
        Pre-launch пристап · Директните checkout линкови ќе бидат достапни по официјалната активација на платежниот портал. Тековните цени се индикативни. За изразување интерес (Request Access) контактирајте: <a href="mailto:worldprotocolacademy@gmail.com" style="color:var(--goldd);font-weight:600">worldprotocolacademy@gmail.com</a> — директни checkout линкови ќе бидат достапни со активирање на платежниот портал.
      </p>
    </div></div>

</section>

<!-- WPA INSTITUTIONAL OPERATING ARCHITECTURE v3.1 START -->
<section id="wpa-ai-delivery-architecture" aria-label="WPA human-governed agentic institutional architecture" style="padding:72px 24px;background:#f7f3e8;border-top:1px solid #d8d2bc;border-bottom:1px solid #d8d2bc;color:#172b3c;">
<div style="max-width:1180px;margin:0 auto"><div style="font:800 11px/1.4 system-ui,sans-serif;letter-spacing:.16em;text-transform:uppercase;color:#80651d;margin-bottom:10px">WPA Institute · HGAIM · Истражување · Докази · Човечка власт</div>
<h2 style="font-family:Georgia,serif;font-size:clamp(30px,4vw,46px);color:#0d1f3c;margin:0 0 14px">WPA Human-Governed Agentic Institution Model · HGAIM</h2>
<p style="max-width:980px;font-size:16px;line-height:1.75;color:#334b5e"><strong>Оперативно автоматизирано; институционално управувано од човек.</strong> Долгорочната цел на WPA е целосен агентски животен циклус на Институтот што ги поврзува истражувањето, анализата, објавувањето, професионалната практика и контролираното учење. ВИ може да координира, подготвува и препорачува; институционалните дејства со последици остануваат предмет на овластено човечко одобрување.</p>
<p style="padding:12px 15px;background:#fff;border-left:4px solid #c9a84c;font-size:12.5px;color:#536777"><strong>Дисциплина на статусот:</strong> HGAIM е работен институционален модел на WPA, а не надворешен стандард или тврдење за светско првенство. WPA јасно ги разликува статусите LIVE, LIMITED PRODUCTION, STAGING, BETA, PROTOTYPE, PLANNED и CANDIDATE REGISTRY.</p>
<div style="padding:16px 18px;background:#0d1f3c;color:#f8f4ee;font:700 12.5px/1.7 system-ui,sans-serif">Човечка власт → Доктринарно јадро → Стратешко ВИ јадро → Virtual Sande → WPAWS 17 извршни агенти → до 80 ограничени работни места → Порта за докази → Безбедносна порта → Човечко одобрување → WPA резултат</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:14px;margin-top:20px">
<article><h3>Човечка власт + Доктринарно јадро</h3><p>Проверки на вистинитост, доктрина, авторско ДНК и отстапување. Нема автоматско менување на доктрината и нема WPA дејство со последици без применливата Човечка порта.</p></article>
<article><h3>Virtual Sande · LIVE v35.1.1</h3><p>Централен ВИ интерфејс и оркестрациски слој со дисциплина на извори. v35.2 Connected Vessels останува staging кандидат, а не канонско production издание.</p></article>
<article><h3>WPAWS 11.1.7 · 17 Executive Agents</h3><p>Управувана академска и институционална работна средина за пишување, анализа, ревизија, цитирање, протокол, дипломатија, безбедност, објавување и контрола на квалитет.</p></article>
<article><h3>Council-80 · Ограничен капацитет</h3><p>До 80 ограничени работни места. Капацитетот не значи 80 постојано активни автономни агенти; потребни се одобрена активација и ограничени мандати.</p></article>
<article><h3>Council-54 · Регистар на кандидати</h3><p>Кандидатски места за надворешни ВИ системи. Наведено место не значи достапност на API, партнерство, поддршка или учество на давателот.</p></article>
<article><h3>Доказен тек</h3><p>Јавни или овластени извори → WPA Watch → Academic Search Hub → Протоколометрија → WPAWS / Virtual Sande → ревизија на докази → резултат прегледан од човек.</p></article>
<article><h3>Проактивен животен циклус на Академијата</h3><p>Десет управувани фази од пријавување до завршување и овластување на сертификат. Реалното запишување, плаќање и официјално издавање сертификати остануваат оневозможени додека не постојат одобрен backend и соодветни ревизии.</p></article>
<article><h3>Академски докази и исправка</h3><p>[[WPA:academic]] публикации = [[WPA:books]] монографии/прирачници + [[WPA:dissertation]] докторска дисертација + [[WPA:papers]] труд/прилог, со DOI/COBISS докази, доказно потекло и право на исправка.</p></article>
</div>
<p style="margin-top:20px;padding:15px;background:#fffdf5;border-left:4px solid #9c8336"><strong>Дисциплина на изданието:</strong> Превентивна усогласеност на изворите → овластени/јавни извори → мапирање на докази → безбедносна ревизија → човечко одобрување. Непознати права на изворот се затвораат по принцип fail-closed. Не се тврди разузнавачка, надзорна, истражна или автономна оперативна власт.</p>
<p><a href="/data/wpa-human-governed-agentic-institution-model.json">HGAIM manifest</a> · <a href="/data/wpa-institutional-operating-architecture.json">Architecture map</a> · <a href="/data/wpa-academic-quality-standard.json">Academic Quality Standard</a> · <a href="/data/wpa-public-evidence-index.json">Public Evidence Index</a></p>
<p style="font-size:11.5px;color:#5c6f7d">Образовните и сертификациските текови се една контролирана област на примена во пошироката архитектура на Институтот. WPA не тврди универзитетски статус, државна акредитација, поддршка од даватели или ВИ deployment за надворешни клиенти без посебни проверливи докази.</p></div></section>
<!-- WPA INSTITUTIONAL OPERATING ARCHITECTURE v3.1 END -->
<!-- PUBLICATIONS -->
<section class="accent" data-wpa-bib-metrics="20260826" aria-label="Canonical WPA publication metrics">
  <div class="container">
    <div class="section-label">Канонски публикациски метрики · 22 ноември 2026</div>
    <h3 class="section-title">[[WPA:academic]] академски публикации · [[WPA:total]] WPA Zenodo записи</h3>
    <p class="section-lead">Канонската библиографија на WPA е извор на вистината за публикациските бројки: <strong>[[WPA:books]] монографии и прирачници + [[WPA:dissertation]] докторска дисертација + [[WPA:papers]] труд/прилог = [[WPA:academic]] академски публикации</strong>. Одделниот WPA Zenodo корпус содржи <strong>[[WPA:wp]] Working Papers + [[WPA:pn]] Protocol Notes + [[WPA:sr]] Global Strategic Plan = [[WPA:total]] записи</strong>.</p><p><strong>WP-016 (22.11.2026):</strong> <a href="/scholar/wpa-wp-016.html">„Видливиот мандат“ / The Visible Mandate</a> — R27, 22 стр., нерецензиран работен труд. <a href="https://doi.org/10.5281/zenodo.24446404">Zenodo DOI</a>.</p>
    <p><a class="btn btn-outline btn-sm" href="/bibliography/">Официјална библиографија →</a> <a class="btn btn-outline btn-sm" href="/working-papers/">WPA Zenodo индекс →</a></p>
  </div>
</section>
<section id="publications" class="accent">
  <div class="container">
    <div class="sh"><div class="section-label" data-i18n="pubLabel">Публикации</div><h3 class="section-title" data-i18n="pubH3">Интелектуалната основа на WPA.</h3></div>
    <div class="hub-grid">
      <div class="hub"><h4 data-i18n="a_publications.1">Книги и монографии</h4><p data-i18n="a_publications.2">[[WPA:books]] монографии и прирачници, [[WPA:dissertation]] докторска дисертација, [[WPA:papers]] научен труд и прилог — [[WPA:academic]] публикации вкупно.</p><div class="pills"><span class="pill" data-i18n="a_publications.3">[[WPA:books]] монографии и прирачници</span><span class="pill" data-i18n="a_publications.4">[[WPA:dissertation]] докторска дисертација</span><span class="pill" data-i18n="a_publications.5">[[WPA:papers]] научен труд и прилог</span></div><a class="hub-link" href="https://worldprotocolacademy.mk/bibliography/" data-i18n="a_publications.6">Разгледајте ја библиографијата →</a></div>
      <div class="hub"><h4 data-i18n="a_publications.7">Научни трудови</h4><p data-i18n="a_publications.8">[[WPA:papers]] научен труд и прилог; овластени PDF-изданија се поврзани каде што правата за републикација го дозволуваат тоа.</p><div class="pills"><span class="pill" data-i18n="a_publications.9">[[WPA:papers]] труд</span><span class="pill" data-i18n="a_publications.10">Овластени PDF-изданија каде се достапни</span></div><a class="hub-link" href="https://worldprotocolacademy.mk/papers.html" data-i18n="a_publications.11">Отворете ги трудовите →</a></div>
    </div>
    <article class="wpa-latest-pn" id="wpa-pn-003" aria-labelledby="wpa-pn-003-title">
      <div class="wpa-latest-pn-grid">
        <div>
          <div class="wpa-latest-pn-kicker">Избрана Zenodo публикација · WPA Protocol Note бр. 003</div>
          <h4 id="wpa-pn-003-title">Инвалидите 2026 — Самитот на Коалицијата на волонтерите и Денот на Бастилја</h4>
          <div class="wpa-latest-pn-en">Les Invalides 2026 — The Coalition of the Willing Summit and Bastille Day, Paris, 13–14 July 2026</div>
          <p>Двојазична, изворно проверена протоколарна белешка што ги операционализира chrono-binding, ceremonial condensation и Evidence Ladder+ преку анализа на пристигнувачката архитектура, гестуалниот регистар, знаменската геометрија и македонското прво учество.</p>
          <div class="wpa-latest-pn-meta"><span>Верзија 1.0</span><span>16 јули 2026</span><span>DOI 10.5281/zenodo.21390763</span><span>CC BY-NC-ND 4.0</span></div>
        </div>
        <div class="wpa-latest-pn-actions">
          <a class="btn btn-gold" href="https://doi.org/10.5281/zenodo.21390763" target="_blank" rel="noopener">Отвори на Zenodo →</a>
          <a class="btn btn-ghost" href="https://worldprotocolacademy.mk/bibliography/#pn-003">Библиографски запис →</a>
        </div>
      </div>
    </article>
    <div class="pub-grid">
      <div class="pub-card"><div class="pub-cover"><picture class="wpa-picture"><source srcset="https://worldprotocolacademy.mk/state-protocol-cover.webp" type="image/webp"><img src="https://worldprotocolacademy.mk/state-protocol-cover.jpg" alt="Државен протокол" onerror="this.style.display='none'" decoding="async" loading="lazy" width="2048" height="1007"></picture><div class="pub-spine" data-i18n="a_publications.24">Државен протокол</div></div><div class="pub-body"><h4 data-i18n="a_publications.12">Државен протокол</h4><p data-i18n="a_publications.13">Протоколарни системи и институционална логика.</p><a href="https://worldprotocolacademy.mk/book1-protocol.html" data-i18n="a_publications.14">Отворете →</a></div></div>
      <div class="pub-card"><div class="pub-cover"><picture class="wpa-picture"><source srcset="https://worldprotocolacademy.mk/conference-handbook-cover.webp" type="image/webp"><img src="https://worldprotocolacademy.mk/conference-handbook-cover.jpg" alt="Конференциски прирачник" onerror="this.style.display='none'" decoding="async" loading="lazy" width="2048" height="1433"></picture><div class="pub-spine" data-i18n="a_publications.25">Конференциски прирачник</div></div><div class="pub-body"><h4 data-i18n="a_publications.15">Конференциски прирачник</h4><p data-i18n="a_publications.16">Практични насоки за конференции и настани.</p><a href="https://worldprotocolacademy.mk/book2-conference.html" data-i18n="a_publications.17">Отворете →</a></div></div>
      <div class="pub-card"><div class="pub-cover"><picture class="wpa-picture"><source srcset="https://worldprotocolacademy.mk/diplomacy-security-cover.webp" type="image/webp"><img src="https://worldprotocolacademy.mk/diplomacy-security-cover.jpg" alt="Дипломатија и безбедност" onerror="this.style.display='none'" decoding="async" loading="lazy" width="4547" height="3071"></picture><div class="pub-spine" data-i18n="a_publications.26">Дипломатија и безбедност</div></div><div class="pub-body"><h4 data-i18n="a_publications.18">Дипломатија, протокол и безбедност</h4><p data-i18n="a_publications.19">Формален поредок и стратешка свест.</p><a href="https://worldprotocolacademy.mk/book3-diplomacy.html" data-i18n="a_publications.20">Отворете →</a></div></div>
      <div class="pub-card"><div class="pub-cover"><picture class="wpa-picture"><source srcset="https://worldprotocolacademy.mk/digital-era-cover.webp" type="image/webp"><img src="https://worldprotocolacademy.mk/digital-era-cover.jpg" alt="Дигитална ера" onerror="this.style.display='none'" decoding="async" loading="lazy" width="4370" height="2953"></picture><div class="pub-spine" data-i18n="a_publications.27">Дигитална ера</div></div><div class="pub-body"><h4 data-i18n="a_publications.21">Дигитална ера</h4><p data-i18n="a_publications.22">Протокол и дипломатија во современа средина.</p><a href="https://worldprotocolacademy.mk/book4-digital-era.html" data-i18n="a_publications.23">Отворете →</a></div></div>
      <div class="pub-card"><div class="pub-cover"><picture class="wpa-picture"><img src="https://worldprotocolacademy.mk/assets/images/books/state-symbols-2026-cover.svg" alt="Протокол на државни симболи, химни и национални денови" onerror="this.style.display='none'" decoding="async" loading="lazy"></picture><div class="pub-spine" data-i18n="a_publications.31">Државни симболи, химни и национални денови</div></div><div class="pub-body"><h4 data-i18n="a_publications.28">Протокол на државни симболи, химни и национални денови</h4><p data-i18n="a_publications.29">95 календарски записи · 197 држави и протоколарни ентитети · знамиња, химни, национални денови и оперативен протокол.</p><a href="https://worldprotocolacademy.mk/book5-state-symbols.html" data-i18n="a_publications.30">Отворете →</a></div></div>
    </div>
  </div>
</section>

<section id="bibliography" style="padding:88px 0;background:var(--cream2);border-top:1px solid var(--line);border-bottom:1px solid var(--line)">
  <div class="container">
    <div class="sh">
      <div class="section-label" data-i18n="a_bibliography.5">Официјална библиографија</div>
      <h3 class="section-title" data-i18n="a_bibliography.1">Библиографија на World Protocol Academy</h3>
      <p class="section-lead" data-i18n="a_bibliography.2">Доц. д-р Санде Смиљанов · Автор · Истражувач · Креатор на платформата</p>
    </div>
    <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:16px;margin-bottom:32px">
      <div style="padding:20px 22px;background:var(--navy);color:var(--goldl);border-radius:var(--r2);text-align:center">
        <div style="font-family:var(--fp);font-size:40px;font-weight:700;line-height:1">[[WPA:academic]]</div>
        <div style="font-size:12px;font-family:var(--fb);margin-top:4px;opacity:.8" data-i18n="a_bibliography.6">Вкупно публикации</div>
      </div>
      <div style="padding:20px 22px;background:var(--navy);color:var(--goldl);border-radius:var(--r2);text-align:center">
        <div style="font-family:var(--fp);font-size:40px;font-weight:700;line-height:1">[[WPA:books]]</div>
        <div style="font-size:12px;font-family:var(--fb);margin-top:4px;opacity:.8" data-i18n="a_bibliography.7">Монографии и прирачници</div>
      </div>
      <div style="padding:20px 22px;background:var(--navy);color:var(--goldl);border-radius:var(--r2);text-align:center">
        <div style="font-family:var(--fp);font-size:40px;font-weight:700;line-height:1">1</div>
        <div style="font-size:12px;font-family:var(--fb);margin-top:4px;opacity:.8" data-i18n="a_bibliography.8">Докторска дисертација</div>
      </div>
      <div style="padding:20px 22px;background:var(--navy);color:var(--goldl);border-radius:var(--r2);text-align:center">
        <div style="font-family:var(--fp);font-size:40px;font-weight:700;line-height:1">19</div>
        <div style="font-size:12px;font-family:var(--fb);margin-top:4px;opacity:.8" data-i18n="a_bibliography.9">Научни трудови и прилози</div>
      </div>
    </div>
    <div style="padding:20px 24px;background:var(--white);border:1px solid var(--line);border-radius:var(--r2);box-shadow:var(--sh);display:flex;align-items:center;justify-content:space-between;gap:20px;flex-wrap:wrap">
      <div>
        <div style="font-size:10.5px;font-weight:700;text-transform:uppercase;letter-spacing:1px;color:var(--goldd);font-family:var(--fb);margin-bottom:6px" data-i18n="a_bibliography.10">Монографии · Дисертација · Научни трудови</div>
        <p style="font-size:15px;color:var(--text);font-family:var(--fd);font-style:italic" data-i18n="a_bibliography.3">Целосната официјална библиографија со верифицирани библиографски записи, ISBN, ISSN, DOI и институционални линкови.</p>
      </div>
      <a href="https://worldprotocolacademy.mk/bibliography/" class="btn btn-gold" style="flex-shrink:0" data-i18n="a_bibliography.4">Отвори официјална библиографија →</a>
    </div>
  </div>
</section>

<!-- PRESENCE -->
<section id="presence">
  <div class="container">
    <div class="sh"><div class="section-label" data-i18n="presenceLabel">Поврзување и присуство</div><h3 class="section-title" data-i18n="presenceH3">Официјални канали и академско присуство.</h3></div>
    <div class="g2">
      <div class="card"><span class="card-kicker" data-i18n="a_presence.1">Официјални WPA канали</span><h4 data-i18n="pres1H4">Следете ја World Protocol Academy</h4><div class="plinks"><a class="plink" id="wpaLinkedInOfficialPresence" href="https://www.linkedin.com/company/144955033/" target="_blank" rel="noopener noreferrer" translate="no" data-no-i18n="true"><span>LinkedIn — World Protocol Academy</span><span aria-hidden="true">→</span></a><a class="plink" href="https://www.facebook.com/share/1H2fegtsbr/" target="_blank" rel="noopener" data-i18n-html="a_presence.2"><span>Facebook</span><span>Отвори →</span></a><a class="plink" href="https://www.instagram.com/worldprotocolacademy/" target="_blank" rel="noopener" data-i18n-html="a_presence.3"><span>Instagram</span><span>Отвори →</span></a><a class="plink" href="https://x.com/world_acad66822" target="_blank" rel="noopener" data-i18n-html="a_presence.4"><span>X / Twitter</span><span>Отвори →</span></a><a class="plink" href="https://www.tiktok.com/@world.protocol.academy" target="_blank" rel="noopener" data-i18n-html="a_presence.5"><span>TikTok</span><span>Отвори →</span></a><a class="plink" href="https://www.youtube.com/@worldprotocolacademy" target="_blank" rel="noopener" data-i18n-html="a_presence.6"><span>YouTube</span><span>Отвори →</span></a></div></div>
      <div class="card"><span class="card-kicker" data-i18n="pres2Kick">Академски профили</span><h4 data-i18n="pres2H4">Академски и институционален отпечаток</h4><div class="plinks"><a class="plink" href="https://www.europaprima.com/instructor/sande-smilanov/" target="_blank" rel="noopener" data-i18n-html="a_presence.7"><span>Europa Prima</span><span>Отвори →</span></a><a class="plink" href="https://scholar.google.com/citations?authuser=1&amp;user=5XDYIA0AAAAJ" target="_blank" rel="noopener" data-i18n-html="a_presence.8"><span>Google Scholar</span><span>Отвори →</span></a><a class="plink" href="https://orcid.org/0009-0008-3219-394X" target="_blank" rel="noopener" data-i18n-html="a_presence.9"><span>ORCID 0009-0008-3219-394X</span><span>Отвори →</span></a><a class="plink" href="https://www.linkedin.com/in/sande-smiljanov-phd/" target="_blank" rel="noopener" data-i18n-html="a_presence.10"><span>LinkedIn</span><span>Отвори →</span></a><a class="plink" href="https://www.researchgate.net/profile/Sande-Smiljanov-2" target="_blank" rel="noopener" data-i18n-html="a_presence.11"><span>ResearchGate</span><span>Отвори →</span></a><a class="plink" href="https://independent.academia.edu/SandeSmiljanov" target="_blank" rel="noopener" data-i18n-html="a_presence.12"><span>Academia.edu</span><span>Отвори →</span></a><a class="plink" href="https://adscientificindex.com/scientist/-sande-smiljanov/5285340/" target="_blank" rel="noopener" data-i18n-html="a_presence.13"><span>AD Scientific Index</span><span>Отвори →</span></a></div></div>
    </div>
  </div>
</section>

<!-- FOUNDER -->
<section id="platform-creator" class="accent">
  <div class="container">
    <div class="sh">
      <div class="section-label" >Креатор на платформата</div>
      <h3 class="section-title" >Авторски креирана платформа. Академска по дух. Професионална по изведба.</h3>
    </div>

    <div class="platform-creator-grid">
      <div class="platform-creator-photo" style="position:relative;max-width:380px;margin:0 auto;background:linear-gradient(135deg,#5f4716 0%,#9a7728 35%,#c9a84c 58%,#6f5418 100%);padding:12px;border:2px solid #7b5f1f;box-shadow:0 18px 55px rgba(111,84,24,.30);">
        <picture class="wpa-picture"><source srcset="/Founder.webp?v=20260626" type="image/webp"><img src="/Founder.jpg?v=20260626" alt="Доц. д-р Санде Смиљанов" style="width:100%;max-height:430px;object-fit:cover;display:block;border-radius:6px;filter:contrast(1.02) saturate(1.03);" decoding="async" loading="lazy" width="544" height="545"></picture>
      </div>

      <div class="platform-creator-content">
        <div class="card-kicker" data-i18n="a_platform_creator.4">Автор · Истражувач · Креатор на платформата</div>

        <h3 style="font-family:var(--fp);font-size:40px;color:var(--navy);margin-bottom:8px" data-i18n="platformCreatorName">
          Доц. д-р Санде Смиљанов
        </h3>

        <p class="platform-creator-title" data-i18n="a_platform_creator.1">
          Автор · Истражувач · Креатор на платформата
        </p>

        <p >
          Креатор на платформата World Protocol Academy. Доктор на науки (Ss. Cyril and Methodius University). Академска афилијација: International University Europa Prima. Автор на [[WPA:books]] монографии и прирачници, [[WPA:dissertation]] докторска дисертација и [[WPA:papers]] научни трудови и прилози ([[WPA:academic]] вкупно публикации).
        </p>

        <p >
          25+ години практично дипломатско и протоколарно искуство.
        </p>

        <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin:22px 0">
          <div class="pill" style="justify-content:center" data-i18n="a_platform_creator.5">[[WPA:academic]] публикации</div>
          <div class="pill" style="justify-content:center" data-i18n="a_platform_creator.6">25+ години</div>
          <div class="pill" style="justify-content:center" data-i18n="a_platform_creator.7">Авторска WPA платформа</div>
        </div>

        <div class="doctrine">
          <p data-i18n-html="a_platform_creator.2">„Преговарањето е опционално.<br>Протоколот е апсолутен.“</p>
          <small data-i18n="a_platform_creator.3">— Доктрина на Доц. д-р Санде Смиљанов</small>
        </div>

        <p  style="margin-top:18px">
          WPA е изградена врз модел воден од креатор на платформата кој комбинира реално институционално искуство, академски публикации, структурирано учење и архитектура насочена кон иднината.
        </p>
      </div>
    </div>
  </div>
</section>

<section id="sources-policy">
  <div class="container">
    <div style="display:grid;grid-template-columns:1.1fr .9fr;gap:56px;align-items:start">
      <div>
        <div class="sh">
          <div class="section-label" data-i18n="a_sources_policy.15">Извори, авторство и образовна употреба</div>
          <h3 class="section-title" data-i18n="a_sources_policy.1">Употреба на извори, авторство и образовна обработка во WPA</h3>
        </div>
        <p style="font-size:15.5px;color:var(--muted);line-height:1.75;margin-bottom:16px" data-i18n="a_sources_policy.2">
          World Protocol Academy признава дека протоколот, дипломатијата, етикецијата, институционалната комуникација и сродните области се изградени низ долг историски и академски развој од бројни автори, институции, школи и професионални практики.
        </p>
        <p style="font-size:15.5px;color:var(--muted);line-height:1.75;margin-bottom:16px" data-i18n="a_sources_policy.3">
          WPA не тврди авторство над самите дисциплини, над општопознатите факти, над историските концепти или над стандардните професионални поими. Авторството на WPA се однесува на нејзината редакциска обработка, програма, систематизација, педагошка архитектура, класификација, платформа, question-bank logic и оригинално формулиран образовен израз.
        </p>
        <p style="font-size:15.5px;color:var(--muted);line-height:1.75;margin-bottom:16px" data-i18n="a_sources_policy.4">
          Во своите програми, прашања, одговори и AI-поддржани содржини, WPA може да користи општи дефиниции, парафразирани објаснувања, кратки атрибуирани упатувања и структурирани образовни формулации засновани врз релевантна литература и признати извори.
        </p>
        <p style="font-size:15.5px;color:var(--muted);line-height:1.75;margin-bottom:24px" data-i18n="a_sources_policy.5">
          Кога се потпира на препознатлива авторска формулација или специфична дефиниција, WPA применува соодветна атрибуција. Директните цитати се користат ограничено, оправдано и во согласност со академска и правна добра практика.
        </p>
        <!-- Copyright block -->
        <div style="padding:22px 24px;border:1px solid var(--line);border-radius:var(--r2);background:var(--cream2)">
          <div class="section-label" style="margin-bottom:10px" data-i18n="a_sources_policy.16">Употреба на извори, цитирање и авторски права</div>
          <p style="font-size:14px;color:var(--muted);line-height:1.7;margin-bottom:12px" data-i18n="a_sources_policy.6">
            World Protocol Academy ги почитува авторските и сродните права, авторството, изворите и професионалната етика на академското и јавното изразување.
          </p>
          <p style="font-size:14px;color:var(--muted);line-height:1.7;margin-bottom:12px" data-i18n="a_sources_policy.7">
            Во оваа платформа може да се користат кратки цитати, парафрази, фактички референци и библиографски упатувања исклучиво за образовни, аналитички, критички, научни, информативни и референтни цели, со јасно наведување на авторот и изворот кога тоа е возможно.
          </p>
          <p style="font-size:14px;color:var(--muted);line-height:1.7;margin-bottom:12px" data-i18n="a_sources_policy.8">
            WPA не присвојува туѓо авторство. Секое преземање на заштитен текст над дозволениот обем или секоја употреба без правна основа не е дозволена.
          </p>
          <p style="font-size:14px;color:var(--muted);line-height:1.7" data-i18n="a_sources_policy.9">
            Доколку носител на права смета дека одреден материјал бара корекција или отстранување, WPA ќе постапи совесно, брзо и во добра вера по уредна нотификација.
          </p>
        </div>
      </div>
      <div>
        <!-- Virtual Sande Policy -->
        <div class="policy-box" style="margin-bottom:20px">
          <div style="font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1px;color:var(--goldl);font-family:var(--fb);margin-bottom:14px" data-i18n="a_sources_policy.17">Virtual Sande — Source &amp; Attribution Logic</div>
          <div class="policy-rule" data-i18n="a_sources_policy.18">Стандарден режим = парафраза, не дословен цитат</div>
          <div class="policy-rule" data-i18n="a_sources_policy.19">Општи дефиниции во редакциска формулација на WPA</div>
          <div class="policy-rule" data-i18n="a_sources_policy.20">Препознатливи авторски формулации → атрибуирани</div>
          <div class="policy-rule" data-i18n="a_sources_policy.21">Никогаш без измислени цитати</div>
          <div class="policy-rule" data-i18n="a_sources_policy.22">Без лажно тврдење дека WPA ја измислила дисциплината</div>
          <div class="policy-rule" data-i18n="a_sources_policy.23">Кратки цитати само кога навистина се неопходни</div>
          <div class="policy-rule" data-i18n="a_sources_policy.24">Образовно, точно и институционално соодветно</div>
          <p style="margin-top:14px;font-size:12.5px;color:rgba(255,255,255,.52);font-style:italic;line-height:1.6" data-i18n="a_sources_policy.10">
            Virtual Sande не тврди авторство над самата дисциплина. Тој работи со WPA-редактирани објаснувања, структурирани парафрази, релевантни извори и образовна логика на одговор.
          </p>
        </div>
        <!-- WPA Labs -->
        <div id="wpa-labs"></div>
        <div class="card" style="border-top:3px solid var(--gold)">
          <div class="card-kicker" data-i18n="a_sources_policy.25">WPA Labs</div>
          <h4 data-i18n="a_sources_policy.11">Лаборатории, иновација и заштита на авторството</h4>
          <p style="margin-bottom:12px" data-i18n="a_sources_policy.12">WPA Labs претставуваат развоен и иновативен простор каде се создаваат нови текстови, трудови, книги, видеа, изданија, AI-поддржани образовни алатки, question-bank архитектури и оригинални редакциски материјали.</p>
          <p style="font-size:13.5px;color:var(--muted);line-height:1.65;margin-bottom:8px" data-i18n="a_sources_policy.13">
            WPA го задржува авторството врз сопствената структура, логика на избор, педагошки дизајн, програмска архитектура, системи за банки на прашања, ВИ работни текови, оригинална објаснувачка формулација и платформски израз.
          </p>
          <p style="font-size:13.5px;color:var(--muted);line-height:1.65" data-i18n="a_sources_policy.14">
            Доколку автор или носител на права смета дека одреден материјал бара корекција или ограничување, WPA ќе постапи совесно и навремено по уредна нотификација.
          </p>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- CTA -->
<section>
  <div class="container">
    <div class="cta-band">
      <h3 data-i18n="ctaH3">Градиме платформа од светска класа — со структура, достоинство и јасна насока.</h3>
      <p data-i18n="ctaP">WPA веќе гради посебни страници и системи за програми, сертификација, WPA Card, партнерства и членски придобивки, AI асистент, институционални обуки и структурирани патеки за учење.</p>
      <div class="btn-actions">
        <a href="#programmes" class="btn btn-gold" data-i18n="ctaBtn1">Видете ја логиката на програмите</a>
        <a href="https://worldprotocolacademy.mk/papers.html" class="btn btn-ghost" data-i18n="ctaBtn2">Истражете ги трудовите</a>
        <a href="passive-revenue.html" class="btn btn-ghost" data-i18n="ctaBtn3">Отвори Партнерства и членски придобивки</a>
        <a href="https://worldprotocolacademy.mk/bibliography/" class="btn btn-ghost" data-i18n="a_top.19">Официјална библиографија</a>
      </div>
    </div>
  </div>
</section>
<section class="wpa-audio-engine-section" aria-labelledby="wpa-audio-engine-title">
  <div class="wpa-audio-engine-card">
    <div class="wpa-audio-engine-badge" data-i18n="a_wpa_audio_engine_s.4">НОВО · WPA ВИ ЛАБОРАТОРИЈА</div>
    <h2 id="wpa-audio-engine-title" data-i18n="a_wpa_audio_engine_title.1">WPA Audio Media Engine</h2>
    <p data-i18n="a_wpa_audio_engine_s.1">
      Централна WPA лабораторија за аудио книги, Sande voice engine, лабораторија за протоколарни сценарија,
      студио за вирални медиуми, управување со видео соба во живо и работни текови за монетизација.
    </p>

    <div class="wpa-audio-engine-actions">
      <a class="wpa-audio-engine-btn primary" href="audio-media-engine.html" data-i18n="a_wpa_audio_engine_s.2">
        Отвори WPA Audio Media Engine
      </a>
      <a class="wpa-audio-engine-btn secondary" href="programmes.html" data-i18n="a_wpa_audio_engine_s.3">
        Истражи ги WPA програмите
      </a>
    </div>
  </div>
</section>
   <!-- =========================================================
     WPA / Institute Културна дипломатија Module
     SEE a Paris · Europa Prima · Communication & Културна дипломатија
     ========================================================= -->

<section class="wpa-cultural-diplomacy-module" id="cultural-diplomacy-cooperation">
  <style>
    .wpa-cultural-diplomacy-module {
      margin: 72px auto;
      padding: 0 20px;
      max-width: 1180px;
      font-family: "Segoe UI", Arial, sans-serif;
      color: #dde4f4;
    }

    .wpa-cultural-diplomacy-wrap {
      position: relative;
      overflow: hidden;
      border: 1px solid rgba(200, 168, 75, 0.28);
      border-radius: 28px;
      background:
        radial-gradient(circle at top left, rgba(200, 168, 75, 0.14), transparent 36%),
        radial-gradient(circle at bottom right, rgba(59, 130, 246, 0.12), transparent 34%),
        linear-gradient(135deg, #071224 0%, #0f172a 48%, #111827 100%);
      box-shadow: 0 24px 70px rgba(0, 0, 0, 0.38);
      padding: 42px;
    }

    .wpa-cultural-diplomacy-wrap::before {
      content: "";
      position: absolute;
      inset: 0;
      background:
        linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.035), transparent);
      pointer-events: none;
    }

    .wpa-cultural-kicker {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      padding: 7px 13px;
      border: 1px solid rgba(200, 168, 75, 0.42);
      border-radius: 999px;
      color: #f0d080;
      background: rgba(200, 168, 75, 0.08);
      font-size: 12px;
      font-weight: 800;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      margin-bottom: 18px;
    }

    .wpa-cultural-diplomacy-module h2 {
      margin: 0 0 14px;
      font-family: Georgia, "Times New Roman", serif;
      font-size: clamp(28px, 4vw, 46px);
      line-height: 1.08;
      color: #ffffff;
      letter-spacing: -0.02em;
    }

    .wpa-cultural-lead {
      max-width: 900px;
      margin: 0 0 26px;
      color: #b7c4dc;
      font-size: 16.5px;
      line-height: 1.75;
    }

    .wpa-cultural-lead strong {
      color: #f0d080;
      font-weight: 800;
    }

    .wpa-cultural-grid {
      display: grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 18px;
      margin-top: 28px;
    }

    .wpa-cultural-card {
      display: block;
      min-height: 250px;
      padding: 26px;
      border: 1px solid rgba(255, 255, 255, 0.10);
      border-radius: 22px;
      background:
        linear-gradient(180deg, rgba(255, 255, 255, 0.055), rgba(255, 255, 255, 0.025));
      color: inherit;
      text-decoration: none;
      transition: transform 0.22s ease, border-color 0.22s ease, background 0.22s ease;
    }

    .wpa-cultural-card:hover {
      transform: translateY(-4px);
      border-color: rgba(200, 168, 75, 0.62);
      background:
        linear-gradient(180deg, rgba(200, 168, 75, 0.10), rgba(255, 255, 255, 0.035));
    }

    .wpa-cultural-icon {
      width: 54px;
      height: 54px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      border-radius: 16px;
      background: linear-gradient(135deg, #c8a84b, #9e7e30);
      color: #071224;
      font-size: 26px;
      margin-bottom: 18px;
      box-shadow: 0 0 28px rgba(200, 168, 75, 0.20);
    }

    .wpa-cultural-card h3 {
      margin: 0 0 10px;
      font-family: Georgia, "Times New Roman", serif;
      font-size: 23px;
      color: #ffffff;
      line-height: 1.18;
    }

    .wpa-cultural-card p {
      margin: 0;
      color: #aab8d2;
      font-size: 14.5px;
      line-height: 1.68;
    }

    .wpa-cultural-tagline {
      margin-top: 28px;
      padding: 18px 20px;
      border-left: 3px solid #c8a84b;
      border-radius: 14px;
      background: rgba(200, 168, 75, 0.075);
      color: #dce5f7;
      font-family: Georgia, "Times New Roman", serif;
      font-size: 18px;
      line-height: 1.65;
      font-style: italic;
    }

    .wpa-cultural-meta {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      margin-top: 24px;
    }

    .wpa-cultural-pill {
      padding: 7px 11px;
      border-radius: 999px;
      border: 1px solid rgba(255, 255, 255, 0.10);
      background: rgba(255, 255, 255, 0.045);
      color: #8fa1c3;
      font-size: 12px;
      font-weight: 700;
    }

    .wpa-cultural-disclaimer {
      margin-top: 18px;
      color: #7181a1;
      font-size: 12px;
      line-height: 1.6;
    }

    @media (max-width: 820px) {
      .wpa-cultural-diplomacy-wrap {
        padding: 28px 22px;
        border-radius: 22px;
      }

      .wpa-cultural-grid {
        grid-template-columns: 1fr;
      }

      .wpa-cultural-card {
        min-height: auto;
      }
    }
  </style>

  <div class="wpa-cultural-diplomacy-wrap">
    <div class="wpa-cultural-kicker" data-i18n="a_cultural_diplomacy_coo.12">
      ⚜️ Културна дипломатија &amp; Communication
    </div>

    <h2 data-i18n="a_cultural_diplomacy_coo.1">
      Културна дипломатија, комуникологија и фестивалска соработка
    </h2>

    <p class="wpa-cultural-lead" data-i18n-html="a_cultural_diplomacy_coo.2">
      <strong>World Protocol Academy — Institute for Protocol, Diplomacy, Public Relations, Security, Communicology and Artificial Intelligence</strong> развива посебна
      програмска линија за културна дипломатија, комуникологија, филмска
      култура, фестивалска организација и меѓународна академска соработка.
      Овој модул ги поврзува протоколот, дипломатијата, јавната комуникација,
      аудиовизуелната култура и меѓународниот културен дијалог во единствена
      WPA институционална рамка.
    </p>

    <div class="wpa-cultural-grid">
      <a class="wpa-cultural-card" href="http://www.seeaparis.com/" target="_blank" rel="noopener noreferrer" data-i18n-html="a_cultural_diplomacy_coo.3">
        <span class="wpa-cultural-icon">🎬</span>
        <h3>SEE a Paris / SEE Film Festival</h3>
        <p>
          Меѓународна фестивалска платформа посветена на филмови од
          Југоисточна Европа, со културно-дипломатска, регионална и
          европска комуникациска димензија. Во WPA рамката, SEE a Paris
          се препознава како важна точка на поврзување меѓу филмот,
          културната репрезентација, јавната комуникација и меѓународниот
          дијалог.
        </p>
      </a>

      <a class="wpa-cultural-card" href="https://www.europaprima.com/" target="_blank" rel="noopener noreferrer" data-i18n-html="a_cultural_diplomacy_coo.4">
        <span class="wpa-cultural-icon">🎓</span>
        <h3>Еуропа Прима</h3>
        <p>
          Академска и уметничка институционална рамка поврзана со филм,
          театар, музика, аудиовизуелни уметности, креативна едукација и
          меѓународна академска соработка. Во овој модул, Еуропа Прима се
          врзува со комуниколошката, културно-дипломатската и образовната
          линија на WPA и Институтот.
        </p>
      </a>
    </div>

    <div class="wpa-cultural-tagline" data-i18n="a_cultural_diplomacy_coo.13">
      „Културната дипломатија не е само претставување на уметноста пред светот;
      таа е создавање мостови на доверба, комуникација, достоинство и
      меѓународно разбирање.“
    </div>

    <div class="wpa-cultural-meta">
      <span class="wpa-cultural-pill" data-i18n="a_cultural_diplomacy_coo.5">Културна дипломатија</span>
      <span class="wpa-cultural-pill" data-i18n="a_cultural_diplomacy_coo.6">Communication Studies</span>
      <span class="wpa-cultural-pill" data-i18n="a_cultural_diplomacy_coo.7">Film &amp; Festival Protocol</span>
      <span class="wpa-cultural-pill" data-i18n="a_cultural_diplomacy_coo.8">Public Communication</span>
      <span class="wpa-cultural-pill" data-i18n="a_cultural_diplomacy_coo.9">Меѓународна академска соработка</span>
      <span class="wpa-cultural-pill" data-i18n="a_cultural_diplomacy_coo.10">WPA Institute Module</span>
    </div>

    <p class="wpa-cultural-disclaimer" data-i18n="a_cultural_diplomacy_coo.11">
      Овој модул е поставен како комуниколошко-културно-дипломатска
      програмска линија на WPA/Институтот. Тој има цел да ја истакне
      соработката, академскиот дијалог, културната репрезентација и
      интердисциплинарната размена, без да имплицира формална акредитација,
      универзитетска еквиваленција или институционално партнерство надвор од
      реално договорената соработка.
    </p>
  </div>
</section>
</main>
   <!-- =========================================================
     WPA Protocol & Diplomacy Scenario Film Lab
     200 Protocol and Diplomacy Mistakes — From Book to Screen
     ========================================================= -->

<section class="wpa-scenario-film-lab" id="scenario-film-lab">
  <style>
    .wpa-scenario-film-lab {
      margin: 72px auto;
      padding: 0 20px;
      max-width: 1180px;
      font-family: "Segoe UI", Arial, sans-serif;
      color: #dde4f4;
    }

    .wpa-scenario-film-wrap {
      position: relative;
      overflow: hidden;
      border: 1px solid rgba(200, 168, 75, 0.30);
      border-radius: 28px;
      background:
        radial-gradient(circle at 18% 10%, rgba(200, 168, 75, 0.15), transparent 32%),
        radial-gradient(circle at 85% 90%, rgba(139, 92, 246, 0.12), transparent 34%),
        linear-gradient(135deg, #060b16 0%, #0d1729 45%, #101827 100%);
      box-shadow: 0 24px 70px rgba(0, 0, 0, 0.40);
      padding: 42px;
    }

    .wpa-scenario-kicker {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      padding: 7px 13px;
      border: 1px solid rgba(200, 168, 75, 0.44);
      border-radius: 999px;
      color: #f0d080;
      background: rgba(200, 168, 75, 0.08);
      font-size: 12px;
      font-weight: 800;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      margin-bottom: 18px;
    }

    .wpa-scenario-film-lab h2 {
      margin: 0 0 14px;
      font-family: Georgia, "Times New Roman", serif;
      font-size: clamp(28px, 4vw, 46px);
      line-height: 1.08;
      color: #ffffff;
      letter-spacing: -0.02em;
    }

    .wpa-scenario-lead {
      max-width: 930px;
      margin: 0 0 26px;
      color: #b7c4dc;
      font-size: 16.5px;
      line-height: 1.75;
    }

    .wpa-scenario-lead strong {
      color: #f0d080;
      font-weight: 800;
    }

    .wpa-scenario-grid {
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 16px;
      margin-top: 28px;
    }

    .wpa-scenario-card {
      min-height: 210px;
      padding: 22px;
      border: 1px solid rgba(255, 255, 255, 0.10);
      border-radius: 20px;
      background:
        linear-gradient(180deg, rgba(255, 255, 255, 0.055), rgba(255, 255, 255, 0.025));
    }

    .wpa-scenario-card-icon {
      width: 48px;
      height: 48px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      border-radius: 15px;
      background: linear-gradient(135deg, #c8a84b, #9e7e30);
      color: #071224;
      font-size: 23px;
      margin-bottom: 16px;
      box-shadow: 0 0 26px rgba(200, 168, 75, 0.18);
    }

    .wpa-scenario-card h3 {
      margin: 0 0 9px;
      font-family: Georgia, "Times New Roman", serif;
      font-size: 20px;
      color: #ffffff;
      line-height: 1.18;
    }

    .wpa-scenario-card p {
      margin: 0;
      color: #aab8d2;
      font-size: 14.2px;
      line-height: 1.65;
    }

    .wpa-scenario-flow {
      margin-top: 30px;
      padding: 20px;
      border-radius: 18px;
      border: 1px solid rgba(200, 168, 75, 0.24);
      background: rgba(200, 168, 75, 0.065);
    }

    .wpa-scenario-flow h3 {
      margin: 0 0 14px;
      color: #ffffff;
      font-family: Georgia, "Times New Roman", serif;
      font-size: 23px;
    }

    .wpa-scenario-steps {
      display: grid;
      grid-template-columns: repeat(5, minmax(0, 1fr));
      gap: 10px;
    }

    .wpa-scenario-step {
      padding: 13px 12px;
      border-radius: 14px;
      background: rgba(255, 255, 255, 0.055);
      border: 1px solid rgba(255, 255, 255, 0.09);
      color: #dce5f7;
      font-size: 13px;
      line-height: 1.45;
      font-weight: 700;
      text-align: center;
    }

    .wpa-scenario-tagline {
      margin-top: 28px;
      padding: 18px 20px;
      border-left: 3px solid #c8a84b;
      border-radius: 14px;
      background: rgba(200, 168, 75, 0.075);
      color: #dce5f7;
      font-family: Georgia, "Times New Roman", serif;
      font-size: 18px;
      line-height: 1.65;
      font-style: italic;
    }

    .wpa-scenario-meta {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      margin-top: 24px;
    }

    .wpa-scenario-pill {
      padding: 7px 11px;
      border-radius: 999px;
      border: 1px solid rgba(255, 255, 255, 0.10);
      background: rgba(255, 255, 255, 0.045);
      color: #8fa1c3;
      font-size: 12px;
      font-weight: 700;
    }

    .wpa-scenario-disclaimer {
      margin-top: 18px;
      color: #7181a1;
      font-size: 12px;
      line-height: 1.6;
    }

    @media (max-width: 960px) {
      .wpa-scenario-grid {
        grid-template-columns: 1fr;
      }

      .wpa-scenario-steps {
        grid-template-columns: 1fr;
      }

      .wpa-scenario-film-wrap {
        padding: 28px 22px;
        border-radius: 22px;
      }
    }
  </style>

  <div class="wpa-scenario-film-wrap">
    <div class="wpa-scenario-kicker" data-i18n="a_scenario_film_lab.25">
      🎬 WPA Scenario Film Lab
    </div>

    <h2 data-i18n="a_scenario_film_lab.1">
      200 гафови во протоколот и дипломатијата — од книга до екран
    </h2>

    <p class="wpa-scenario-lead" data-i18n-html="a_scenario_film_lab.2">
      <strong>WPA Protocol &amp; Diplomacy Scenario Film Lab</strong> е развоен
      едукативен и аудиовизуелен модул на World Protocol Academy и Институтот,
      наменет за претворање на протоколарни и дипломатски гафови, случаи,
      грешки и научени лекции во структурирани сценарија, едукативни филмови,
      видео лекции, аудио нарации, PPT презентации, case-study материјали и
      академски наставни пакети.
    </p>

    <p class="wpa-scenario-lead" data-i18n-html="a_scenario_film_lab.3">
      Овој модул ја поврзува книгата за <strong>200 сценарија / гафови во
      протоколот и дипломатијата</strong> со културната дипломатија,
      комуникологијата, филмската едукација, фестивалската соработка,
      Europa Prima, SEE a Paris и WPA Audio &amp; Video Lab како главна
      продукциска линија на идниот WPA систем.
    </p>

    <div class="wpa-scenario-grid">
      <div class="wpa-scenario-card">
        <span class="wpa-scenario-card-icon">📚</span>
        <h3 data-i18n="a_scenario_film_lab.4">Метод од книга до екран</h3>
        <p data-i18n="a_scenario_film_lab.5">
          Секој гаф од книгата може да се претвори во кратка сцена, улоги,
          дијалог, конфликт, протоколарна грешка, дипломатска последица,
          правилно решение и WPA lesson learned.
        </p>
      </div>

      <div class="wpa-scenario-card">
        <span class="wpa-scenario-card-icon">🎥</span>
        <h3 data-i18n="a_scenario_film_lab.6">Едукативни филмски случаи</h3>
        <p data-i18n="a_scenario_film_lab.7">
          Сценаријата можат да станат кратки едукативни филмови, видео лекции,
          студентски практикум, festival-ready mini cases и материјал за
          јавна комуникација и професионална обука.
        </p>
      </div>

      <div class="wpa-scenario-card">
        <span class="wpa-scenario-card-icon">🎧</span>
        <h3 data-i18n="a_scenario_film_lab.8">Audio &amp; Video Lab</h3>
        <p data-i18n="a_scenario_film_lab.9">
          WPA Audio &amp; Video Lab може да ја чита, драматизира, визуелизира и
          претвора содржината во аудио книги, видео серии, PPT пакети,
          learning workshops и educational materials in development.
        </p>
      </div>
    </div>

    <div class="wpa-scenario-flow">
      <h3 data-i18n="a_scenario_film_lab.10">Продукциски работен тек</h3>

      <div class="wpa-scenario-steps">
        <div class="wpa-scenario-step" data-i18n="a_scenario_film_lab.26">1. Гаф / случај</div>
        <div class="wpa-scenario-step" data-i18n="a_scenario_film_lab.27">2. Сценарио</div>
        <div class="wpa-scenario-step" data-i18n="a_scenario_film_lab.28">3. Видео / аудио</div>
        <div class="wpa-scenario-step" data-i18n="a_scenario_film_lab.29">4. PPT / лекција</div>
        <div class="wpa-scenario-step" data-i18n="a_scenario_film_lab.30">5. Курс / производ</div>
      </div>
    </div>

    <div class="wpa-scenario-grid">
      <div class="wpa-scenario-card">
        <span class="wpa-scenario-card-icon">⚜️</span>
        <h3 data-i18n="a_scenario_film_lab.11">Протоколарна лекција</h3>
        <p data-i18n="a_scenario_film_lab.12">
          Секоја сцена завршува со јасна протоколарна лекција: што било
          погрешно, зошто е важно, која е последицата и како правилно се
          постапува.
        </p>
      </div>

      <div class="wpa-scenario-card">
        <span class="wpa-scenario-card-icon">🌍</span>
        <h3 data-i18n="a_scenario_film_lab.13">Дипломатско влијание</h3>
        <p data-i18n="a_scenario_film_lab.14">
          Секој case може да покаже дипломатска штета, комуникациски ризик,
          институционален пропуст, медиумска последица или нарушување на
          довербата.
        </p>
      </div>

      <div class="wpa-scenario-card">
        <span class="wpa-scenario-card-icon">🎓</span>
        <h3 data-i18n="a_scenario_film_lab.15">Академска соработка</h3>
        <p data-i18n="a_scenario_film_lab.16">
          Модулот отвора простор за академска, културна и аудиовизуелна
          соработка со Europa Prima, SEE a Paris и истакнати рецензенти,
          професори, комуниколози и филмски професионалци.
        </p>
      </div>
    </div>

    <div class="wpa-scenario-tagline" data-i18n="a_scenario_film_lab.31">
      „Гафот во протоколот не е само грешка; тој е сцена, лекција, последица,
      комуникациски сигнал и можност за професионална трансформација.“
    </div>

    <div class="wpa-scenario-meta">
      <span class="wpa-scenario-pill" data-i18n="a_scenario_film_lab.17">Protocol Scenarios</span>
      <span class="wpa-scenario-pill" data-i18n="a_scenario_film_lab.18">Diplomatic Mistakes</span>
      <span class="wpa-scenario-pill" data-i18n="a_scenario_film_lab.19">Book-to-Screen</span>
      <span class="wpa-scenario-pill" data-i18n="a_scenario_film_lab.20">Educational Film</span>
      <span class="wpa-scenario-pill" data-i18n="a_scenario_film_lab.21">Audio &amp; Video Lab</span>
      <span class="wpa-scenario-pill" data-i18n="a_scenario_film_lab.22">Europa Prima Cooperation</span>
      <span class="wpa-scenario-pill" data-i18n="a_scenario_film_lab.23">WPA Institute Module</span>
    </div>

    <p class="wpa-scenario-disclaimer" data-i18n="a_scenario_film_lab.24">
      Овој модул е поставен како развојна WPA/Institute програмска линија за
      сценарија, културна дипломатија, комуникологија, филмска едукација и
      аудиовизуелна продукција. Конкретни рецензентски, советодавни,
      партнерски или продукциски улоги ќе се наведуваат само по нивно
      формално прифаќање и договор.
    </p>
  </div>
</section>
<!-- =========================================================
     WPA Partner Reference Module
     Ohrid Academy of Humanism
     ========================================================= -->

<section class="wpa-humanism-partner-module" id="ohrid-academy-humanism">
  <style>
    .wpa-humanism-partner-module {
      margin: 72px auto;
      padding: 0 20px;
      max-width: 1180px;
      font-family: "Segoe UI", Arial, sans-serif;
      color: #dde4f4;
    }

    .wpa-humanism-wrap {
      position: relative;
      overflow: hidden;
      border: 1px solid rgba(200, 168, 75, 0.30);
      border-radius: 28px;
      background:
        radial-gradient(circle at top left, rgba(200, 168, 75, 0.15), transparent 35%),
        radial-gradient(circle at bottom right, rgba(59, 130, 246, 0.12), transparent 34%),
        linear-gradient(135deg, #071224 0%, #0f172a 48%, #111827 100%);
      box-shadow: 0 24px 70px rgba(0, 0, 0, 0.38);
      padding: 42px;
    }

    .wpa-humanism-kicker {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      padding: 7px 13px;
      border: 1px solid rgba(200, 168, 75, 0.42);
      border-radius: 999px;
      color: #f0d080;
      background: rgba(200, 168, 75, 0.08);
      font-size: 12px;
      font-weight: 800;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      margin-bottom: 18px;
    }

    .wpa-humanism-partner-module h2 {
      margin: 0 0 14px;
      font-family: Georgia, "Times New Roman", serif;
      font-size: clamp(28px, 4vw, 46px);
      line-height: 1.08;
      color: #ffffff;
      letter-spacing: -0.02em;
    }

    .wpa-humanism-lead {
      max-width: 930px;
      margin: 0 0 22px;
      color: #b7c4dc;
      font-size: 16.5px;
      line-height: 1.75;
    }

    .wpa-humanism-lead strong {
      color: #f0d080;
      font-weight: 800;
    }

    .wpa-humanism-grid {
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 16px;
      margin-top: 28px;
    }

    .wpa-humanism-card {
      min-height: 190px;
      padding: 22px;
      border: 1px solid rgba(255, 255, 255, 0.10);
      border-radius: 20px;
      background:
        linear-gradient(180deg, rgba(255, 255, 255, 0.055), rgba(255, 255, 255, 0.025));
    }

    .wpa-humanism-icon {
      width: 48px;
      height: 48px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      border-radius: 15px;
      background: linear-gradient(135deg, #c8a84b, #9e7e30);
      color: #071224;
      font-size: 23px;
      margin-bottom: 16px;
      box-shadow: 0 0 26px rgba(200, 168, 75, 0.18);
    }

    .wpa-humanism-card h3 {
      margin: 0 0 9px;
      font-family: Georgia, "Times New Roman", serif;
      font-size: 20px;
      color: #ffffff;
      line-height: 1.18;
    }

    .wpa-humanism-card p {
      margin: 0;
      color: #aab8d2;
      font-size: 14.2px;
      line-height: 1.65;
    }

    .wpa-humanism-action {
      margin-top: 26px;
      display: flex;
      flex-wrap: wrap;
      gap: 12px;
    }

    .wpa-humanism-button {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      min-height: 44px;
      padding: 11px 16px;
      border-radius: 999px;
      border: 1px solid rgba(200, 168, 75, 0.58);
      background: linear-gradient(135deg, #c8a84b, #9e7e30);
      color: #071224;
      font-weight: 900;
      text-decoration: none;
      font-size: 14px;
    }

    .wpa-humanism-button.secondary {
      background: rgba(255, 255, 255, 0.055);
      color: #f0d080;
    }

    .wpa-humanism-tagline {
      margin-top: 28px;
      padding: 18px 20px;
      border-left: 3px solid #c8a84b;
      border-radius: 14px;
      background: rgba(200, 168, 75, 0.075);
      color: #dce5f7;
      font-family: Georgia, "Times New Roman", serif;
      font-size: 18px;
      line-height: 1.65;
      font-style: italic;
    }

    .wpa-humanism-meta {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      margin-top: 24px;
    }

    .wpa-humanism-pill {
      padding: 7px 11px;
      border-radius: 999px;
      border: 1px solid rgba(255, 255, 255, 0.10);
      background: rgba(255, 255, 255, 0.045);
      color: #8fa1c3;
      font-size: 12px;
      font-weight: 700;
    }

    .wpa-humanism-disclaimer {
      margin-top: 18px;
      color: #7181a1;
      font-size: 12px;
      line-height: 1.6;
    }

    @media (max-width: 960px) {
      .wpa-humanism-grid {
        grid-template-columns: 1fr;
      }

      .wpa-humanism-wrap {
        padding: 28px 22px;
        border-radius: 22px;
      }
    }
  </style>

  <div class="wpa-humanism-wrap">
    <div class="wpa-humanism-kicker" data-i18n="a_ohrid_academy_humanism.19">
      🕊️ Хуманизам · Културна дипломатија · Охрид
    </div>

    <h2 data-i18n="a_ohrid_academy_humanism.1">
      Охридска академија на хуманизмот
    </h2>

    <p class="wpa-humanism-lead" data-i18n-html="a_ohrid_academy_humanism.2">
      <strong>World Protocol Academy — Institute for Protocol, Diplomacy, Public Relations, Security, Communicology and Artificial Intelligence</strong> ја препознава
      Охридската академија на хуманизмот како значајна хуманистичка,
      културна и меѓународна референтна точка поврзана со дијалогот меѓу
      цивилизациите, културната дипломатија, хуманистичката мисла и
      охридската духовно-образовна традиција.
    </p>

    <p class="wpa-humanism-lead" data-i18n="a_ohrid_academy_humanism.3">
      Во програмската логика на WPA и Институтот, оваа референца се поврзува
      со идејата дека современиот протокол, дипломатијата и јавната комуникација
      не се само техники на претставување, туку и култура на почит,
      достоинство, хуманизам, меѓународно разбирање и одговорна јавна реч.
    </p>

    <div class="wpa-humanism-grid">
      <div class="wpa-humanism-card">
        <span class="wpa-humanism-icon">🕊️</span>
        <h3 data-i18n="a_ohrid_academy_humanism.4">Хуманизам и дијалог</h3>
        <p data-i18n="a_ohrid_academy_humanism.5">
          Хуманизмот се поставува како темелна вредност во културната
          дипломатија, јавната комуникација и меѓународното разбирање.
        </p>
      </div>

      <div class="wpa-humanism-card">
        <span class="wpa-humanism-icon">🏛️</span>
        <h3 data-i18n="a_ohrid_academy_humanism.6">Охридска интелектуална традиција</h3>
        <p data-i18n="a_ohrid_academy_humanism.7">
          Охридската духовна и образовна традиција се препознава како силна
          историска основа за хуманистичко, културно и академско поврзување.
        </p>
      </div>

      <div class="wpa-humanism-card">
        <span class="wpa-humanism-icon">🌍</span>
        <h3 data-i18n="a_ohrid_academy_humanism.8">Културна дипломатија</h3>
        <p data-i18n="a_ohrid_academy_humanism.9">
          Модулот ја поврзува хуманистичката мисла со културната дипломатија,
          комуникологијата, јавната репрезентација и институционалната етика.
        </p>
      </div>
    </div>

    <div class="wpa-humanism-action">
<a class="wpa-humanism-button secondary" href="#cultural-diplomacy-cooperation" data-i18n="a_ohrid_academy_humanism.11">
        Назад кон Културна дипломатија Module
      </a>
    </div>

    <div class="wpa-humanism-tagline" data-i18n="a_ohrid_academy_humanism.20">
      „Протоколот без хуманизам е форма без душа; дипломатијата без хуманизам
      е јазик без доверба.“
    </div>

    <div class="wpa-humanism-meta">
      <span class="wpa-humanism-pill" data-i18n="a_ohrid_academy_humanism.12">Humanism</span>
      <span class="wpa-humanism-pill" data-i18n="a_ohrid_academy_humanism.13">Ohrid Tradition</span>
      <span class="wpa-humanism-pill" data-i18n="a_ohrid_academy_humanism.14">Културна дипломатија</span>
      <span class="wpa-humanism-pill" data-i18n="a_ohrid_academy_humanism.15">Dialogue of Civilizations</span>
      <span class="wpa-humanism-pill" data-i18n="a_ohrid_academy_humanism.16">Public Communication Ethics</span>
      <span class="wpa-humanism-pill" data-i18n="a_ohrid_academy_humanism.17">WPA Institute Reference</span>
    </div>

    <p class="wpa-humanism-disclaimer" data-i18n="a_ohrid_academy_humanism.18">
      Овој модул е поставен како хуманистичка, културно-дипломатска и
      академска референтна линија во рамките на WPA/Институтот. Конкретни
      партнерски, советодавни, рецензентски или институционални улоги ќе се
      наведуваат само по нивно формално прифаќање и договор.
    </p>
  </div>
</section>
<!-- FOOTER -->



<div class="wpa-legal-disclaimer">
  <strong>Светска академија за протокол — World Protocol Academy</strong><br>
  Институт за протокол, дипломатија, односи со јавноста, безбедност, комуникологија и вештачка интелигенција — Institute for Protocol, Diplomacy, Public Relations, Security, Communicology and Artificial Intelligence<br>
  Независна дигитална образовна, истражувачка и авторска платформа. Во фаза на развој, тестирање и пилот-примена — 2026.<br>Независна дигитална образовна, истражувачка и авторска платформа. Во фаза на развој, тестирање и пилот-примена — 2026.<br>
  WPA не е универзитет, државна институција, тело за акредитација, регистрирана академија или институција што доделува академски степени. Ставовите изразени во WPA публикациите им припаѓаат исклучиво на соодветните автори и не ги претставуваат ставовите, политиките или позициите на ниту една државна институција, министерство, агенција или работодавач.
</div>

<footer class="footer">
  <div class="container">
    <div class="footer-top">
      <div class="footer-brand">
        <div class="footer-brand-title" data-i18n="a_footer.1">Светска академија за протокол<br>World Protocol Academy</div>
        <p data-i18n="ftWpaDesc">Независна дигитална образовна и авторска платформа во развој фокусирана на протокол, дипломатија, сертификација, WPA Card, партнерства и членски придобивки, безбедност и институционална комуникација.</p>
        <p style="margin-top:10px;font-size:12px;color:rgba(255,255,255,.3)" data-i18n="a_footer.2">
          WPA е програмската куќа и дигиталната рамка. Не се претставува како државна дипломатска академија. WPA сертификатите и записите се независни проверливи сертификатски записи — не се државни универзитетски степени, професионални лиценци, ниту автоматска замена за надворешни системи за индексирање и акредитација (ORCID · Scopus · Web of Science · Google Scholar · Crossref). WPA не продава рангирање и не гарантира академско признавање од трети институции.
        </p>
<p data-wpa-lang-note="" style="margin-top:10px;font-size:11px;line-height:1.5;color:rgba(255,255,255,.45);max-width:560px" data-i18n="a_footer.3">Основните јазици на интерфејсот се македонски и англиски. Проширената јазична поддршка постепено се активира.</p>
      </div>
      <div class="footer-col">
        <div class="footer-col-title" data-i18n="ftKeyAreas">Клучни области</div>
        <ul>
          <li><a href="programmes.html" data-i18n="a_footer.4">Програми</a></li>
          <li><a href="#professional-english" data-i18n="a_footer.5">Professional English</a></li>
          <li><a href="certification.html" data-i18n="a_footer.6">Сертификација</a></li>
          <li><a href="wpa-card.html" data-i18n="a_footer.7">WPA Card</a></li>
          <li><a href="passive-revenue.html" data-i18n="navRevenue">Партнерства и членски придобивки</a></li>
           <li><a href="security.html" data-i18n="a_footer.8">Security &amp; Trust</a></li>
          <li><a href="#cert-faq" data-i18n="a_footer.9">Cert FAQ</a></li>
          <li><a href="#ai" data-i18n="a_footer.10">AI / Virtual Sande</a></li>
          <li><a href="https://worldprotocolacademy.mk/bibliography/" data-i18n="a_footer.11">Библиографија</a></li>
          <li><a href="#sources-policy" data-i18n="a_footer.12">Авторство и извори</a></li>
          <li><a href="https://worldprotocolacademy.mk/wpaws/index.html" data-i18n="a_footer.13">WPAWS</a></li>
          <li><a href="wpaws/protocol-symbols/" data-i18n="a_footer.14">Protocol Symbols Lab</a></li>
        </ul>
      </div>
      <div class="footer-col">
        <div class="footer-col-title" data-i18n="ftChannels">Официјални канали</div>
        <ul>
          <li><a id="wpaLinkedInOfficialFooter" href="https://www.linkedin.com/company/144955033/" target="_blank" rel="noopener noreferrer" translate="no" data-no-i18n="true">LinkedIn — World Protocol Academy</a></li>
          <li><a href="https://www.facebook.com/share/1H2fegtsbr/" target="_blank" rel="noopener" data-i18n="a_footer.15">Facebook</a></li>
          <li><a href="https://www.instagram.com/worldprotocolacademy/" target="_blank" rel="noopener" data-i18n="a_footer.16">Instagram</a></li>
          <li><a href="https://x.com/world_acad66822" target="_blank" rel="noopener" data-i18n="a_footer.17">X / Twitter</a></li>
          <li><a href="https://www.tiktok.com/@world.protocol.academy" target="_blank" rel="noopener" data-i18n="a_footer.18">TikTok</a></li>
          <li><a href="https://www.youtube.com/@worldprotocolacademy" target="_blank" rel="noopener" data-i18n="a_footer.19">YouTube</a></li>
        </ul>
      </div>
      <div class="footer-col">
        <div class="footer-col-title" data-i18n="ftAcad">Академски профили</div>
        <ul>
          <li><a href="https://www.europaprima.com/instructor/sande-smilanov/" target="_blank" rel="noopener" data-i18n="a_footer.20">Europa Prima</a></li>
          <li><a href="https://scholar.google.com/citations?user=5XDYIA0AAAAJ" target="_blank" rel="noopener" data-i18n="a_footer.21">Google Scholar</a></li>
          <li><a href="https://orcid.org/0009-0008-3219-394X" target="_blank" rel="noopener" data-i18n="a_footer.22">ORCID</a></li>
          <li><a href="https://www.researchgate.net/profile/Sande-Smiljanov-2" target="_blank" rel="noopener" data-i18n="a_footer.23">ResearchGate</a></li>
          <li><a href="https://independent.academia.edu/SandeSmiljanov" target="_blank" rel="noopener" data-i18n="a_footer.24">Academia.edu</a></li>
          <li><a href="https://adscientificindex.com/scientist/-sande-smiljanov/5285340/" target="_blank" rel="noopener" data-i18n="a_footer.25">AD Scientific Index</a></li>
          <li><a id="wpaLinkedInAcademicFooter" href="https://www.linkedin.com/in/sande-smiljanov-phd/" target="_blank" rel="noopener noreferrer" translate="no" data-no-i18n="true">LinkedIn — Sande Smiljanov</a></li>
        </ul>
      </div>
      <div class="footer-col">
  <div class="footer-col-title" data-i18n="ftContact">Контакт</div>
  <ul style="display:grid;gap:8px">
    <li id="wpaProfessionalContactList">
      <a href="mailto:info@worldprotocolacademy.mk" style="font-size:13px;color:rgba(255,255,255,.52)">Општи информации: info@worldprotocolacademy.mk</a>
    </li>
    <li>
      <a href="mailto:contact@worldprotocolacademy.mk" style="font-size:13px;color:rgba(255,255,255,.52)">Општа комуникација: contact@worldprotocolacademy.mk</a>
    </li>
    <li>
      <a href="mailto:office@worldprotocolacademy.mk" style="font-size:13px;color:rgba(255,255,255,.52)">Администрација: office@worldprotocolacademy.mk</a>
    </li>
    <li>
      <a href="mailto:institute@worldprotocolacademy.mk" style="font-size:13px;color:rgba(255,255,255,.52)">WPA Institute: institute@worldprotocolacademy.mk</a>
    </li>
    <li>
      <a href="mailto:journal@worldprotocolacademy.mk" style="font-size:13px;color:rgba(255,255,255,.52)">WPA Journal: journal@worldprotocolacademy.mk</a>
    </li>
    <li>
      <a href="mailto:sande@worldprotocolacademy.mk" style="font-size:13px;color:rgba(255,255,255,.52)">Доц. д-р Санде Смиљанов · Автор: sande@worldprotocolacademy.mk</a>
    </li>
    <li>
      <a href="mailto:sande@wpa.mk" style="font-size:13px;color:rgba(255,255,255,.52)">Директна WPA адреса: sande@wpa.mk</a>
    </li>
    <li>
      <a href="https://worldprotocolacademy.mk/privacy.html" style="font-size:13px;color:rgba(255,255,255,.52)" data-i18n="a_footer.27">Политика за приватност</a>
    </li>
    <li>
      <a href="https://worldprotocolacademy.mk/rights-takedown.html" style="font-size:13px;color:rgba(255,255,255,.52)" data-i18n="a_footer.28">Права и отстранување содржина</a>
    </li>
  </ul>

  <div style="margin-top:14px;padding-top:12px;border-top:1px solid rgba(255,255,255,.07)">
    <p style="font-size:12.5px;color:rgba(255,255,255,.38);line-height:1.6" data-i18n="a_footer.29">
      1000 Скопје, Република Северна Македонија
    </p>
  </div>
</div>
        </div>
      </div>



<div style="text-align:center;padding:6px 0;font-size:11px;color:rgba(255,255,255,.28);font-family:var(--fp-sans, sans-serif)">Последно ажурирано: 1 декември 2026</div>
<div data-wpa-legal-links="20260826" style="margin-top:16px;font-size:12px;line-height:1.7;text-align:center">
<a href="privacy.html">Приватност</a> · <a href="terms.html">Услови за користење</a> · <a href="cookies.html">Политика за колачиња</a> · <a href="rights-takedown.html">Права и отстранување содржина</a> · <a href="correction-request.html">Барање за исправка</a>
</div>
</footer>


<!-- VIRTUAL SANDE BOT -->
<div class="bot-wrap">
  <div class="bot-panel" id="botPanel">
    <div class="bot-hd">
      <div><div class="bot-title" data-i18n="a_botpanel.1">Virtual Sande AI</div><div class="bot-sub" id="botSub" data-i18n="a_botsub.1">World Protocol Academy · Академски протоколарен асистент</div></div>
      <button class="bot-close" id="botClose" aria-label="Close">×</button>
    </div>
    <div class="bot-tb">
      <select id="botLang" aria-label="Bot language"><option value="mk">Македонски</option><option value="en">English</option></select>
      <button type="button" id="botClear" data-i18n="a_botclear.1">Исчисти</button>
      <div class="bot-status" id="botStatus"></div>
    </div>
    <div class="bot-msgs" id="botMsgs"></div>
    <div class="bot-ft">
      <div class="bot-ir">
        <input type="text" id="botInput" class="bot-inp" aria-label="Ask Virtual Sande" placeholder="Напишете прашање..." maxlength="700">
        <button type="button" class="bot-send" id="botSend" aria-label="Send question">→</button>
      </div>
      <div class="bot-note" id="botNote" data-i18n="a_botnote.1">Прашајте за протокол, дипломатија, државен протокол, етикеција и меѓународни односи.</div>
    </div>
  </div>
  <button class="bot-toggle" id="botToggle" aria-label="Open Virtual Sande AI" aria-expanded="false">
    <svg viewBox="0 0 24 24"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path></svg>
  </button>
</div>


<script>
/* index.html — language handled solely by wpa-translator.js (v3.0). Old inline engine removed. */
document.addEventListener('DOMContentLoaded', function(){
  var mt = document.getElementById('mToggle');
  var sn = document.getElementById('siteNav');
  if(mt && sn){
    mt.addEventListener('click', function(){
      var o = sn.classList.toggle('open');
      mt.setAttribute('aria-expanded', o);
    });
  }
  var yr = document.getElementById('year');
  if(yr) yr.textContent = new Date().getFullYear();
});
</script>

<script>
/* Phase 1 selector exposes only mk/en. Entries beyond mk/en are inactive Phase 2
   (retained for future use, never shown in the Phase 1 language selector). */
const BOT_UI_TEXT = {
  mk: {
    welcome: 'Добредојдовте. Јас сум Virtual Sande — академскиот AI асистент на World Protocol Academy. Поставете прашање за протокол, дипломатија, државен протокол, етикеција или меѓународни односи.',
    placeholder: 'Напишете прашање...',
    send: 'Испрати',
    clear: 'Исчисти',
    note: 'Прашајте за протокол, дипломатија, државен протокол, етикеција и меѓународни односи.',
    typing: 'Virtual Sande пишува...',
    error: 'Привремена грешка. Обидете се повторно.',
    network: 'Проблем со конекцијата.',
    cleared: 'Разговорот е исчистен.'
  },
  en: {
    welcome: 'Welcome. I am Virtual Sande — the academic AI assistant of World Protocol Academy. Ask a question about protocol, diplomacy, state protocol, etiquette, or international relations.',
    placeholder: 'Type your question...',
    send: 'Send',
    clear: 'Clear',
    note: 'Ask about protocol, diplomacy, state protocol, etiquette, and international relations.',
    typing: 'Virtual Sande is typing...',
    error: 'Temporary error. Please try again.',
    network: 'Network problem.',
    cleared: 'Conversation cleared.'
  },
  de: {
    welcome: 'Willkommen. Ich bin Virtual Sande — der akademische KI-Assistent der World Protocol Academy. Stellen Sie eine Frage zu Protokoll, Diplomatie oder internationalen Beziehungen.',
    placeholder: 'Schreiben Sie Ihre Frage...',
    send: 'Senden',
    clear: 'Löschen',
    note: 'Fragen zu Protokoll, Diplomatie und internationalen Beziehungen.',
    typing: 'Virtual Sande schreibt...',
    error: 'Vorübergehender Fehler.',
    network: 'Netzwerkproblem.',
    cleared: 'Gelöscht.'
  },
  fr: {
    welcome: 'Bienvenue. Je suis Virtual Sande — l\'assistant IA académique de la World Protocol Academy. Posez une question sur le protocole ou la diplomatie.',
    placeholder: 'Écrivez votre question...',
    send: 'Envoyer',
    clear: 'Effacer',
    note: 'Questions sur le protocole, la diplomatie et les relations internationales.',
    typing: 'Virtual Sande écrit...',
    error: 'Erreur temporaire.',
    network: 'Problème réseau.',
    cleared: 'Conversation effacée.'
  },
  it: {
    welcome: 'Benvenuto. Sono Virtual Sande — l\'assistente IA accademico della World Protocol Academy. Fai una domanda su protocollo o diplomazia.',
    placeholder: 'Scrivi la tua domanda...',
    send: 'Invia',
    clear: 'Pulisci',
    note: 'Domande su protocollo, diplomazia e relazioni internazionali.',
    typing: 'Virtual Sande sta scrivendo...',
    error: 'Errore temporaneo.',
    network: 'Problema di rete.',
    cleared: 'Conversazione cancellata.'
  },
  es: {
    welcome: 'Bienvenido. Soy Virtual Sande — el asistente IA académico de la World Protocol Academy. Haz una pregunta sobre protocolo o diplomacia.',
    placeholder: 'Escribe tu pregunta...',
    send: 'Enviar',
    clear: 'Borrar',
    note: 'Preguntas sobre protocolo, diplomacia y relaciones internacionales.',
    typing: 'Virtual Sande está escribiendo...',
    error: 'Error temporal.',
    network: 'Problema de red.',
    cleared: 'Conversación borrada.'
  },
  sq: {
    welcome: 'Mirë se vini. Jam Virtual Sande — asistenti akademik AI i World Protocol Academy. Bëni një pyetje për protokollin ose diplomacinë.',
    placeholder: 'Shkruani pyetjen tuaj...',
    send: 'Dërgo',
    clear: 'Pastro',
    note: 'Pyetje mbi protokollin, diplomacinë dhe marrëdhëniet ndërkombëtare.',
    typing: 'Virtual Sande po shkruan...',
    error: 'Gabim i përkohshëm.',
    network: 'Problem rrjeti.',
    cleared: 'Biseda u pastrua.'
  },
  tr: {
    welcome: 'Hoş geldiniz. Ben Virtual Sande — World Protocol Academy\'nin akademik AI asistanıyım. Protokol veya diplomasi hakkında soru sorun.',
    placeholder: 'Sorunuzu yazın...',
    send: 'Gönder',
    clear: 'Temizle',
    note: 'Protokol, diplomasi ve uluslararası ilişkiler hakkında sorular.',
    typing: 'Virtual Sande yazıyor...',
    error: 'Geçici hata.',
    network: 'Ağ sorunu.',
    cleared: 'Konuşma temizlendi.'
  },
  hr: {
    welcome: 'Dobro došli. Ja sam Virtual Sande — akademski AI asistent World Protocol Academy. Postavite pitanje o protokolu ili diplomaciji.',
    placeholder: 'Upišite pitanje...',
    send: 'Pošalji',
    clear: 'Obriši',
    note: 'Pitanja o protokolu, diplomaciji i međunarodnim odnosima.',
    typing: 'Virtual Sande piše...',
    error: 'Privremena greška.',
    network: 'Problem s mrežom.',
    cleared: 'Razgovor obrisan.'
  },
  bs: {
    welcome: 'Dobro došli. Ja sam Virtual Sande — akademski AI asistent World Protocol Academy. Postavite pitanje o protokolu ili diplomatiji.',
    placeholder: 'Upišite pitanje...',
    send: 'Pošalji',
    clear: 'Obriši',
    note: 'Pitanja o protokolu, diplomatiji i međunarodnim odnosima.',
    typing: 'Virtual Sande piše...',
    error: 'Privremena greška.',
    network: 'Problem s mrežom.',
    cleared: 'Razgovor obrisan.'
  },
  sl: {
    welcome: 'Dobrodošli. Sem Virtual Sande — akademski AI asistent World Protocol Academy. Zastavite vprašanje o protokolu ali diplomaciji.',
    placeholder: 'Vpišite vprašanje...',
    send: 'Pošlji',
    clear: 'Počisti',
    note: 'Vprašanja o protokolu, diplomaciji in mednarodnih odnosih.',
    typing: 'Virtual Sande piše...',
    error: 'Začasna napaka.',
    network: 'Težava z omrežjem.',
    cleared: 'Pogovor počiščen.'
  }
};

</script>

<script>
/* WPA Virtual Sande Bot v33.8 — quality-of-answer patch */
function initVirtualSande(){

  const API = 'https://wpa-virtual-sande-v35-1-production.worldprotocolacademy.workers.dev/ask';
  const MAX_H = 6;
  const panel = document.getElementById('botPanel');
  const toggle = document.getElementById('botToggle');
  const closeBtn = document.getElementById('botClose');
  const clearBtn = document.getElementById('botClear');
  const msgs = document.getElementById('botMsgs');
  const inp = document.getElementById('botInput');
  const send = document.getElementById('botSend');
  const langSel = document.getElementById('botLang');
  const note = document.getElementById('botNote');
  const status = document.getElementById('botStatus');
  if(!panel || !toggle || !closeBtn || !clearBtn || !msgs || !inp || !send || !langSel || !note || !status) return;
  let busy = false, conv = [];

  function ui(){ return BOT_UI_TEXT[langSel.value] || BOT_UI_TEXT.mk; }
  function esc(s){ return String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;'); }
  // Used when API is unavailable. Follows the quality-of-answer patch rules:
  // Layer A: Direct clean answer (1-3 sentences)
  // Layer B: Short clarification paragraph
  // Layer C: Source note
  var DEF_KB = {
    // DUAL: protocol AND diplomacy → define both + distinction
    'dual_protocol_diplomacy': {
      mk: '⚜ **Протокол:**\nПротоколот е систем на правила, норми и стандарди кои го уредуваат формалното, официјалното и церемонијалното однесување во јавниот и институционалниот живот.\n\nПротоколот го регулира редот, формата и начинот на формалното постапување — тој е задолжителен во официјален контекст.\n\n⚜ **Дипломатија:**\nДипломатијата е уметност и практика на управување со односите меѓу држави и институции преку комуникација, претставување и преговарање.\n\nДипломатијата ги регулира односите и интересите — таа е практичната реализација на надворешната политика.\n\n**Разлика:** Протоколот го уредува *начинот*, дипломатијата го уредува *односот и содржината*.\n\n*Извор: монографии и публикации на доц. д-р Санде Смиљанов, WPA.*',
      en: '⚜ **Protocol:**\nProtocol is the system of rules, norms and standards that govern formal, official and ceremonial conduct in public and institutional life.\n\nProtocol regulates order, form and the manner of formal behaviour — it is mandatory in official contexts.\n\n⚜ **Diplomacy:**\nDiplomacy is the art and practice of managing relations between states and institutions through communication, representation and negotiation.\n\nDiplomacy regulates relations and interests — it is the practical realisation of foreign policy.\n\n**Distinction:** Protocol regulates *how*; diplomacy regulates *the relationship and content*.\n\n*Source basis: monographs and publications by Doc. Dr Sande Smiljanov, WPA.*'
    },
    // PROTOCOL standalone
    'protocol': {
      mk: 'Протоколот е систем на правила, норми и стандарди кои го уредуваат формалното, официјалното и церемонијалното однесување во јавниот и институционалниот живот.\n\nСо поедноставни зборови: протоколот го регулира редот, формата и начинот на формалното постапување меѓу поединци, институции и држави. Тој е задолжителен во официјален контекст — не е предмет на лична интерпретација.\n\n*Извор: монографии и публикации на доц. д-р Санде Смиљанов, WPA.*',
      en: 'Protocol is the system of rules, norms and standards that govern formal, official and ceremonial conduct in public and institutional life.\n\nPut simply: protocol regulates order, form and the manner of formal behaviour between individuals, institutions and states. It is mandatory in official contexts — not subject to personal interpretation.\n\n*Source basis: monographs and publications by Doc. Dr Sande Smiljanov, WPA.*'
    },
    // DIPLOMACY standalone
    'diplomacy': {
      mk: 'Дипломатијата е уметност и практика на управување со односите меѓу држави и институции преку комуникација, претставување и преговарање.\n\nСо поедноставни зборови: дипломатијата ги регулира односите и интересите, додека протоколот го регулира редот и формата. Дипломатијата е практичната реализација на надворешната политика — преку амбасади, мисии и официјални канали.\n\n*Извор: монографии и публикации на доц. д-р Санде Смиљанов, WPA.*',
      en: 'Diplomacy is the art and practice of managing relations between states and institutions through communication, representation and negotiation.\n\nPut simply: diplomacy regulates relations and interests, while protocol regulates order and form. Diplomacy is the practical realisation of foreign policy — conducted through embassies, missions and official channels.\n\n*Source basis: monographs and publications by Doc. Dr Sande Smiljanov, WPA.*'
    },
    // ETIQUETTE / BON TON
    'etiquette': {
      mk: 'Етикецијата (или „бон тон") е систем на правила за општествено прифатливо, рафинирано и достоинствено однесување во формални и неформални ситуации.\n\nДоколку протоколот го регулира официјалното и институционалното, етикецијата го регулира личното и општественото однесување. Протоколот е задолжителен во официјален контекст; бон тонот е стандард на рафинираност во секојдневниот живот.\n\n*Извор: монографии и публикации на доц. д-р Санде Смиљанов, WPA.*',
      en: 'Etiquette (or "bon ton") is the system of rules for socially acceptable, refined and dignified conduct in formal and informal situations.\n\nIf protocol governs the official and institutional, etiquette governs the personal and social. Protocol is mandatory in official contexts; etiquette is the standard of refinement in everyday life.\n\n*Source basis: monographs and publications by Doc. Dr Sande Smiljanov, WPA.*'
    },
    // STATE PROTOCOL
    'state_protocol': {
      mk: 'Државниот протокол е збир на правила и норми кои го регулираат официјалното однесување на државните органи, носителите на јавни функции и државните церемонии.\n\nТој ги опфаќа редот на предимство, државните посети, дипломатската акредитација, употребата на државните симболи и организацијата на официјални настани. Виенската конвенција (1961) е клучен меѓународен референтен акт.\n\n*Извор: монографии и публикации на доц. д-р Санде Смиљанов, WPA.*',
      en: 'State protocol is the set of rules and norms governing the official conduct of state bodies, holders of public office and state ceremonies.\n\nIt covers order of precedence, state visits, diplomatic accreditation, use of state symbols and the organisation of official events. The Vienna Convention (1961) is the key international reference instrument.\n\n*Source basis: monographs and publications by Doc. Dr Sande Smiljanov, WPA.*'
    }
  };

  function localAIFallback(msg, lang) {
    var m = msg.toLowerCase();
    var L = lang || 'mk';

    // DUAL CONCEPT: protocol AND diplomacy
    var hasProt = m.includes('протокол') || m.includes('protocol');
    var hasDipl = m.includes('дипломатија') || m.includes('diplomacy') || m.includes('diplomatie') || m.includes('diplomacia');
    if (hasProt && hasDipl) {
      var dual = DEF_KB['dual_protocol_diplomacy'];
      return dual[L] || dual['en'];
    }

    // ETIQUETTE / BON TON
    if (m.includes('етикеција') || m.includes('etiquette') || m.includes('bon ton') || m.includes('бон тон')) {
      var et = DEF_KB['etiquette'];
      return et[L] || et['en'];
    }

    // STATE PROTOCOL
    if (m.includes('државен протокол') || m.includes('state protocol') || m.includes('državni protokol')) {
      var sp = DEF_KB['state_protocol'];
      return sp[L] || sp['en'];
    }

    // DIPLOMACY standalone
    if (hasDipl) {
      var dp = DEF_KB['diplomacy'];
      return dp[L] || dp['en'];
    }

    // PROTOCOL standalone
    if (hasProt) {
      var pr = DEF_KB['protocol'];
      return pr[L] || pr['en'];
    }

    return null; // No fallback match — let the network error message show
  }

  function addMsg(role, text, meta){
    var row = document.createElement('div');
    row.className = 'bmsg ' + role;
    var bub = document.createElement('div');
    bub.className = 'bbub';
    bub.innerHTML = esc(text);
    if (meta){ var m2 = document.createElement('div'); m2.className='bmeta'; m2.textContent=meta; bub.appendChild(m2); }
    row.appendChild(bub);
    msgs.appendChild(row);
    msgs.scrollTop = msgs.scrollHeight;
    return row;
  }

  function render(){
    msgs.innerHTML = '';
    if (!conv.length) { addMsg('bot', ui().welcome); return; }
    conv.forEach(function(x){ addMsg(x.role==='user'?'user':'bot', x.content); });
  }

  function setBusy(v){ busy=v; inp.disabled=v; send.disabled=v; clearBtn.disabled=v; langSel.disabled=v; }

  function applyBotLang(){
    inp.placeholder = ui().placeholder;
    send.textContent = ui().send;
    clearBtn.textContent = ui().clear;
    note.textContent = ui().note;
    try{ localStorage.setItem('wpa-bot-lang', langSel.value); }catch(e){}
    if (!conv.length) render();
  }

  async function ask(){
    var msg = inp.value.trim();
    if (!msg || busy) return;
    var hist = conv.slice(-MAX_H).map(function(x){ return {role: x.role==='assistant'?'assistant':'user', content: x.content}; });
    addMsg('user', msg);
    conv.push({role:'user', content:msg});
    conv = conv.slice(-MAX_H);
    inp.value = '';
    setBusy(true);
    status.textContent = ui().typing;
    var typing = addMsg('bot', ui().typing);
    try {
      var res = await fetch(API, {
        method:'POST',
        headers:{'Content-Type':'application/json'},
        // PATCHED: added quality hint for the Worker
        body: JSON.stringify({message:msg, lang:langSel.value, history:hist, quality:'3layer_academic'})
      });
      var data = await res.json().catch(function(){ return {}; });
      typing.remove();
      var answer = (data.ok && data.answer) ? data.answer : (data.error || ui().error);
      addMsg('bot', answer);
      conv.push({role:'assistant', content:answer});
      conv = conv.slice(-MAX_H);
      try{ sessionStorage.setItem('wpa-bot-hist', JSON.stringify(conv)); }catch(e){}
    } catch(e) {
      typing.remove();
      // PATCHED: try local fallback before showing network error
      var fallback = localAIFallback(msg, langSel.value);
      if (fallback) {
        addMsg('bot', fallback);
        conv.push({role:'assistant', content:fallback});
      } else {
        addMsg('bot', ui().network);
      }
    }
    status.textContent = '';
    setBusy(false);
    inp.focus();
  }

  toggle.addEventListener('click', function(){
    panel.classList.add('open');
    toggle.setAttribute('aria-expanded','true');
    setTimeout(function(){ inp.focus(); }, 80);
  });
  closeBtn.addEventListener('click', function(){
    panel.classList.remove('open');
    toggle.setAttribute('aria-expanded','false');
    toggle.focus();
  });
  document.addEventListener('keydown', function(e){
    if(e.key === 'Escape' && panel.classList.contains('open')){
      panel.classList.remove('open');
      toggle.setAttribute('aria-expanded','false');
    }
  });
  clearBtn.addEventListener('click', function(){
    if(busy) return;
    conv=[]; try{sessionStorage.removeItem('wpa-bot-hist');}catch(e){}
    render(); inp.value=''; status.textContent=ui().cleared;
    setTimeout(function(){ if(status.textContent===ui().cleared) status.textContent=''; },1800);
  });
  send.addEventListener('click', ask);
  inp.addEventListener('keydown', function(e){ if(e.key==='Enter' && !e.shiftKey){ e.preventDefault(); ask(); } });

  langSel.addEventListener('change', function(){
    applyBotLang(); /* Virtual Sande AI/UI language — independent of the interface translator */
  });

  // init — Phase 1: bot interface follows the site interface language (no mixed UI)
  var saved = 'mk';
  try{ saved = localStorage.getItem('wpa.language') || localStorage.getItem('wpa-bot-lang') || 'mk'; }catch(e){}
  if (!BOT_UI_TEXT[saved]) saved = 'mk';
  langSel.value = saved;
  try{ var h = sessionStorage.getItem('wpa-bot-hist'); if(h){ var parsed=JSON.parse(h); conv=Array.isArray(parsed)?parsed.slice(-MAX_H):[]; } }catch(e){ conv=[]; }
  applyBotLang();
  render();
  // keep the bot UI in sync with the interface language switch
  document.addEventListener('wpa:lang-changed', function(e){
    var l = e && e.detail && e.detail.lang; if(!l || !BOT_UI_TEXT[l]) return;
    langSel.value = l; applyBotLang(); if(!conv.length) render();
  });
}
if(document.readyState==='loading'){
  document.addEventListener('DOMContentLoaded', initVirtualSande);
}else{
  initVirtualSande();
}
</script>


<!-- =========================================================
     WPA HOMEPAGE STABILITY PATCH — 2026-05-15
     ---------------------------------------------------------
     Reason:
     The homepage already contains Macedonian public text.

     The dynamic translator/i18n layer is temporarily disabled
     on the homepage because it creates repeated text artefacts:
       - екосистемкосистемкосистем...
       - Academic Pro Pro Pro...

     Keep active:
       - scripts/pricing-loader.js

     Temporarily disabled only on homepage:
       - /locales/core.js
       - translator-loader-v1.js
       - /scripts/i18n-root-lock.js

     This is a stability patch. The translator/i18n layer can be
     reviewed and re-enabled later after the repetition bug is fixed.
     ========================================================= -->

<!-- Disabled temporarily on homepage:
<script type="module" src="/locales/core.js"></script>
<script src="translator-loader-v1.js" defer></script>
<script src="/scripts/i18n-root-lock.js"></script>
-->

<script>window.WPA_TRANSLATOR_CONTEXT="index";</script>
<script defer="" src="wpa-translator.js?v=3.0"></script>
<script src="scripts/pricing-loader.js"></script>\n<script defer src="/scripts/wpa-home-news-protocol-feature.js?v=20261112-1"></script>
<!-- =========================================================
     WPA Responsive Mobile Navigation + Bot Visibility Patch v1.0
     Works for mobile, tablet, laptop and PC
     Insert before final








<script id="wpa-index-v15-brand-lock">
(function(){
  var NOTICE_HTML =
    '<strong><span class="wpa-name-mk">СВЕТСКА АКАДЕМИЈА ЗА ПРОТОКОЛ</span></strong>'+
    '<span class="wpa-inst-mk">Институт за протокол, дипломатија, односи со јавноста, безбедност, комуникологија и вештачка интелигенција</span>'+
    ''+
    '<span class="wpa-platform-line"><span class="wpa-platform-mk">Независна дигитална образовна, истражувачка и авторска платформа</span></span>'+
    '<span class="wpa-status-line"><span class="wpa-status-mk">РАЗВОЈНА, ТЕСТ И ПРОБНА ФАЗА — 2026</span></span>';
  var BRAND_HTML = '<h1 class="wpa-home-brand-title"><span class="wpa-brand-mk">Светска академија за протокол</span></h1><p class="wpa-home-brand-sub">Протокол · Дипломатија · Односи со јавноста · Безбедност · Комуникологија · Вештачка интелигенција</p>';
  function nt(el){ if(el){ el.setAttribute('translate','no'); el.setAttribute('data-no-i18n','true'); } }
  function run(){
    var notices = Array.prototype.slice.call(document.querySelectorAll('.wpa-test-phase-header'));
    if(notices.length){
      var first = notices[0]; first.className='wpa-test-phase-header wpa-home-fixed'; nt(first); first.innerHTML=NOTICE_HTML;
      notices.slice(1).forEach(function(n){n.remove();});
    }
    var bt = document.querySelector('.brand-text');
    if(bt){ nt(bt); bt.innerHTML=BRAND_HTML; }
    var announce = document.querySelector('.announce');
    if(announce){ nt(announce); }
  }
  if(document.readyState==='loading'){document.addEventListener('DOMContentLoaded',run);} else {run();}
  window.addEventListener('load',run);
  document.addEventListener('wpa:lang-changed', function(){ setTimeout(run,50); setTimeout(run,300); });
  var lang=document.getElementById('langSelect'); if(lang){ lang.addEventListener('change', function(){ setTimeout(run,80); setTimeout(run,400); }); }
  setTimeout(run,500); setTimeout(run,1500); setTimeout(run,3500);
})();
</script>


<script id="wpa-index-v16-hero-visibility-lock">
(function(){
  function run(){
    var sub=document.querySelector('.wpa-home-brand-sub');
    if(sub){ sub.textContent='Протокол · Дипломатија · Односи со јавноста · Безбедност · Комуникологија · Вештачка интелигенција'; sub.setAttribute('translate','no'); }
    var brand=document.querySelector('.brand-name');
    if(brand && !brand.querySelector('.wpa-brand-mk')){
      brand.innerHTML='<span class="wpa-brand-mk">Светска академија за протокол</span>';
      brand.setAttribute('translate','no'); brand.setAttribute('data-no-i18n','true');
    }
    document.querySelectorAll('.hero .hero-actions .btn').forEach(function(a){ a.style.visibility='visible'; a.style.opacity='1'; });
  }
  if(document.readyState==='loading'){document.addEventListener('DOMContentLoaded',run);}else{run();}
  setTimeout(run,400); setTimeout(run,1400);
})();
</script>
<script src="/languages/wpa-public-language-router-v2.js?v=2.0" defer></script>
</body>
     ========================================================= -->

<style id="wpa-responsive-mobile-patch">
  html {
    scroll-behavior: smooth;
    -webkit-text-size-adjust: 100%;
  }

  body {
    overflow-x: hidden !important;
  }

  img,
  video,
  iframe,
  canvas,
  svg {
    max-width: 100%;
  }

  section,
  header,
  main,
  footer,
  .container,
  .wrap,
  .wrapper,
  .grid,
  .cards,
  .card,
  .hero,
  .panel {
    max-width: 100%;
    box-sizing: border-box;
  }

  /* Prevent wide cards / grids from breaking mobile layout */
  @media (max-width: 900px) {
    body {
      width: 100%;
      min-width: 0 !important;
    }

    h1 {
      font-size: clamp(30px, 8vw, 48px) !important;
      line-height: 1.08 !important;
      word-break: normal;
      overflow-wrap: anywhere;
    }

    h2 {
      font-size: clamp(25px, 6.5vw, 38px) !important;
      line-height: 1.14 !important;
      overflow-wrap: anywhere;
    }

    h3 {
      font-size: clamp(20px, 5.2vw, 28px) !important;
      line-height: 1.18 !important;
    }

    p,
    li {
      font-size: 15.5px;
      line-height: 1.65;
    }

    .grid,
    .cards,
    .wpa-cultural-grid,
    .wpa-scenario-grid,
    .wpa-scenario-steps {
      display: grid !important;
      grid-template-columns: 1fr !important;
      gap: 16px !important;
    }

    .wpa-cultural-diplomacy-module,
    .wpa-scenario-film-lab {
      margin: 42px auto !important;
      padding-left: 14px !important;
      padding-right: 14px !important;
    }

    .wpa-cultural-diplomacy-wrap,
    .wpa-scenario-film-wrap {
      padding: 26px 18px !important;
      border-radius: 22px !important;
    }

    a,
    button {
      min-height: 42px;
    }
  }

  /* Universal WPA mobile menu button */
  .wpa-mobile-menu-button {
    display: none;
    position: fixed;
    top: 12px;
    right: 12px;
    z-index: 999999;
    border: 1px solid rgba(200, 168, 75, 0.62);
    border-radius: 999px;
    background: linear-gradient(135deg, #c8a84b, #9e7e30);
    color: #071224;
    font-weight: 900;
    font-size: 15px;
    padding: 10px 14px;
    box-shadow: 0 12px 32px rgba(0, 0, 0, 0.35);
    cursor: pointer;
  }

  .wpa-mobile-menu-button span {
    display: inline-block;
    margin-left: 6px;
  }

  @media (max-width: 860px) {
    .wpa-mobile-menu-button {
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }

    body {
      padding-top: 0;
    }

    /* Main navigation becomes closed by default on mobile */
    body.wpa-mobile-ready .wpa-mobile-nav-target {
      display: none !important;
      position: fixed !important;
      top: 62px !important;
      left: 10px !important;
      right: 10px !important;
      bottom: auto !important;
      z-index: 999998 !important;
      max-height: calc(100vh - 82px) !important;
      overflow-y: auto !important;
      padding: 14px !important;
      border: 1px solid rgba(200, 168, 75, 0.42) !important;
      border-radius: 18px !important;
      background: rgba(7, 18, 36, 0.98) !important;
      box-shadow: 0 18px 48px rgba(0, 0, 0, 0.45) !important;
      backdrop-filter: blur(10px);
    }

    body.wpa-mobile-ready.wpa-menu-open .wpa-mobile-nav-target {
      display: flex !important;
      flex-direction: column !important;
      gap: 8px !important;
      align-items: stretch !important;
    }

    body.wpa-mobile-ready .wpa-mobile-nav-target a,
    body.wpa-mobile-ready .wpa-mobile-nav-target button {
      display: block !important;
      width: 100% !important;
      text-align: left !important;
      padding: 11px 13px !important;
      border-radius: 12px !important;
      color: #dde4f4 !important;
      background: rgba(255, 255, 255, 0.045) !important;
      border: 1px solid rgba(255, 255, 255, 0.07) !important;
      text-decoration: none !important;
      font-size: 14px !important;
      font-weight: 800 !important;
    }

    body.wpa-mobile-ready .wpa-mobile-nav-target a:hover,
    body.wpa-mobile-ready .wpa-mobile-nav-target button:hover {
      border-color: rgba(200, 168, 75, 0.65) !important;
      color: #f0d080 !important;
      background: rgba(200, 168, 75, 0.09) !important;
    }
  }

  /* Floating bot / assistant visibility */
  @media (max-width: 860px) {
    iframe[src*="bot"],
    iframe[src*="chat"],
    iframe[src*="assistant"],
    iframe[src*="virtual"],
    div[id*="bot" i],
    div[class*="bot" i],
    div[id*="chat" i],
    div[class*="chat" i],
    div[id*="assistant" i],
    div[class*="assistant" i],
    button[id*="bot" i],
    button[class*="bot" i],
    button[id*="chat" i],
    button[class*="chat" i] {
      max-width: calc(100vw - 22px) !important;
    }

    .wpa-mobile-bot-safe,
    #virtual-sande,
    #virtualSande,
    #wpa-bot,
    #wpaBot,
    #chatbot,
    #chatBot,
    .chatbot,
    .wpa-chatbot,
    .virtual-sande {
      position: fixed !important;
      right: 12px !important;
      bottom: 76px !important;
      z-index: 999997 !important;
      transform: none !important;
      max-width: calc(100vw - 24px) !important;
    }

    .wpa-mobile-floating-home {
      position: fixed;
      left: 12px;
      bottom: 14px;
      z-index: 999996;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      min-height: 42px;
      padding: 9px 13px;
      border-radius: 999px;
      border: 1px solid rgba(200, 168, 75, 0.58);
      background: rgba(7, 18, 36, 0.96);
      color: #f0d080;
      font-size: 13px;
      font-weight: 900;
      text-decoration: none;
      box-shadow: 0 12px 32px rgba(0, 0, 0, 0.38);
    }

    .wpa-mobile-floating-bot {
      position: fixed;
      right: 12px;
      bottom: 14px;
      z-index: 999996;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      min-height: 42px;
      padding: 9px 13px;
      border-radius: 999px;
      border: 1px solid rgba(200, 168, 75, 0.58);
      background: linear-gradient(135deg, #c8a84b, #9e7e30);
      color: #071224;
      font-size: 13px;
      font-weight: 900;
      text-decoration: none;
      box-shadow: 0 12px 32px rgba(0, 0, 0, 0.38);
    }
  }

  @media (min-width: 861px) {
    .wpa-mobile-floating-home,
    .wpa-mobile-floating-bot {
      display: none !important;
    }
  }
</style>

<script id="wpa-responsive-mobile-script" type="application/x-wpa-disabled">
  (function () {
    "use strict";

    function qs(selector, root) {
      return (root || document).querySelector(selector);
    }

    function qsa(selector, root) {
      return Array.prototype.slice.call((root || document).querySelectorAll(selector));
    }

    function findMainNavigation() {
      var direct =
        qs("nav") ||
        qs(".nav") ||
        qs(".navbar") ||
        qs(".site-nav") ||
        qs(".main-nav") ||
        qs(".top-nav") ||
        qs(".menu") ||
        qs(".links");

      if (direct && direct.querySelectorAll("a").length >= 4) {
        return direct;
      }

      var candidates = qsa("header, .header, .topbar, .top-bar, .navbar, .nav-wrap, body > div");
      var best = null;
      var bestCount = 0;

      candidates.forEach(function (el) {
        var count = el.querySelectorAll("a").length;
        if (count > bestCount && count >= 6) {
          best = el;
          bestCount = count;
        }
      });

      return best;
    }

    function installMobileMenu() {
      if (document.getElementById("wpaMobileMenuButton")) return;

      var nav = findMainNavigation();
      if (!nav) return;

      nav.classList.add("wpa-mobile-nav-target");
      document.body.classList.add("wpa-mobile-ready");

      var btn = document.createElement("button");
      btn.id = "wpaMobileMenuButton";
      btn.className = "wpa-mobile-menu-button";
      btn.type = "button";
      btn.setAttribute("aria-label", "Open navigation menu");
      btn.setAttribute("aria-expanded", "false");
      btn.innerHTML = "☰ <span>Мени</span>";

      btn.addEventListener("click", function () {
        var open = document.body.classList.toggle("wpa-menu-open");
        btn.setAttribute("aria-expanded", open ? "true" : "false");
        btn.innerHTML = open ? "✕ <span>Затвори</span>" : "☰ <span>Мени</span>";
      });

      document.body.appendChild(btn);

      nav.addEventListener("click", function (e) {
        var link = e.target.closest("a");
        if (!link) return;
        document.body.classList.remove("wpa-menu-open");
        btn.setAttribute("aria-expanded", "false");
        btn.innerHTML = "☰ <span>Мени</span>";
      });

      document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
          document.body.classList.remove("wpa-menu-open");
          btn.setAttribute("aria-expanded", "false");
          btn.innerHTML = "☰ <span>Мени</span>";
        }
      });
    }

    function markBotCandidates() {
      var candidates = qsa(
        '#virtual-sande, #virtualSande, #wpa-bot, #wpaBot, #chatbot, #chatBot, .chatbot, .wpa-chatbot, .virtual-sande, iframe[src*="bot"], iframe[src*="chat"], iframe[src*="assistant"], iframe[src*="virtual"]'
      );

      candidates.forEach(function (el) {
        el.classList.add("wpa-mobile-bot-safe");
      });
    }

    function installFloatingMobileButtons() {
      if (!document.getElementById("wpaMobileHome")) {
        var home = document.createElement("a");
        home.id = "wpaMobileHome";
        home.className = "wpa-mobile-floating-home";
        home.href = "#top";
        home.textContent = "↑ Почеток";
        document.body.appendChild(home);
      }

      if (!document.getElementById("wpaMobileBot")) {
        var bot = document.createElement("a");
        bot.id = "wpaMobileBot";
        bot.className = "wpa-mobile-floating-bot";
        bot.href = "#ai";
        bot.textContent = "🤖 Bot";
        bot.addEventListener("click", function () {
          var target =
            document.getElementById("ai") ||
            document.getElementById("virtual-sande") ||
            document.getElementById("virtualSande") ||
            document.getElementById("wpa-bot") ||
            document.getElementById("wpaBot") ||
            document.querySelector('[id*="bot" i], [class*="bot" i], [id*="chat" i], [class*="chat" i]');

          if (target && target.scrollIntoView) {
            target.scrollIntoView({ behavior: "smooth", block: "center" });
          }
        });
        document.body.appendChild(bot);
      }
    }

    function ensureTopAnchor() {
      if (!document.getElementById("top")) {
        var top = document.createElement("div");
        top.id = "top";
        document.body.insertBefore(top, document.body.firstChild);
      }
    }

    function boot() {
      ensureTopAnchor();
      installMobileMenu();
      markBotCandidates();
      installFloatingMobileButtons();

      setTimeout(function () {
        installMobileMenu();
        markBotCandidates();
      }, 800);
    }

    if (document.readyState === "loading") {
      document.addEventListener("DOMContentLoaded", boot);
    } else {
      boot();
    }
  })();
</script>
   <!-- =========================================================
     WPA Mobile Drawer Patch v1.4
     Uses existing mobile button: #mToggle
     Adds internal ✕ Затвори button
     No yellow floating button
     Insert before final

</body>
     ========================================================= -->

<style id="wpa-mobile-drawer-v14">
  html,
  body {
    width: 100% !important;
    max-width: 100% !important;
    overflow-x: hidden !important;
    -webkit-text-size-adjust: 100%;
  }

  * {
    box-sizing: border-box;
  }

  img,
  video,
  iframe,
  canvas,
  svg,
  table,
  pre,
  code {
    max-width: 100% !important;
  }

  @media (max-width: 900px) {
    body {
      overflow-x: hidden !important;
    }

    section,
    header,
    main,
    footer,
    div,
    article,
    aside {
      max-width: 100% !important;
    }

    .container,
    .wrap,
    .wrapper,
    .grid,
    .cards,
    .card,
    .hero,
    .panel {
      max-width: 100% !important;
      overflow-x: hidden !important;
    }

    h1,
    h2,
    h3,
    p,
    li,
    a,
    button {
      overflow-wrap: anywhere !important;
    }
  }

  #wpaMobileMenuButton,
  #wpaMobileMenuButtonV12,
  #wpaMobileMenuButtonV13,
  #wpaMobileMenuButtonV14,
  #wpaMobileOverlayV12,
  #wpaMobileDrawerV12,
  #wpaMobileOverlayV13,
  #wpaMobileDrawerV13,
  #wpaMobileHome,
  #wpaMobileBot,
  .wpa-mobile-floating-home,
  .wpa-mobile-floating-bot,
  .wpa-mobile-menu-button {
    display: none !important;
    visibility: hidden !important;
    pointer-events: none !important;
  }

  @media (max-width: 860px) {
    #mToggle {
      display: inline-flex !important;
      align-items: center !important;
      justify-content: center !important;
      min-height: 40px !important;
      padding: 8px 13px !important;
      border-radius: 10px !important;
      border: 1px solid rgba(201, 168, 76, 0.55) !important;
      background: rgba(13, 31, 60, 0.92) !important;
      color: #f4e8c1 !important;
      font-weight: 800 !important;
      cursor: pointer !important;
      touch-action: manipulation !important;
      -webkit-tap-highlight-color: transparent !important;
      z-index: 1002 !important;
    }

    #mToggle::before {
      content: "☰";
      margin-right: 7px;
      font-weight: 900;
    }

    body.wpa-mobile-drawer-open #mToggle::before {
      content: "✕";
    }
  }

  #wpaMobileOverlayV14 {
    position: fixed !important;
    inset: 0 !important;
    z-index: 2147483645 !important;
    display: none;
    background: rgba(0, 0, 0, 0.58) !important;
    backdrop-filter: blur(5px);
  }

  #wpaMobileDrawerV14 {
    position: fixed !important;
    top: 84px !important;
    left: 10px !important;
    right: 10px !important;
    z-index: 2147483646 !important;
    display: none;
    max-height: calc(100vh - 104px) !important;
    overflow-y: auto !important;
    overflow-x: hidden !important;
    padding: 14px !important;
    border: 1px solid rgba(200, 168, 75, 0.46) !important;
    border-radius: 20px !important;
    background: rgba(7, 18, 36, 0.985) !important;
    box-shadow: 0 22px 58px rgba(0, 0, 0, 0.52) !important;
  }

  #wpaMobileDrawerV14 .wpa-mobile-drawer-head {
    display: flex !important;
    align-items: center !important;
    justify-content: space-between !important;
    gap: 12px !important;
    margin: 2px 2px 12px !important;
    padding-bottom: 10px !important;
    border-bottom: 1px solid rgba(200, 168, 75, 0.26) !important;
  }

  #wpaMobileDrawerV14 .wpa-mobile-drawer-title {
    color: #f0d080 !important;
    font-family: Georgia, "Times New Roman", serif !important;
    font-size: 18px !important;
    font-weight: 800 !important;
    margin: 0 !important;
    padding: 0 !important;
  }

  #wpaMobileDrawerV14 .wpa-mobile-drawer-close {
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
    min-height: 36px !important;
    padding: 7px 11px !important;
    border-radius: 999px !important;
    border: 1px solid rgba(200, 168, 75, 0.45) !important;
    background: rgba(200, 168, 75, 0.12) !important;
    color: #f0d080 !important;
    font-size: 12px !important;
    font-weight: 900 !important;
    cursor: pointer !important;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Arial, sans-serif !important;
    touch-action: manipulation !important;
  }

  #wpaMobileDrawerV14 .wpa-mobile-drawer-close:hover,
  #wpaMobileDrawerV14 .wpa-mobile-drawer-close:focus {
    background: rgba(200, 168, 75, 0.20) !important;
    outline: none !important;
  }

  #wpaMobileDrawerV14 .wpa-mobile-drawer-links {
    display: grid !important;
    grid-template-columns: 1fr !important;
    gap: 8px !important;
  }

  #wpaMobileDrawerV14 a {
    display: block !important;
    width: 100% !important;
    padding: 12px 13px !important;
    border-radius: 13px !important;
    color: #dde4f4 !important;
    background: rgba(255, 255, 255, 0.055) !important;
    border: 1px solid rgba(255, 255, 255, 0.08) !important;
    text-decoration: none !important;
    font-size: 14px !important;
    font-weight: 800 !important;
    line-height: 1.25 !important;
    white-space: normal !important;
  }

  #wpaMobileDrawerV14 a:hover,
  #wpaMobileDrawerV14 a:focus {
    color: #f0d080 !important;
    border-color: rgba(200, 168, 75, 0.45) !important;
    outline: none !important;
  }

  body.wpa-mobile-drawer-open #wpaMobileOverlayV14,
  body.wpa-mobile-drawer-open #wpaMobileDrawerV14 {
    display: block !important;
  }

  @media (max-width: 860px) {
    #virtual-sande,
    #virtualSande,
    #wpa-bot,
    #wpaBot,
    #chatbot,
    #chatBot,
    .chatbot,
    .wpa-chatbot,
    .virtual-sande {
      position: fixed !important;
      right: 12px !important;
      bottom: 18px !important;
      z-index: 2147483000 !important;
      max-width: calc(100vw - 24px) !important;
      transform: none !important;
    }

    iframe[src*="bot"],
    iframe[src*="chat"],
    iframe[src*="assistant"],
    iframe[src*="virtual"] {
      max-width: calc(100vw - 24px) !important;
    }
  }

  @media (min-width: 861px) {
    #wpaMobileOverlayV14,
    #wpaMobileDrawerV14 {
      display: none !important;
    }

    body.wpa-mobile-drawer-open {
      overflow: auto !important;
    }
  }
</style>

<script id="wpa-mobile-drawer-script-v14">
  (function () {
    "use strict";

    var lastTouch = 0;

    function qsa(selector, root) {
      return Array.prototype.slice.call((root || document).querySelectorAll(selector));
    }

    function normalizeText(text) {
      return (text || "").replace(/\s+/g, " ").trim();
    }

    function safeMenuHref(rawHref) {
      var href = String(rawHref || "").trim();
      if (!href || href === "#") return null;
      if (href.charAt(0) === "#") {
        return /^#[A-Za-z0-9._~:%-]+$/.test(href) ? href : null;
      }
      try {
        var url = new URL(href, window.location.href);
        if (url.protocol !== "http:" && url.protocol !== "https:") return null;
        if (url.origin !== window.location.origin) return null;
        return url.pathname + url.search + url.hash;
      } catch (error) {
        return null;
      }
    }

    function removeOldMobilePatchArtifacts() {
      qsa(
        "#wpaMobileMenuButton, #wpaMobileMenuButtonV12, #wpaMobileMenuButtonV13, #wpaMobileMenuButtonV14, #wpaMobileOverlayV12, #wpaMobileDrawerV12, #wpaMobileOverlayV13, #wpaMobileDrawerV13, #wpaMobileHome, #wpaMobileBot, .wpa-mobile-floating-home, .wpa-mobile-floating-bot, .wpa-mobile-menu-button"
      ).forEach(function (el) {
        if (el) el.remove();
      });

      document.body.classList.remove("wpa-menu-open");
    }

    function collectMenuLinks() {
      var selectors = [
        "header a[href]",
        "nav a[href]",
        ".navbar a[href]",
        ".site-nav a[href]",
        ".main-nav a[href]",
        ".top-nav a[href]",
        ".menu a[href]",
        ".links a[href]"
      ];

      var links = [];
      var seen = {};

      selectors.forEach(function (selector) {
        qsa(selector).forEach(function (a) {
          var href = safeMenuHref(a.getAttribute("href"));
          var label = normalizeText(a.textContent);

          if (!href || !label) return;

          var key = href + "::" + label;
          if (seen[key]) return;
          seen[key] = true;

          links.push({
            href: href,
            label: label
          });
        });
      });

      if (links.length < 3) {
        links = [
          { href: "./", label: "Home" },
          { href: "#about", label: "About WPA" },
          { href: "#programmes", label: "Programmes" },
          { href: "certification.html", label: "Certification" },
          { href: "wpa-card.html", label: "WPA Card" },
          { href: "passive-revenue.html", label: "Партнерства и членски придобивки" },
          { href: "#ai", label: "AI" },
          { href: "#publications", label: "Publications" },
          { href: "#platform-creator", label: "Креатор" },
          { href: "#contact", label: "Contact" }
        ];
      }

      return links.slice(0, 20);
    }

    function buildDrawer() {
      var btn = document.getElementById("mToggle");
      var overlay = document.getElementById("wpaMobileOverlayV14");
      var drawer = document.getElementById("wpaMobileDrawerV14");

      if (!btn) return null;

      btn.setAttribute("aria-expanded", "false");
      btn.setAttribute("type", "button");

      if (!overlay) {
        overlay = document.createElement("div");
        overlay.id = "wpaMobileOverlayV14";
        overlay.setAttribute("aria-hidden", "true");
        document.body.appendChild(overlay);
      }

      if (!drawer) {
        drawer = document.createElement("aside");
        drawer.id = "wpaMobileDrawerV14";
        drawer.setAttribute("aria-label", "Mobile navigation");
        drawer.setAttribute("role", "navigation");
        document.body.appendChild(drawer);
      }

      var links = collectMenuLinks();

      drawer.replaceChildren();

      var drawerHead = document.createElement("div");
      drawerHead.className = "wpa-mobile-drawer-head";

      var drawerTitle = document.createElement("div");
      drawerTitle.className = "wpa-mobile-drawer-title";
      drawerTitle.textContent = "World Protocol Academy";

      var closeButton = document.createElement("button");
      closeButton.type = "button";
      closeButton.className = "wpa-mobile-drawer-close";
      closeButton.setAttribute("aria-label", "Close menu");
      closeButton.textContent = wpaUILang() === "en" ? "✕ Close" : "✕ Затвори";

      drawerHead.append(drawerTitle, closeButton);

      var drawerLinks = document.createElement("div");
      drawerLinks.className = "wpa-mobile-drawer-links";
      links.forEach(function (link) {
        var anchor = document.createElement("a");
        anchor.href = link.href;
        anchor.target = "_self";
        anchor.textContent = link.label;
        drawerLinks.appendChild(anchor);
      });

      drawer.append(drawerHead, drawerLinks);

      return { btn: btn, overlay: overlay, drawer: drawer };
    }

    function setOpen(open, parts) {
      if (!parts || !parts.btn) return;

      document.body.classList.toggle("wpa-mobile-drawer-open", open);
      parts.btn.setAttribute("aria-expanded", open ? "true" : "false");
      parts.btn.textContent = open ? (wpaUILang()==="en"?"Close":"Затвори") : (wpaUILang()==="en"?"Menu":"Мени");

      if (open) {
        document.body.style.overflow = "hidden";
      } else {
        document.body.style.overflow = "";
      }
    }

    function fixOverflow() {
      document.documentElement.style.overflowX = "hidden";
      document.body.style.overflowX = "hidden";
    }

    function wpaUILang(){ try{ return localStorage.getItem('wpa.language')||'mk'; }catch(e){ return 'mk'; } }

    function bootMobileDrawer() {
      removeOldMobilePatchArtifacts();

      var parts = buildDrawer();
      if (!parts) return;

      parts.btn.onclick = null;

      parts.btn.addEventListener("touchend", function (e) {
        lastTouch = Date.now();
        e.preventDefault();
        e.stopPropagation();
        setOpen(!document.body.classList.contains("wpa-mobile-drawer-open"), parts);
      }, { passive: false });

      parts.btn.addEventListener("click", function (e) {
        if (Date.now() - lastTouch < 450) return;
        e.preventDefault();
        e.stopPropagation();
        setOpen(!document.body.classList.contains("wpa-mobile-drawer-open"), parts);
      });

      parts.overlay.addEventListener("click", function () {
        setOpen(false, parts);
      });

      parts.drawer.addEventListener("click", function (e) {
        var closeBtn = e.target.closest && e.target.closest(".wpa-mobile-drawer-close");

        if (closeBtn) {
          e.preventDefault();
          setOpen(false, parts);
          return;
        }

        var link = e.target.closest && e.target.closest("a");
        if (link) setOpen(false, parts);
      });

      document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") setOpen(false, parts);
      });

      window.addEventListener("resize", function () {
        setOpen(false, parts);
        fixOverflow();
      });

      fixOverflow();

      setTimeout(removeOldMobilePatchArtifacts, 300);
      setTimeout(removeOldMobilePatchArtifacts, 1000);
      setTimeout(fixOverflow, 1200);
    }

    if (document.readyState === "loading") {
      document.addEventListener("DOMContentLoaded", bootMobileDrawer);
    } else {
      bootMobileDrawer();
    }
    // rebuild the drawer when the interface language changes (re-reads translated nav labels)
    document.addEventListener("wpa:lang-changed", function () { try { buildDrawer(); } catch (e) {} });
  })();
</script>
</body>
</html>
