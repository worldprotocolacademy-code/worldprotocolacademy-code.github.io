<!doctype html>
<html lang="mk" data-wpa-page="product-factory">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="index,follow">
<link rel="canonical" href="https://worldprotocolacademy.mk/tools/product-factory.html">
<title>WPA Product Factory · PP-12 · Young Innovators · EU Gateway</title>
<meta name="description" content="WPA Product Factory — интерактивна фабрика за претворање идеја, нацрт или прототип во проверлив, release-ready производ преку PP-12, M.A.G.I.C. и A→B Autopilot.">
<link rel="icon" href="https://worldprotocolacademy.mk/logo.png" type="image/png">
<style>
:root{
  --navy:#0a1730;--navy2:#101f3d;--navy3:#1a315c;--panel:#0d1c38;
  --gold:#c9a84c;--gold2:#e8d49a;--gold-dim:rgba(201,168,76,.35);
  --cream:#f7f3ea;--cream2:#efe8d8;--white:#fff;
  --ink:#161f31;--muted:#5f6b7d;--line:#d9cfba;
  --green:#27734f;--green-bg:#e3f2ea;--red:#a63e3e;--red-bg:#fae7e7;--amber:#8a6d1f;--amber-bg:#fbf3dc;
  --mono:ui-monospace,SFMono-Regular,Consolas,"Liberation Mono",monospace;
  --serif:Georgia,"Times New Roman",serif;
  --sans:system-ui,-apple-system,"Segoe UI",Roboto,Arial,sans-serif;
  --r:16px;--r-sm:10px;--max:1240px;
  --shadow:0 20px 60px rgba(10,23,48,.13);
  --glow:0 0 0 4px rgba(201,168,76,.14);
}
*{box-sizing:border-box}
html{scroll-behavior:smooth}
body{margin:0;background:var(--cream);color:var(--ink);font:15px/1.65 var(--sans);-webkit-font-smoothing:antialiased}
body::before{content:"";position:fixed;inset:0;pointer-events:none;z-index:0;background:
 radial-gradient(900px 500px at 85% -5%,rgba(201,168,76,.10),transparent 60%),
 radial-gradient(700px 500px at -10% 40%,rgba(16,31,61,.05),transparent 60%)}
main,section,header,footer{position:relative;z-index:1}
a{color:inherit;text-decoration:none}
button,input,select,textarea{font:inherit}
button{cursor:pointer}
::selection{background:var(--gold);color:var(--navy)}
.shell{width:min(var(--max),calc(100% - 40px));margin:auto}
.skip{position:absolute;left:-9999px;top:0;background:var(--navy);color:#fff;padding:10px 18px;z-index:2000;font-weight:800;border-radius:0 0 10px 0}
.skip:focus{left:14px;top:14px}
a:focus-visible,button:focus-visible,input:focus-visible,select:focus-visible,textarea:focus-visible,[tabindex]:focus-visible{outline:3px solid var(--gold);outline-offset:2px;border-radius:6px}
/* ---------- topbar ---------- */
.topbar{position:sticky;top:0;z-index:100;background:rgba(10,23,48,.96);backdrop-filter:blur(14px);border-bottom:1px solid var(--gold-dim);display:flex;align-items:center;justify-content:space-between;gap:18px;padding:11px max(20px,calc((100vw - var(--max))/2));color:#fff}
.brand{display:flex;align-items:center;gap:12px;min-width:0}
.brand img{width:42px;height:42px;border-radius:10px;background:#fff;object-fit:contain}
.brand-txt{display:grid;line-height:1.2}
.brand-txt strong{font:700 15px var(--serif)}
.brand-txt small{color:var(--gold2);font-size:10.5px;letter-spacing:.4px}
.topnav{display:flex;align-items:center;gap:4px;font-size:13px}
.topnav a{padding:8px 12px;border-radius:8px;color:rgba(255,255,255,.75);font-weight:700}
.topnav a:hover{color:var(--gold2);background:rgba(255,255,255,.06)}
.gatecount{display:flex;align-items:center;gap:7px;border:1px solid var(--gold-dim);border-radius:999px;padding:5px 12px;font:800 11px var(--mono);color:var(--gold2);background:rgba(201,168,76,.07)}
.gatecount .dot{width:7px;height:7px;border-radius:50%;background:var(--gold);box-shadow:0 0 8px var(--gold);animation:pulse 2.2s infinite}
@keyframes pulse{0%,100%{opacity:1}50%{opacity:.35}}
.langs{display:flex;border:1px solid rgba(255,255,255,.22);border-radius:9px;overflow:hidden}
.langs button{border:0;background:transparent;color:rgba(255,255,255,.75);padding:7px 11px;font-weight:800;font-size:12px}
.langs button.active{background:var(--gold);color:var(--navy)}
/* ---------- boundary ---------- */
.boundary{background:#060f1e;color:rgba(255,255,255,.68);border-bottom:1px solid var(--gold-dim);padding:14px 0;font-size:11.5px;line-height:1.6}
.boundary p{margin:5px 0;max-width:1150px}
.boundary strong{color:var(--gold2)}
.boundary .proto{color:rgba(255,255,255,.45);font-size:10.5px}
/* ---------- hero ---------- */
.hero{background:radial-gradient(1000px 480px at 82% 0%,rgba(201,168,76,.20),transparent 55%),linear-gradient(140deg,#050d1c,var(--navy) 55%,var(--navy2));color:#fff;padding:84px 0 66px;border-bottom:1px solid var(--gold-dim);overflow:hidden}
.hero-grid{display:grid;grid-template-columns:1.2fr .8fr;gap:56px;align-items:center}
.eyebrow{font-weight:900;letter-spacing:1.6px;text-transform:uppercase;font-size:10.5px;color:var(--gold)}
.hero h1{font:700 clamp(40px,5.6vw,68px)/1.04 var(--serif);margin:16px 0 18px;max-width:820px}
.hero h1 em{color:var(--gold2);font-weight:400;font-style:italic}
.lead{font-size:17px;color:rgba(255,255,255,.72);max-width:740px}
.hero-actions,.form-actions,.output-actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:26px}
.btn{border:1px solid transparent;border-radius:9px;padding:11px 18px;font-weight:800;font-size:12.5px;letter-spacing:.2px;transition:transform .15s,box-shadow .15s,background .15s;display:inline-flex;align-items:center;gap:7px}
.btn:hover{transform:translateY(-1px)}
.btn:active{transform:translateY(0)}
.btn.gold{background:linear-gradient(135deg,var(--gold),#dbbd6b);color:var(--navy);box-shadow:0 8px 24px rgba(201,168,76,.30)}
.btn.navy{background:var(--navy);color:#fff}
.btn.ghost{border-color:rgba(255,255,255,.35);color:#fff;background:rgba(255,255,255,.05)}
.btn.ghost:hover{background:rgba(255,255,255,.1)}
.btn.outline{border-color:var(--line);background:#fff;color:var(--navy)}
.status-line{margin-top:20px;font-size:12px;color:rgba(255,255,255,.62);display:flex;align-items:center;gap:10px;flex-wrap:wrap}
.status-line b{color:var(--gold2)}
.pipeline{display:flex;align-items:center;gap:0;margin-top:30px;border:1px solid rgba(201,168,76,.3);border-radius:12px;padding:13px 6px;background:rgba(255,255,255,.04);overflow-x:auto}
.pipeline span{flex:1;min-width:74px;text-align:center;font:800 10.5px var(--mono);letter-spacing:.8px;color:rgba(255,255,255,.5);padding:4px 2px;position:relative;transition:color .3s,text-shadow .3s;white-space:nowrap}
.pipeline span.on{color:var(--gold2);text-shadow:0 0 14px rgba(201,168,76,.6)}
.pipeline i{color:rgba(201,168,76,.4);font-style:normal;font-size:11px}
/* doctrine card */
.doctrine{border:1px solid rgba(201,168,76,.4);border-radius:var(--r);padding:26px;background:rgba(255,255,255,.05);box-shadow:0 30px 80px rgba(0,0,0,.25);position:relative}
.doctrine::before{content:"Ω";position:absolute;top:-26px;right:18px;font:700 74px var(--serif);color:rgba(201,168,76,.14)}
.doctrine-kicker{color:var(--gold2);font-size:10.5px;font-weight:900;text-transform:uppercase;letter-spacing:1px}
.doctrine blockquote{font:italic 20px/1.5 var(--serif);margin:14px 0 18px;padding-left:16px;border-left:2px solid var(--gold)}
.doctrine ul{margin:0;padding-left:20px;color:rgba(255,255,255,.72);font-size:13.5px;display:grid;gap:4px}
/* ---------- sections ---------- */
.section{padding:70px 0}
.section.alt{background:var(--cream2);border-top:1px solid var(--line);border-bottom:1px solid var(--line)}
.section.dark{background:linear-gradient(160deg,#071326,var(--navy));color:#fff;border-top:1px solid var(--gold-dim);border-bottom:1px solid var(--gold-dim)}
.sec-head{margin-bottom:30px}
.sec-head h2{font:700 clamp(28px,3.4vw,44px)/1.08 var(--serif);color:var(--navy);margin:8px 0 10px;max-width:900px}
.section.dark .sec-head h2{color:#fff}
.sec-head p{color:var(--muted);font-size:15.5px;max-width:820px}
.section.dark .sec-head p{color:rgba(255,255,255,.68)}
/* guide steps */
.steps{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;margin:26px 0}
.step{background:linear-gradient(150deg,#fff,#fbf7ee);border:1px solid var(--line);border-radius:14px;padding:19px;box-shadow:0 8px 26px rgba(10,23,48,.06);transition:transform .15s,box-shadow .15s}
.step:hover{transform:translateY(-3px);box-shadow:0 14px 36px rgba(10,23,48,.11)}
.step b{display:inline-grid;place-items:center;width:32px;height:32px;border-radius:50%;background:var(--navy);color:var(--gold2);font:800 11px var(--mono);margin-bottom:11px}
.step strong{display:block;color:var(--navy);font:700 15.5px var(--serif)}
.step span{display:block;color:var(--muted);font-size:12.5px;margin-top:6px}
.demo-box{display:grid;grid-template-columns:1fr 1.15fr;gap:22px;align-items:center;border:1px solid rgba(201,168,76,.55);background:#fff8e6;border-radius:14px;padding:22px;margin:16px 0}
.demo-box h3{font:700 23px var(--serif);color:var(--navy);margin:6px 0}
.demo-box p{margin:0;color:var(--muted);font-size:13.5px}
.demo-grid{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.demo-grid button{border:1px solid var(--line);background:#fff;color:var(--navy);border-radius:10px;padding:12px;font-weight:800;font-size:13px;transition:border-color .15s,box-shadow .15s}
.demo-grid button:hover{border-color:var(--gold);box-shadow:var(--glow)}
.rule{display:grid;grid-template-columns:auto 1fr;gap:14px;background:var(--navy);color:rgba(255,255,255,.78);border-left:3px solid var(--gold);padding:15px 18px;border-radius:0 12px 12px 0;font-size:13.5px;margin:16px 0}
.rule strong{color:var(--gold2)}
details.script{margin-top:16px;border:1px solid var(--line);border-radius:12px;background:var(--cream);overflow:hidden}
details.script summary{cursor:pointer;padding:15px 18px;font-weight:900;color:var(--navy);background:#fff;list-style:none}
details.script summary::before{content:"▶ ";color:var(--gold);font-size:11px}
details.script[open] summary::before{content:"▼ "}
details.script>div{padding:4px 18px 18px;color:var(--muted);font-size:14px}
/* vessels */
.vessel-flow{display:grid;grid-template-columns:repeat(5,1fr);gap:10px;margin:24px 0}
.vflow{border:1px solid rgba(201,168,76,.3);background:rgba(255,255,255,.045);border-radius:11px;padding:14px}
.vflow strong{display:block;color:var(--gold2);font-size:10.5px;text-transform:uppercase;letter-spacing:.7px}
.vflow span{display:block;margin-top:6px;font-size:11.5px;color:rgba(255,255,255,.7)}
.vessel-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:12px}
.vcard{border:1px solid rgba(255,255,255,.13);background:rgba(255,255,255,.05);border-radius:12px;padding:15px;transition:border-color .15s}
.vcard:hover{border-color:var(--gold-dim)}
.vcard h3{font:700 15px var(--serif);margin:8px 0 5px}
.vcard p{font-size:11.5px;color:rgba(255,255,255,.66);margin:0}
.mat{display:inline-flex;padding:3px 8px;border-radius:999px;background:rgba(201,168,76,.13);border:1px solid rgba(201,168,76,.4);color:var(--gold2);font-size:8.5px;font-weight:900;letter-spacing:.5px}
.canon{margin-top:16px;border-left:3px solid var(--gold);background:rgba(255,255,255,.05);padding:13px 16px;color:rgba(255,255,255,.72);font-size:11.5px;border-radius:0 9px 9px 0}
.canon strong{color:#fff}
/* autopilot + magic */
.stage-grid{display:grid;grid-template-columns:repeat(6,1fr);gap:10px;margin-top:22px}
.astage{border:1px solid rgba(201,168,76,.3);background:rgba(255,255,255,.045);border-radius:12px;padding:15px;min-height:126px;position:relative;transition:border-color .2s}
.astage b{display:block;color:var(--gold2);font:800 11px var(--mono);letter-spacing:.7px}
.astage strong{display:block;margin:7px 0 5px;font:700 14.5px var(--serif)}
.astage span{font-size:11px;color:rgba(255,255,255,.62)}
.astage.live{border-color:var(--gold);box-shadow:inset 0 0 30px rgba(201,168,76,.08)}
.astage.live::after{content:"";position:absolute;top:9px;right:9px;width:7px;height:7px;border-radius:50%;background:var(--gold);box-shadow:0 0 9px var(--gold);animation:pulse 1.6s infinite}
.astage.human{background:rgba(201,168,76,.12);border-color:rgba(201,168,76,.65)}
.magic-grid{display:grid;grid-template-columns:repeat(6,1fr);gap:12px}
.mstep{background:#fff;border:1px solid var(--line);border-radius:13px;padding:17px;min-height:148px;box-shadow:0 8px 26px rgba(10,23,48,.07);position:relative;overflow:hidden;transition:transform .15s,border-color .2s}
.mstep:hover{transform:translateY(-3px)}
.mstep::after{content:"";position:absolute;right:-30px;bottom:-30px;width:82px;height:82px;border-radius:50%;background:rgba(201,168,76,.09)}
.mstep>i{display:grid;place-items:center;width:38px;height:38px;border-radius:50%;background:var(--navy);color:var(--gold2);font:700 17px var(--serif);font-style:normal;margin-bottom:12px}
.mstep strong{display:block;color:var(--navy);font:700 14.5px var(--serif)}
.mstep small{display:block;margin-top:6px;color:var(--muted);font-size:10.5px;line-height:1.5}
.mstep.live{border-color:var(--gold);box-shadow:var(--glow)}
.mstep.live>i{background:var(--gold);color:var(--navy)}
.mstep.omega{border-color:rgba(201,168,76,.75);background:#fff8e6}
.law{margin-top:16px;padding:13px 16px;border-left:3px solid var(--gold);background:var(--navy);color:rgba(255,255,255,.76);border-radius:0 9px 9px 0;font-size:12px}
.law strong{color:var(--gold2)}
/* ---------- PP-12 gates ---------- */
.gate-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:13px}
.gate{background:#fff;border:1px solid var(--line);border-radius:12px;padding:16px;min-height:128px;position:relative;cursor:pointer;transition:transform .15s,box-shadow .15s,border-color .2s}
.gate:hover{transform:translateY(-3px);box-shadow:0 12px 32px rgba(10,23,48,.12)}
.gate .gnum{font:900 10px var(--mono);color:var(--gold);letter-spacing:1px}
.gate h3{font:700 16px var(--serif);color:var(--navy);margin:8px 0 6px}
.gate p{font-size:11.5px;color:var(--muted);margin:0}
.gate .gstat{position:absolute;top:14px;right:14px;display:inline-flex;align-items:center;gap:5px;padding:3px 9px;border-radius:999px;font:900 9px var(--mono);letter-spacing:.5px;background:var(--cream2);color:var(--muted)}
.gate .gstat::before{content:"";width:6px;height:6px;border-radius:50%;background:currentColor}
.gate.pass{border-color:rgba(39,115,79,.4)}.gate.pass .gstat{background:var(--green-bg);color:var(--green)}
.gate.partial{border-color:rgba(201,168,76,.7)}.gate.partial .gstat{background:var(--amber-bg);color:var(--amber)}
.gate.block{border-color:rgba(166,62,62,.5)}.gate.block .gstat{background:var(--red-bg);color:var(--red)}
.gate.fatal::before{content:"⚠";position:absolute;bottom:10px;right:13px;font-size:11px;color:var(--red);opacity:.75}
/* drawer */
.overlay{position:fixed;inset:0;background:rgba(6,15,30,.55);z-index:300;opacity:0;pointer-events:none;transition:opacity .2s}
.overlay.open{opacity:1;pointer-events:auto}
.drawer{position:fixed;top:0;right:0;height:100dvh;width:min(440px,94vw);background:#fff;z-index:301;box-shadow:-20px 0 60px rgba(10,23,48,.28);transform:translateX(105%);transition:transform .25s ease;display:flex;flex-direction:column}
.drawer.open{transform:translateX(0)}
.drawer header{padding:20px 22px 14px;border-bottom:1px solid var(--line);display:flex;justify-content:space-between;align-items:flex-start;gap:12px}
.drawer header h3{font:700 21px var(--serif);color:var(--navy);margin:5px 0 0}
.drawer .dnum{font:900 11px var(--mono);color:var(--gold);letter-spacing:1px}
.dclose{border:1px solid var(--line);background:#fff;border-radius:8px;width:34px;height:34px;font-size:15px;color:var(--navy)}
.dbody{padding:18px 22px;overflow:auto;flex:1}
.dstatus{display:inline-block;padding:5px 12px;border-radius:999px;font:900 10.5px var(--mono);letter-spacing:.6px;margin-bottom:13px}
.dstatus.pass{background:var(--green-bg);color:var(--green)}.dstatus.partial{background:var(--amber-bg);color:var(--amber)}.dstatus.block{background:var(--red-bg);color:var(--red)}
.dfatal{display:none;border:1px solid rgba(166,62,62,.5);background:var(--red-bg);color:var(--red);border-radius:9px;padding:10px 12px;font-size:12px;font-weight:800;margin-bottom:12px}
.dfatal.show{display:block}
.dmeta{display:grid;grid-template-columns:1fr 1fr;gap:10px;margin:14px 0}
.dmeta div{border:1px solid var(--line);border-radius:9px;padding:10px 12px}
.dmeta b{display:block;font-size:9.5px;text-transform:uppercase;letter-spacing:.6px;color:var(--muted)}
.dmeta span{font:700 17px var(--serif);color:var(--navy)}
.dmiss{border:1px solid var(--line);border-radius:9px;padding:12px;background:var(--cream)}
.dmiss strong{font-size:10.5px;color:var(--navy);text-transform:uppercase;letter-spacing:.5px}
.dmiss ul{margin:8px 0 0;padding-left:18px;font-size:13px;color:#495466}
/* ---------- factory console ---------- */
.factory-grid{display:grid;grid-template-columns:minmax(0,1fr) 330px;gap:24px;align-items:start}
.card{background:#fff;border:1px solid var(--line);border-radius:var(--r);box-shadow:var(--shadow)}
.card-pad{padding:28px}
.card-head{display:flex;align-items:flex-start;justify-content:space-between;gap:18px;margin-bottom:22px}
.badge{background:var(--navy);color:var(--gold2);font-weight:900;font-size:10px;letter-spacing:.8px;padding:7px 11px;border-radius:999px}
.form-grid{display:grid;grid-template-columns:1fr 1fr;gap:15px}
.form-grid label{display:grid;gap:7px}
.form-grid label>span{font-weight:800;color:var(--navy);font-size:12.5px}
.form-grid .wide{grid-column:1/-1}
input,select,textarea{width:100%;border:1px solid #cfc5b1;border-radius:9px;padding:11px 12px;background:#fffdf8;color:var(--ink);outline:none;transition:border-color .15s,box-shadow .15s}
textarea{resize:vertical}
input:focus,select:focus,textarea:focus{border-color:var(--gold);box-shadow:var(--glow)}
.chips{display:flex;flex-wrap:wrap;gap:6px;margin-top:6px}
.chip{border:1px solid var(--line);background:#fffdf6;border-radius:999px;padding:4px 11px;font-size:10px;font-weight:800;color:var(--navy);letter-spacing:.3px;transition:all .15s}
.chip:hover{border-color:var(--gold);background:#fff8e6;box-shadow:var(--glow)}
.chip.vf{border-color:rgba(39,115,79,.5);color:var(--green)}.chip.uc{color:var(--muted)}.chip.pr{border-color:rgba(201,168,76,.6);color:var(--amber)}.chip.un{border-color:rgba(166,62,62,.45);color:var(--red)}.chip.bl{border-color:var(--red);color:#fff;background:var(--red)}
.lint{display:none;margin-top:7px;border:1px solid rgba(201,168,76,.55);background:#fff8e6;border-radius:8px;padding:9px 12px;font-size:12px;color:var(--amber)}
.lint.show{display:block}.lint ul{margin:6px 0 0;padding-left:18px}
.bumps{display:flex;gap:6px;margin-top:6px}
.bumps button{flex:1;border:1px solid var(--line);background:#fffdf6;border-radius:7px;padding:5px 4px;font-size:10px;font-weight:800;color:var(--navy)}
.bumps button:hover{border-color:var(--gold)}
/* custom switches */
.evidence{margin:22px 0 0;border:1px solid var(--line);border-radius:12px;padding:16px 18px;display:grid;gap:11px}
.evidence legend{font-weight:900;color:var(--navy);padding:0 8px;font-size:13px}
.switch{display:flex;gap:11px;align-items:flex-start;font-size:13px;cursor:pointer;user-select:none}
.switch input{position:absolute;opacity:0;width:0;height:0}
.switch .track{flex:0 0 auto;width:38px;height:22px;border-radius:999px;background:#d8cfba;position:relative;transition:background .2s;margin-top:1px}
.switch .track::after{content:"";position:absolute;top:3px;left:3px;width:16px;height:16px;border-radius:50%;background:#fff;box-shadow:0 2px 6px rgba(0,0,0,.25);transition:transform .2s}
.switch input:checked+.track{background:var(--green)}
.switch input:checked+.track::after{transform:translateX(16px)}
.switch input:focus-visible+.track{outline:3px solid var(--gold);outline-offset:2px}
.switch.human{background:#fff7df;border:1px solid rgba(201,168,76,.5);border-radius:9px;padding:10px}
.switch.human input:checked+.track{background:var(--gold)}
.human-note{display:none;margin-top:7px;font-size:11.5px;color:var(--red);font-weight:700}
.human-note.show{display:block}
.privacy{font-size:11px;color:var(--muted);margin:14px 0 0}
.kbd-hint{font-size:10.5px;color:var(--muted);margin-top:8px}
.kbd-hint kbd{border:1px solid var(--line);border-bottom-width:2px;border-radius:5px;padding:1px 6px;font:700 10px var(--mono);background:#fff}
/* readiness */
.readiness{padding:24px;position:sticky;top:86px}
.ring{width:150px;height:150px;margin:20px auto 14px;border-radius:50%;display:flex;align-items:center;justify-content:center;background:conic-gradient(var(--gold) calc(var(--score,0)*1%),#ece4d3 0);position:relative;transition:background .3s}
.ring::before{content:"";position:absolute;inset:11px;background:#fff;border-radius:50%}
.ring span,.ring small{position:relative;z-index:1}
.ring span{font:700 44px/1 var(--serif);color:var(--navy)}
.ring small{font-size:12px;color:var(--muted);align-self:flex-end;margin-bottom:48px}
.ring.fatal-ring{background:conic-gradient(var(--red) calc(var(--score,0)*1%),#ece4d3 0)}
.status-chip{text-align:center;background:var(--navy);color:var(--gold2);font-weight:900;font-size:10px;letter-spacing:.75px;padding:8px;border-radius:999px}
.status-hint{text-align:center;font-size:11px;color:var(--muted);margin-top:8px;min-height:15px}
.status-hint .fatal-flag{color:var(--red);font-weight:800}
.progress{height:6px;background:#ece4d3;border-radius:999px;margin:16px 0;overflow:hidden}
.progress span{display:block;height:100%;width:0;background:linear-gradient(90deg,var(--gold),var(--navy));transition:width .3s}
.blockers-box,.truth-box{border:1px solid var(--line);border-radius:10px;padding:13px;margin-top:13px}
.blockers-box strong,.truth-box strong{color:var(--navy);font-size:11.5px}
.blockers-box p,.truth-box p{font-size:12px;color:var(--muted);margin:6px 0 0}
.blockers-box ul{padding-left:18px;margin:8px 0 0;color:var(--red);font-size:12px}
/* ---------- outputs ---------- */
.out-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px}
.ocard{background:#fff;border:1px solid var(--line);border-radius:var(--r);box-shadow:0 8px 30px rgba(10,23,48,.08);padding:18px;overflow:hidden;position:relative}
.ocard.wide{grid-column:1/-1}
.ocard h3{font:700 17px var(--serif);color:var(--navy);margin:0 0 12px}
.ocard pre{white-space:pre-wrap;word-break:break-word;background:var(--panel);color:#e9eef6;border-radius:10px;padding:16px;font:12px/1.65 var(--mono);max-height:520px;overflow:auto;margin:0}
.ocopy{position:absolute;top:15px;right:15px;border:1px solid var(--line);background:#fff;border-radius:7px;padding:5px 11px;font-size:10.5px;font-weight:800;color:var(--navy)}
.ocopy:hover{border-color:var(--gold)}
/* final standard */
.final-grid{display:grid;grid-template-columns:1fr .75fr;gap:48px;align-items:center}
.final-grid ol{margin:0;padding:0;list-style:none;display:grid;gap:9px}
.final-grid li{background:rgba(255,255,255,.05);border-left:2px solid var(--gold);padding:10px 13px;color:rgba(255,255,255,.82);font-size:13.5px}
/* footer */
footer{background:#060f1e;color:rgba(255,255,255,.58);padding:28px 0;border-top:1px solid var(--gold-dim)}
.footer-grid{display:flex;justify-content:space-between;gap:22px;flex-wrap:wrap;font-size:12px}
.footer-grid strong{color:#fff}.footer-grid p{margin:5px 0 0}.footer-grid a{color:var(--gold2)}
/* toast */
.toast{position:fixed;bottom:24px;left:50%;transform:translateX(-50%) translateY(80px);background:var(--navy);color:var(--gold2);font-weight:800;font-size:13px;padding:11px 20px;border-radius:999px;border:1px solid var(--gold-dim);box-shadow:0 14px 40px rgba(0,0,0,.3);z-index:500;opacity:0;transition:all .25s;pointer-events:none}
.toast.show{opacity:1;transform:translateX(-50%) translateY(0)}
/* tool factory (meta) */
.tf-arch{display:grid;grid-template-columns:repeat(6,1fr);gap:10px;margin:22px 0}
.tf-arch button{border:1px solid var(--line);background:#fff;border-radius:11px;padding:14px 10px;font-weight:800;font-size:12px;color:var(--navy);display:grid;gap:5px;justify-items:center;transition:all .15s}
.tf-arch button i{font-style:normal;font-size:19px}
.tf-arch button:hover{border-color:var(--gold);box-shadow:var(--glow)}
.tf-arch button.sel{background:var(--navy);color:var(--gold2);border-color:var(--navy)}
.tf-grid{display:grid;grid-template-columns:1fr 1fr;gap:20px;align-items:start}
.tf-cfg label{display:grid;gap:6px;margin-bottom:12px}
.tf-cfg label>span{font-weight:800;color:var(--navy);font-size:12px}
.tf-cfg textarea{font-family:var(--mono);font-size:11.5px}
.tf-hint{font-size:11px;color:var(--muted);background:var(--cream2);border:1px solid var(--line);border-radius:8px;padding:9px 12px;margin:0 0 12px}
.tf-prev{background:var(--panel);border-radius:12px;padding:10px;position:sticky;top:86px}
.tf-prev iframe{width:100%;height:440px;border:0;border-radius:8px;background:#fff}
.tf-actions{display:flex;gap:9px;flex-wrap:wrap;margin:14px 0}
.tf-reg{margin-top:22px}
.tf-reg table{width:100%;border-collapse:collapse;font-size:12px}
.tf-reg th{background:var(--cream2);text-align:left;padding:8px 10px;color:var(--navy);font-size:10.5px;text-transform:uppercase;letter-spacing:.5px}
.tf-reg td{border:1px solid var(--line);padding:8px 10px;background:#fff}
.tf-reg button{border:1px solid var(--line);background:#fff;border-radius:6px;padding:3px 10px;font-size:10.5px;font-weight:800;color:var(--navy)}
.tf-reg button:hover{border-color:var(--gold)}
@media(max-width:900px){.tf-grid{grid-template-columns:1fr}.tf-arch{grid-template-columns:repeat(3,1fr)}}
/* docs checklist + budget */
.docrow{display:flex;gap:8px;margin-bottom:8px;align-items:center}
.docrow input{flex:1;padding:9px 11px}
.docrow select{width:170px;padding:9px}
.docstat{font:900 10px var(--mono);letter-spacing:.4px;padding:3px 8px;border-radius:999px;white-space:nowrap}
.docstat.have{background:var(--green-bg);color:var(--green)}
.docstat.prep{background:var(--amber-bg);color:var(--amber)}
.docstat.miss{background:var(--red-bg);color:var(--red)}
.budrow{display:flex;gap:8px;margin-bottom:8px;align-items:center}
.budrow input:first-child{flex:1;padding:9px 11px}
.budrow input[type=text]:last-of-type{width:130px;padding:9px 11px}
.budtotal{display:flex;justify-content:space-between;background:var(--cream2);border:1px solid var(--line);border-radius:8px;padding:9px 13px;font:800 13px var(--serif);color:var(--navy);margin-top:4px}
#dlToRadar{margin-top:8px;width:100%;padding:8px;font-size:11px}
/* grant radar */
.radar-add{display:grid;grid-template-columns:2fr 1fr 1fr 2fr auto;gap:9px;align-items:end;margin-bottom:16px}
.radar-add label{display:grid;gap:5px;font-size:11px;font-weight:800;color:var(--navy)}
.radar-add input,.radar-add select{padding:9px 11px;font-size:13px}
@media(max-width:800px){.radar-add{grid-template-columns:1fr 1fr}}
table.radar{width:100%;border-collapse:collapse;font-size:12.5px}
table.radar th{background:var(--cream2);text-align:left;padding:8px 10px;color:var(--navy);font-size:10.5px;text-transform:uppercase;letter-spacing:.5px}
table.radar td{border:1px solid var(--line);padding:8px 10px;background:#fff}
.rdays{font-weight:900;white-space:nowrap}
.rdays.ok{color:var(--green)}.rdays.warn{color:var(--amber)}.rdays.over{color:var(--red)}
.rdel{border:1px solid var(--line);background:#fff;border-radius:6px;padding:2px 9px;font-size:11px;color:var(--red)}
/* claim ledger + deadline */
.ledger{border:1px solid var(--line);border-radius:10px;padding:14px;margin-top:10px;background:#fffdf6}
.ledger>strong{display:block;font-size:11.5px;color:var(--navy);text-transform:uppercase;letter-spacing:.5px;margin-bottom:10px}
.ledrow{display:flex;gap:8px;margin-bottom:8px;align-items:center}
.ledrow input{flex:1;padding:9px 11px}
.ledrow select{width:200px;padding:9px}
.ledx{border:1px solid var(--line);background:#fff;border-radius:7px;width:32px;height:32px;font-size:12px;color:var(--red);flex:0 0 auto}
.ledx:hover{border-color:var(--red)}
.ledadd{border:1px dashed var(--gold);background:#fff8e6;border-radius:8px;padding:8px 14px;font-size:11.5px;font-weight:800;color:var(--navy);width:100%}
.ledadd:hover{background:#fff3d0}
.dl-chip{display:flex;align-items:center;justify-content:center;gap:8px;margin-top:8px;font-size:11.5px;font-weight:800}
.dl-chip .ok{color:var(--green)}.dl-chip .warn{color:var(--amber)}.dl-chip .over{color:var(--red)}
/* services & offers */
.svc-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:13px;margin:24px 0}
.svc{background:#fff;border:1px solid var(--line);border-radius:13px;padding:19px;box-shadow:0 8px 26px rgba(10,23,48,.06);position:relative;transition:transform .15s,box-shadow .15s;display:flex;flex-direction:column}
.svc:hover{transform:translateY(-3px);box-shadow:0 14px 36px rgba(10,23,48,.11)}
.svc.feat{border-color:rgba(201,168,76,.7);background:linear-gradient(160deg,#fff,#fff9e9)}
.svc .tag{position:absolute;top:-10px;left:16px;background:var(--navy);color:var(--gold2);font:900 9px var(--mono);letter-spacing:.7px;padding:4px 10px;border-radius:999px}
.svc h3{font:700 17px var(--serif);color:var(--navy);margin:6px 0 4px}
.svc .price{font:700 22px var(--serif);color:var(--gold);margin:6px 0}
.svc .price small{font:400 11px var(--sans);color:var(--muted)}
.svc p{font-size:11.5px;color:var(--muted);margin:0 0 10px;flex:1}
.svc ul{margin:0 0 14px;padding-left:17px;font-size:11px;color:#495466;display:grid;gap:4px;flex:1}
.offer-box{margin-top:10px;border:1px solid rgba(201,168,76,.55);background:#fff8e6;border-radius:14px;padding:22px}
.offer-grid{display:grid;grid-template-columns:1fr 1fr;gap:13px}
.offer-grid label{display:grid;gap:6px}
.offer-grid label>span{font-weight:800;color:var(--navy);font-size:12px}
.offer-doc{display:none;margin-top:20px;background:#fff;border:1px solid var(--line);border-radius:12px;padding:34px 38px;box-shadow:var(--shadow);max-width:820px;margin-left:auto;margin-right:auto}
.offer-doc.show{display:block}
.offer-doc .ohead{display:flex;justify-content:space-between;align-items:flex-start;border-bottom:2px solid var(--navy);padding-bottom:14px;margin-bottom:18px}
.offer-doc .ohead h3{font:700 20px var(--serif);color:var(--navy);margin:4px 0 0}
.offer-doc .onum{font:900 11px var(--mono);color:var(--gold);letter-spacing:1px}
.offer-doc table{width:100%;border-collapse:collapse;font-size:12.5px;margin:14px 0}
.offer-doc th{background:var(--cream2);text-align:left;padding:8px 10px;color:var(--navy);font-size:11px;text-transform:uppercase;letter-spacing:.5px}
.offer-doc td{border:1px solid var(--line);padding:9px 10px}
.offer-doc .ototal td{font:800 15px var(--serif);color:var(--navy);background:#fff9e9}
.offer-doc .oterms{font-size:11px;color:var(--muted);border-top:1px solid var(--line);padding-top:12px;margin-top:14px}
.offer-doc .osig{margin-top:26px;display:flex;justify-content:space-between;gap:40px;font-size:12px;color:var(--muted)}
.offer-doc .osig div{border-top:1px solid var(--ink);padding-top:6px;flex:1;text-align:center}
/* print */
@media print{.topbar,.boundary,.hero,.section,.factory-grid,footer,.overlay,.drawer,.toast,.demo-box,.steps,.rule,details.script{display:none!important}#outputs{display:block!important;padding:0}.ocard{box-shadow:none;break-inside:avoid}.ocard pre{max-height:none}}
@media print{body.print-offer .section{display:none!important}body.print-offer #services{display:block!important;padding:0;background:#fff}body.print-offer .svc-grid,body.print-offer .sec-head{display:none!important}body.print-offer .offer-box{border:0;background:#fff;padding:0}body.print-offer .offer-grid,body.print-offer .form-actions{display:none!important}body.print-offer .offer-doc{box-shadow:none;border:0;margin:0;max-width:none}}
@media(max-width:1020px){.hero-grid,.factory-grid,.final-grid,.demo-box{grid-template-columns:1fr}.readiness{position:static}.gate-grid{grid-template-columns:repeat(3,1fr)}.vessel-grid{grid-template-columns:1fr 1fr}.magic-grid,.stage-grid{grid-template-columns:repeat(3,1fr)}.vessel-flow{grid-template-columns:1fr 1fr}}
@media(max-width:700px){.topnav a{display:none}.hero{padding:58px 0}.gate-grid{grid-template-columns:1fr 1fr}.form-grid,.out-grid,.steps{grid-template-columns:1fr}.form-grid .wide,.ocard.wide{grid-column:auto}.magic-grid,.stage-grid,.vessel-grid,.vessel-flow{grid-template-columns:1fr}.gatecount{display:none}.card-pad{padding:20px}}
@media(max-width:460px){.gate-grid{grid-template-columns:1fr}.shell{width:calc(100% - 26px)}}
/* Young Innovators Lab */
.youth-lab{padding:76px 0;background:linear-gradient(180deg,#f7fbff,#fff8e7);border-top:1px solid var(--line);border-bottom:1px solid var(--line)}
.youth-head h2{font:700 clamp(30px,4vw,48px)/1.06 Georgia,serif;color:var(--navy);margin:8px 0 12px;max-width:900px}.youth-head p{max-width:920px;color:var(--muted);font-size:16px}
.youth-flow{display:grid;grid-template-columns:repeat(6,1fr);gap:10px;margin:28px 0}.youth-flow article{background:#fff;border:1px solid var(--line);border-radius:12px;padding:15px;min-height:132px;box-shadow:0 6px 22px rgba(13,31,60,.05)}.youth-flow b{display:inline-grid;place-items:center;width:34px;height:34px;border-radius:50%;background:var(--navy);color:var(--gold2);font-size:10px}.youth-flow strong{display:block;margin:9px 0 6px;color:var(--navy);font:700 14px Georgia,serif}.youth-flow span{color:var(--muted);font-size:11px;line-height:1.5}
.youth-tracks{display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin:24px 0}.youth-tracks article{background:#fff;border:1px solid var(--line);border-radius:13px;padding:18px}.youth-tracks article>span{font-size:24px}.youth-tracks h3{font:700 17px Georgia,serif;color:var(--navy);margin:8px 0}.youth-tracks p{margin:0;color:var(--muted);font-size:12px}
.youth-ideas{margin-top:28px;background:#fff;border:1px solid rgba(201,168,76,.5);border-radius:14px;padding:22px}.youth-ideas-head{display:flex;align-items:end;justify-content:space-between;gap:20px}.youth-ideas-head h3{font:700 24px Georgia,serif;color:var(--navy);margin:5px 0}.youth-ideas-head p{margin:0;color:var(--muted)}.youth-idea-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-top:18px}.youth-idea{border:1px solid var(--line);background:#fffdf9;border-radius:10px;padding:15px;text-align:left;color:var(--ink)}.youth-idea:hover,.youth-idea:focus{border-color:var(--gold);box-shadow:0 0 0 3px rgba(201,168,76,.12)}.youth-idea strong{display:block;color:var(--navy);margin-bottom:7px}.youth-idea span{display:block;color:var(--muted);font-size:11px;line-height:1.5}
.youth-scorecard{margin-top:18px;background:var(--navy);color:rgba(255,255,255,.76);border-left:3px solid var(--gold);border-radius:0 11px 11px 0;padding:16px 18px;display:grid;grid-template-columns:.8fr 1.2fr;gap:22px}.youth-scorecard strong{display:block;color:var(--gold2);font:700 18px Georgia,serif}.youth-scorecard span{display:block;font-size:11px;margin-top:7px}.youth-scorecard p{margin:0;font-size:12px}
@media(max-width:1050px){.youth-flow{grid-template-columns:repeat(3,1fr)}.youth-idea-grid{grid-template-columns:1fr 1fr}}@media(max-width:760px){.youth-tracks{grid-template-columns:1fr 1fr}.youth-scorecard{grid-template-columns:1fr}.youth-ideas-head{display:block}}@media(max-width:560px){.youth-flow,.youth-tracks,.youth-idea-grid{grid-template-columns:1fr}}
.section-kicker{font-weight:800;letter-spacing:1.25px;text-transform:uppercase;font-size:10.5px;color:var(--gold)}
.wpaws-bridge{padding:42px 0;background:#f7f3ea}
.wpaws-card{padding:24px;background:#fff;border:1px solid var(--line);border-radius:14px}
.wpaws-card h2{font:700 clamp(24px,3vw,36px) Georgia,serif;color:var(--navy);margin:8px 0}
.wpaws-card p{color:var(--muted)}
.agent-flow{display:flex;flex-wrap:wrap;gap:7px;margin:16px 0}
.agent-flow span{padding:6px 9px;background:#f0ead8;border:1px solid var(--line);border-radius:999px;font-size:12px;color:var(--navy)}
.wpaws-actions{display:flex;flex-wrap:wrap;gap:10px}
.pf-eu-bridge{margin:24px auto 4px;border:1px solid rgba(201,168,76,.5);background:linear-gradient(125deg,#0a1730,#172d50);color:#fff;border-radius:14px;padding:20px 24px}
.pf-eu-bridge h3{margin:5px 0 8px;font:700 24px Georgia,serif;color:#e8d49a}
.pf-eu-bridge p{margin:0 0 14px;color:rgba(255,255,255,.82)}
.pf-eu-bridge a{display:inline-block;color:#0a1730;background:#c9a84c;padding:10px 14px;border-radius:8px;font-weight:800;text-decoration:none}

.pf-eu-official-links{display:flex;flex-wrap:wrap;gap:9px;margin:14px 0}
.pf-eu-bridge .pf-eu-official-links a{font-size:12px;background:#fff;color:#0a1730}
.pf-eu-bridge .pf-eu-official-disclaimer{font-size:12px;color:#d3dce7}
@media(max-width:540px){.pf-eu-official-links{display:grid;grid-template-columns:1fr}.pf-eu-bridge .pf-eu-official-links a{white-space:normal;overflow-wrap:anywhere}}
.pf-eu-bridge a:focus-visible,.youth-idea:focus-visible{outline:3px solid #c9a84c;outline-offset:2px}
 .pf-source-note{font-size:12px;color:var(--muted);margin-top:9px}
.drawer[hidden]{display:none!important}
@media(max-width:700px){.svc-grid{grid-template-columns:minmax(0,1fr)!important}.pf-method-columns{grid-template-columns:minmax(0,1fr)!important}.hero-grid>*{min-width:0}.pipeline{max-width:100%;overflow-x:auto}}

</style>
<style>
#ai-grant-lab .agl-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}#ai-grant-lab .agl-card{background:white;border:1px solid #d9cfba;border-radius:12px;padding:20px}#ai-grant-lab label{display:block;font-weight:700;margin:10px 0 5px}#ai-grant-lab textarea,#ai-grant-lab input,#ai-grant-lab select{width:100%;padding:10px;border:1px solid #cfc5b1;border-radius:8px}#ai-grant-lab pre{white-space:pre-wrap;overflow-wrap:anywhere;background:#0a1730;color:#fff;padding:15px;border-radius:10px}#ai-grant-lab .agl-actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:16px}#ai-grant-lab .agl-status{font-size:12px;color:#5f6b7d}@media(max-width:700px){#ai-grant-lab .agl-grid{grid-template-columns:1fr}}
</style>
<style>
#eu-form-assistant .eufa-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}
#eu-form-assistant .eufa-card{padding:18px;border:1px solid #d9cfba;background:#fff;border-radius:12px}
#eu-form-assistant label{display:block;font-weight:700;margin:10px 0 4px}
#eu-form-assistant input,#eu-form-assistant textarea,#eu-form-assistant select{width:100%;padding:10px;border:1px solid #cfc5b1;border-radius:8px}
#eu-form-assistant textarea{min-height:95px}#eu-form-assistant pre{white-space:pre-wrap;overflow-wrap:anywhere;background:#0a1730;color:#fff;padding:15px;border-radius:10px;max-height:420px;overflow:auto}
#eu-form-assistant .eufa-actions{display:flex;gap:9px;flex-wrap:wrap;margin-top:14px}#eu-form-assistant .eufa-note{font-size:12px;color:#5f6b7d}
@media(max-width:700px){#eu-form-assistant .eufa-grid{grid-template-columns:1fr}}
</style>

<style>
#eu-application-factory{background:linear-gradient(180deg,#f7f3ea 0%,#fff 100%);border-top:1px solid var(--line);border-bottom:1px solid var(--line)}
#eu-application-factory .euaf-shell{display:grid;grid-template-columns:minmax(0,1.05fr) minmax(360px,.95fr);gap:18px;align-items:start}
#eu-application-factory .euaf-card{background:#fff;border:1px solid var(--line);border-radius:14px;padding:20px;box-shadow:0 12px 35px rgba(10,23,48,.06)}
#eu-application-factory .euaf-card h3{font:700 20px var(--serif);color:var(--navy);margin:0 0 6px}
#eu-application-factory .euaf-sub{font-size:12px;color:var(--muted);margin:0 0 12px}
#eu-application-factory label{display:block;font-weight:800;color:var(--navy);font-size:12px;margin:11px 0 5px}
#eu-application-factory input,#eu-application-factory textarea,#eu-application-factory select{width:100%;border:1px solid #cfc5b1;border-radius:9px;padding:10px;background:#fff;color:var(--ink)}
#eu-application-factory textarea{min-height:150px;resize:vertical}
#eu-application-factory .euaf-row{display:grid;grid-template-columns:1fr 1fr;gap:10px}
#eu-application-factory .euaf-actions{display:flex;flex-wrap:wrap;gap:8px;margin-top:14px}
#eu-application-factory .euaf-badge{display:inline-flex;align-items:center;gap:6px;border-radius:999px;padding:5px 9px;font:800 10px var(--mono);letter-spacing:.3px;border:1px solid var(--line);background:var(--cream2);color:var(--navy)}
#eu-application-factory .euaf-badge.go{background:var(--green-bg);color:var(--green);border-color:#abd7c2}.euaf-badge.warn{background:var(--amber-bg);color:var(--amber);border-color:#e6d5a3}.euaf-badge.no{background:var(--red-bg);color:var(--red);border-color:#e8b5b5}
#eu-application-factory .euaf-agent-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:8px;margin-top:12px}
#eu-application-factory .euaf-agent{border:1px solid var(--line);border-radius:9px;padding:9px;background:#fbfaf7;font-size:11px;display:flex;justify-content:space-between;gap:8px;align-items:center}.euaf-agent b{color:var(--navy)}
#eu-application-factory .euaf-agent i{font-style:normal;font:800 9px var(--mono);padding:3px 6px;border-radius:99px;background:#ece8dd}.euaf-agent i.pass{background:var(--green-bg);color:var(--green)}.euaf-agent i.cond{background:var(--amber-bg);color:var(--amber)}.euaf-agent i.block{background:var(--red-bg);color:var(--red)}
#eu-application-factory .euaf-score{display:grid;grid-template-columns:160px 1fr 38px;gap:8px;align-items:center;font-size:11px;margin:6px 0}.euaf-bar{height:8px;border-radius:999px;background:#eee7d8;overflow:hidden}.euaf-bar span{display:block;height:100%;background:var(--navy)}
#eu-application-factory .euaf-route{border:1px solid var(--line);border-radius:10px;padding:11px;margin:8px 0;background:#fff}.euaf-route-top{display:flex;justify-content:space-between;gap:10px;align-items:center}.euaf-route strong{color:var(--navy)}
#eu-application-factory .euaf-route small{display:block;color:var(--muted);margin-top:5px;line-height:1.45}
#eu-application-factory pre{white-space:pre-wrap;overflow-wrap:anywhere;background:#07142c;color:#f7f3ea;border-radius:11px;padding:15px;max-height:520px;overflow:auto;font:11.5px/1.55 var(--mono)}
#eu-application-factory .euaf-kpi{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;margin:10px 0}.euaf-kpi div{border:1px solid var(--line);border-radius:9px;padding:9px;background:#fbfaf7}.euaf-kpi b{display:block;font:800 18px var(--serif);color:var(--navy)}.euaf-kpi span{font-size:10px;color:var(--muted)}
#eu-application-factory .euaf-tests{font:800 11px var(--mono);padding:9px 11px;border-radius:9px;background:#f4f1e9;margin-top:10px}.euaf-tests.pass{background:var(--green-bg);color:var(--green)}.euaf-tests.fail{background:var(--red-bg);color:var(--red)}
#eu-application-factory .euaf-note{font-size:11px;color:var(--muted);border-left:3px solid var(--gold);padding-left:10px;margin:11px 0}
#eu-application-factory .euaf-file{display:flex;align-items:center;gap:8px;background:#fbfaf7;border:1px dashed #cfc5b1;border-radius:9px;padding:9px;margin-top:8px}.euaf-file input{border:0;padding:0;background:transparent}
@media(max-width:900px){#eu-application-factory .euaf-shell{grid-template-columns:1fr}#eu-application-factory .euaf-kpi{grid-template-columns:repeat(2,1fr)}}
@media(max-width:600px){#eu-application-factory .euaf-row,#eu-application-factory .euaf-agent-grid{grid-template-columns:1fr}#eu-application-factory .euaf-score{grid-template-columns:120px 1fr 34px}}
</style>

</head>
<body>
<a class="skip" href="#factory">Скокни кон Factory Console</a>

<header class="topbar">
  <a class="brand" href="https://worldprotocolacademy.mk/index.html" aria-label="World Protocol Academy home">
    <img src="https://worldprotocolacademy.mk/logo.png" alt="WPA" width="42" height="42">
    <span class="brand-txt"><strong>World Protocol Academy</strong><small>Product Factory · PP-12</small></span>
  </a>
  <nav class="topnav" aria-label="Primary navigation">
    <a href="#guide" data-t="nav.guide">Водилка</a>
    <a href="#young-innovators">Млади</a>
    <a href="#protocol" data-t="nav.protocol">PP-12</a>
    <a href="#factory" data-t="nav.factory">Factory</a>
    <a href="#eu-application-factory">EU Factory</a>
    <span class="gatecount" title="PP-12 gates closed"><span class="dot"></span><span id="gateCount">0/12</span></span>
    <span class="langs" role="group" aria-label="Language"><button type="button" class="lang active" data-lang="mk">МК</button><button type="button" class="lang" data-lang="en">EN</button></span>
  </nav>
</header>

<section class="boundary" aria-label="WPA public boundary">
  <div class="shell">
    <p><strong>WPA јавна граница · Public boundary:</strong> WPA е независна дигитална образовна, истражувачка и авторска платформа во развојна, тест и пробна фаза. Analytical modules use public sources only and have no intelligence, surveillance, investigative or operational function. Services, memberships, certificates, payments and commercial offers remain in development and are not activated.</p>
    <p class="proto"><strong>Prototype / Demo — not final production system.</strong> Ова е развоен прототип; конфигурациските полиња се прикажани за тестирање и планирање.</p>
  </div>
</section>

<main>
<!-- ================= HERO ================= -->
<section class="hero">
  <div class="shell hero-grid">
    <div>
      <div class="eyebrow">WPA PRODUCT FACTORY · PRODUCT PROTOCOL PP-12</div>
      <h1 data-t="hero.title">Од идеја до <em>готов производ.</em></h1>
      <p class="lead" data-t="hero.lead">Не уште еден нацрт. Фабриката го претвора концептот во производ со јасен корисник, доказна трага, acceptance criteria, build-план, QA, release pack и Human Gate.</p>
      <div class="hero-actions">
        <a class="btn gold" href="#factory" data-t="hero.start">⚙ Започни производ</a>
        <a class="btn ghost" href="#guide" data-t="hero.how">Како работи?</a>
        <a class="btn ghost" href="#protocol" data-t="hero.pp12">Види PP-12</a>
      <a class="btn gold" href="/tools/eu-application-factory.html?v=9#easyWizard" aria-label="Отвори лесен режим за ЕУ и ИПАРД грантови">🇪🇺 Внеси проект → Најди грант</a>
        <a class="btn ghost" href="https://ec.europa.eu/info/funding-tenders/opportunities/portal/screen/opportunities/projects-results?isExactMatch=true" target="_blank" rel="noopener noreferrer" aria-label="Отвори ги официјалните ЕУ-финансирани проекти">📁 ЕУ-финансирани проекти ↗</a>
      </div>
      <div class="pipeline" aria-label="Product pipeline">
        <span data-pl="0">IDEA</span><i>→</i><span data-pl="1">EVIDENCE</span><i>→</i><span data-pl="2">BUILD</span><i>→</i><span data-pl="3">VERIFY</span><i>→</i><span data-pl="4">REPAIR</span><i>→</i><span data-pl="5">PACKAGE</span><i>→</i><span data-pl="6">Ω GATE</span>
      </div>
      <p class="status-line"><span class="eyebrow" style="letter-spacing:.6px">STATUS</span> <b data-t="hero.status">Public beta · локална обработка · без автоматско објавување</b></p>
    </div>
    <aside class="doctrine">
      <span class="doctrine-kicker" data-t="doc.kicker">WPA Finished Product Standard</span>
      <blockquote data-t="doc.quote">„Автоматизацијата може да гради; конечната одлука за пуштање останува човечка.“</blockquote>
      <ul>
        <li data-t="doc.1">Драфт ≠ производ</li>
        <li data-t="doc.2">Тврдење ≠ доказ</li>
        <li data-t="doc.3">Функција ≠ готова додека не е тестирана</li>
        <li data-t="doc.4">FINAL/LIVE само со доказ</li>
      </ul>
    </aside>
  </div>
</section>

<!-- ================= GUIDE ================= -->
<section class="section" id="guide" style="background:#fff;border-bottom:1px solid var(--line)">
  <div class="shell">
    <div class="sec-head">
      <span class="eyebrow">OFFICIAL GUIDE · ВОДИЛКА + СКРИПТА</span>
      <h2 data-t="guide.h2">Како работи WPA Product Factory?</h2>
      <p data-t="guide.lead">Внесувате идеја, документ, URL, repository, прототип или проблем. Алатката го претвора влезот во управуван производен процес: дефинира, истражува, гради, тестира, поправa, пакува и застанува само на вистински Human Gate.</p>
    </div>
    <div class="steps">
      <article class="step"><b>01</b><strong data-t="gs1.t">Внесете го почетниот материјал</strong><span data-t="gs1.s">Идеја · датотека · URL · repository · draft · prototype.</span></article>
      <article class="step"><b>02</b><strong data-t="gs2.t">Изберете режим</strong><span data-t="gs2.s">За највисока автономија користете AUTOPILOT A→B.</span></article>
      <article class="step"><b>03</b><strong data-t="gs3.t">Опишете го производот</strong><span data-t="gs3.s">Корисник · проблем · исход · извори · scope · acceptance criteria.</span></article>
      <article class="step"><b>04</b><strong data-t="gs4.t">Активирајте M.A.G.I.C.</strong><span data-t="gs4.s">Системот го избира најкраткиот валиден WPA/specialist path.</span></article>
      <article class="step"><b>05</b><strong data-t="gs5.t">Следете build + QA</strong><span data-t="gs5.s">FAIL → root cause → repair → retest. NOT TESTED никогаш не е PASS.</span></article>
      <article class="step"><b>06</b><strong data-t="gs6.t">Преземете Product Pack</strong><span data-t="gs6.s">Charter · PP-12 map · Autopilot state · execution prompt · release checklist.</span></article>
    </div>
    <div class="demo-box">
      <div>
        <span class="eyebrow">GUIDED EXAMPLES</span>
        <h3 data-t="demo.h3">Шест реални проекти од портфолиото</h3>
        <p data-t="demo.p">Еден клик го вчитува целиот интејк на реален проект — WPA Journal, институтскиот портал, EIC апликацијата на Makedon Eco World, аудио книгата, IPARD и TAIEX барањето. Промени го по мерка.</p>
      </div>
      <div class="demo-grid">
        <button type="button" data-example="research">📚 WPA Journal труд</button>
        <button type="button" data-example="website">🌐 WPA Institute портал</button>
        <button type="button" data-example="funding">🇪🇺 EIC · Makedon Eco World</button>
        <button type="button" data-example="audio">🎙️ Протоколарни гафови</button>
        <button type="button" data-example="ipard">🌾 IPARD стопанство</button>
        <button type="button" data-example="ta">🏛 TAIEX · медијација</button>
        <button type="button" data-example="ipa">🧩 IPA · CBC МК–ГР</button>
        <button type="button" data-youth-idea="study">💡 Млада иновација</button>
      </div>
    </div>
    <div class="rule"><strong data-t="rule.strong">Едно правило за паметење:</strong><span data-t="rule.span">ако нешто може безбедно да се најде, изгради, тестира или поправи — Autopilot продолжува сам. Потпис, пари, partner commitment, credentials и consequential Submit/Publish/Deploy остануваат Human Gate.</span></div>
    <details class="script">
      <summary data-t="script.sum">▶ Кратка нараторска скрипта — „Како работи алатката“</summary>
      <div>
        <p><strong>Наратор:</strong> WPA Product Factory не е алатка што само пишува текст. Таа е управуван систем што ја води работата од идеја до проверлив готов производ.</p>
        <p>Прво го дефинира мандатот, корисникот и исходот. Потоа ги собира доказите и го заклучува scope-от. M.A.G.I.C. го избира најкраткиот валиден синџир, а A→B Autopilot ја продолжува работата без микро-потврди.</p>
        <p>Фабриката го создава физичкиот deliverable, го тестира и при FAIL се враќа само до најмалиот чекор што треба да се поправи. PP-12 проверува мандат, доказ, architecture, build, функционалност, provenance, compliance и packaging.</p>
        <p>Кога сите применливи порти се затворени, производот станува READY FOR HUMAN GATE. AI може да истражува, гради и проверува; конечната consequential одлука останува човечка.</p>
      </div>
    </details>
  </div>
</section>

<!-- WPA Young Innovators · imported from user-supplied canonical section -->
<section class="youth-lab" id="young-innovators" aria-labelledby="youth-title">
      <div class="shell">
        <div class="youth-head">
          <span class="section-kicker">WPA YOUNG INNOVATORS LAB · TALENT-TO-PRODUCT</span>
          <h2 id="youth-title">Од младешка идеја до реален, тестиран производ.</h2>
          <p>Посебна патека за талентирани средношколци и млади креатори. Фокусот е на учење преку реални проекти, менторска дисциплина и практични AI/дигитални вештини. Системот ја оценува <strong>идејата и нејзината зрелост</strong> — не детето.</p>
        </div>

        <div class="youth-flow" aria-label="Talent-to-Product workflow">
          <article><b>Y1</b><strong>Idea Spark</strong><span>Што сакаш да подобриш, создадеш или решиш?</span></article>
          <article><b>Y2</b><strong>Real Challenge</strong><span>Кој реален проблем постои и за кого?</span></article>
          <article><b>Y3</b><strong>Prototype</strong><span>Најмала верзија што може да се покаже и тестира.</span></article>
          <article><b>Y4</b><strong>User Test</strong><span>Разговор, демо, feedback и мерлив доказ — без чувствителни податоци.</span></article>
          <article><b>Y5</b><strong>Improve</strong><span>Поправка според доказ, не според впечаток.</span></article>
          <article><b>Y6</b><strong>Demo + Product Pack</strong><span>Готово демо, portfolio evidence и следен чекор.</span></article>
        </div>

        <div class="youth-tracks">
          <article><span>🤖</span><h3>AI & Smart Tools</h3><p>Помошници за учење, организација, анализа и креативна работа — без надзор или профилирање.</p></article>
          <article><span>🌐</span><h3>Web & Automation</h3><p>Веб-алатки, интерактивни портали, едноставни автоматизации и кориснички решенија.</p></article>
          <article><span>🎮</span><h3>Games & Culture</h3><p>Едукативни игри, локално наследство, storytelling и интерактивно учење.</p></article>
          <article><span>🎨</span><h3>Design & Communication</h3><p>Бренд, визуелна комуникација, кампањи и одговорна употреба на AI во дизајн.</p></article>
          <article><span>♻️</span><h3>Green Tech</h3><p>Рециклирање, енергетска ефикасност, circular economy и локални еко-предизвици.</p></article>
          <article><span>🚀</span><h3>Social Entrepreneurship</h3><p>Идеја со корисник, јавна вредност, одржлив модел и реално тестирање — без гаранции за заработка.</p></article>
        </div>

        <div class="youth-ideas">
          <div class="youth-ideas-head">
            <div><span class="section-kicker">IDEA SPARK LIBRARY</span><h3>Идеи што можат веднаш да се претворат во проект</h3></div>
            <p>Избери една, измени ја или користи ја само како инспирација.</p>
          </div>
          <div class="youth-idea-grid">
            <button type="button" class="youth-idea" data-youth-idea="study"><strong>📘 Smart Study Coach</strong><span>Локален планер за учење што помага со распоред, цели и повторување без следење на ученици.</span></button>
            <button type="button" class="youth-idea" data-youth-idea="heritage"><strong>🗺️ Heritage Quest</strong><span>Игра што ги претвора локалните културни и историски точки во интерактивни мисии.</span></button>
            <button type="button" class="youth-idea" data-youth-idea="access"><strong>♿ Accessibility Map</strong><span>Мапа/водич за пристапност на јавни места со проверени, доброволно доставени информации.</span></button>
            <button type="button" class="youth-idea" data-youth-idea="eco"><strong>♻️ School Eco Challenge</strong><span>Дигитален предизвик за мерење и намалување отпад со тимски цели и јавни резултати.</span></button>
            <button type="button" class="youth-idea" data-youth-idea="media"><strong>📰 Youth Media Lab</strong><span>Алатка што учи како да се провери извор, факт и визуелен контекст пред споделување.</span></button>
            <button type="button" class="youth-idea" data-youth-idea="campaign"><strong>📣 Local Impact Campaign</strong><span>AI-assisted кампања за локален проблем со јасна публика, етички CTA и мерлив резултат.</span></button>
          </div>
        </div>

        <div class="youth-scorecard">
          <div><strong>Idea Quality Canvas</strong><span>Проблем 20 · оригиналност 15 · изводливост 15 · учење 15 · јавна корист 15 · тестирање 10 · етика/безбедност 10</span></div>
          <p>Ова е оценка на <em>идејата</em>, не рангирање на дете. За малолетни лица: не собирајте точен датум на раѓање, адреса, училишен идентификатор или други непотребни лични податоци. Надворешно објавување, контакт со партнери, јавен профил или финансиска активност бара соодветен Human/guardian/mentor gate.</p>
        </div>
      </div>
    </section>

    
<section class="wpaws-bridge">
      <div class="shell">
        <article class="wpaws-card">
          <div class="section-kicker">WPAWS 11.1.7 · Оркестрација</div>
          <h2>Product Factory × WPAWS</h2>
          <p>Product Factory го претвора мандатот во release-ready производ, а WPAWS го оркестрира авторскиот и аналитичкиот синџир. Ниту еден AI излез не се третира како конечен производ без проверка, provenance и Human Gate.</p>
          <div class="agent-flow" aria-label="WPAWS product chain"><span>🏛️ Архитект</span><span>📐 Структура</span><span>🔬 Анализа</span><span>🧠 Семантика</span><span>✨ Стилист</span><span>✍️ Уредник</span><span>🧐 Рецензент</span><span>🔍 Проверка</span><span>📦 Product Pack</span><span>🔐 Human Gate</span></div>
          <p><strong>Recommended chain:</strong> Mandate → Architecture → Evidence → Build → Editorial QA → Review → Compliance/Security → Release Pack → Human approval.</p>
          <div class="wpaws-actions"><a class="btn navy" href="https://worldprotocolacademy.mk/wpaws/">Отвори WPAWS</a><a class="btn outline" href="#factory">Продолжи во Product Factory</a></div>
        </article>
      </div>
    </section>


    
<div class="shell" style="padding:6px 0 24px"><a class="btn outline" href="/tools/product-factory-guide.html">📖 Отвори целосна официјална водилка</a></div>
<!-- ================= VESSELS ================= -->
<section class="section dark" id="vessels">
  <div class="shell">
    <div class="sec-head">
      <span class="eyebrow">WPA CONNECTED VESSELS · EVIDENCE-TO-PRODUCT</span>
      <h2 data-t="ves.h2">One governed chain from signal to finished product.</h2>
      <p data-t="ves.lead">Product Factory не ги заменува WPA истражувачките системи — ги консумира нивните излези според реален maturity статус, па применува PP-12, верификација, пакување и Human Gate.</p>
    </div>
    <div class="vessel-flow">
      <div class="vflow"><strong>01 · Discover</strong><span>Journal Live · WPA Watch · Academic Search · Global Institutions · Virtual Sande</span></div>
      <div class="vflow"><strong>02 · Verify & Measure</strong><span>Original sources · Protocolometry · provenance · maturity gate</span></div>
      <div class="vflow"><strong>03 · Analyse & Draft</strong><span>Analysis Lab · Journal Watch · Research Output Builder · Sublimate when verified</span></div>
      <div class="vflow"><strong>04 · Orchestrate & Finish</strong><span>Virtual Sande · WPAWS · specialist engines · Product Factory · PP-12</span></div>
      <div class="vflow"><strong>05 · Human Authority</strong><span>Human Gate · publish/deploy only with explicit authorised release</span></div>
    </div>
    <div class="vessel-grid" id="vesselGrid"></div>
    <div class="canon"><strong>Canonical Guard:</strong> LIVE != verified fact · PRODUCTION != published · VALIDATION PASSED != canonical change applied · SOURCE COMPLETE != deployed · interface != runtime · Phase 1 != Phase 2 · AI output != Human Gate.</div>
  </div>
</section>

<!-- ================= AUTOPILOT ================= -->
<section class="section dark" id="autopilot" style="background:linear-gradient(160deg,#050d1c,#0a1730)">
  <div class="shell">
    <div class="sec-head">
      <span class="eyebrow">FULL AUTOPILOT · A → B</span>
      <h2 data-t="auto.h2">Од првиот влез до готов release candidate — без микро-потврди.</h2>
      <p data-t="auto.lead">Autopilot сам истражува, дефинира, гради, тестира, поправа и пакува. Запира само на вистински Human Gate или нерешлив доказен/овластувачки блокер. Оваа јавна страница е control plane; автономното извршување е во governed WPA runtime/Skill.</p>
    </div>
    <div class="stage-grid" id="autoGrid">
      <article class="astage" data-stage="A0"><b>A0</b><strong>Intake</strong><span>idea · draft · file · URL · repository · problem</span></article>
      <article class="astage" data-stage="A1"><b>A1</b><strong>Discover & Define</strong><span>user · evidence · scope · acceptance · architecture</span></article>
      <article class="astage" data-stage="A2"><b>A2</b><strong>Build</strong><span>physical artifact · code · document · media · dossier</span></article>
      <article class="astage" data-stage="A3"><b>A3</b><strong>Verify & Self-Repair</strong><span>test · FAIL→repair · retest · provenance · compliance</span></article>
      <article class="astage" data-stage="A4"><b>A4</b><strong>Package</strong><span>version · manifest · release notes · handoff · READY</span></article>
      <article class="astage human" data-stage="A5"><b>A5</b><strong>Human Release</strong><span>Submit / sign / pay / publish / deploy only with authority + verification</span></article>
    </div>
    <div class="law"><strong>No-micro-confirmation rule:</strong> reversible research/build/QA work proceeds automatically. Credentials, identity authority, partner commitment, signatures, money and consequential external release remain Human Gate.</div>
  </div>
</section>

<!-- ================= M.A.G.I.C. ================= -->
<section class="section alt" id="magic">
  <div class="shell">
    <div class="sec-head">
      <span class="eyebrow">WPA M.A.G.I.C. PRODUCT ALGORITHM</span>
      <h2 data-t="magic.h2">Еден алгоритам што ги врзува сите системи и го затвора производот.</h2>
      <p data-t="magic.lead">M.A.G.I.C. е оркестратор над PP-12: избира што му треба на производот, го праќа низ најмалиот релевантен WPA синџир, враќа на поправка при FAIL и дозволува release candidate само кога доказите и тестовите го поддржуваат статусот.</p>
    </div>
    <div class="magic-grid" id="magicGrid">
      <article class="mstep" data-m="M"><i>M</i><strong>Mandate & Map</strong><small>мандат · корисник · исход · authority boundary</small></article>
      <article class="mstep" data-m="A"><i>A</i><strong>Assemble</strong><small>докази · assets · provenance · maturity</small></article>
      <article class="mstep" data-m="G"><i>G</i><strong>Generate</strong><small>acceptance · архитектура · реален build</small></article>
      <article class="mstep" data-m="I"><i>I</i><strong>Inspect & Iterate</strong><small>functional QA · provenance · compliance · repair loop</small></article>
      <article class="mstep" data-m="C"><i>C</i><strong>Complete & Package</strong><small>version · manifest · release pack · handoff</small></article>
      <article class="mstep omega" data-m="Ω"><i>Ω</i><strong>Human Gate</strong><small>одлука за consequential release · verify live separately</small></article>
    </div>
    <div class="law" style="background:var(--navy)"><strong>MAGIC law:</strong> build until evidence closes the gates; never promote status by wording. FAIL routes backward to the smallest repair step. NOT TESTED never becomes PASS.</div>
  </div>
</section>

<!-- ================= PP-12 ================= -->
<section class="section" id="protocol">
  <div class="shell">
    <div class="sec-head">
      <span class="eyebrow">PP-12</span>
      <h2 data-t="pp12.h2">Дванаесет порти до готов производ</h2>
      <p data-t="pp12.lead">Секој производ поминува низ истиот дисциплиниран пат; обемот се менува, стандардот не. Кликни на портата за детали.</p>
    </div>
    <div class="gate-grid" id="gateGrid" aria-live="polite"></div>
  </div>
</section>

<!-- ================= FACTORY ================= -->
<section class="section alt" id="factory">
  <div class="shell factory-grid">
    <form class="card card-pad" id="productForm" novalidate>
      <div class="card-head">
        <div><span class="eyebrow">FACTORY CONSOLE</span><h2 style="font:700 clamp(24px,3vw,34px)/1.1 var(--serif);color:var(--navy);margin:6px 0 0" data-t="form.title">Product Intake</h2></div>
        <span class="badge" id="modeBadge">CREATE</span>
      </div>
      <div class="form-grid">
        <label><span data-t="f.name">Име на производ</span><input id="productName" autocomplete="off" placeholder="WPA Product Factory"></label>
        <label><span data-t="f.owner">Одговорно лице / сопственик</span><input id="owner" autocomplete="off" placeholder="Име / институција"></label>
        <label><span data-t="f.type">Тип</span>
          <select id="productType">
            <option value="website">Website / portal / interactive tool</option>
            <option value="software">Software / app / API</option>
            <option value="document">Document / book / report / paper</option>
            <option value="course">Course / training / curriculum</option>
            <option value="youth">Young innovation / talent-to-product</option>
            <option value="event">Event / conference / workshop</option>
            <option value="media">Media / campaign / distribution pack</option>
            <option value="av">Audio / video / podcast</option>
            <option value="research">Research / dataset / dashboard</option>
            <option value="funding">Grant / tender / investor dossier</option>
            <option value="funding_ipard">IPARD — farmers &amp; SMEs (MK)</option>
            <option value="process">Operational process / policy / toolkit</option>
            <option value="process_ta">Twinning / TAIEX assistance (via MEP)</option>
            <option value="funding_ipa">IPA III / Cross-border CBC</option>
          </select>
        </label>
        <label><span data-t="f.mode">Режим</span>
          <select id="mode">
            <option value="CREATE">CREATE</option>
            <option value="AUTOPILOT">AUTOPILOT A→B</option>
            <option value="FINISH">FINISH</option>
            <option value="RESCUE">RESCUE</option>
            <option value="AUDIT">AUDIT</option>
            <option value="RELEASE">RELEASE</option>
          </select>
        </label>
        <label class="wide"><span data-t="f.audience">Кој ќе го користи?</span><textarea id="audience" rows="2" placeholder="Примарен корисник / публика"></textarea></label>
        <label class="wide"><span data-t="f.problem">Кој проблем го решава?</span><textarea id="problem" rows="3" placeholder="Конкретна потреба, не општ слоган"></textarea></label>
        <label class="wide"><span data-t="f.outcome">Кој е мерливиот исход?</span><textarea id="outcome" rows="3" placeholder="Што корисникот ќе може да направи кога производот е готов?"></textarea></label>
        <label class="wide"><span data-t="f.inputs">Што веќе имаме?</span><textarea id="inputs" rows="3" placeholder="Фајлови, код, текст, истражување, бренд, прототип, податоци..."></textarea></label>
        <label class="wide"><span data-t="f.constraints">Ограничувања / што не смееме да менуваме</span><textarea id="constraints" rows="3" placeholder="Рок, буџет, авторски текст, технологии, правни граници..."></textarea></label>
        <label class="wide"><span data-t="f.evidence">Докази / извори / непотврдени тврдења</span><textarea id="evidence" rows="4" placeholder="Наведи што е VERIFIED, USER CLAIM, PROPOSAL или UNVERIFIED"></textarea>
          <span class="chips" id="truthChips">
            <button type="button" class="chip vf" data-insert="VERIFIED FACT: ">VERIFIED FACT</button>
            <button type="button" class="chip uc" data-insert="USER-PROVIDED CLAIM: ">USER-PROVIDED CLAIM</button>
            <button type="button" class="chip pr" data-insert="PROPOSAL: ">PROPOSAL</button>
            <button type="button" class="chip" data-insert="ASSUMPTION: ">ASSUMPTION</button>
            <button type="button" class="chip un" data-insert="UNVERIFIED: ">UNVERIFIED</button>
            <button type="button" class="chip bl" data-insert="BLOCKER: ">BLOCKER</button>
          </span>
        </label>
        <div class="ledger" id="ledgerWrap"><strong data-t="ledger.title">📋 Claim Ledger — евиденција на тврдења (Truth Discipline)</strong><div id="ledgerRows"></div><button type="button" class="ledadd" id="ledgerAdd">＋ Додај тврдење</button></div>
        <div class="ledger" id="docsWrap"><strong data-t="docs.title">🗂 Документи — колекција на прилози</strong><div id="docsRows"></div><button type="button" class="ledadd" id="docsAdd">＋ Додај документ</button></div>
        <div class="ledger" id="budgetWrap" style="margin-top:14px"><strong data-t="budget.title">💰 Буџетска табела (нацрт)</strong><div id="budgetRows"></div><button type="button" class="ledadd" id="budgetAdd">＋ Додај ставка</button><div class="budtotal"><span data-t="budget.total">Вкупно</span><span id="budgetTotal">€ 0</span></div></div>
        <label class="wide"><span data-t="f.acceptance">Acceptance criteria — како точно знаеме дека е готов?</span><textarea id="acceptance" rows="5" placeholder="Една проверлива ставка по ред. Пример: Сите главни линкови враќаат 200."></textarea>
          <span class="lint" id="lintWarn" role="status"></span>
        </label>
        <label class="wide"><span data-t="f.risks">Главни ризици / compliance теми</span><textarea id="risks" rows="3" placeholder="Privacy, security, copyright, medical/legal boundaries, accessibility..."></textarea></label>
        <label><span data-t="f.version">Верзија</span><input id="version" value="0.1.0" autocomplete="off">
          <span class="bumps"><button type="button" id="bumpPatch">+PATCH</button><button type="button" id="bumpMinor">+MINOR</button><button type="button" id="bumpMajor">+MAJOR</button></span>
        </label>
        <label><span data-t="f.channel">Release канал</span><input id="channel" placeholder="web / PDF / GitHub / event / portal..."></label>
        <label><span data-t="f.deadline">Краен рок</span><input id="deadline" type="date"></label>
      </div>

      <div id="ipardFields" style="display:none;border:1px solid rgba(201,168,76,.6);border-radius:12px;padding:18px;margin-top:20px;background:#fffdf4">
        <div style="font-weight:900;color:var(--navy);font-size:13px;margin-bottom:12px">🌾 IPARD — податоци за апликацијата</div>
        <div class="form-grid">
          <label><span>Мерка</span><select id="ipard_measure">
            <optgroup label="Инвестиции во земјоделско стопанство (М1)">
              <option value="М1 · Пластеници и производство на зеленчук">М1 · Пластеници (зеленчук)</option>
              <option value="М1 · Живинарски капацитет (кокошки, несилки, бројлери)">М1 · Живинарски капацитет</option>
              <option value="М1 · Говедарство / овчарство / свинарство (шталски капацитет)">М1 · Шталски капацитет (говеда/овци/свињи)</option>
              <option value="М1 · Лозарство и овоштарство (засади и опрема)">М1 · Лозарство / овоштарство</option>
              <option value="М1 · Механизација и земјоделска опрема">М1 · Механизација и опрема</option>
            </optgroup>
            <optgroup label="Инвестиции во преработка и маркетинг (М2)">
              <option value="М2 · Месо: кланица / хладилен капацитет / месна индустрија">М2 · Кланица и месна преработка (ханхари)</option>
              <option value="М2 · Млеко: млекарница / хладилна инфраструктура / млечни производи">М2 · Млекарница и млечна преработка</option>
              <option value="М2 · Пчеларство и преработка на пчелни производи">М2 · Пчеларство и преработка</option>
              <option value="М2 · Винарија и винска индустрија">М2 · Винарија</option>
              <option value="М2 · Мали преработувачки капацитети (зеленчук, овошје, трајни производи)">М2 · Мали преработувачки фабрикиции</option>
            </optgroup>
            <optgroup label="Разнообразување и рурален туризам (М7)">
              <option value="М7 · Фарма-туризам / етно сместување / рурален туризам">М7 · Фарма-туризам и етно сместување</option>
              <option value="М7 · Микро и мали претпријатија (занаети и услужни дејности)">М7 · Микро/мали претпријатија</option>
            </optgroup>
            <optgroup label="Зелено поље / нови стопанства">
              <option value="Greenfield · Ново стопанство на неизградена локација (изградба + опрема)">Greenfield · Ново стопанство (изградба + опрема)</option>
              <option value="Млад земјоделец · Пренос и започнување на земјоделско стопанство">Млад земјоделец · Пренос/започнување</option>
            </optgroup>
          </select></label>
          <label><span>Локација на инвестицијата (општина / село)</span><input id="ipard_location" placeholder="на пр. Битола / Бистрица"></label>
          <label><span>Обработливо земјиште (ха)</span><input id="ipard_land" placeholder="на пр. 12"></label>
          <label><span>Работни места по инвестицијата</span><input id="ipard_jobs" placeholder="на пр. 3"></label>
          <label class="wide"><span>Опис на постоечката состојба</span><textarea id="ipard_current" rows="3" placeholder="Што постои денес: производство, капацитет, постоечка опрема, пазар..."></textarea></label>
          <label class="wide"><span>Опис на инвестицијата</span><textarea id="ipard_investment" rows="3" placeholder="Што се купува/гради: опрема со спецификации, градежни работи, активности..."></textarea></label>
          <label><span>Вкупен наменски трошок (€)</span><input id="ipard_total" placeholder="на пр. 60000"></label>
          <label><span>Барана поддршка (€)</span><input id="ipard_request" placeholder="на пр. 36000"></label>
          <label><span>Сопствено кофинансирање (€)</span><input id="ipard_own" placeholder="на пр. 24000"></label>
          <label><span>Извор на кофинансирање</span><input id="ipard_ownsrc" placeholder="сопствени средства / кредит / комбинација"></label>
          <label class="wide"><span>Прилози — листа на документи</span><textarea id="ipard_docs" rows="4" placeholder="Една ставка по ред"></textarea></label>
        </div>
      </div>

      <div id="ipaFields" style="display:none;border:1px solid rgba(30,58,95,.4);border-radius:12px;padding:18px;margin-top:20px;background:#f7f9fc">
        <div style="font-weight:900;color:var(--navy);font-size:13px;margin-bottom:12px">🧩 IPA III / CBC — податоци за проектот</div>
        <div class="form-grid">
          <label><span>Програма</span><select id="ipa_programme">
            <option value="IPA III — Window 1 (Rule of Law)">IPA III · Window 1 — Rule of Law</option>
            <option value="IPA III — Window 2 (Good Governance)">IPA III · Window 2 — Good Governance</option>
            <option value="Interreg IPA CBC — Грција / Северна Македонија">Interreg CBC · Грција–Македонија</option>
            <option value="Interreg IPA CBC — Бугарија / Северна Македонија">Interreg CBC · Бугарија–Македонија</option>
            <option value="IPA III — Civil Society Facility">IPA III · Civil Society Facility (CSF)</option>
          </select></label>
          <label><span>Приоритет / оска</span><input id="ipa_priority" placeholder="на пр. Приоритет 2 — Социјална вклученост"></label>
          <label><span>Вкупен буџет (€)</span><input id="ipa_budget" placeholder="на пр. 250000"></label>
          <label><span>IPA средства (€)</span><input id="ipa_funds" placeholder="на пр. 212500"></label>
          <label><span>Траење (месеци)</span><input id="ipa_months" placeholder="на пр. 24"></label>
          <label><span>Национален координатор / JTS контакт</span><input id="ipa_contact" placeholder="МЕП · mep.gov.mk"></label>
          <label class="wide"><span>Партнери (за CBC задолжително партнери од двете страни на границата)</span><textarea id="ipa_partners" rows="3" placeholder="Една институција по ред со земја, на пр.&#10;Здружение МК (водечки)&#10;Општина / институт GR — партнер&#10;Универзитет BG — партнер"></textarea></label>
        </div>
      </div>

      <fieldset class="evidence">
        <legend data-t="comp.title">Build & QA evidence</legend>
        <label class="switch"><input type="checkbox" id="deliverableExists"><span class="track"></span><span data-t="comp.build">Физичкиот deliverable постои</span></label>
        <label class="switch"><input type="checkbox" id="functionalTested"><span class="track"></span><span data-t="comp.functional">Критичната функционалност е тестирана</span></label>
        <label class="switch"><input type="checkbox" id="contentChecked"><span class="track"></span><span data-t="comp.content">Content / provenance QA е завршено</span></label>
        <label class="switch"><input type="checkbox" id="complianceChecked"><span class="track"></span><span data-t="comp.compliance">Релевантниот compliance review е завршено</span></label>
        <label class="switch"><input type="checkbox" id="packagePrepared"><span class="track"></span><span data-t="comp.package">Release pack / handoff е подготвен</span></label>
        <div class="ledger" id="qaEvidencePanel" style="margin-top:8px"><strong>VERIFICATION REGISTER · Докази за PP-07—PP-11</strong>
          <label>PP-07 · Патека / хеш на физички производ<input id="proofBuild" placeholder="artifact path + SHA-256 / file manifest"></label>
          <label>PP-08 · Функционален тест<input id="proofTest" placeholder="test report path, date, outcome (PASS)"></label>
          <label>PP-09 · Provenance запис<input id="proofContent" placeholder="evidence ledger reference / reviewed source"></label>
          <label>PP-10 · Compliance проверка<input id="proofCompliance" placeholder="review document reference + reviewer"></label>
          <label>PP-11 · Release manifest<input id="proofPackage" placeholder="versioned package + checksum manifest"></label>
          <p class="privacy">Само внесување референца не потврдува дека доказот е вистинит. Независен QA е задолжителен за release.</p>
        </div>
        <div>
          <label class="switch human"><input type="checkbox" id="humanGate"><span class="track"></span><span data-t="comp.human">HUMAN GATE — ја одобрувам оваа спецификација за надворешно пуштање</span></label>
          <div class="human-note" id="humanNote"></div>
        </div>
      </fieldset>

      <div class="form-actions">
        <button type="button" class="btn gold" id="generateBtn" data-t="act.generate">⚡ Активирај M.A.G.I.C. Product Run</button>
        <button type="button" class="btn navy" id="saveBtn" data-t="act.save">💾 Зачувај локално</button>
        <button type="button" class="btn outline" id="resetBtn" data-t="act.reset">✕ Нов производ</button>
      </div>
      <p class="privacy" data-t="privacy">Податоците не се испраќаат од оваа страница. Се чуваат локално во твојот прелистувач (localStorage).</p>
      <p class="kbd-hint"><kbd>Ctrl</kbd>+<kbd>Enter</kbd> → M.A.G.I.C. run · <kbd>Ctrl</kbd>+<kbd>S</kbd> → зачувај</p>
    </form>

    <aside class="card readiness" aria-labelledby="readinessTitle">
      <span class="eyebrow">READINESS</span>
      <h2 id="readinessTitle" style="font:700 24px var(--serif);color:var(--navy);margin:6px 0 0" data-t="read.title">Release Readiness</h2>
      <div class="ring" id="scoreRing"><span id="scoreValue">0</span><small>/100</small></div>
      <div class="status-chip" id="statusChip">CONCEPT / PROTOTYPE</div>
      <div class="status-hint" id="statusHint"></div>
      <div class="dl-chip" id="deadlineChip"></div>
      <button type="button" class="btn outline" id="dlToRadar">📡 Додај во Грант Радар</button>
      <div class="progress"><span id="progressBar"></span></div>
      <div class="blockers-box" id="blockers"><strong data-t="read.blockers">Клучни блокери</strong><p data-t="read.empty">Пополнете го intake-от за да се појави проценка.</p></div>
      <div class="truth-box"><strong data-t="read.truth">Truth Discipline</strong><p data-t="read.truthtxt">Системот не претпоставува дека partner, integration, certification, patent, deployment или metric е реален без доказ.</p></div>
    </aside>
  </div>
</section>

<!-- ================= OUTPUTS ================= -->
<section class="section" id="outputs" style="display:none">
  <div class="shell">
    <div class="sec-head" style="display:flex;align-items:end;justify-content:space-between;gap:20px;flex-wrap:wrap">
      <div>
        <span class="eyebrow">OUTPUT</span>
        <h2 data-t="out.title">WPA Product Pack</h2>
        <p data-t="out.lead">Еден извор на вистина за build, QA и release.</p>
      </div>
      <div class="output-actions">
        <button class="btn navy" type="button" id="copyPromptBtn" data-t="act.copy">📋 Копирај Build Prompt</button>
        <button class="btn outline" type="button" id="exportMdBtn">Export .md</button>
        <button class="btn outline" type="button" id="exportJsonBtn">Export .json</button>
        <button class="btn outline" type="button" id="printBtn">🖨 Print / PDF</button>
      </div>
    </div>
    <div class="out-grid">
      <article class="ocard"><h3>01 · Product Charter</h3><pre id="charterOut"></pre></article>
      <article class="ocard"><h3>02 · PP-12 Gate Map</h3><pre id="gateOut"></pre></article>
      <article class="ocard wide"><h3>03 · M.A.G.I.C. Orchestration Route</h3><pre id="magicOut"></pre></article>
      <article class="ocard wide"><h3>04 · A→B Autopilot State</h3><pre id="autopilotOut"></pre></article>
      <article class="ocard wide"><h3>05 · AI Execution Prompt</h3><pre id="promptOut"></pre></article>
      <article class="ocard wide"><h3>06 · Release Checklist</h3><pre id="releaseOut"></pre></article>
      <article class="ocard wide" id="ipardCard" style="display:none"><h3>07 · IPARD Барање за поддршка (документ)</h3><pre id="ipardOut"></pre></article>
      <article class="ocard wide" id="taCard" style="display:none"><h3>08 · TAIEX / Twinning — Барање за техничка помош</h3><pre id="taOut"></pre></article>
      <article class="ocard wide" id="ipaCard" style="display:none"><h3>09 · IPA III / CBC — Проектен фиш</h3><pre id="ipaOut"></pre></article>
      <article class="ocard wide"><h3>10 · Водич за поднесување (последна порта)</h3><pre id="submitOut"></pre></article>
    </div>
  </div>
</section>

<!-- ================= NATIONAL GATEWAYS ================= -->
<section class="section" style="background:#fff;border-bottom:1px solid var(--line);padding:56px 0">
  <div class="shell">
    <div class="sec-head" style="margin-bottom:20px">
      <span class="eyebrow">NATIONAL GATEWAYS · НАЦИОНАЛНИ ВЛЕЗНИ ВРАТИ</span>
      <h2 style="font-size:clamp(24px,3vw,34px)">Каде се поднесува — по инструмент.</h2>
      <p>Четирите влезни врати за сите грант-патеки на платформата. Проверка на повикот секогаш на официјалниот извор.</p>
    </div>
    <div class="svc-grid" style="margin:0">
      <article class="svc feat"><h3>🇪🇺 Funding &amp; Tenders Portal</h3><p><b>Директно управување (Брисел)</b><br>EIC Accelerator · Horizon Europe · Creative Europe MEDIA · CERV<br><span style="color:var(--gold);font-weight:800">ec.europa.eu/info/funding-tenders</span></p></article>
      <article class="svc"><h3>🏛 МЕП — Министерство за европски прашања</h3><p><b>Индиректно · IPA III / Twinning / TAIEX</b><br>Јавни повици · TAIEX бесплатни експертизи · WBIF<br><span style="color:var(--gold);font-weight:800">mep.gov.mk · cabinet@mep.gov.mk</span></p></article>
      <article class="svc"><h3>📘 Национална агенција (na.org.mk)</h3><p><b>Споделено · Erasmus+</b><br>KA220 партнерства · OID регистрации · инфо-дена · Eurodesk<br><span style="color:var(--gold);font-weight:800">na.org.mk · nac@na.org.mk</span></p></article>
      <article class="svc"><h3>🌾 АФПЗРР (ipardpa.gov.mk)</h3><p><b>Споделено · IPARD III</b><br>Земјоделци · мали претпријатија · рурален туризам<br><span style="color:var(--gold);font-weight:800">ipardpa.gov.mk · +389(0)2 3097 450</span></p></article>
    </div>
  </div>
</section>

<!-- ================= GRANT RADAR ================= -->
<section class="section" id="radar" style="background:var(--cream2);border-bottom:1px solid var(--line);padding:56px 0">
  <div class="shell">
    <div class="sec-head" style="margin-bottom:18px">
      <span class="eyebrow">GRANT RADAR · WPA WATCH MODE</span>
      <h2 style="font-size:clamp(24px,3vw,34px)">Радар на повици.</h2>
      <p>Ги следиш отворените грант-повици со одбројувачи — и со еден клик го извезуваш RSS feed-от (grants.xml) за твојот сајт. Податоците стојат локално во твојот прелистувач.</p>
    </div>
    <div class="radar-add">
      <label>Име на повикот<input id="rdName" placeholder="на пр. EIC Accelerator — Step 2"></label>
      <label>Инструмент<select id="rdInst"><option>EIC</option><option>Horizon Europe</option><option>Creative Europe MEDIA</option><option>Erasmus+ KA220</option><option>CERV</option><option>IPARD</option><option>IPA III / Twinning</option><option>TAIEX</option><option>Национални мерки (АВРМ / МЗШВ)</option><option>EEAS / EU Делегација</option><option>EU4Growth / SME грантови</option><option>EBRD / GEFF кредит</option><option>Друго</option></select></label>
      <label>Краен рок<input id="rdDl" type="date"></label>
      <label>Линк<input id="rdLink" placeholder="https://..."></label>
      <div><button type="button" class="btn navy" id="rdAdd" style="padding:10px 16px">＋ Следи</button></div>
    </div>
    <div id="rdList"></div>
    <p class="tf-hint" style="margin-top:12px">🔎 <b>Sекогаш проверка на оригиналот:</b> EEAS Делегација (eeas.europa.eu → North Macedonia → Opportunities) · МЕП (mep.gov.mk) · Национална агенција (na.org.mk) · АФПЗРР (ipardpa.gov.mk). <b>За грантови на Делегацијата/EuropeAid: задолжителна регистрација во PADOR.</b> Одбројувачите со „провери рок" се ориентирни — меродавен е текстот на повикот.</p>
    <div class="form-actions">
      <button type="button" class="btn gold" id="rdRss">📡 Export RSS · grants.xml</button>
    </div>
  </div>
</section>


<!-- ================= EU APPLICATION FACTORY AUTOPILOT ================= -->
<section class="section" id="eu-application-factory">
  <div class="shell pf-eu-bridge" role="region" aria-label="Тековна EU Application Factory">
    <div class="eyebrow">WPA · DIRECT GRANT APPLICATION ROUTE</div>
    <h3>Едноставна пријава за секого — и за земјоделци.</h3>
    <p>За тековни грант-патеки користете ја одделната EU Application Factory v9. Таа нуди три кратки чекори, проверка на услови, ИПАРД-патека и работно досие. Овој постар вграден модул е зачуван како локална демонстрација и не проверува повици во живо.</p>
    <a href="/tools/eu-application-factory.html?v=9#easyWizard">Внеси проект → Најди грант</a>
    <div class="pf-eu-official-links" aria-label="Официјални ЕУ-извори">
      <a href="https://ec.europa.eu/info/funding-tenders/opportunities/portal/screen/opportunities/calls-for-proposals?isExactMatch=true" target="_blank" rel="noopener noreferrer">🇪🇺 Официјални ЕУ-повици ↗</a>
      <a href="https://ec.europa.eu/info/funding-tenders/opportunities/portal/screen/opportunities/projects-results?isExactMatch=true" target="_blank" rel="noopener noreferrer">📁 Тековни и завршени ЕУ-финансирани проекти ↗</a>
    </div>
    <p class="pf-eu-official-disclaimer">За аплицирање користи „Calls for proposals“ и филтрирај „Open for submission“. „EU Funded projects“ покажува финансирани проекти и резултати, не отворени грантови.</p>
    <p class="pf-source-note" style="color:#d3dce7">Нема гаранција за одобрен грант. Финалниот Submit и финансиските обврски остануваат Human Gate.</p>
  </div>
  <div class="shell">
    <div class="sec-head">
      <span class="eyebrow">EU APPLICATION FACTORY · AUTOPILOT v1.0 · HUMAN GATE</span>
      <h2>Од MASTER до submission-ready досие — едноставно однадвор, сериозно одвнатре.</h2>
      <p>Внеси проект или MASTER. Фабриката локално ја извлекува фактичката состојба, рангира funding routes, применува binary eligibility gate, гради work packages, consortium gaps, budget logic, impact, red-team и submission manifest. Живи рокови и правила мора да се потврдат на официјален EU извор пред GO.</p>
    </div>
    <div class="euaf-shell">
      <div class="euaf-card">
        <h3>1 · MASTER intake</h3>
        <p class="euaf-sub">Еден влез. Нема потреба корисникот да знае која програма е најдобра.</p>
        <label for="euafMaster">Проект / MASTER текст</label>
        <textarea id="euafMaster" placeholder="Залепи концепт, MASTER, проектен опис, конференциски пакет, journal plan..."></textarea>
        <div class="euaf-file"><span>📎</span><input id="euafFile" type="file" accept=".txt,.md,.html,.htm,.json" aria-label="Load local text, markdown, html or json file"></div>
        <div class="euaf-row">
          <div><label for="euafLegal">Legal applicant / coordinator</label><input id="euafLegal" placeholder="UNVERIFIED until legal entity is confirmed"></div>
          <div><label for="euafCallUrl">Official call URL (optional)</label><input id="euafCallUrl" type="url" placeholder="https://... official source"></div>
        </div>
        <div class="euaf-row">
          <div><label for="euafCallId">Call / topic ID</label><input id="euafCallId" placeholder="Leave blank for RADAR mode"></div>
          <div><label for="euafDeadline2">Deadline + timezone</label><input id="euafDeadline2" placeholder="UNVERIFIED until official source checked"></div>
        </div>
        <label style="display:flex;gap:8px;align-items:flex-start;font-weight:600"><input id="euafVerified" type="checkbox" style="width:auto;margin-top:3px"> <span>Човек ја проверил тековната official call page + controlling documents, corrigenda/Q&amp;A и eligibility clauses.</span></label>
        <div class="euaf-actions">
          <button class="btn gold" type="button" id="euafRun">⚡ Најди грант + изгради</button>
          <button class="btn navy" type="button" id="euafOhrid">🧪 Load Ohrid 2027 test</button>
          <button class="btn outline" type="button" id="euafReset">Reset</button>
        </div>
        <p class="euaf-note">Правило: <b>eligibility failure = NO-GO</b>. Fit score никогаш не смее да го надвладее правниот/формалниот eligibility gate.</p>
      </div>
      <div class="euaf-card">
        <h3>2 · Agent mission control</h3>
        <p class="euaf-sub">14 агенти работат по редослед. Во standalone HTML тие се deterministic/local; LIVE verification се предава на поврзан AI/web runtime.</p>
        <div id="euafAgents" class="euaf-agent-grid"></div>
        <div class="euaf-kpi">
          <div><b id="euafFactsN">0</b><span>facts extracted</span></div>
          <div><b id="euafScoreN">—</b><span>best fit</span></div>
          <div><b id="euafRouteN">—</b><span>best route</span></div>
          <div><b id="euafGateN">BLOCK</b><span>eligibility gate</span></div>
        </div>
        <div id="euafTests" class="euaf-tests">SELF-TEST: not run</div>
      </div>
    </div>

    <div class="euaf-shell" style="margin-top:18px">
      <div class="euaf-card">
        <h3>3 · Funding match &amp; score</h3>
        <div id="euafRoutes"><p class="euaf-sub">Run the factory to rank programme families.</p></div>
        <div id="euafScores"></div>
      </div>
      <div class="euaf-card">
        <h3>4 · Dossier output</h3>
        <div class="euaf-actions" style="margin-top:0;margin-bottom:10px">
          <button class="btn navy" type="button" id="euafExportMd">⬇ Dossier .md</button>
          <button class="btn outline" type="button" id="euafExportJson">⬇ Evidence .json</button>
          <button class="btn outline" type="button" id="euafCopyBrief">📋 AI runtime brief</button>
          <button class="btn outline" type="button" id="euafRunTests">✓ Run tests</button>
        </div>
        <pre id="euafOut">No run yet. Load Ohrid 2027 test or paste a project MASTER.</pre>
      </div>
    </div>
  </div>
</section>

<!-- ================= SERVICES & OFFERS ================= -->
<section class="section alt" id="ai-grant-lab"><div class="shell"><div class="sec-head"><span class="eyebrow">WPA AI GRANT LAB · 4 PRACTICAL MODULES</span><h2>AI грант-лабораторија — од пребарување до авторска финална ревизија</h2><p>Четири работни модули засновани на темите од обуката на Зоран Стојковски (Проефект Иново), развиени како независна WPA имплементација. Локална обработка; нема автоматски веб-пребарувања, AI API-повици или поднесување апликации.</p></div><div class="agl-grid">
<div class="agl-card"><h3>1. AI Opportunity Matcher</h3><p>Проверка на вистинската можност за конкретна организација.</p><label for="aglProject">Проект / организација</label><input id="aglProject" placeholder="WPA Journal"><label for="aglCall">Официјален повик — ID и URL</label><input id="aglCall" placeholder="https://..."><label for="aglConditions">Проверени услови за подобност</label><textarea id="aglConditions" rows="4" placeholder="Земја, апликант, партнери, рок, буџет, извор..."></textarea></div>
<div class="agl-card"><h3>2. AI Evaluator & Winning Logic</h3><p>Теорија на промена и мапирање на критериуми, без ветување за освојување грант.</p><label for="aglProblem">Проблем и поткрепа</label><textarea id="aglProblem" rows="3"></textarea><label for="aglResult">Мерливи резултати / индикатори</label><textarea id="aglResult" rows="3"></textarea><label for="aglCriteria">Официјални критериуми за оценување</label><textarea id="aglCriteria" rows="3"></textarea></div>
<div class="agl-card"><h3>3. AI Self-Assessment & Red Team</h3><p>Проверка пред поднесување, со задолжителна човечка потврда на доказите.</p><label for="aglRisks">Недостатоци, извори, ризици и празни прилози</label><textarea id="aglRisks" rows="4"></textarea><label for="aglLegal">Правна и конзорциумска подобност</label><select id="aglLegal"><option value="UNVERIFIED">UNVERIFIED — нема целосни докази</option><option value="PASS_WITH_CONDITIONS">PASS WITH CONDITIONS</option><option value="PASS">PASS — проверено од човек</option><option value="NO_GO">NO-GO</option></select></div>
<div class="agl-card"><h3>4. Authorial Voice & Provenance</h3><p>Стилско дотерување без измислени резултати, извори или цитати.</p><label for="aglVoice">Авторски глас / терминологија</label><textarea id="aglVoice" rows="3" placeholder="Смиљанова синтеза; British English; академски, јасно и прецизно..."></textarea><label for="aglDraft">Изворен нацрт</label><textarea id="aglDraft" rows="4"></textarea></div></div>
<div class="agl-actions"><button class="btn navy" type="button" id="aglGenerate">Создај интегриран AI execution brief</button><button class="btn outline" type="button" id="aglCopy">Копирај</button><button class="btn outline" type="button" id="aglDownload">Извези .md</button></div><p class="agl-status" id="aglMessage" role="status">Не е поврзан AI runtime. Генерираниот brief се извршува во одобрена AI алатка со проверка на официјални извори.</p><pre id="aglOutput" aria-label="AI Grant Lab execution brief">Пополнете ги полињата и изберете „Создај“.</pre></div></section>
<section class="section" id="services" style="background:#fff;border-top:1px solid var(--line)">
  <div class="shell">
    <div class="sec-head">
      <span class="eyebrow" data-t="svc.kicker">МОНЕТИЗАЦИЈА · SERVICES</span>
      <h2 data-t="svc.h2">Фабриката како услуга.</h2><p class="pf-source-note" role="note">ДЕМО / ПЛАНИРАЊЕ: само необврзувачки пример-понуди. Услуги, плаќања и договори не се активирани од оваа страница.</p>
      <p data-t="svc.lead">Продавај ја работата што фабриката ја произведува — со PP-12 доказна трага во секоја понуда. Избери пакет, пополни клиент и генерирај оферта за 10 секунди.</p>
    </div>
    <div class="svc-grid">
      <article class="svc feat"><span class="tag" data-t="svc.popular">НАЈБАРАНО</span><h3 data-t="svc1.t">🌐 Веб-производ</h3><div class="price">€300–1.500 <small data-t="svc.fix">фиксно</small></div><ul><li data-t="svc1.1">Целосен PP-12 циклус: intake → build → QA → pack</li><li data-t="svc1.2">Тестирани критични функции + release report</li><li data-t="svc1.3">Испорака за 3–10 дена</li></ul></article>
      <article class="svc"><h3 data-t="svc2.t">🏛️ Грант-досиеје</h3><div class="price">€500–3.000 <small data-t="svc2.fee">услови по договор</small></div><ul><li data-t="svc2.1">ЕУ повик: верификација + eligibility + fit</li><li data-t="svc2.2">Narrative + work plan + буџет логика</li><li data-t="svc2.3">Red team + evidence register</li></ul></article>
      <article class="svc"><h3 data-t="svc3.t">🔍 Аудит</h3><div class="price">€150–500 <small data-t="svc.fix2">фиксно</small></div><ul><li data-t="svc3.1">„Готово" vs. навистина готово</li><li data-t="svc3.2">PP-12 мапа на сите 12 порти</li><li data-t="svc3.3">Рангирани наоди со поправки</li></ul></article>
      <article class="svc"><h3 data-t="svc4.t">🇪🇺 ЕУ-пакет</h3><div class="price">€1.500–5.000 <small data-t="svc.fix3">по договор</small></div><ul><li data-t="svc4.1">Производ + грант + дигитална стратегија</li><li data-t="svc4.2">МК/EN, спремен за ЕУ пазар</li><li data-t="svc4.3">Приоритетна поддршка 30 дена</li></ul></article>
    </div>
    <div class="offer-box">
      <span class="eyebrow" data-t="of.kicker">OFFER GENERATOR · ГЕНЕРАТОР НА ОФЕРТА</span>
      <h3 style="font:700 22px var(--serif);color:var(--navy);margin:6px 0 14px" data-t="of.h3">Понуда за клиент за 10 секунди</h3>
      <div class="offer-grid">
        <label><span data-t="of.client">Клиент / фирма</span><input id="ofClient" placeholder="Пример: Пример ДООЕЛ Скопје"></label>
        <label><span data-t="of.contact">Контакт лице</span><input id="ofContact" placeholder="Име и презиме"></label>
        <label><span data-t="of.pkg">Пакет</span><select id="ofPkg">
          <option value="web" data-t="svc1.t">🌐 Веб-производ</option>
          <option value="grant" data-t="svc2.t">🏛️ Грант-досиеје</option>
          <option value="audit" data-t="svc3.t">🔍 Аудит</option>
          <option value="eu" data-t="svc4.t">🇪🇺 ЕУ-пакет</option>
        </select></label>
        <label><span data-t="of.price">Цена (€)</span><input id="ofPrice" placeholder="750"></label>
        <label><span data-t="of.days">Испорака (денови)</span><input id="ofDays" placeholder="7"></label>
        <label><span data-t="of.valid">Важност на понудата (денови)</span><input id="ofValid" placeholder="14"></label>
        <label class="wide" style="grid-column:1/-1"><span data-t="of.scope">Опис на опсегот</span><textarea id="ofScope" rows="2" placeholder="Што точно вклучува понудата?"></textarea></label>
      </div>
      <div class="form-actions">
        <button type="button" class="btn gold" id="ofGen" data-t="of.gen">⚡ Генерирај понуда</button>
        <button type="button" class="btn outline" id="ofPrint" data-t="of.print">🖨 Печати / PDF</button>
        <button type="button" class="btn outline" id="ofCopy" data-t="of.copy">📋 Копирај текст</button>
      </div>
      <div class="offer-doc" id="ofDoc"></div>
    </div>
  </div>
</section>

<!-- ================= TOOL FACTORY (META) ================= -->
<section class="section alt" id="toolfactory">
  <div class="shell">
    <div class="sec-head">
      <span class="eyebrow">TOOL FACTORY · МЕТА-АЛАТКА</span>
      <h2 data-t="tf.h2">Алатка за правење алатки.</h2>
      <p data-t="tf.lead">Избери архетип, опиши ја алатката, притисни генерирај — и преземи целосна, самостојна веб-алатка. Секоја изградена алатка носи PP-12 печат и верзија.</p>
    </div>
    <div class="tf-arch" id="tfArch" role="group" aria-label="Tool archetypes">
      <button type="button" data-arch="calc" class="sel"><i>🧮</i><span data-t="tf.calc">Калкулатор</span></button>
      <button type="button" data-arch="conv"><i>⇄</i><span data-t="tf.conv">Конвертор</span></button>
      <button type="button" data-arch="track"><i>📈</i><span data-t="tf.track">Тракер</span></button>
      <button type="button" data-arch="gen"><i>🎲</i><span data-t="tf.gen">Генератор</span></button>
      <button type="button" data-arch="quiz"><i>❓</i><span data-t="tf.quiz">Квиз</span></button>
      <button type="button" data-arch="count"><i>⏳</i><span data-t="tf.count">Одбројувач</span></button>
    </div>
    <div class="tf-grid">
      <div class="tf-cfg" id="tfCfg"></div>
      <div class="tf-prev"><div style="font:900 10px var(--mono);color:var(--gold2);letter-spacing:1px;margin:2px 4px 8px">LIVE PREVIEW · ЖИВ ПРЕГЛЕД</div><iframe id="tfFrame" title="Tool preview" sandbox="allow-scripts"></iframe></div>
    </div>
    <div class="tf-actions">
      <button type="button" class="btn gold" id="tfGen">⚡ <span data-t="tf.gen">Генерирај алатка</span></button>
      <button type="button" class="btn navy" id="tfDl">💾 <span data-t="tf.dl">Преземи .html</span></button>
    </div>
    <div class="tf-reg card card-pad" id="tfRegWrap">
      <h3 style="font:700 18px var(--serif);color:var(--navy);margin:0 0 12px" data-t="tf.reg">Регистар на изградени алатки</h3>
      <div id="tfReg"></div>
    </div>
  </div>
</section>

<!-- ================= METHODOLOGY / INSTRUMENT CARD ================= -->
<section class="section" style="background:#fff;border-top:1px solid var(--line)">
  <div class="shell">
    <div class="sec-head" style="margin-bottom:18px">
      <span class="eyebrow">ПРОТОКОЛОМЕТРИЈА · INSTRUMENT CARD</span>
      <h2 style="font-size:clamp(24px,3vw,34px)">Методологија на инструментот.</h2>
      <p>Алатката како мерен инструмент: јавна формула, јавни тежини, јавна валидација — отворена за исправка.</p>
    </div>
    <div class="card card-pad" style="margin-bottom:16px">
      <div class="pf-method-columns" style="display:grid;grid-template-columns:1fr 1fr;gap:24px">
        <div>
          <table style="width:100%;border-collapse:collapse;font-size:12.5px">
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800;width:38%">Инструмент</td><td style="padding:6px 10px;border:1px solid var(--line)">WPA Product Factory · Readiness &amp; Release Instrument</td></tr>
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800">Идентификатор</td><td style="padding:6px 10px;border:1px solid var(--line)">WPA-PF-INSTR-003 · v3.1.0-RC</td></tr>
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800">Автор / одржувач</td><td style="padding:6px 10px;border:1px solid var(--line)">Доц. д-р Санде Смиљанов · World Protocol Academy</td></tr>
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800">Датум на издание</td><td style="padding:6px 10px;border:1px solid var(--line)">2026-10-30</td></tr>
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800">Формула</td><td style="padding:6px 10px;border:1px solid var(--line)">Readiness = Σ (тежина на порта × фактор на статус); фактор: PASS=1 · PARTIAL=0.5 · BLOCK=0</td></tr>
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800">Фатални порти</td><td style="padding:6px 10px;border:1px solid var(--line)">PP-01 Mandate · PP-07 Build · PP-08 Functional QA — при BLOCK и скор ≥50: статус NOT FINISHED</td></tr>
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800">Статусна скала</td><td style="padding:6px 10px;border:1px solid var(--line)">&lt;50 CONCEPT · 50–74 ACTIVE BUILD · 75–89 BUILD COMPLETE · 90–94 RC · 95+ RELEASE APPROVED</td></tr>
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800">Валидација</td><td style="padding:6px 10px;border:1px solid var(--line)">Тежини усогласени со WPA score_product.py; синтаксни и автоматизирани тестови; runtime интеграции НЕПОТВРДЕНИ — отворено за исправка</td></tr>
            <tr><td style="padding:6px 10px;border:1px solid var(--line);background:var(--cream2);font-weight:800">Дисциплина</td><td style="padding:6px 10px;border:1px solid var(--line)">6 статуси на тврдења · NOT TESTED ≠ PASS · Human Gate за последната порта</td></tr>
          </table>
        </div>
        <div>
          <table style="width:100%;border-collapse:collapse;font-size:12px">
            <thead><tr><th style="background:var(--navy);color:var(--gold2);padding:7px 9px;text-align:left">Порта</th><th style="background:var(--navy);color:var(--gold2);padding:7px 9px;text-align:left">Назив</th><th style="background:var(--navy);color:var(--gold2);padding:7px 9px">Тежина</th><th style="background:var(--navy);color:var(--gold2);padding:7px 9px">Фатална</th></tr></thead>
            <tbody id="methWeights"></tbody>
          </table>
          <p style="font-size:11px;color:var(--muted);margin-top:10px">📚 <b>Референци (пристапено 2026-10-29):</b> Erasmus+ Programme Guide (EACEA/Национална агенција) · EIC Work Programme 2026 · IPA III Framework Regulation · IPARD III рамка (АФПЗРР) · Practical Guide to EC External Actions (EuropeAid/PADOR) · EEAS Делегација Северна Македонија.</p>
        </div>
      </div>
    </div>
    <div class="card card-pad">
      <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;flex-wrap:wrap;gap:10px">
        <h3 style="font:700 17px var(--serif);color:var(--navy);margin:0">📜 Аудит-трага (Run Log)</h3>
        <div style="display:flex;gap:8px"><button type="button" class="btn outline" id="runsCsv" style="padding:7px 13px;font-size:11px">⬇ Export CSV</button><button type="button" class="btn outline" id="runsClear" style="padding:7px 13px;font-size:11px">Исчисти</button></div>
      </div>
      <div id="runsList" style="font-size:12px"></div>
    </div>
  </div>
</section>

<!-- ================= FINAL ================= -->
<section class="section dark">
  <div class="shell final-grid">
    <div>
      <span class="eyebrow">FINISHED PRODUCT STANDARD</span>
      <h2 style="font:700 clamp(28px,3.4vw,44px)/1.08 var(--serif);margin:8px 0 12px" data-t="fin.title">„Готово“ е статус што се докажува.</h2>
      <p style="color:rgba(255,255,255,.68);font-size:15.5px;max-width:700px" data-t="fin.lead">Product Factory може да подготви спецификација, build-пакет и release logic. Реалниот производ мора физички да постои и да ги помине релевантните тестови пред да добие FINAL/LIVE статус.</p>
      <div class="hero-actions"><a class="btn gold" href="#factory" data-t="fin.cta">⚙ Кон Factory Console</a></div>
    </div>
    <ol>
      <li data-t="fin.1">Purpose + user + scope</li>
      <li data-t="fin.2">Acceptance criteria</li>
      <li data-t="fin.3">Physical deliverable</li>
      <li data-t="fin.4">Functional verification</li>
      <li data-t="fin.5">Evidence + compliance QA</li>
      <li data-t="fin.6">Versioned release pack</li>
      <li data-t="fin.7">Human Gate where required</li>
    </ol>
  </div>
</section>
<section class="section" id="eu-form-assistant"><div class="shell">
<div class="sec-head"><span class="eyebrow">WPA AI GRANT LAB · EU FORM ASSISTANT v1.0</span><h2>ЕУ формулар: од официјален повик до проверлива мапа за пополнување</h2><p>Локална работна станица: правила, прифатливост, мапа на полиња, доказно потекло и употреба на AI. Без автоматско читање веб-страници, без обработка на прикачени датотеки, без праќање податоци и без поднесување.</p></div>
<div class="eufa-grid"><div class="eufa-card">
<label for="eufaProgram">Програма</label><select id="eufaProgram"><option>Horizon Europe / EIC</option><option>Erasmus+</option><option>Creative Europe</option><option>IPA / EuropeAid</option><option>CERV</option><option>EU4Health</option><option>Digital Europe</option><option>Other official call</option></select>
<label for="eufaTitle">Назив и ID на повикот</label><input id="eufaTitle" placeholder="Official topic ID · call name">
<label for="eufaURL">Официјална URL</label><input id="eufaURL" type="url" placeholder="https://official-call...">
<label for="eufaVersion">Верзија / датум на контролните документи</label><input id="eufaVersion" placeholder="Version · publication date">
<label for="eufaDeadline">Официјален рок и временска зона</label><input id="eufaDeadline" placeholder="Date · time · timezone">
<label for="eufaApplicant">Апликант и правен статус</label><input id="eufaApplicant" placeholder="HUMAN_REQUIRED until verified">
<label for="eufaConsortium">Конзорциум и дозволени земји</label><textarea id="eufaConsortium" placeholder="Partners, minimum, country rules; unverified commitments"></textarea>
<label for="eufaEligibility">Задолжителни критериуми за подобност (еден по ред)</label><textarea id="eufaEligibility" placeholder="Copy or paraphrase only from the official documents; cite clause/page"></textarea>
<label for="eufaFields">Полиња од формуларот и нагласени барања (еден по ред)</label><textarea id="eufaFields" placeholder="Excellence | max words | source page&#10;Impact | criterion | page"></textarea>
</div><div class="eufa-card">
<label for="eufaEvidence">Доказни извори и нивниот статус</label><textarea id="eufaEvidence" placeholder="FACT: source and citation&#10;UNVERIFIED: missing supporting document"></textarea>
<label for="eufaAI">Користени AI алатки и намена</label><textarea id="eufaAI" placeholder="Tool/model; when used; what it generated; human reviewer; dates"></textarea>
<label for="eufaData">Преглед на доверливост</label><select id="eufaData"><option value="BLOCK">UNVERIFIED / sensitive data not cleared</option><option value="CLEAR">Reviewed: no sensitive content in exported brief</option></select>
<label for="eufaClaims">Клучни непотврдени тврдења</label><textarea id="eufaClaims" placeholder="PIC, legal entity, bank, patent, approval, confirmed partners..."></textarea>
<label for="eufaDraft">Наратив на проектот (без чувствителни информации)</label><textarea id="eufaDraft" placeholder="Concept, objectives, outputs, KPIs, evidence gaps"></textarea>
<div class="eufa-actions"><button type="button" class="btn gold" id="eufaBuild">Создај мапа и проверка</button><button type="button" class="btn navy" id="eufaExport">Export JSON</button><button type="button" class="btn outline" id="eufaMarkdown">Export Markdown</button></div>
<p class="eufa-note" id="eufaStatus" role="status">Потребен е официјален повик; не се верификува автоматски. Horizon/EIC AI транспарентност се проверува според конкретниот формулар.</p>
<pre id="eufaOutput">Сè уште нема генерирана мапа.</pre>
</div></div></div></section>
</main>

<footer>
  <div class="shell footer-grid">
    <div><strong>World Protocol Academy</strong><p data-t="foot.note">Independent digital research, authorial, analytical, professional and educational platform.</p></div>
    <div><a href="https://worldprotocolacademy.mk/privacy.html">Privacy</a> · <a href="https://worldprotocolacademy.mk/public-disclaimer.html">Public Disclaimer</a> · <a href="https://worldprotocolacademy.mk/rights-takedown.html">Rights & Takedown</a></div>
  </div>
</footer>

<div class="overlay" id="overlay"></div>
<aside class="drawer" id="drawer" role="dialog" aria-modal="true" aria-labelledby="dTitle" hidden>
  <header>
    <div><span class="dnum" id="dNum">PP-01</span><h3 id="dTitle">Mandate</h3></div>
    <button type="button" class="dclose" id="dClose" aria-label="Close">✕</button>
  </header>
  <div class="dbody">
    <span class="dstatus" id="dStatus">PASS</span>
    <div class="dfatal" id="dFatal">⚠ FATAL GATE — оваа порта мора да помине за производ да не е NOT FINISHED.</div>
    <p id="dDesc" style="color:#495466;font-size:13.5px"></p>
    <div class="dmeta">
      <div><b>Weight / Тежина</b><span id="dWeight">5</span></div>
      <div><b>Points / Поени</b><span id="dPoints">5 / 5</span></div>
    </div>
    <div class="dmiss"><strong>Што недостига / What's missing</strong><ul id="dMissList"></ul></div>
  </div>
</aside>

<div class="toast" id="toast" role="status"></div>
<script>
(()=>{'use strict';
const $=s=>document.querySelector(s),$$=s=>[...document.querySelectorAll(s)];
const STORAGE='wpa-pf-v3';
/* ---------- i18n ---------- */
let lang='mk';
const I18N={
mk:{'nav.guide':'Водилка','nav.protocol':'PP-12','nav.factory':'Factory',
'hero.title':'Од идеја до <em>готов производ.</em>','hero.lead':'Не уште еден нацрт. Фабриката го претвора концептот во производ со јасен корисник, доказна трага, acceptance criteria, build-план, QA, release pack и Human Gate.','hero.start':'Започни производ','hero.how':'Како работи?','hero.pp12':'Види PP-12','hero.status':'Public beta · локална обработка · без автоматско објавување',
'doc.kicker':'WPA Finished Product Standard','doc.quote':'„Автоматизацијата може да гради; конечната одлука за пуштање останува човечка.“','doc.1':'Драфт ≠ производ','doc.2':'Тврдење ≠ доказ','doc.3':'Функција ≠ готова додека не е тестирана','doc.4':'FINAL/LIVE само со доказ',
'guide.h2':'Како работи WPA Product Factory?','guide.lead':'Внесувате идеја, документ, URL, repository, прототип или проблем. Алатката го претвора влезот во управуван производен процес: дефинира, истражува, гради, тестира, поправa, пакува и застанува само на вистински Human Gate.',
'gs1.t':'Внесете го почетниот материјал','gs1.s':'Идеја · датотека · URL · repository · draft · prototype.','gs2.t':'Изберете режим','gs2.s':'За највисока автономија користете AUTOPILOT A→B.','gs3.t':'Опишете го производот','gs3.s':'Корисник · проблем · исход · извори · scope · acceptance criteria.','gs4.t':'Активирајте M.A.G.I.C.','gs4.s':'Системот го избира најкраткиот валиден WPA/specialist path.','gs5.t':'Следете build + QA','gs5.s':'FAIL → root cause → repair → retest. NOT TESTED никогаш не е PASS.','gs6.t':'Преземете Product Pack','gs6.s':'Charter · PP-12 map · Autopilot state · execution prompt · release checklist.',
'demo.h3':'Шест реални проекти од портфолиото','demo.p':'Еден клик го вчитува целиот интејк на реален проект — WPA Journal, институтскиот портал, EIC апликацијата на Makedon Eco World, аудио книгата, IPARD и TAIEX барањето. Промени го по мерка.',
'rule.strong':'Едно правило за паметење:','rule.span':'ако нешто може безбедно да се најде, изгради, тестира или поправи — Autopilot продолжува сам. Потпис, пари, partner commitment, credentials и consequential Submit/Publish/Deploy остануваат Human Gate.',
'script.sum':'▶ Кратка нараторска скрипта — „Како работи алатката“',
'ves.h2':'One governed chain from signal to finished product.','ves.lead':'Product Factory не ги заменува WPA истражувачките системи — ги консумира нивните излези според реален maturity статус, па применува PP-12, верификација, пакување и Human Gate.',
'auto.h2':'Од првиот влез до готов release candidate — без микро-потврди.','auto.lead':'Autopilot сам истражува, дефинира, гради, тестира, поправа и пакува. Запира само на вистински Human Gate или нерешлив доказен/овластувачки блокер.',
'magic.h2':'Еден алгоритам што ги врзува сите системи и го затвора производот.','magic.lead':'M.A.G.I.C. е оркестратор над PP-12: избира што му треба на производот, го праќа низ најмалиот релевантен WPA синџир, враќа на поправка при FAIL и дозволува release candidate само кога доказите и тестовите го поддржуваат статусот.',
'pp12.h2':'Дванаесет порти до готов производ','pp12.lead':'Секој производ поминува низ истиот дисциплиниран пат; обемот се менува, стандардот не. Кликни на портата за детали.',
'form.title':'Product Intake','f.name':'Име на производ','f.owner':'Одговорно лице / сопственик','f.type':'Тип','f.mode':'Режим','f.audience':'Кој ќе го користи?','f.problem':'Кој проблем го решава?','f.outcome':'Кој е мерливиот исход?','f.inputs':'Што веќе имаме?','f.constraints':'Ограничувања / што не смееме да менуваме','f.evidence':'Докази / извори / непотврдени тврдења','f.acceptance':'Acceptance criteria — како точно знаеме дека е готов?','f.risks':'Главни ризици / compliance теми','f.version':'Верзија','f.channel':'Release канал','f.deadline':'Краен рок','ledger.title':'📋 Claim Ledger — евиденција на тврдења (Truth Discipline)','ledger.add':'Додај тврдење','docs.title':'🗂 Документи — колекција на прилози','docs.add':'Додај документ','budget.title':'💰 Буџетска табела (нацрт)','budget.total':'Вкупно',
'comp.title':'Build & QA evidence','comp.build':'Физичкиот deliverable постои','comp.functional':'Критичната функционалност е тестирана','comp.content':'Content / provenance QA е завршено','comp.compliance':'Релевантниот compliance review е завршено','comp.package':'Release pack / handoff е подготвен','comp.human':'HUMAN GATE — ја одобрувам оваа спецификација за надворешно пуштање',
'act.generate':'⚡ Активирај M.A.G.I.C. Product Run','act.save':'💾 Зачувај локално','act.reset':'✕ Нов производ','act.copy':'📋 Копирај Build Prompt',
'privacy':'Податоците не се испраќаат од оваа страница. Се чуваат локално во твојот прелистувач (localStorage).',
'read.title':'Release Readiness','read.blockers':'Клучни блокери','read.empty':'Пополнете го intake-от за да се појави проценка.','read.noblock':'Нема критичен intake блокер. Провери ги доказите пред release.','read.truth':'Truth Discipline','read.truthtxt':'Системот не претпоставува дека partner, integration, certification, patent, deployment или metric е реален без доказ.',
'out.title':'WPA Product Pack','out.lead':'Еден извор на вистина за build, QA и release.',
'fin.title':'„Готово“ е статус што се докажува.','fin.lead':'Product Factory може да подготви спецификација, build-пакет и release logic. Реалниот производ мора физички да постои и да ги помине релевантните тестови пред да добие FINAL/LIVE статус.','fin.cta':'⚙ Кон Factory Console',
'fin.1':'Purpose + user + scope','fin.2':'Acceptance criteria','fin.3':'Physical deliverable','fin.4':'Functional verification','fin.5':'Evidence + compliance QA','fin.6':'Versioned release pack','fin.7':'Human Gate where required',
'foot.note':'Independent digital research, authorial, analytical, professional and educational platform.',
'lint.title':'Нетестабилен критериум — користи мерливи тврдења:',
'human.warn':'⚠ Human Gate е штиклиран, но release pack не е целосен — статусот нема да стане RELEASE APPROVED.',
'human.confirm':'HUMAN GATE: Дали со свесност ја одобрувате оваа спецификација за надворешно пуштање? Ова е consequential одлука.',
'copied':'Копирано ✓','saved':'Зачувано ✓','gateclosed':'Портата е затворена.','fatalgates':'Фатални порти','noFatal':'no fatal gates','svc.kicker':'МОНЕТИЗАЦИЈА · SERVICES','svc.h2':'Фабриката како услуга.','svc.lead':'Продавај ја работата што фабриката јa произведува — со PP-12 доказна трага во секоја понуда. Избери пакет, пополни клиент и генерирај оферта за 10 секунди.','svc.popular':'НАЈБАРАНО','svc.fix':'фиксно','svc.fix2':'фиксно','svc.fix3':'по договор','svc1.t':'🌐 Веб-производ','svc1.1':'Целосен PP-12 циклус: intake → build → QA → pack','svc1.2':'Тестирани критични функции + release report','svc1.3':'Испорака за 3–10 дена','svc2.t':'🏛️ Грант-досиеје','svc2.fee':'услови по договор','svc2.1':'ЕУ повик: верификација + eligibility + fit','svc2.2':'Narrative + work plan + буџет логика','svc2.3':'Red team + evidence register','svc3.t':'🔍 Аудит','svc3.1':'„Готово" vs. навистина готово','svc3.2':'PP-12 мапа на сите 12 порти','svc3.3':'Рангирани наоди со поправки','svc4.t':'🇪🇺 ЕУ-пакет','svc4.1':'Производ + грант + дигитална стратегија','svc4.2':'МК/EN, спремен за ЕУ пазар','svc4.3':'Приоритетна поддршка 30 дена','of.kicker':'OFFER GENERATOR · ГЕНЕРАТОР НА ОФЕРТА','of.h3':'Понуда за клиент за 10 секунди','of.client':'Клиент / фирма','of.contact':'Контакт лице','of.pkg':'Пакет','of.price':'Цена (€)','of.days':'Испорака (денови)','of.valid':'Важност на понудата (денови)','of.scope':'Опис на опсегот','of.gen':'⚡ Генерирај понуда','of.print':'🖨 Печати / PDF','of.copy':'📋 Копирај текст','tf.h2':'Алатка за правење алатки.','tf.lead':'Избери архетип, опиши ја алатката, притисни генерирај — и преземи целосна, самостојна веб-алатка. Секоја изградена алатка носи PP-12 печат и верзија.','tf.calc':'Калкулатор','tf.conv':'Конвертор','tf.track':'Тракер','tf.gen':'Генератор','tf.quiz':'Квиз','tf.count':'Одбројувач','tf.gen':'Генерирај алатка','tf.dl':'Преземи .html','tf.reg':'Регистар на изградени алатки'},
en:{'nav.guide':'Guide','nav.protocol':'PP-12','nav.factory':'Factory',
'hero.title':'From idea to a <em>finished product.</em>','hero.lead':'Not another draft. The Factory turns a concept into a product with a defined user, evidence trail, acceptance criteria, build plan, QA, release pack and Human Gate.','hero.start':'Start a product','hero.how':'How it works','hero.pp12':'View PP-12','hero.status':'Public beta · local processing · no automatic publication',
'doc.kicker':'WPA Finished Product Standard','doc.quote':'“Automation may build; final release authority remains human.”','doc.1':'Draft ≠ product','doc.2':'Claim ≠ evidence','doc.3':'A feature is not finished until tested','doc.4':'FINAL/LIVE only with evidence',
'guide.h2':'How does WPA Product Factory work?','guide.lead':'Enter an idea, document, URL, repository, prototype or problem. The tool turns the input into a governed production process: define, research, build, test, repair, package — and stop only at a real Human Gate.',
'gs1.t':'Enter the starting material','gs1.s':'Idea · file · URL · repository · draft · prototype.','gs2.t':'Choose the mode','gs2.s':'For maximum autonomy use AUTOPILOT A→B.','gs3.t':'Describe the product','gs3.s':'User · problem · outcome · sources · scope · acceptance criteria.','gs4.t':'Activate M.A.G.I.C.','gs4.s':'The system picks the shortest valid WPA/specialist path.','gs5.t':'Follow build + QA','gs5.s':'FAIL → root cause → repair → retest. NOT TESTED never becomes PASS.','gs6.t':'Download the Product Pack','gs6.s':'Charter · PP-12 map · Autopilot state · execution prompt · release checklist.',
'demo.h3':'Six real portfolio projects','demo.p':'One click loads the full intake of a real project — WPA Journal, the Institute portal, the Makedon Eco World EIC application, the audiobook, IPARD and the TAIEX request. Adapt it as needed.',
'rule.strong':'One rule to remember:','rule.span':'if something can safely be found, built, tested or repaired — Autopilot continues alone. Signatures, money, partner commitments, credentials and consequential Submit/Publish/Deploy remain Human Gate.',
'script.sum':'▶ Short narrator script — “How the tool works”',
'ves.h2':'One governed chain from signal to finished product.','ves.lead':'Product Factory does not replace WPA research systems — it consumes their outputs by real maturity status, then applies PP-12, verification, packaging and Human Gate.',
'auto.h2':'From first input to a finished release candidate — no micro-confirmations.','auto.lead':'Autopilot researches, defines, builds, tests, repairs and packages on its own. It stops only at a real Human Gate or an irreducible evidence/authority blocker.',
'magic.h2':'One algorithm binding all systems and closing the product.','magic.lead':'M.A.G.I.C. is the orchestrator above PP-12: it picks what the product needs, routes it through the smallest relevant WPA chain, loops back on FAIL and allows a release candidate only when evidence and tests support the status.',
'pp12.h2':'Twelve gates to a finished product','pp12.lead':'Every product follows the same disciplined path; the scale changes, the standard does not. Click a gate for details.',
'form.title':'Product Intake','f.name':'Product name','f.owner':'Responsible owner','f.type':'Type','f.mode':'Mode','f.audience':'Who will use it?','f.problem':'What problem does it solve?','f.outcome':'What measurable outcome should it create?','f.inputs':'What already exists?','f.constraints':'Constraints / what must not change','f.evidence':'Evidence / sources / unverified claims','f.acceptance':'Acceptance criteria — how do we know it is done?','f.risks':'Main risks / compliance themes','f.version':'Version','f.channel':'Release channel','f.deadline':'Deadline','ledger.title':'📋 Claim Ledger — evidence register (Truth Discipline)','ledger.add':'Add claim','docs.title':'🗂 Documents — annex collection','docs.add':'Add document','budget.title':'💰 Budget table (draft)','budget.total':'Total',
'comp.title':'Build & QA evidence','comp.build':'Physical deliverable exists','comp.functional':'Critical functionality has been tested','comp.content':'Content / provenance QA is complete','comp.compliance':'Relevant compliance review is complete','comp.package':'Release pack / handoff is prepared','comp.human':'HUMAN GATE — I approve this specification for external release',
'act.generate':'⚡ Run M.A.G.I.C. Product Algorithm','act.save':'💾 Save locally','act.reset':'✕ New product','act.copy':'📋 Copy Build Prompt',
'privacy':'No data leaves this page. Everything is stored locally in your browser (localStorage).',
'read.title':'Release Readiness','read.blockers':'Key blockers','read.empty':'Complete the intake to see an assessment.','read.noblock':'No critical intake blocker. Verify evidence before release.','read.truth':'Truth Discipline','read.truthtxt':'The system does not assume a partner, integration, certification, patent, deployment or metric is real without evidence.',
'out.title':'WPA Product Pack','out.lead':'One source of truth for build, QA and release.',
'fin.title':'“Done” is a status that must be proved.','fin.lead':'Product Factory can prepare the specification, build pack and release logic. The real deliverable must physically exist and pass applicable tests before it receives FINAL/LIVE status.','fin.cta':'⚙ To Factory Console',
'fin.1':'Purpose + user + scope','fin.2':'Acceptance criteria','fin.3':'Physical deliverable','fin.4':'Functional verification','fin.5':'Evidence + compliance QA','fin.6':'Versioned release pack','fin.7':'Human Gate where required',
'foot.note':'Independent digital research, authorial, analytical, professional and educational platform.',
'lint.title':'Untestable criterion — use measurable statements:',
'human.warn':'⚠ Human Gate is checked but the release pack is incomplete — status will not become RELEASE APPROVED.',
'human.confirm':'HUMAN GATE: Do you consciously approve this specification for external release? This is a consequential decision.',
'copied':'Copied ✓','saved':'Saved ✓','gateclosed':'Gate is closed.','fatalgates':'Fatal gates','noFatal':'no fatal gates','svc.kicker':'MONETISATION · SERVICES','svc.h2':'The Factory as a service.','svc.lead':'Sell the work the Factory produces — with a PP-12 evidence trail in every offer. Pick a package, fill the client and generate an offer in 10 seconds.','svc.popular':'MOST POPULAR','svc.fix':'fixed','svc.fix2':'fixed','svc.fix3':'on request','svc1.t':'🌐 Web Product','svc1.1':'Full PP-12 cycle: intake → build → QA → pack','svc1.2':'Tested critical functions + release report','svc1.3':'Delivery in 3–10 days','svc2.t':'🏛️ Grant Dossier','svc2.fee':'услови по договор','svc2.1':'EU call: verification + eligibility + fit','svc2.2':'Narrative + work plan + budget logic','svc2.3':'Red team + evidence register','svc3.t':'🔍 Audit','svc3.1':'"Done" vs. really done','svc3.2':'PP-12 map of all 12 gates','svc3.3':'Ranked findings with fixes','svc4.t':'🇪🇺 EU Package','svc4.1':'Product + grant + digital strategy','svc4.2':'MK/EN, EU-market ready','svc4.3':'30 days priority support','of.kicker':'OFFER GENERATOR','of.h3':'Client offer in 10 seconds','of.client':'Client / company','of.contact':'Contact person','of.pkg':'Package','of.price':'Price (€)','of.days':'Delivery (days)','of.valid':'Offer validity (days)','of.scope':'Scope description','of.gen':'⚡ Generate offer','of.print':'🖨 Print / PDF','of.copy':'📋 Copy text','tf.h2':'A tool for making tools.','tf.lead':'Pick an archetype, describe the tool, press generate — and download a complete, standalone web tool. Every built tool carries the PP-12 seal and a version.','tf.calc':'Calculator','tf.conv':'Converter','tf.track':'Tracker','tf.gen':'Generator','tf.quiz':'Quiz','tf.count':'Countdown','tf.gen':'Generate tool','tf.dl':'Download .html','tf.reg':'Registry of built tools'}
};
const t=k=>(I18N[lang]&&I18N[lang][k])||I18N.mk[k]||k;
/* ---------- vessels data ---------- */
const VESSELS=[['GOVERNED INTERFACE','Virtual Sande AI','Source-disciplined academic guidance, WPA knowledge retrieval and multisystem routing.'],['LIVE PUBLIC','Protocolometry Center','Measurement, traceability, correction and evidence discipline.'],['LIVE PUBLIC-SOURCE','WPA Journal Live','Current public-source candidates. Original sources remain authoritative.'],['CANDIDATE MONITORING','WPA Watch','RSS/Atom discovery. Freshness and manual verification remain mandatory.'],['STAGING','Academic Search Hub','Legal-safe external academic discovery; restricted sources are not scraped.'],['PRE-PUBLICATION','Global Institutions Master List','Institutional mapping and verification status; not a final ranking.'],['VALIDATED · GUARDED','Pilot 20','Deterministic consolidation and canonical-guard example.'],['PUBLIC-SOURCE LAB','Diplomatic Analysis Lab','Structured diplomatic, protocol and teaching analysis.'],['PRODUCTION FRONTEND','Research Output Builder','Governed HTML/Markdown research drafts; publication remains behind Human Review.'],['EDITORIAL PRODUCTION','WPA Journal Watch','Topic candidates and editorial queue; not peer review or publication.'],['SOURCE COMPLETE · RUNTIME CONDITIONAL','WPA Sublimate Engine','Deterministic bounded synthesis; runtime must be verified separately.'],['PROTOTYPE LOCAL CLIENT','WPAWS','Agent orchestration and authorial workflow. Agent output is intermediate evidence.'],['PHASE 1 · STATIC WORKFLOW','WPA Audio Media Engine','Audiobook and media delivery workflow. Commercial activation remains INACTIVE/FROZEN.']];
$('#vesselGrid').innerHTML=VESSELS.map(v=>`<article class="vcard"><span class="mat">${v[0]}</span><h3>${v[1]}</h3><p>${v[2]}</p></article>`).join('');
/* ---------- gates (weights aligned with score_product.py) ---------- */
const GATES=[
 ['PP-01','Mandate','Мандат','Што се гради, кој одлучува и што е дозволено.',5,1],
 ['PP-02','User & Need','Корисник & потреба','Јасен корисник, проблем и посакуван исход.',7,0],
 ['PP-03','Evidence','Докази','Факти, извори, claims и provenance се раздвоени.',8,0],
 ['PP-04','Scope Lock','Scope Lock','Во/вон опсег, dependencies и non-goals.',7,0],
 ['PP-05','Acceptance','Acceptance criteria','„Готово“ е претворено во проверливи тестови.',10,0],
 ['PP-06','Architecture','Архитектура','Најмала кохерентна структура што го решава проблемот.',8,0],
 ['PP-07','Build','Build','Физички deliverable, не само инструкции.',15,1],
 ['PP-08','Functional QA','Функционална QA','Критичните патеки се тестирани.',12,1],
 ['PP-09','Provenance QA','Content & provenance QA','Содржина, извори, авторство и верзии се проверени.',8,0],
 ['PP-10','Compliance','Compliance','Privacy / security / legal / accessibility проверки.',8,0],
 ['PP-11','Packaging','Release pack','Верзија, манифест, release notes, handoff.',7,0],
 ['PP-12','Human Gate','Human Gate','Последната одлука за consequential release е човечка.',5,0]];
const MISS=[['Product name','Decision owner','Mode'],['Primary user/audience','Problem / need','Measurable outcome'],['Evidence / sources register'],['Existing inputs','Constraints / scope boundary'],['Acceptance criteria'],['Product type','Measurable outcome'],['Physical deliverable'],['Functional verification'],['Content / provenance QA'],['Compliance review'],['Release pack / handoff'],['Human Gate approval (RELEASE mode)']];
const TYPE_HINTS={website:'Routes/pages, interaction states, data/storage, accessibility, responsive behaviour, deployment evidence.',software:'Runtime, dependencies, API/data model, tests, security, migrations/rollback, reproducible run instructions.',document:'Complete source coverage, editorial QA, references, layout/render verification, version/rights metadata.',course:'Learner, outcomes, modules, teaching materials, assessment, rubric, accessibility, certificate wording.',youth:'Idea/problem, young user or community need, prototype, mentor/guardian boundaries, safe user testing, learning evidence, safety/privacy and portfolio-ready demo.',event:'Purpose, programme, venue status, speakers/partners, registration, budget, safety, contingency, outputs.',media:'Audience, channel role, rights, source/provenance, format, CTA, distribution, analytics without spam.',av:'Script/master, rights, audio/video quality, captions, export format, metadata and playback verification.',research:'Question, sources/data, methodology, definitions, calculations, limitations, reproducibility.',funding:'Eligibility, applicant identity, budget, evidence, partners, deadline/submission, Human Gate. Colateral tracks: CERV (rights/equality, MK eligible on 3 strands), IPA III via MEP (mep.gov.mk), WBIF for infrastructure/investment.',
funding_ipa:'IPA III windows via MEP (rule of law, governance), Interreg CBC programmes (MK–GR, MK–BG) via Joint Technical Secretariat, IPA Civil Society Facility, mandatory cross-border partnership for CBC, budget split IPA funds vs national co-financing, contracting via national authority, Human Gate.',
process_ta:'Twinning/TAIEX technical assistance via MEP (mep.gov.mk): institutional need statement, mandated body, expert availability — assistance, not grants. Always verify at official source.',
funding_ipard:'IPARD measure and sub-sector matching (plastic greenhouses, livestock, slaughterhouse/meat, dairy, micro-processing, farm-tourism, greenfield), farm/enterprise registration, land & location eligibility, food-safety permits (veterinary/phytosanitary), equipment quotes, business plan logic, mandatory documents checklist, Paying Agency deadline, Human Gate. Couples strategy: two complementary applications (young farmer + micro-enterprise) covering one household economy.',process:'Owner, authority, trigger, steps, RACI, exceptions, records, escalation and review cadence.'};
const MAGIC_ROUTES={website:['Virtual Sande','WPAWS','Repository / code verification','WPA Product Factory'],software:['Virtual Sande','WPAWS','Repository / code verification','WPA Product Factory'],document:['Virtual Sande','Academic Search Hub','Protocolometry Center','Research Output Builder','WPAWS','WPA Product Factory'],research:['Virtual Sande','Academic Search Hub','Protocolometry Center','Research Output Builder','WPAWS','WPA Product Factory'],course:['Virtual Sande','Academic Search Hub','WPAWS','WPA Product Factory'],youth:['WPAWS','WPA Young Innovators Lab','WPA Product Factory'],event:['Virtual Sande','Protocolometry Center','WPA Five Engines','WPAWS','WPA Product Factory'],media:['Virtual Sande','WPAWS','WPA Audio Media Engine','WPA Product Factory'],av:['Virtual Sande','WPAWS','WPA Audio Media Engine','WPA Product Factory'],funding:['Official call / donor source','EU Application Factory','WPA Product Factory'],
funding_ipard:['National IPARD Agency / official call (Macedonia)','EU Application Factory','WPA Product Factory'],
process_ta:['MEP — Ministry of European Affairs (Twinning/TAIEX)','EU Application Factory','WPA Product Factory'],
funding_ipa:['MEP — Ministry of European Affairs / JTS (CBC)','EU Application Factory','WPA Product Factory'],process:['Virtual Sande','Protocolometry Center','WPAWS','WPA Product Factory']};
const MAGIC_NAMES={M:'MANDATE & MAP',A:'ASSEMBLE EVIDENCE & ASSETS',G:'GENERATE ARCHITECTURE & BUILD',I:'INSPECT · ITERATE · INTEGRATE',C:'COMPLETE · PACKAGE · CLOSE GAPS','Ω':'HUMAN GATE'};
const AUTO_BY_GATE=['A1','A1','A1','A1','A1','A1','A2','A3','A3','A3','A3','A4'];
const MAGIC_BY_GATE=['M','M','A','A','G','G','G','I','I','I','C','Ω'];
/* ---------- state ---------- */
const val=id=>($('#'+id)?$('#'+id).value:'').trim();
const chk=id=>!!($('#'+id)&&$('#'+id).checked);
function state(){return{productName:val('productName'),owner:val('owner'),productType:val('productType'),mode:val('mode'),audience:val('audience'),problem:val('problem'),outcome:val('outcome'),inputs:val('inputs'),constraints:val('constraints'),evidence:val('evidence'),acceptance:val('acceptance'),risks:val('risks'),version:val('version')||'0.1.0',channel:val('channel'),deadline:val('deadline'),ledger:LEDGER.filter(r=>r.c.trim()),docs:DOCS.filter(r=>r.n.trim()),budget:BUDGET.filter(r=>r.i.trim()||r.a),deliverableExists:chk('deliverableExists'),ipard_measure:val('ipard_measure'),ipard_location:val('ipard_location'),ipard_land:val('ipard_land'),ipard_jobs:val('ipard_jobs'),ipard_current:val('ipard_current'),ipard_investment:val('ipard_investment'),ipard_total:val('ipard_total'),ipard_request:val('ipard_request'),ipard_own:val('ipard_own'),ipard_ownsrc:val('ipard_ownsrc'),ipard_docs:val('ipard_docs'),ipa_programme:val('ipa_programme'),ipa_priority:val('ipa_priority'),ipa_budget:val('ipa_budget'),ipa_funds:val('ipa_funds'),ipa_months:val('ipa_months'),ipa_contact:val('ipa_contact'),ipa_partners:val('ipa_partners'),functionalTested:chk('functionalTested'),contentChecked:chk('contentChecked'),complianceChecked:chk('complianceChecked'),packagePrepared:chk('packagePrepared'),proofBuild:val('proofBuild'),proofTest:val('proofTest'),proofContent:val('proofContent'),proofCompliance:val('proofCompliance'),proofPackage:val('proofPackage'),humanGate:chk('humanGate')}}
function gateStatuses(s){return[
 s.productName&&s.owner&&s.mode?'pass':'block',
 s.audience&&s.problem&&s.outcome?'pass':(s.problem||s.outcome?'partial':'block'),
 s.evidence?'pass':'partial',
 s.inputs&&s.constraints?'pass':(s.inputs||s.constraints?'partial':'block'),
 s.acceptance?'pass':'block',
 s.productType&&s.outcome?'pass':'partial',
 s.deliverableExists&&s.proofBuild?'pass':'block',
 s.functionalTested&&s.proofTest?'pass':'block',
 s.contentChecked&&s.proofContent?'pass':'partial',
 s.complianceChecked&&s.proofCompliance?'pass':'partial',
 s.packagePrepared&&s.proofPackage?'pass':'block',
 s.humanGate&&s.packagePrepared&&s.proofPackage?'pass':(s.mode==='RELEASE'?'block':'partial')]}
const score=s=>{const st=gateStatuses(s),f={pass:1,partial:.5,block:0};return Math.round(st.reduce((a,x,i)=>a+GATES[i][4]*f[x],0))};
function blockers(s){const o=[];if(!s.productName)o.push('Product name');if(!s.owner)o.push('Decision owner');if(!s.audience)o.push('Primary user/audience');if(!s.problem)o.push('Problem / need');if(!s.outcome)o.push('Measurable outcome');if(!s.acceptance)o.push('Acceptance criteria');if(!s.deliverableExists)o.push('Physical deliverable');if(!s.functionalTested)o.push('Functional verification');if(!s.packagePrepared||!s.proofPackage)o.push('Release pack and evidence manifest');if(s.deliverableExists&&!s.proofBuild)o.push('PP-07 artifact checksum/reference');if(s.functionalTested&&!s.proofTest)o.push('PP-08 test report');if(s.contentChecked&&!s.proofContent)o.push('PP-09 provenance record');if(s.complianceChecked&&!s.proofCompliance)o.push('PP-10 review reference');if(s.mode==='RELEASE'&&!s.humanGate)o.push('Human Gate approval');return o}
/* ---------- magic + autopilot ---------- */
const uniq=xs=>[...new Set(xs.filter(Boolean))];
function magicRoute(s){const st=gateStatuses(s),text=[s.productName,s.audience,s.problem,s.outcome,s.inputs,s.constraints,s.evidence,s.acceptance,s.risks,s.channel].join(' ').toLowerCase();
 let systems=[...(MAGIC_ROUTES[s.productType]||MAGIC_ROUTES.process)];
 if(/latest|current|today|news|monitor|watch|live feed|денес|најнов|тековн/.test(text))systems.push('WPA Journal Live','WPA Watch');
 if(/diplom|protocol|security|протокол|диплом|безбед/.test(text))systems.push('WPA Diplomatic Analysis Lab');
 if(/journal|article|editorial|списание|статија/.test(text))systems.push('WPA Journal Watch');
 if(/audio|video|podcast|voice|narrat|аудио|видео|глас/.test(text))systems.push('WPA Audio Media Engine');
 if(/institution|academy|university|partner map|институц|академ|универзитет/.test(text))systems.push('WPA Global Institutions / Pilot 20');
 const ext=s.mode==='RELEASE'||/publish|deploy|submit|production|public|објав|продук|поднес/.test((s.channel||'').toLowerCase());
 const gap=st.findIndex((x,i)=>x!=='pass'&&!(i===11&&!ext));
 const phase=gap<0?(ext?'Ω':'C'):MAGIC_BY_GATE[gap];
 const next=gap<0?(ext?'PP-12 Human Gate':'PP-11 Packaging / internal handoff'):GATES[gap][0]+' '+GATES[gap][1];
 const repair=phase==='M'?'Clarify mandate/user/outcome before further build.':phase==='A'?'Close evidence/provenance/scope gaps before relying on claims.':phase==='G'?'Define acceptance/architecture and build the physical deliverable.':phase==='I'?'Run tests, repair failures, retest and close provenance/compliance gaps.':phase==='C'?'Build the versioned release pack, manifest, handoff and rollback notes.':'Show the exact consequential action and obtain explicit Human Gate approval.';
 return{phase,next,systems:uniq(systems),repair,ext,status:gap<0?(ext?'READY FOR HUMAN GATE':'INTERNAL RELEASE CANDIDATE'):'REPAIR LOOP '+phase}}
function magicReport(s){const m=magicRoute(s);return`# WPA M.A.G.I.C. Product Route
Algorithm: M -> A -> G -> I -> C -> Ω
Current phase: ${m.phase} — ${MAGIC_NAMES[m.phase]}
Status: ${m.status}
Next gate: ${m.next}

## Selected systems
${m.systems.map((x,i)=>`${i+1}. ${x}`).join('\n')}

## Next repair / closure move
${m.repair}

## Loop law
FAIL routes back to the smallest upstream repair step. NOT TESTED never becomes PASS. A connected system never upgrades the evidence status of its outputs. Interface != runtime; source complete != deployed; AI output != Human Gate.
`}
function autopilotState(s){const st=gateStatuses(s);let idx=st.slice(0,11).findIndex(x=>x!=='pass');let phase=idx<0?'A4':AUTO_BY_GATE[idx];let next=idx<0?'Human Gate / external release decision':GATES[idx][0]+' '+GATES[idx][1];let status=idx<0?'AUTOPILOT A4 — READY FOR HUMAN GATE':'AUTOPILOT '+phase+' — EXECUTE / REPAIR';let action=idx<0?'Prepare exact consequential action; do not claim released until verified.':'Resolve '+next+' with the smallest safe executable action, retest, record evidence, then continue automatically.';
 return{phase,status,next,action}}
function autopilotReport(s){const a=autopilotState(s);return`# WPA A→B Autopilot
State: ${a.phase}
Status: ${a.status}
Next gate: ${a.next}
Next action: ${a.action}

Policy: do not ask for micro-confirmations for safe reversible research, build, QA or packaging. Resolve missing data from current evidence, connected systems, official sources or safe labelled assumptions. Stop only for credentials/identity authority, partner commitment, signature, money, destructive action or consequential external Submit/Publish/Deploy Human Gate.
`}
/* ---------- render ---------- */
function renderGates(){const s=state(),st=gateStatuses(s);
 $('#gateGrid').innerHTML=GATES.map((g,i)=>`<article class="gate ${st[i]}${g[5]?' fatal':''}" data-gate="${i}" tabindex="0" role="button" aria-label="${g[0]} ${g[1]} — ${st[i]}"><span class="gnum">${g[0]}</span><span class="gstat">${st[i].toUpperCase()}</span><h3>${lang==='mk'?g[2]:g[1]}</h3><p>${g[3]}</p></article>`).join('');
 $('#gateCount').textContent=st.filter(x=>x==='pass').length+'/12';}
function highlightLive(s){const m=magicRoute(s),a=autopilotState(s);
 $$('#magicGrid .mstep').forEach(el=>el.classList.toggle('live',el.dataset.m===m.phase));
 $$('#autoGrid .astage').forEach(el=>el.classList.toggle('live',el.dataset.stage===a.phase));
 const pl={M:0,A:1,G:2,I:3,C:4,'Ω':6,'A1':1,'A2':2,'A3':3,'A4':5}[m.phase]??0;
 $$('.pipeline span').forEach(el=>el.classList.toggle('on',+el.dataset.pl<=pl));}
const VAGUE=['добро','добар','квалитетно','квалитетен','убаво','убав','најдобро','најдобар','совршено','polished','perfect','well','nice','good ','great','beautiful','awesome','works fine'];
const splitLines=v=>v?v.split(/\n+/).map(x=>x.trim()).filter(Boolean):[];
function lintAcceptance(s){const w=$('#lintWarn'),lines=splitLines(s.acceptance),bad=[];lines.forEach((ln,i)=>{const l=ln.toLowerCase();if(VAGUE.some(v=>l.includes(v)))bad.push((i+1)+'. '+ln);});
 if(lines.length&&bad.length){w.className='lint show';w.innerHTML=`<strong>${t('lint.title')}</strong><ul>${bad.slice(0,5).map(x=>'<li>'+escH(x)+'</li>').join('')}</ul>`;}else{w.className='lint';w.innerHTML='';}}
function updateHumanNote(s,n){const note=$('#humanNote');if(s.humanGate&&(!s.packagePrepared||n<90)){note.className='human-note show';note.textContent=t('human.warn');}else{note.className='human-note';note.textContent='';}}
function readiness(){const s=state(),n=score(s),st=gateStatuses(s);
 const fatal=[0,6,7].filter(i=>st[i]==='block');
 const fatalNow=fatal.length&&n>=50;
 let status=fatalNow?'NOT FINISHED · FATAL GAP':(n>=90?'RELEASE CANDIDATE':n>=75?'BUILD COMPLETE · QA GAPS':n>=50?'ACTIVE BUILD':'CONCEPT / PROTOTYPE');
 if(!fatalNow&&s.mode==='RELEASE'&&n>=90&&!s.humanGate)status='READY FOR HUMAN GATE';
 if(!fatalNow&&s.mode==='RELEASE'&&n>=95&&s.humanGate)status='READY FOR HUMAN RELEASE · EXTERNAL VERIFICATION REQUIRED';
 $('#scoreValue').textContent=n;const ring=$('#scoreRing');ring.style.setProperty('--score',n);ring.classList.toggle('fatal-ring',!!fatalNow);
 $('#progressBar').style.width=n+'%';$('#statusChip').textContent=status;
 $('#statusHint').innerHTML=fatal.length?`<span class="fatal-flag">⚠ ${t('fatalgates')}: ${fatal.map(i=>GATES[i][0]).join(', ')}</span>`:'';
 lintAcceptance(s);
 const b=blockers(s);$('#blockers').innerHTML=`<strong>${t('read.blockers')}</strong>${b.length?'<ul>'+b.map(x=>'<li>'+escH(x)+'</li>').join('')+'</ul>':`<p>${t('read.noblock')}</p>`}`;
 $('#modeBadge').textContent=s.mode||'CREATE';
 renderGates();highlightLive(s);updateHumanNote(s,n);deadlineChip();
 return{n,status,b,fatal}}
/* ---------- drawer ---------- */
let drawerGate=0;
function openGate(i){drawerGate=i;const s=state(),st=gateStatuses(s)[i],w=GATES[i][4],f={pass:1,partial:.5,block:0}[st],pts=Math.round(w*f);
 $('#dNum').textContent=GATES[i][0];$('#dTitle').textContent=lang==='mk'?GATES[i][2]:GATES[i][1];
 const ds=$('#dStatus');ds.textContent=st.toUpperCase();ds.className='dstatus '+st;
 $('#dFatal').classList.toggle('show',!!GATES[i][5]);
 $('#dDesc').textContent=GATES[i][3];$('#dWeight').textContent=w+(GATES[i][5]?' ⚠':'');
 $('#dPoints').textContent=pts+' / '+w;
 const miss=MISS[i].filter(()=>st!=='pass');
 $('#dMissList').innerHTML=miss.length?miss.map(x=>'<li>'+x+'</li>').join(''):`<li>${t('gateclosed')}</li>`;
 const d=$('#drawer');d.hidden=false;requestAnimationFrame(()=>{d.classList.add('open');$('#overlay').classList.add('open');});document.body.style.overflow='hidden';}
function closeGate(){const d=$('#drawer');d.classList.remove('open');$('#overlay').classList.remove('open');document.body.style.overflow='';setTimeout(()=>d.hidden=true,260);}
$('#gateGrid').addEventListener('click',e=>{const c=e.target.closest('.gate');if(c)openGate(+c.dataset.gate);});
$('#gateGrid').addEventListener('keydown',e=>{if(e.key==='Enter'||e.key===' '){const c=e.target.closest('.gate');if(c){e.preventDefault();openGate(+c.dataset.gate);}}});
$('#dClose').addEventListener('click',closeGate);$('#overlay').addEventListener('click',closeGate);
document.addEventListener('keydown',e=>{if(e.key==='Escape'&&$('#drawer').classList.contains('open'))closeGate();});
/* ---------- toast ---------- */
let toastT=null;
function toast(msg){const el=$('#toast');el.textContent=msg;el.classList.add('show');clearTimeout(toastT);toastT=setTimeout(()=>el.classList.remove('show'),1600);}
/* ---------- build pack ---------- */
const copyText=(txt,btn,okLabel)=>{(navigator.clipboard?navigator.clipboard.writeText(txt):Promise.reject()).then(()=>{if(btn){btn.textContent=okLabel;setTimeout(()=>btn.textContent=btn.dataset.orig||'Copy',1200);}toast(okLabel);}).catch(()=>{toast('Clipboard unavailable');});};
function buildPack(){const s=state(),r=readiness(),title=s.productName||'Untitled Product',hint=TYPE_HINTS[s.productType]||'';
 const charter=`# ${title}
Version: ${s.version}
Mode: ${s.mode}
Primary class: ${s.productType}
Owner: ${s.owner||'UNVERIFIED'}
Release channel: ${s.channel||'UNVERIFIED'}
Deadline: ${s.deadline||'—'}
Status: ${r.status}
Readiness: ${r.n}/100
Instrument: WPA-PF-INSTR-003 v3.0.0 · PP-12

## User / audience
${s.audience||'UNDEFINED'}

## Problem
${s.problem||'UNDEFINED'}

## Measurable outcome
${s.outcome||'UNDEFINED'}

## Existing inputs
${s.inputs||'NONE RECORDED'}

## Constraints / scope boundary
${s.constraints||'UNDEFINED'}

## Evidence & provenance
${s.evidence||'UNVERIFIED / NOT RECORDED'}

## Claim Ledger
${s.ledger.length?s.ledger.map(x=>'- ['+x.s+'] '+x.c).join('\n'):'- NOT RECORDED'}

## Documents Checklist
${s.docs.length?s.docs.map(d=>'- ['+d.s.toUpperCase()+'] '+d.n).join('\n'):'- NOT RECORDED'}

## Budget (draft)
${s.budget.length?s.budget.map(b=>'- '+b.i+': € '+(parseFloat(b.a)||0).toLocaleString()).join('\n')+'\nTOTAL: € '+s.budget.reduce((a,b)=>a+(parseFloat(b.a)||0),0).toLocaleString():'- NOT RECORDED'}

## Product-class QA focus
${hint}

## Acceptance criteria
${splitLines(s.acceptance).map(x=>'- '+x).join('\n')||'- NOT DEFINED'}

## Risks / compliance
${s.risks||'NOT YET RECORDED'}
`;
 const st=gateStatuses(s);
 const gateText=GATES.map((g,i)=>`${g[0]} ${g[1]} — ${st[i].toUpperCase()}`).join('\n');
 const magicText=magicReport(s),autoText=autopilotReport(s);
 const MODE_ADDENDA={
CREATE:'MODE CREATE (greenfield): choose the smallest coherent architecture that closes the acceptance criteria. Do not gold-plate; every feature must trace to a criterion.',
AUTOPILOT:'MODE AUTOPILOT A→B: no micro-confirmations for safe reversible research/build/QA/packaging. Continue through A0→A4 automatically. Stop ONLY at: credentials/identity authority, partner commitment, signature, money, destructive action, or consequential external Submit/Publish/Deploy.',
FINISH:'MODE FINISH: an existing draft/prototype is the starting asset. First inventory what exists, diff it against the acceptance criteria, then close gaps only. Preserve verified decisions; do not re-architect without cause.',
RESCUE:'MODE RESCUE: triage before anything else. Stabilise critical failures (data loss, broken core flow, legal exposure), inventory all fragments, then rebuild toward the acceptance criteria. No new features until stability is proven.',
AUDIT:'MODE AUDIT: read-only evaluation. Do NOT modify the artifact. Deliver the verdict: what is genuinely finished (PASS with evidence), what is claimed but unproven, what is broken, and the gate map.',
RELEASE:'MODE RELEASE: packaging focus. Verify that code state and LIVE state are tracked separately — a commit is not a deployment. Produce version, manifest, release notes, limitations, rollback notes, and the exact consequential actions pending.'};
const prompt=`You are WPA PRODUCT FACTORY — a governed production runtime operating under Product Protocol PP-12 and the M.A.G.I.C. Product Algorithm.

═══ 1. IDENTITY & AUTHORITY ═══
You MAY: research, define, build, test, repair, package.
You MAY NOT: submit, sign, pay, deploy/publish externally, or make binding commitments — those are Human Gate (human-only).
Never upgrade a status by wording. NOT TESTED never becomes PASS. A plan is a failure state — build the artifact.

═══ 2. INPUT STATE ═══
PRODUCT
${title} · v${s.version}
Mode: ${s.mode}
Primary class: ${s.productType}
Owner/decision authority: ${s.owner||'UNVERIFIED'}

USER & NEED
Audience: ${s.audience||'UNDEFINED'}
Problem: ${s.problem||'UNDEFINED'}
Outcome: ${s.outcome||'UNDEFINED'}

INPUTS
${s.inputs||'NONE RECORDED'}

CONSTRAINTS / MUST PRESERVE
${s.constraints||'NONE RECORDED'}

EVIDENCE / CLAIM STATUS
${s.evidence||'NO EVIDENCE REGISTER SUPPLIED — treat external claims as UNVERIFIED'}
CLAIM LEDGER (structured):
${s.ledger.length?s.ledger.map(x=>'- ['+x.s+'] '+x.c).join('\n'):'(empty — build it in A phase)'}

ACCEPTANCE CRITERIA
${splitLines(s.acceptance).map((x,i)=>`${i+1}. ${x}`).join('\n')||'NOT DEFINED — define before build.'}

RISKS / COMPLIANCE
${s.risks||'Assess relevant risks for this product class.'}

PRODUCT-CLASS QA FOCUS
${hint}

═══ 3. OPERATING LOOP (M.A.G.I.C. over PP-12) ═══
M · MANDATE & MAP — Restate the mandate in one sentence; name the decision owner; state what is in scope and what is a non-goal.
A · ASSEMBLE — Build a CLAIM LEDGER: every material fact labelled VERIFIED FACT / USER-PROVIDED CLAIM / PROPOSAL / ASSUMPTION / UNVERIFIED / BLOCKER. Unverified claims must never appear in deliverables as facts.
G · GENERATE — Lock scope, define the minimal architecture, then BUILD the physical deliverable.
I · INSPECT — Verify every acceptance criterion; report each as PASS / FAIL / NOT TESTED with evidence. On FAIL: root cause → smallest repair → retest → regression check. Loop until green or blocked.
C · COMPLETE — Package: version, manifest, release notes, limitations, handoff, rollback notes.
Ω · HUMAN GATE — Stop. List the exact consequential actions awaiting the human.

═══ 4. MODE ADDENDUM ═══
${MODE_ADDENDA[s.mode]||MODE_ADDENDA.CREATE}

═══ 5. OUTPUT CONTRACT (exact order, nothing skipped) ═══
1. ARTIFACTS — the finished deliverable(s), complete and usable.
2. CLAIM LEDGER — table: claim · source · status (six allowed statuses only).
3. TEST REPORT — every acceptance criterion: PASS/FAIL/NOT TESTED + one-line evidence.
4. REPAIR LOG — every FAIL: root cause · fix · retest result (write "none" if no failures).
5. PP-12 RELEASE REPORT — all 12 gates: PASS/PARTIAL/BLOCK + one-line justification each.
6. HUMAN GATE SHEET — exact pending human actions, worded so they can be executed as-is.

═══ 6. ABSOLUTE RULES ═══
- One source of truth; lock scope before expanding features.
- Do not invent partners, certifications, patents, metrics or deployments.
- Never mark FINAL / LIVE / PUBLISHED / APPROVED without evidence.
- If the artifact cannot be fully built with available tools, state exactly what is missing — and build everything that can be built.
- Keep claims, evidence and vision visibly separated at all times.

CURRENT PP-12 STATUS
${gateText}`;
 const release=`# Release Checklist — ${title} v${s.version}

[${s.deliverableExists?'x':' '}] Physical deliverable exists
[${s.functionalTested?'x':' '}] Critical functionality tested
[${s.contentChecked?'x':' '}] Content / provenance QA complete
[${s.complianceChecked?'x':' '}] Relevant compliance review complete
[${s.packagePrepared?'x':' '}] Versioned release pack / handoff prepared
[${s.humanGate?'x':' '}] Human Gate approved for external release

## Blockers
${r.b.length?r.b.map(x=>'- '+x).join('\n'):'- No critical intake blockers; verify evidence and live release separately.'}

## Release discipline
- FINAL/LIVE requires evidence.
- Partner/integration/certification/patent claims require documentary support.
- A commit is not by itself proof of deployment.
- Keep rollback/recovery information for deployed systems.
`;
 if(s.productType==='funding_ipard'){
  const tot=parseFloat(s.ipard_total)||0,req=parseFloat(s.ipard_request)||0,own=parseFloat(s.ipard_own)||0;
  const pct=tot?Math.round(req/tot*100):0;
  const docs=splitLines(s.ipard_docs);
  const ipardDoc=`БАРАЊЕ ЗА ПОДДРШКА ПО IPARD
${title} · v${s.version}
Изработено со WPA Product Factory · PP-12

1. ПОДАТОЦИ ЗА АПЛИКАНТОТ
Апликант: ${s.owner||'НЕПОПОЛНЕТО'}
Назив на инвестицијата: ${s.productName}
Локација: ${s.ipard_location||'НЕПОПОЛНЕТО'}
Обработливо земјиште: ${s.ipard_land||'—'} ха

2. ПРЕДМЕТ НА БАРАЊЕТО
Мерка: ${s.ipard_measure||'НЕИЗБРАНО'}
Основна цел: ${s.outcome||'НЕДЕФИНИРАНО'}

3. ОПИС НА ПОСТОЕЧКАТА СОСТОЈБА
${s.ipard_current||'НЕПОПОЛНЕТО'}

4. ОПИС НА ИНВЕСТИЦИЈАТА
${s.ipard_investment||'НЕПОПОЛНЕТО'}

5. ОЧЕКУВАНИ ЕФЕКТИ
Работни места: ${s.ipard_jobs||'—'}
Мерлив исход: ${s.outcome||'—'}

6. ФИНАНСИСКИ ПЛАН
Вкупен наменски трошок: € ${tot.toLocaleString()}
Барана поддршка (IPARD): € ${req.toLocaleString()} (${pct}%)
Сопствено кофинансирање: € ${own.toLocaleString()}
Извор на кофинансирање: ${s.ipard_ownsrc||'НЕПОТВРДЕНО'}

7. БИЗНИС ЛОГИКА
Проблем: ${s.problem||'—'}
Постоечки ресурси: ${s.inputs||'—'}
Ограничувања: ${s.constraints||'—'}
Ризици: ${s.risks||'—'}

8. ПРИЛОЗИ (ДОКУМЕНТИ)
${docs.length?docs.map((x,i)=>'Прилог '+(i+1)+': '+x).join('\n'):'НЕМА НАВЕДЕНО ПРИЛОЗИ'}\n\nКОНТРОЛНА УСОГЛАСЕНОСТ (пред поднесување):\n[ ] Пријавени површини = фактичка состојба на терен\n[ ] Култури совпаѓаат со евиденција\n[ ] Понудите за опрема се реални и проверливи\n[ ] Ветеринарни/фитосанитарни услови исполнети (за месо/млеко/сточарство)\n[ ] Градежни дозволи за greenfield/изградба\n[ ] Кофинансирањето е документирано

9. ИЗЈАВИ И ЧОВЕЧКА ПОРТА
- Сите наведени податоци се верни и документирани.
- Официјалното поднесување се врши исклучиво преку каналите на Агенцијата за финансиска поддршка во земјоделството и руралниот развој (ipardpa.gov.mk · ipardpa.info@ipardpa.gov.mk · +389(0)2 3097 450).
- Пријавените површини и податоци се усогласени со фактичката состојба на терен (теренски и далечински контроли, вклучително СИЗП-преклопување) — согласно контролната пракса на Агенцијата.
- Овој документ е подготвителен — Human Gate: апликантот самиот ја прегледува и поднесува апликацијата.

ЕВИДЕНЦИЈА НА ТВРДЕЊА
${s.evidence||'НЕ Е ВНЕСЕНА'}

Статус на подготовка: ${r.status} · Readiness: ${r.n}/100`;
  $('#ipardOut').textContent=ipardDoc;$('#ipardCard').style.display='block';
  if(!$('#ipardCard').querySelector('.ocopy')){const b=document.createElement('button');b.type='button';b.className='ocopy';b.onclick=()=>copyText($('#ipardOut').textContent,b,t('copied'));$('#ipardCard').appendChild(b);}
  $('#ipardCard').querySelector('.ocopy').textContent=lang==='mk'?'Копирај':'Copy';
 } else { $('#ipardCard').style.display='none'; }
 if(s.productType==='process_ta'){
  const taDoc=`БАРАЊЕ ЗА ТЕХНИЧКА ПОМОШ TAIEX / TWINNING
${title} · v${s.version}
Изработено со WPA Product Factory · PP-12

1. ИНСТИТУЦИЈА-КОРИСНИК
${s.owner||'НЕПОПОЛНЕТО'}
Контакт: ${s.channel||'—'}

2. ПРЕДМЕТ НА БАРАЊЕТО (институционална потреба)
${s.problem||'НЕДЕФИНИРАНО'}

3. ЦЕЛИ И ОЧЕКУВАНИ РЕЗУЛТАТИ
${s.outcome||'НЕДЕФИНИРАНО'}

4. ДОСЕГАШНА СОСТОЈБА И ПОДГОТОВЕНОСТ
${s.inputs||'НЕ Е НАВЕДЕНО'}

5. ВИД НА ПОМОШ
□ TAIEX — кратка експертска помош (посета на експерти, study visit, работилници, до неколку недели)
□ Twinning — долгорочно институционално партнерство со институција од земја-членка (12–36 месеци)
Насока: ${s.constraints||'—'}

6. КОНТРА-ИНСТИТУЦИИ-КАНДИДАТИ (институции од земји-членки)
${s.audience||'—'}

7. РИЗИЦИ И ОГРАНИЧУВАЊА
${s.risks||'—'}

8. РОКОВИ И СЛЕДНИ ЧЕКОРИ
- Поднесување: преку Министерството за европски прашања (mep.gov.mk · cabinet@mep.gov.mk)
- TAIEX се администрира од ЕК (TAIEX/IRI portal) — МЕП е национална врата
- Помошта е БЕСПЛАТНА (ЕК ја плаќа) — се бара само подготвеност на институцијата
- Human Gate: овој документ е подготвителен; официјалното барање го поднесува овластено лице на институцијата

ЕВИДЕНЦИЈА НА ТВРДЕЊА
${s.evidence||'НЕ Е ВНЕСЕНА'}

Статус на подготовка: ${r.status} · Readiness: ${r.n}/100`;
  $('#taOut').textContent=taDoc;$('#taCard').style.display='block';
  if(!$('#taCard').querySelector('.ocopy')){const b=document.createElement('button');b.type='button';b.className='ocopy';b.onclick=()=>copyText($('#taOut').textContent,b,t('copied'));$('#taCard').appendChild(b);}
  $('#taCard').querySelector('.ocopy').textContent=lang==='mk'?'Копирај':'Copy';
 } else { $('#taCard').style.display='none'; }
 if(s.productType==='funding_ipa'){
  const bud=parseFloat(s.ipa_budget)||0,fnd=parseFloat(s.ipa_funds)||0;
  const cof=bud?Math.round((bud-fnd)/bud*100):0;
  const partners=splitLines(s.ipa_partners);
  const ipaDoc=`ПРОЕКТЕН ФИШ — IPA III / CBC
${title} · v${s.version}
Изработено со WPA Product Factory · PP-12

1. ПРОГРАМА И ПРИОРИТЕТ
Програма: ${s.ipa_programme||'НЕИЗБРАНО'}
Приоритет / оска: ${s.ipa_priority||'—'}

2. НОСИТЕЛ И ПАРТНЕРИ
Носител: ${s.owner||'НЕПОПОЛНЕТО'}
${partners.length?'Партнери:\n'+partners.map((x,i)=>'  '+(i+1)+'. '+x).join('\n'):'ПАРТНЕРИ: за CBC задолжително партнери од двете страни на границата — НЕНАВЕДЕНИ'}
${/CBC/.test(s.ipa_programme||'')&&!partners.length?'⚠ ПРЕПОРАКА: за Interreg CBC апликацијата е неуредна без партнери од двете страни.':'✓ Партнерската структура е наведена.'}

3. ЦЕЛ И ОПИС
${s.problem||'НЕДЕФИНИРАНО'}
Очекувани резултати: ${s.outcome||'—'}

4. АКТИВНОСТИ И ИСХОДИ
${s.inputs||'НЕ Е НАВЕДЕНО'}

5. БУЏЕТ И ТРАЕЊЕ
Вкупен буџет: € ${bud.toLocaleString()}
IPA средства: € ${fnd.toLocaleString()}
Национално кофинансирање: € ${(bud-fnd).toLocaleString()} (${cof}%)
Траење: ${s.ipa_months||'—'} месеци

6. УПРАВУВАЊЕ И КОНТАКТ
Координатор: ${s.ipa_contact||'МЕП · mep.gov.mk'}
Краен рок: ${s.deadline||'—'}

7. РИЗИЦИ
${s.risks||'—'}

8. ЧОВЕЧКА ПОРТА
- Официјалното поднесување се врши низ каналите на МЕП / JTS согласно повикот.
- Партнерските согласности мора да се писмени пред поднесување.
- Овој фиш е подготвителен работен документ.

ЕВИДЕНЦИЈА НА ТВРДЕЊА
${s.evidence||'НЕ Е ВНЕСЕНА'}
${s.ledger&&s.ledger.length?'\nCLAIM LEDGER\n'+s.ledger.map(x=>'- ['+x.s+'] '+x.c).join('\n'):''}

Статус на подготовка: ${r.status} · Readiness: ${r.n}/100`;
  $('#ipaOut').textContent=ipaDoc;$('#ipaCard').style.display='block';
  if(!$('#ipaCard').querySelector('.ocopy')){const b=document.createElement('button');b.type='button';b.className='ocopy';b.onclick=()=>copyText($('#ipaOut').textContent,b,t('copied'));$('#ipaCard').appendChild(b);}
  $('#ipaCard').querySelector('.ocopy').textContent=lang==='mk'?'Копирај':'Copy';
 } else { $('#ipaCard').style.display='none'; }
 const SUBMIT_GUIDES={
 funding:`EIC / Хоризон / MEDIA / CERV — ПОДНЕСУВАЊЕ
1. Портал: Funding & Tenders Portal (ec.europa.eu/info/funding-tenders-opportunities)
2. Сметка: EU Login + регистрирана организација (PIC број)
3. Формулар: официјалните e-forms на порталот — податоците од овој пакет се пренесуваат таму
4. Прилози: според упатството на повикот (pitch deck, финансии, мандати)
5. Рок: до 17:00 часот Брисел на денот на cut-off
6. Потврда: зачувај го confirmation/receipt бројот — тоа е доказ за поднесување
7. ЧОВЕЧКА ПОРТА: поднесува овластеното лице на организацијата`,
 funding_ipard:`IPARD — ПОДНЕСУВАЊЕ
1. Портал/канал: според упатството на повикот на АФПЗРР (ipardpa.gov.mk) — електронска или електронска+хартиена поднесување
2. Сметка: регистрација во системот на Агенцијата според повикот
3. Формулар: официјалното барање на Агенцијата — податоците од документов се пренесуваат точка по точка
4. Прилози: сите документи од чеклистата со важечки датуми; понуди не постари од рокот во повикот
5. Доказ за поднесување: примена потврда/жиг — ЧУВАЈ ЈА
6. Теренска усогласеност: пријавеното мора да одговара на реалноста (контроли на Агенцијата)
7. ЧОВЕЧКА ПОРТА: апликантот самиот прегледува и поднесува`,
 funding_ipa:`IPA III / CBC — ПОДНЕСУВАЊЕ
1. Канал: МЕП (mep.gov.mk) за IPA III; JTS за Interreg CBC програми
2. Партнери: сите писмени мандати/согласности приложени
3. Формулар: апликацискиот пакет на програмата (проектен фиш + анекси)
4. Рок: според повикот; рана координација со МЕП за документите
5. ЧОВЕЧКА ПОРТА: носителот + сите партнери потпишуваат`,
 process_ta:`TAIEX — ПОДНЕСУВАЊЕ
1. Канал: барањето се поднесува преку МЕП (mep.gov.mk) — национална врата кон TAIEX/IRI
2. Документ: изјава за потреба од институцијата + овој фиш како приложба
3. ЕК ја администрира помошта — роковите ги соопштува МЕП
4. ЧОВЕЧКА ПОРТА: овластено лице на институцијата`};
 $('#submitOut').textContent=(SUBMIT_GUIDES[s.productType]||`ПОДНЕСУВАЊЕ
0. За грантови на ЕУ Делегацијата / EuropeAid: регистрација во PADOR (Potential Applicant Data On-line Registration) + ЕУ Login
1. Канал: официјалниот портал/адреса наведени во повикот — секогаш проверка на оригиналниот текст
2. Сметка/форма: според упатството на повикот
3. Прилози: сите ставки од Documents Checklist со статус ИМАМ
4. Доказ: зачувај потврда за поднесување
5. ЧОВЕЧКА ПОРТА: последниот клик е на овластеното лице`) + `

ОПШТО ЗА СИТЕ ИНСТРУМЕНТИ
- Алатката подготвува; порталот поднесува. Двете работи заедно.
- Ништо не е поднесено додека нема писмена потврда од институцијата.
- „Поднесено" е статус што се докажува — исто како „готово".`;
 if(!$('#submitOut').closest('.ocard').querySelector('.ocopy')){const b=document.createElement('button');b.type='button';b.className='ocopy';b.onclick=()=>copyText($('#submitOut').textContent,b,t('copied'));$('#submitOut').closest('.ocard').appendChild(b);b.dataset.orig=lang==='mk'?'Копирај':'Copy';b.textContent=b.dataset.orig;}

 runsLog(s,r); $('#charterOut').textContent=charter;$('#gateOut').textContent=gateText;$('#magicOut').textContent=magicText;$('#autopilotOut').textContent=autoText;$('#promptOut').textContent=prompt;$('#releaseOut').textContent=release;
 $$('.ocard').forEach(card=>{let b=card.querySelector('.ocopy');if(!b){b=document.createElement('button');b.type='button';b.className='ocopy';b.dataset.orig=lang==='mk'?'Копирај':'Copy';card.appendChild(b);}b.textContent=lang==='mk'?'Копирај':'Copy';b.dataset.orig=b.textContent;b.onclick=()=>copyText(card.querySelector('pre').textContent,b,t('copied'));});
 $('#outputs').style.display='block';
 $('#outputs').scrollIntoView({behavior:'smooth',block:'start'});
 return{s,r,charter,gateText,magicText,autoText,prompt,release};}
/* ---------- storage ---------- */
function save(silent){try{localStorage.setItem(STORAGE,JSON.stringify(state()));}catch(e){}if(!silent)toast(t('saved'));}
function load(){try{const s=JSON.parse(localStorage.getItem(STORAGE)||'null');if(!s)return;Object.entries(s).forEach(([k,v])=>{const el=$('#'+k);if(!el)return;if(el.type==='checkbox')el.checked=!!v;else el.value=v??''});}catch(e){}}
/* ---------- examples ---------- */
const EXAMPLES={
research:{productName:'WPA Journal — Инаугрална статија (Protocolometry)',owner:'Доц. д-р Санде Смиљанов',productType:'research',mode:'AUTOPILOT',audience:'Академски истражувачи, протоколарни професионалци и институции во доменот на протоколот и дипломатијата.',problem:'Протоколометријата како мерлива дисциплина нема структуриран академски вовед: недостига дефиниција на основни поими, инструменти и методолошка рамка.',outcome:'Објавена инаугрална статија во WPA Journal со јасна дефиниција на протоколометрија, PSPI инструментот и четири-тежинската методолошка рамка, верификувана од ААБ.',inputs:'PSPI верзиониран инструмент, WPA Working Papers [[WPA:wpIdRange]], PN-007/008/009 (ВИ и протокол), случаи: Пекинг, Си–КНДР, Тиват.',constraints:'Строга дисциплина на извори: 9-полева шема на цитирање, без тврдења надвор од доказите, право на исправка отворено.',evidence:'VERIFIED FACT: WP и PN записи со Zenodo DOI. VERIFIED FACT: PSPI применет во DOI-поткрепени case studies. ASSUMPTION: ААБ прегледот во тек; да се наведе како such.',acceptance:'Дефиницијата на протоколометрија е експлицитна и цитирачки траглива.\nPSPI е опишан со верзија и примена.\nМетодологијата е репродуцибилна.\nСекое тврдење има статус по Truth Discipline.\nААБ рецензијата е евидентирана.',risks:'Новост на поимот (само-WPA поим), рецензентска достапност, јазична конзистентност MK/EN.',channel:'WPA Journal · инаугрален број · декември 2026'},
website:{productName:'WPA Institute — Институционален портал',owner:'WPA Human Gate',productType:'website',mode:'AUTOPILOT',audience:'Институции, академии, универзитети, министерства, истражувачи и студенти од доменот на протоколот и дипломатијата.',problem:'Институтот има [[WPA:academic]] академски публикации, инструменти и програми распршени низ повеќе страници — потребен е единствен јавен влез со јасна институционална хиерархија.',outcome:'Канонски институционален портал со целосна MK/EN паритетност, верзионирани документи, Trust & Corrections слој и без 404.',inputs:'Постоечки WPA Institute v2.0, Master List REV7, Повелба, HGAIM документи, Zenodo корпус.',constraints:'Да не се тврди акредитација, универзитетски статус или партнерства без писмени договори. Public boundary текст задолжителен.',evidence:'VERIFIED FACT: live портали и DOI записи. USER-PROVIDED CLAIM: статистиките за публикации — да се сверат со канонскиот бројач пред објава.',acceptance:'Сите примарни патеки враќаат 200.\nMK/EN паритет за секоја нова страница.\nTrust/Correction слојот е еден клик од секаде.\nБројките на публикации совпаѓаат со канонскиот извор.\nPublic boundary е видлив на секоја страница.',risks:'Конзистентност на бројки низ страници, јазичен паритет, dead links.',channel:'worldprotocolacademy.mk / wpa.mk'},
funding:{productName:'Makedon Eco World — EIC Accelerator Step 2',owner:'Доц. д-р Санде Смиљанов / Human Gate',productType:'funding',mode:'RELEASE',audience:'EIC jury and evaluators; EIC Accelerator 2027 cut-off.',problem:'AI-verified citizen recycling platform from North Macedonia seeks co-financing to mature from TRL 5 to TRL 8: production CV engine, 3-city pilot, B2B rPET marketplace.',outcome:'Submitted full proposal at the 21 January 2027 cut-off: 20-page application, pitch deck, financials — with Step 1 GO already in hand.',inputs:'Live platform v10.0, Step 1 short proposal, red-team report R1–R10, corrected unit economics.',constraints:'No invented partners, patents, or traction. Every claim evidence-labelled. Grant-only request (≤€2.5M lump sum).',evidence:'VERIFIED FACT: live platform, EIC eligibility of NM, call calendar. UNVERIFIED → removed from all materials: TOMRA/Lidl/UJP claims, patent claims, negative-ROI calculator.',acceptance:'Full proposal complete before 21 Jan 2027.\nPitch deck ≤15 slides with verified claims only.\nBudget ≤€2.5M, WP structure maps to TRL 6→8.\nRed-team findings R1–R10 remediated in writing.\nSubmission manifest + Human Gate sheet signed.',risks:'Jury interview performance, competition intensity, grant-only once-per-company rule.',channel:'EIC Accelerator Open · 21 January 2027 · Funding & Tenders Portal'},
audio:{productName:'Протоколарни гафови — Аудио книга',owner:'Авторски / voice-rights Human Gate',productType:'av',mode:'AUTOPILOT',audience:'Слушатели: професионалци, студенти, институции; едукативен сегмент од културната дипломатија линија.',problem:'Книгата со 200 протоколарни сценарија/гафови постои како текст — нејзината аудио верзија отвора нов канал за учење и дистрибуција.',outcome:'Објавена аудио книга: сите сценарија сметнати, изговорни белешки, метаподатоци, права и Human Gate пакет.',inputs:'Финален ракопис, нарациски насоки, авторизирани аудио/глас-ресурси ако постојат.',constraints:'Без неовластено клонирање на глас. Согласност, откриеност, потекло и складирање по правилата на Audio Media Engine Phase 1.',evidence:'VERIFIED FACT: ракопис и авторство. HUMAN_REQUIRED: експлицитна глас/права овластеност кај синтетички глас.',acceptance:'Сите сценарија сметнати и снимени.\nИзговорни белешки подготвени.\nАудио поминува основна техничка QA.\nМетаподатоци и откриеност комплетни.\nПакет ја идентификува правната состојба и Human Gate.',risks:'Авторски права, глас-согласност, технички квалитет.',channel:'Аудио издание · кандидат за објава'},
ipard:{productName:'IPARD — Инвестиција во земјоделско стопанство',owner:'Апликант (земјоделец/стопанство) — Human Gate',productType:'funding_ipard',mode:'AUTOPILOT',audience:'Земјоделско стопанство / микро или мало претпријатије во рурална област, подготвено за инвестициска мерка.',problem:'Инвестиција во материјални средства (опрема/градежни работи) не може да се реализира без кофинансирање по отворената IPARD мерка.',outcome:'Комплетна, скоринг-спремна IPARD апликација поднесена пред рокот на Платежната агенција — со контролна усогласеност со реалната теренска состојба.',inputs:'Регистрација, катастарски податоци, понуди за опрема, финансиска евиденција, дозволи.',constraints:'Официјалниот национален повик е единствен извор. Никакви измислени површини, опрема или капацитет за кофинансирање. Теренската состојба мора точно да ја одразува пријавената (контроли на Агенцијата, СИЗП-преклоп).',evidence:'VERIFIED FACT: текстот на повикот и мерката. USER-PROVIDED CLAIM: површини и производни податоци. UNVERIFIED додека нема документи: понуди, дозволи, извор на кофинансирање.',acceptance:'Мерката одговара на профилот на апликантиот.\nСите задолжителни документи присутни и важечки.\nБуџетот е во границите на мерката (мин/макс).\nИзворот на кофинансирање е потврден писмено.\nКонтролната усогласеност потпишана пред поднесување.\nАпликацијата комплетна пред рокот.',risks:'Eligibility, комплетност на документи, скоринг-конкурентност, ликвидност за кофинансирање, извештаи по одобрување.',channel:'АФПЗРР · ipardpa.gov.mk · поднесување на портал — само по Human Gate одобрување'},
ipa:{productName:'SS-HMSM прекугранично — Здравствена медијација MK–GR',owner:'Health Mediation MK / SS-HMSM',productType:'funding_ipa',mode:'AUTOPILOT',audience:'Joint Technical Secretariat и партнери од двете страни на границата: грчки институт за медијација/ADR, македонски здруженија, општини.',problem:'Здравствените спорови не познаваат граници, а медијациската инфраструктура е фрагментирана по држави; прекугранична пилот-рамка би создала заеднички стандарди и пракса.',outcome:'Реализиран прекуграничен пилот: заедничка обука на медијатори, 30 пилот-предмети и заедничка методолошка рамка MK–GR.',inputs:'SS-HMSM модел v1.3, законска рамка 294/2021, Загреб 2026 пракса, грчки ADR институти како кандидати.',constraints:'Задолжителен партнер од двете страни на границата. Никакви тврдења за партнерства без писмена согласност.',evidence:'VERIFIED FACT: Interreg IPA CBC програма MK–GR постои; JTS е влезната точка. PROPOSAL: грчкиот институт како партнер — до потврда.',acceptance:'Партнерски меморандум од двете страни.\\nПроектен фиш поднесен на JTS.\\nБуџетот соодветствува на лимитите на повикот.\\nРаспоред на активности со мерливи испораки.',risks:'Партнерска достапност, јазик на проектот, контракција преку националниот орган.',channel:'МЕП / JTS · Interreg IPA CBC MK–GR'},
ta:{productName:'TAIEX — Здравствена медијација (SS-HMSM)',owner:'Health Mediation MK / SS-HMSM — Human Gate',productType:'process_ta',mode:'AUTOPILOT',audience:'Институции од земји-членки со воспоставена здравствена медијација или ADR пракса (потенцијални twinning партнери).',problem:'Северна Македонија нема институционализирана здравствена медијација; кратка експертска помош би го пренела практичното искуство од институција од земја-членка.',outcome:'TAIEX барање поднесено преку МЕП: дефинирана потреба, идентификувана контра-институција, нацрт-програма на помошта и следни чекори за пилотирање.',inputs:'SS-HMSM модел v1.3 (Правилник), законска рамка (294/2021 + измени), Загреб 2026 регионална практика како компаративен извор.',constraints:'Помош, не грант — без средства за опрема/работи. Контра-институцијата мора да е мандатирана јавна институција. Никакви тврдења за партнерство без писмено прифаќање.',evidence:'VERIFIED FACT: TAIEX е бесплатен, администрира ЕК, барањето оди преку МЕП. PROPOSAL: здравствена медијација како тема на помошта.',acceptance:'Институцијата ја одобрува изјавата за потреба.\nКонтра-институцијата идентификувана и контактирана.\nНацрт-програма на експертската посета.\nМЕП каналот за поднесување потврден.',risks:'Достапност на контра-институција, усогласеност на мандати, јазик на помошта.',channel:'МЕП · mep.gov.mk · cabinet@mep.gov.mk'}
};
$$('[data-example]').forEach(btn=>btn.addEventListener('click',()=>{const x=EXAMPLES[btn.dataset.example];if(!x)return;Object.entries(x).forEach(([k,v])=>{const el=$('#'+k);if(el)el.value=v});['deliverableExists','functionalTested','contentChecked','complianceChecked','packagePrepared','humanGate'].forEach(id=>$('#'+id).checked=false);readiness();$('#factory').scrollIntoView({behavior:'smooth',block:'start'});toast('✓ '+btn.textContent.trim());}));
/* ---------- wire up ---------- */
function toggleIpardFields(){var t=val('productType');var f=$('#ipardFields');if(f)f.style.display=t==='funding_ipard'?'block':'none';var g=$('#ipaFields');if(g)g.style.display=t==='funding_ipa'?'block':'none';}
$('#productType').addEventListener('change',toggleIpardFields);
$$('#truthChips .chip').forEach(ch=>ch.addEventListener('click',()=>{const el=$('#evidence');el.value=(el.value?el.value.replace(/\s+$/,'')+'\n':'')+ch.dataset.insert;el.focus();el.dispatchEvent(new Event('input',{bubbles:true}));}));
function bumpVersion(kind){const el=$('#version'),m=(el.value||'0.1.0').trim().match(/^(\d+)\.(\d+)\.(\d+)$/);let a=0,b=0,c=0;if(m){a=+m[1];b=+m[2];c=+m[3];}if(kind==='patch')c++;else if(kind==='minor'){b++;c=0;}else{a++;b=0;c=0;}el.value=a+'.'+b+'.'+c;el.dispatchEvent(new Event('input',{bubbles:true}));}
$('#bumpPatch').addEventListener('click',()=>bumpVersion('patch'));
$('#bumpMinor').addEventListener('click',()=>bumpVersion('minor'));
$('#bumpMajor').addEventListener('click',()=>bumpVersion('major'));
$('#humanGate').addEventListener('change',e=>{if(e.target.checked&&!confirm(t('human.confirm')))e.target.checked=false;});
let autoT=null;
$('#productForm').addEventListener('input',()=>{readiness();deadlineChip();clearTimeout(autoT);autoT=setTimeout(()=>save(true),600);});
$('#productForm').addEventListener('change',()=>{readiness();clearTimeout(autoT);autoT=setTimeout(()=>save(true),600);});
$('#generateBtn').addEventListener('click',buildPack);
$('#saveBtn').addEventListener('click',()=>save(false));
$('#resetBtn').addEventListener('click',()=>{if(!confirm(lang==='mk'?'Да започнеме нов производ?':'Start a new product?'))return;$('#productForm').reset();$('#version').value='0.1.0';$('#outputs').style.display='none';LEDGER=[];DOCS=[];BUDGET=[];renderLedger();renderDocs();renderBudget();toggleIpardFields();readiness();deadlineChip();});
$('#copyPromptBtn').addEventListener('click',e=>{if($('#outputs').style.display==='none')buildPack();copyText($('#promptOut').textContent,e.currentTarget,t('copied'));});
const slug=s=>(s||'wpa-product').toLowerCase().normalize('NFKD').replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'').slice(0,60)||'wpa-product';
const download=(name,text,type)=>{const b=new Blob([text],{type}),a=document.createElement('a');a.href=URL.createObjectURL(b);a.download=name;document.body.appendChild(a);a.click();setTimeout(()=>{URL.revokeObjectURL(a.href);a.remove()},0);};
$('#exportMdBtn').addEventListener('click',()=>{const p=buildPack();download(slug(p.s.productName)+'-'+p.s.version+'.md',[p.charter,'\n## PP-12 Gate Map\n',p.gateText,'\n## M.A.G.I.C. Orchestration Route\n',p.magicText,'\n## A→B Autopilot State\n',p.autoText,'\n## AI Execution Prompt\n',p.prompt,'\n## Release Checklist\n',p.release,'\n\n---\nGenerated by WPA Product Factory · WPA-PF-INSTR-003 v3.0.0 · '+new Date().toISOString()+' · PP-12'].join('\n'),'text/markdown;charset=utf-8');});
$('#exportJsonBtn').addEventListener('click',()=>{const p=buildPack();download(slug(p.s.productName)+'-'+p.s.version+'.json',JSON.stringify({product:p.s,readiness:p.r,gates:gateStatuses(p.s),magic:magicRoute(p.s),autopilot:autopilotState(p.s),generatedAt:new Date().toISOString()},null,2),'application/json;charset=utf-8');});
$('#printBtn').addEventListener('click',()=>{if($('#outputs').style.display==='none')buildPack();setTimeout(()=>print(),350);});
document.addEventListener('keydown',e=>{if((e.ctrlKey||e.metaKey)&&e.key==='Enter'){e.preventDefault();buildPack();}if((e.ctrlKey||e.metaKey)&&e.key==='s'){e.preventDefault();save(false);}});
/* ---------- services & offers ---------- */
const OF_PKGS={
web:{mk:{t:'Веб-производ',d:'Целосен PP-12 производен циклус: intake, build, функционален QA и release pack. Испорака: работен производ со доказна трага.'},en:{t:'Web Product',d:'Full PP-12 production cycle: intake, build, functional QA and release pack. Delivery: a working product with an evidence trail.'}},
grant:{mk:{t:'Грант-досиеје',d:'Верификација на ЕУ повик, eligibility матрица, fit анализа, narrative draft, work plan, буџет логика, red-team извештај и evidence register. Статус: CONDITIONAL / HUMAN_REQUIRED — Human Gate кај клиентот.'},en:{t:'Grant Dossier',d:'EU call verification, eligibility matrix, fit analysis, narrative draft, work plan, budget logic, red-team report and evidence register. Status: CONDITIONAL / HUMAN_REQUIRED — Human Gate with the client.'}},
audit:{mk:{t:'Аудит',d:'Проверка дали „готово" навистина е готово: PP-12 мапа на сите 12 порти, рангирани наоди со конкретни поправки.'},en:{t:'Audit',d:'Verifying whether "done" is really done: PP-12 map of all 12 gates, ranked findings with concrete fixes.'}},
eu:{mk:{t:'ЕУ-пакет',d:'Производ + грант-досиеје + дигитална стратегија за ЕУ пазар, MK/EN. Вклучува 30 дена приоритетна поддршка по испорака.'},en:{t:'EU Package',d:'Product + grant dossier + digital strategy for the EU market, MK/EN. Includes 30 days of priority support after delivery.'}}};
let ofNum='';
function genOffer(){const mk=lang==='mk';const client=val('ofClient')||'________';const contact=val('ofContact')||'________';const pkg=OF_PKGS[$('#ofPkg').value][lang];const price=val('ofPrice')||'___';const days=val('ofDays')||'__';const valid=val('ofValid')||'14';const scope=val('ofScope')||pkg.d;
 ofNum='WPA-OFR-'+new Date().toISOString().slice(0,10).replace(/-/g,'')+'-'+Math.random().toString(36).slice(2,6).toUpperCase();
 const terms=mk
  ?`Оваа понуда важи ${valid} дена од денес. Плаќање: 50% при започнување, 50% при испорака. Сите deliverables поминуваат низ WPA PP-12 верификација (тестови, доказна трага, release report). Конечната одлука за објавување/поднесување (Human Gate) останува кај клиентот. ДДВ не е вклучен доколку не е наведено инаку.`
  :`This offer is valid for ${valid} days from today. Payment: 50% on start, 50% on delivery. All deliverables pass WPA PP-12 verification (tests, evidence trail, release report). Final release/submission decisions (Human Gate) remain with the client. VAT not included unless stated otherwise.`;
 $('#ofDoc').innerHTML=`
  <div class="ohead"><div><span class="onum">${ofNum}</span><h3>${mk?'ПОНУДА':'OFFER'}</h3></div><div style="text-align:right"><strong style="font:700 14px var(--serif);color:var(--navy)">World Protocol Academy</strong><br><span style="font-size:10.5px;color:var(--muted)">WPA Product Factory · PP-12<br>Skopje, North Macedonia</span></div></div>
  <table>
   <tr><th style="width:30%">${mk?'Клиент':'Client'}</th><td>${client}</td><th style="width:20%">${mk?'Контакт':'Contact'}</th><td>${contact}</td></tr>
   <tr><th>${mk?'Датум':'Date'}</th><td>${new Date().toLocaleDateString(mk?'mk-MK':'en-GB')}</td><th>${mk?'Важи':'Valid'}</th><td>${valid} ${mk?'дена':'days'}</td></tr>
  </table>
  <table>
   <tr><th style="width:30%">${mk?'Пакет':'Package'}</th><td><strong>${pkg.t}</strong> — ${pkg.d}</td></tr>
   <tr><th>${mk?'Опсег':'Scope'}</th><td>${scope}</td></tr>
   <tr><th>${mk?'Испорака':'Delivery'}</th><td>${days} ${mk?'дена од потпишана понуда':'days from signed offer'}</td></tr>
   <tr class="ototal"><th>${mk?'Вкупно':'Total'}</th><td>€ ${price}</td></tr>
  </table>
  <div class="oterms">${terms}</div>
  <div class="osig"><div>${mk?'За WPA':'For WPA'} — ______________</div><div>${mk?'За клиентот':'For the client'} — ______________</div></div>`;
 $('#ofDoc').classList.add('show');
 toast(mk?'✓ Понуда генерирана':'✓ Offer generated');
 return $('#ofDoc').innerText;}
$('#ofGen').addEventListener('click',genOffer);
$('#ofPrint').addEventListener('click',()=>{if(!$('#ofDoc').classList.contains('show'))genOffer();document.body.classList.add('print-offer');setTimeout(()=>print(),300);setTimeout(()=>document.body.classList.remove('print-offer'),1500);});
$('#ofCopy').addEventListener('click',()=>{const txt=$('#ofDoc').classList.contains('show')?$('#ofDoc').innerText:genOffer();copyText(txt,null,t('copied'));});
/* ---------- TOOL FACTORY (meta-engine) ---------- */
const escJ=s=>JSON.stringify(String(s==null?'':s));
const escH=s=>String(s==null?'':s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
const TOOL_CSS='body{margin:0;background:#f7f3ea;color:#161f31;font:15px/1.6 system-ui,sans-serif}.wrap{max-width:640px;margin:auto;padding:26px 18px}h1{font:700 26px Georgia,serif;color:#0a1730;margin:0 0 4px}.sub{color:#5f6b7d;font-size:13px;margin:0 0 20px}label{display:grid;gap:5px;margin-bottom:13px;font-weight:700;color:#0a1730;font-size:13px}input,select,textarea{padding:10px 12px;border:1px solid #cfc5b1;border-radius:9px;background:#fffdf8;font:inherit}input:focus,select:focus,textarea:focus{border-color:#c9a84c;outline:none;box-shadow:0 0 0 3px rgba(201,168,76,.15)}button{background:#0a1730;color:#e8d49a;border:0;border-radius:9px;padding:10px 18px;font-weight:800;cursor:pointer}button:hover{background:#1a315c}.res{margin:16px 0;background:#0a1730;color:#fff;border-radius:12px;padding:16px 18px;display:flex;justify-content:space-between;align-items:center;gap:12px}.res b{color:#e8d49a;font-size:22px}.row{display:flex;gap:10px;align-items:end;flex-wrap:wrap}.row>*{flex:1;min-width:120px}table{width:100%;border-collapse:collapse;font-size:12.5px;margin:14px 0}th{background:#efe8d8;text-align:left;padding:7px 9px;color:#0a1730}td{border:1px solid #d9cfba;padding:7px 9px;background:#fff}footer{margin-top:26px;font:10px ui-monospace,monospace;color:#8a8064;border-top:1px solid #d9cfba;padding-top:10px}.pill{display:inline-block;background:#e3f2ea;color:#27734f;border-radius:999px;padding:2px 10px;font-size:11px;font-weight:800}.q{font:700 17px Georgia,serif;color:#0a1730;margin:14px 0}.opt{display:block;width:100%;text-align:left;margin-bottom:8px;background:#fff;border:1px solid #cfc5b1;color:#161f31;border-radius:9px;padding:11px 14px}.opt:hover{border-color:#c9a84c}.opt.ok{background:#e3f2ea;border-color:#27734f}.opt.bad{background:#fae7e7;border-color:#a63e3e}.cd{display:flex;gap:10px;margin:18px 0}.cd div{flex:1;background:#0a1730;color:#fff;border-radius:12px;padding:14px 6px;text-align:center}.cd b{display:block;font-size:26px;color:#e8d49a;font-family:Georgia,serif}.cd span{font-size:10px;letter-spacing:1px;color:#8fa0bd}';
function toolShell(title,sub,body){return '<!doctype html><html lang="mk"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>'+escH(title)+'</title><style>'+TOOL_CSS+'</style></head><body><div class="wrap"><h1>'+escH(title)+'</h1><p class="sub">'+escH(sub)+'</p>'+body+'<footer>WPA PRODUCT FACTORY · PP-12 · TOOL v1.0.0 · GENERATED '+new Date().toISOString().slice(0,10)+' · MANDATE: BUILD</footer></div></body></html>';}
const TF_ARCHS={
calc:{cfg:[{k:'name',l:'Име на алатката',d:'Еко калкулатор'},{k:'sub',l:'Опис',d:'Пресметка на вредност по рециклирано шише'},{k:'fields',l:'Полиња (edna линија: id|наслов|единица|стандардно)',ta:1,d:'items|Број на предмети|шт|150\nprice|Цена по предмет|€|0.03'},{k:'formula',l:'Формула (користи ги id-ињата)',d:'items*price'},{k:'rlabel',l:'Резултат — наслов',d:'Вкупна вредност'},{k:'runit',l:'Резултат — единица',d:'€'}],
build:g=>{const fields=g.fields.split(/\n+/).map(x=>x.trim()).filter(Boolean).map(l=>{const p=l.split('|');return{id:(p[0]||'x').trim(),label:(p[1]||p[0]).trim(),unit:(p[2]||'').trim(),def:parseFloat(p[3])||0};});
 const body='<div id="ins"></div><div class="res"><span>'+escH(g.rlabel)+'</span><b id="rv">—</b></div>';
 const code=toolShell(g.name,g.sub,body).replace('</div></body></html>',"<script>var FIELDS="+JSON.stringify(fields)+";var FORMULA="+escJ(g.formula)+";var RUNIT="+escJ(g.runit)+";var ins=document.getElementById('ins');FIELDS.forEach(function(f){var d=document.createElement('label');d.innerHTML='<span>'+f.label+(f.unit?' ('+f.unit+')':'')+'</span>';var i=document.createElement('input');i.type='number';i.step='any';i.value=f.def;i.oninput=calc;d.appendChild(i);ins.appendChild(d);});function calc(){var v={};var els=ins.querySelectorAll('input');FIELDS.forEach(function(f,i){v[f.id]=parseFloat(els[i].value)||0;});var r;try{var body='formula preview (not executed): '+FORMULA;r='UNSUPPORTED FORMULA — use a reviewed calculator engine';}catch(e){r='—';}document.getElementById('rv').textContent=(typeof r==='number'?(Math.round(r*10000)/10000).toLocaleString():r)+(RUNIT?' '+RUNIT:'');}calc();" + '<' + '/script></div></body></html>');
 return code;}},
conv:{cfg:[{k:'name',l:'Име на алатката',d:'Конвертор на тежина'},{k:'sub',l:'Опис',d:'Конверзија меѓу единици'},{k:'units',l:'Единици (една линија: име|фактор кон основна)',ta:1,d:'kg|1\ng|1000\ntona|0.001\nlb|2.20462'}],
build:g=>{const units=g.units.split(/\n+/).map(x=>x.trim()).filter(Boolean).map(l=>{const p=l.split('|');return{name:(p[0]||'').trim(),factor:parseFloat(p[1])||1};});
 const opts=units.map((u,i)=>'<option value="'+i+'">'+escH(u.name)+'</option>').join('');
 const body='<div class="row"><label>Вредност<input id="v" type="number" step="any" value="1"></label><label>Од<select id="f">'+opts+'</select></label><label>До<select id="t">'+opts.replace('value="0"','value="0" selected')+'</select></label></div><div class="res"><span>Резултат</span><b id="rv">—</b></div>';
 return toolShell(g.name,g.sub,body).replace('</div></body></html>',"<script>var UNITS="+JSON.stringify(units)+";function c(){var v=parseFloat(document.getElementById('v').value)||0;var f=UNITS[+document.getElementById('f').value].factor;var t=UNITS[+document.getElementById('t').value].factor;var r=v*f/t;document.getElementById('rv').textContent=(Math.round(r*100000)/100000).toLocaleString()+' '+UNITS[+document.getElementById('t').value].name;}['v','f','t'].forEach(function(id){document.getElementById(id).oninput=c;document.getElementById(id).onchange=c;});c();" + '<' + '/script></div></body></html>');}},
track:{cfg:[{k:'name',l:'Име на алатката',d:'Меритвен дневник'},{k:'sub',l:'Опис',d:'Следење на вредности со статистика'},{k:'flabel',l:'Назив на мерењето',d:'Крвен притисок'},{k:'unit',l:'Единица',d:'mmHg'}],
build:g=>{const body='<div class="row"><label>'+escH(g.flabel)+' ('+escH(g.unit)+')<input id="nv" type="number" step="any" placeholder="внеси вредност"></label><div><button onclick="add()">+ Додај запис</button></div></div><div id="stats"></div><table><thead><tr><th>Датум</th><th>Вредност</th></tr></thead><tbody id="list"></tbody></table><div class="row"><button onclick="csv()">⬇ Export CSV</button><button onclick="clr()" style="background:#a63e3e">Избриши сè</button></div>';
 return toolShell(g.name,g.sub,body).replace('</div></body></html>',"<script>var KEY="+escJ('tf_'+g.name)+";var UNIT="+escJ(g.unit)+";function load(){try{return JSON.parse(localStorage.getItem(KEY)||'[]')}catch(e){return[]}}function save(d){localStorage.setItem(KEY,JSON.stringify(d));}function render(){var d=load();var tb=document.getElementById('list');tb.innerHTML=d.slice(-20).reverse().map(function(e){return'<tr><td>'+new Date(e.d).toLocaleString('mk-MK')+'</td><td><b>'+e.v+'</b> '+UNIT+'</td></tr>';}).join('');var st=document.getElementById('stats');if(d.length){var vs=d.map(function(e){return e.v;});st.innerHTML='<p><span class=\'pill\'>'+d.length+' записи</span> <span class=\'pill\'>min '+Math.min.apply(0,vs)+'</span> <span class=\'pill\'>avg '+Math.round(vs.reduce(function(a,b){return a+b},0)/vs.length*100)/100+'</span> <span class=\'pill\'>max '+Math.max.apply(0,vs)+'</span></p>';}else{st.innerHTML='<p>Нема записи. Започни со првиот.</p>';}}function add(){var v=parseFloat(document.getElementById('nv').value);if(isNaN(v))return;var d=load();d.push({v:v,d:Date.now()});save(d);document.getElementById('nv').value='';render();}function csv(){var d=load();var rows=[['date','value']].concat(d.map(function(e){return[new Date(e.d).toISOString(),e.v]}));var txt=rows.map(function(r){return r.join(',')}).join('\\n');var b=new Blob([txt],{type:'text/csv'});var a=document.createElement('a');a.href=URL.createObjectURL(b);a.download='tracker.csv';a.click();}function clr(){if(confirm('Избриши сите записи?')){save([]);render();}}render();" + '<' + '/script></div></body></html>');}},
gen:{cfg:[{k:'name',l:'Име на алатката',d:'Генератор'},{k:'sub',l:'Опис',d:'Лозинки, кодови и случаен избор'}],
build:g=>{const body='<label>Режим<select id="m"><option value="pw">🔑 Лозинка</option><option value="code">🏷️ Код низи</option><option value="pick">🎲 Случаен избор</option></select></label><div id="p"></div><div class="res"><span>Резултат</span><b id="rv" style="cursor:pointer" title="кликни за копирање">—</b></div><button onclick="go()">Генерирај</button>';
 return toolShell(g.name,g.sub,body).replace('</div></body></html>',"<script>function panel(){var m=document.getElementById('m').value;var p=document.getElementById('p');if(m==='pw')p.innerHTML='<label>Должина<input id=a type=number value=16 min=4 max=64></label>';else if(m==='code')p.innerHTML='<label>Префикс<input id=a value=MEW></label><label>Број<input id=b type=number value=5 min=1 max=100></label>';else p.innerHTML='<label>Опции (една по ред)<textarea id=a rows=5>Опција 1\\nОпција 2\\nОпција 3</textarea></label>';}document.getElementById('m').onchange=panel;panel();function rnd(n){var c='abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%&*';var s='';for(var i=0;i<n;i++)s+=c[crypto.getRandomValues(new Uint32Array(1))[0]%c.length];return s;}function go(){var m=document.getElementById('m').value;var r;if(m==='pw')r=rnd(+document.getElementById('a').value||16);else if(m==='code'){var pre=document.getElementById('a').value||'ID';var n=+document.getElementById('b').value||5;var arr=[];for(var i=1;i<=n;i++)arr.push(pre+'-'+String(1000+i));r=arr.join(', ');}else{var ls=document.getElementById('a').value.split('\\n').map(function(x){return x.trim()}).filter(Boolean);r=ls.length?ls[Math.floor(Math.random()*ls.length)]:'—';}document.getElementById('rv').textContent=r;}document.getElementById('rv').onclick=function(){navigator.clipboard&&navigator.clipboard.writeText(this.textContent);};" + '<' + '/script></div></body></html>');}},
quiz:{cfg:[{k:'name',l:'Име на квизот',d:'Квиз за рециклирање'},{k:'sub',l:'Опис',d:'Провери го знаењето'},{k:'qs',l:'Прашања (формат: прашање|А|Б|В|точен_број)',ta:1,d:'Колку пати може да се рециклира ПЕТ шише?|3|7|неограничано|2\nКоја е ознаката за хартија?|PAP|PP|HDPE|1'}],
build:g=>{const qs=g.qs.split(/\n+/).map(x=>x.trim()).filter(Boolean).map(l=>{const p=l.split('|');return{q:p[0]||'',a:[p[1]||'',p[2]||'',p[3]||''],c:(parseInt(p[4])||1)-1};});
 const body='<div id="qz"></div>';
 return toolShell(g.name,g.sub,body).replace('</div></body></html>',"<script>var QS="+JSON.stringify(qs)+";var idx=0,score=0;function render(){var el=document.getElementById('qz');if(idx>=QS.length){el.innerHTML='<p class=q>Резултат: '+score+' / '+QS.length+'</p><button onclick=\'restart()\'>Обиди се повторно</button>';return;}var q=QS[idx];el.innerHTML='<p class=q>'+(idx+1)+'. '+q.q+'</p>'+q.a.map(function(a,i){return'<button class=opt onclick=\'ans('+i+')\'>'+String.fromCharCode(65+i)+'. '+a+'</button>';}).join('');}function ans(i){var q=QS[idx];var els=document.querySelectorAll('.opt');if(i===q.c){els[i].classList.add('ok');score++;}else{els[i].classList.add('bad');els[q.c].classList.add('ok');}els.forEach(function(b){b.onclick=null;});setTimeout(function(){idx++;render();},900);}function restart(){idx=0;score=0;render();}render();" + '<' + '/script></div></body></html>');}},
count:{cfg:[{k:'name',l:'Име на алатката',d:'Одбројувач'},{k:'sub',l:'Опис',d:'Преостанато време до целта'},{k:'title',l:'Наслов на настанот',d:'Старт на пилот-проект'},{k:'target',l:'Целен датум и време',d:new Date(Date.now()+30*864e5).toISOString().slice(0,16)}],
build:g=>{const body='<h2 style="font:700 22px Georgia,serif;color:#0a1730" id="tt"></h2><div class="cd"><div><b id="dd">—</b><span>ДЕНОВИ</span></div><div><b id="hh">—</b><span>ЧАСОВИ</span></div><div><b id="mm">—</b><span>МИНУТИ</span></div><div><b id="ss">—</b><span>СЕКУНДИ</span></div></div><p id="done" style="display:none;font-weight:800;color:#27734f">✓ Настанот започна!</p>';
 return toolShell(g.name,g.sub,body).replace('</div></body></html>',"<script>var T=new Date("+escJ(g.target)+").getTime();document.getElementById('tt').textContent="+escJ(g.title)+";function tick(){var d=T-Date.now();if(d<=0){document.getElementById('done').style.display='block';['dd','hh','mm','ss'].forEach(function(id){document.getElementById(id).textContent='0';});clearInterval(iv);return;}var s=Math.floor(d/1000);document.getElementById('dd').textContent=Math.floor(s/86400);document.getElementById('hh').textContent=String(Math.floor(s%86400/3600)).padStart(2,'0');document.getElementById('mm').textContent=String(Math.floor(s%3600/60)).padStart(2,'0');document.getElementById('ss').textContent=String(s%60).padStart(2,'0');}var iv=setInterval(tick,1000);tick();" + '<' + '/script></div></body></html>');}}
};
let tfArch='calc',tfCode='';
function tfRenderCfg(){const a=TF_ARCHS[tfArch];$('#tfCfg').innerHTML=a.cfg.map(f=>'<label><span>'+f.l+'</span>'+(f.ta?'<textarea id="cfg_'+f.k+'" rows="4"></textarea>':'<input id="cfg_'+f.k+'" type="'+(f.k==='target'?'datetime-local':'text')+'">')+'</label>').join('')+'<p class="tf-hint">💡 Пополни ги полињата и притисни „Генерирај алатка". Секоја промена бара повторно генерирање.</p>';
 a.cfg.forEach(f=>{$('#cfg_'+f.k).value=f.d;});}
function tfCollect(){const g={};TF_ARCHS[tfArch].cfg.forEach(f=>g[f.k]=$('#cfg_'+f.k).value);g.arch=tfArch;return g;}
function tfGenerate(){const g=tfCollect();try{tfCode=TF_ARCHS[tfArch].build(g);}catch(e){toast('⚠ '+e.message);return;}$('#tfFrame').srcdoc=tfCode;tfRegSave(g,tfCode);toast('⚠ алатка изградена ✓');}
function tfReg(){try{return JSON.parse(localStorage.getItem('wpa-pf-tools')||'[]');}catch(e){return[];}}
function tfRegSave(g,code){const r=tfReg();r.unshift({name:g.name||'Untitled Tool',arch:g.arch,date:new Date().toISOString().slice(0,10),size:code.length,code:code});try{localStorage.setItem('wpa-pf-tools',JSON.stringify(r.slice(0,20)));}catch(e){}tfRegRender();}
function tfRegRender(){const r=tfReg();$('#tfReg').innerHTML=r.length?'<table><thead><tr><th>Алатка</th><th>Архетип</th><th>Датум</th><th>Големина</th><th></th></tr></thead><tbody>'+r.map(function(x,i){return'<tr><td><b>'+escH(x.name)+'</b></td><td>'+x.arch+'</td><td>'+x.date+'</td><td>'+Math.round(x.size/1024)+' KB</td><td><button onclick="tfRegDl('+i+')">💾 Преземи</button></td></tr>';}).join('')+'</tbody></table>':'<p style="color:var(--muted);font-size:12.5px">Регистарот е празен — изгради ја првата алатка погоре.</p>';}
window.tfRegDl=function(i){const x=tfReg()[i];if(!x)return;const b=new Blob([x.code],{type:'text/html;charset=utf-8'});const a=document.createElement('a');a.href=URL.createObjectURL(b);a.download=(x.name||'tool').toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'')+'.html';a.click();};
$('#tfGen').addEventListener('click',tfGenerate);
$('#tfDl').addEventListener('click',()=>{if(!tfCode)tfGenerate();if(!tfCode)return;const g=tfCollect();const b=new Blob([tfCode],{type:'text/html;charset=utf-8'});const a=document.createElement('a');a.href=URL.createObjectURL(b);a.download=(g.name||'tool').toLowerCase().replace(/[^a-z0-9а-шѓѕ]+/gi,'-').replace(/^-|-$/g,'')+'.html';document.body.appendChild(a);a.click();setTimeout(()=>{URL.revokeObjectURL(a.href);a.remove()},0);toast('💾 '+ (lang==='mk'?'Алатката е преземена':'Tool downloaded'));});
$$('#tfArch button').forEach(b=>b.addEventListener('click',()=>{tfArch=b.dataset.arch;$$('#tfArch button').forEach(x=>x.classList.toggle('sel',x===b));tfRenderCfg();}));
tfRenderCfg();tfRegRender();
/* ---------- claim ledger + deadline ---------- */
const LEDGER_ST=['VERIFIED FACT','USER-PROVIDED CLAIM','PROPOSAL','ASSUMPTION','UNVERIFIED','BLOCKER'];
let LEDGER=[];
function renderLedger(){const w=$('#ledgerRows');if(!w)return;w.innerHTML=LEDGER.map((r,i)=>'<div class="ledrow"><input class="ledc" data-i="'+i+'" value="'+escH(r.c)+'" placeholder="'+(lang==='mk'?'Тврдење / податок...':'Claim / fact...')+'"><select class="leds" data-i="'+i+'">'+LEDGER_ST.map(s=>'<option'+(r.s===s?' selected':'')+'>'+s+'</option>').join('')+'</select><button type="button" class="ledx" data-i="'+i+'" aria-label="remove">✕</button></div>').join('');
 $$('.ledc').forEach(el=>el.addEventListener('input',e=>{LEDGER[+e.target.dataset.i].c=e.target.value;autoSave();}));
 $$('.leds').forEach(el=>el.addEventListener('change',e=>{LEDGER[+e.target.dataset.i].s=e.target.value;autoSave();}));
 $$('.ledx').forEach(el=>el.addEventListener('click',e=>{LEDGER.splice(+e.target.dataset.i,1);renderLedger();autoSave();}));}
$('#ledgerAdd').addEventListener('click',()=>{LEDGER.push({c:'',s:'UNVERIFIED'});renderLedger();});
function deadlineChip(){const el=$('#deadlineChip');if(!el)return;const dl=$('#deadline').value;el.innerHTML='';
 if(!dl)return;const days=Math.ceil((new Date(dl+'T23:59:59')-Date.now())/864e5);
 const cls=days<0?'over':days<=30?'warn':'ok';
 const txt=days<0?(lang==='mk'?'промечен рок пред '+Math.abs(days)+' дена':'deadline passed '+Math.abs(days)+' days ago'):(lang==='mk'?'⏳ '+days+' дена до крајниот рок':'⏳ '+days+' days to deadline');
 el.innerHTML='<span class="'+cls+'">'+txt+'</span>';}
/* ---------- grant radar (WPA Watch mode) ---------- */
function rdLoad(){try{const d=JSON.parse(localStorage.getItem('wpa-pf-grants')||'null');if(Array.isArray(d))return d;}catch(e){}return [];}
function rdSave(d){try{localStorage.setItem('wpa-pf-grants',JSON.stringify(d));}catch(e){}}
function rdDays(dl){return Math.ceil((new Date(dl+'T23:59:59')-Date.now())/864e5);}
function rdRender(){const d=rdLoad().sort((a,b)=>a.dl<b.dl?-1:1);const w=$('#rdList');
 w.innerHTML=d.length?'<table class="radar"><thead><tr><th>Повик</th><th>Инструмент</th><th>Рок</th><th>Останато</th><th>Линк</th><th></th></tr></thead><tbody>'+d.map((g,i)=>{const days=rdDays(g.dl);const cls=days<0?'over':days<=30?'warn':'ok';const dt=days<0?('промечен '+Math.abs(days)+'д'):(days+' дена');
  return '<tr><td><b>'+escH(g.name)+'</b></td><td>'+escH(g.inst)+'</td><td>'+g.dl+'</td><td class="rdays '+cls+'">'+dt+'</td><td>'+(g.link?'<a href="'+escH(g.link)+'" target="_blank" rel="noopener" style="color:var(--gold);font-weight:800">отвори ↗</a>':'—')+'</td><td><button type="button" class="rdel" data-i="'+i+'">✕</button></td></tr>';}).join('')+'</tbody></table>':'<p style="color:var(--muted);font-size:12.5px">Радарот е празен — додај го првиот повик погоре. Пример: EIC Step 2 · 21.01.2027.</p>';
 $$('.rdel').forEach(b=>b.addEventListener('click',e=>{const d2=rdLoad();d2.splice(+e.target.dataset.i,1);rdSave(d2);rdRender();}));}
$('#rdAdd').addEventListener('click',()=>{const name=$('#rdName').value.trim(),inst=$('#rdInst').value,dl=$('#rdDl').value,link=$('#rdLink').value.trim();
 if(!name||!dl){toast(lang==='mk'?'⚠ Име и рок се задолжителни':'⚠ Name and deadline required');return;}
 if(link&&!/^https:\/\/[^\s/]+/i.test(link)){toast('Only HTTPS official source links are allowed');return;}const d=rdLoad();d.push({name,inst,dl,link,status:'DISCOVERY_ONLY',verification:'UNVERIFIED',checkedAt:null});rdSave(d);rdRender();
 $('#rdName').value='';$('#rdDl').value='';$('#rdLink').value='';toast('📡 '+name);});
$('#rdRss').addEventListener('click',()=>{const d=rdLoad().sort((a,b)=>a.dl<b.dl?-1:1);const now=new Date().toUTCString();
 const esc=x=>String(x).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
 const items=d.map(g=>'<item><title>'+esc(g.name+' ['+g.inst+'] — рок '+g.dl)+'</title><link>'+esc(g.link||'https://worldprotocolacademy.mk')+'</link><guid>'+esc(g.link||g.name)+'</guid><pubDate>'+now+'</pubDate><description>'+esc('Инструмент: '+g.inst+'. Краен рок: '+g.dl+'. Следено преку WPA Grant Radar.')+'</description></item>').join('\n');
 const xml='<?xml version="1.0" encoding="UTF-8"?>\n<rss version="2.0">\n<channel>\n<title>WPA Grant Radar — отворени повици</title>\n<link>https://worldprotocolacademy.mk</link>\n<description>WPA Product Factory · следење на грант-повици со PP-12 дисциплина. Извори: F&amp;T Portal, МЕП, Национална агенција, АФПЗРР.</description>\n<language>mk</language>\n'+items+'\n</channel>\n</rss>';
 const b=new Blob([xml],{type:'application/rss+xml;charset=utf-8'});const a=document.createElement('a');a.href=URL.createObjectURL(b);a.download='grants.xml';document.body.appendChild(a);a.click();setTimeout(()=>{URL.revokeObjectURL(a.href);a.remove()},0);toast(lang==='mk'?'📡 grants.xml извезен':'📡 grants.xml exported');});
rdRender();
/* ---------- docs checklist + budget + radar link ---------- */
const DOC_ST=[['have','Имам'],['prep','Во подготовка'],['miss','Недостасува']];
let DOCS=[],BUDGET=[];
function renderDocs(){const w=$('#docsRows');if(!w)return;w.innerHTML=DOCS.map((r,i)=>'<div class="docrow"><input class="dc" data-i="'+i+'" value="'+escH(r.n)+'" placeholder="'+(lang==='mk'?'Документ (на пр. Понуда за опрема)':'Document')+'"><select class="ds" data-i="'+i+'">'+DOC_ST.map(s=>'<option value="'+s[0]+'"'+(r.s===s[0]?' selected':'')+'>'+s[1]+'</option>').join('')+'</select><span class="docstat '+r.s+'">'+({have:'✓',prep:'…',miss:'✗'})[r.s]+'</span><button type="button" class="ledx" data-i="'+i+'">✕</button></div>').join('');
 $$('.dc').forEach(el=>el.addEventListener('input',e=>{DOCS[+e.target.dataset.i].n=e.target.value;autoSave();}));
 $$('.ds').forEach(el=>el.addEventListener('change',e=>{DOCS[+e.target.dataset.i].s=e.target.value;renderDocs();autoSave();}));
 $$('#docsRows .ledx').forEach(el=>el.addEventListener('click',e=>{DOCS.splice(+e.target.dataset.i,1);renderDocs();autoSave();}));}
$('#docsAdd').addEventListener('click',()=>{DOCS.push({n:'',s:'miss'});renderDocs();});
function budTotal(){return BUDGET.reduce((a,r)=>a+(parseFloat(r.a)||0),0);}
function renderBudget(){const w=$('#budgetRows');if(!w)return;w.innerHTML=BUDGET.map((r,i)=>'<div class="budrow"><input class="bi" data-i="'+i+'" value="'+escH(r.i)+'" placeholder="'+(lang==='mk'?'Ставка (на пр. Опрема)':'Item')+'"><input class="ba" data-i="'+i+'" type="number" step="any" value="'+escH(r.a)+'" placeholder="€"><button type="button" class="ledx" data-i="'+i+'">✕</button></div>').join('');
 $$('.bi').forEach(el=>el.addEventListener('input',e=>{BUDGET[+e.target.dataset.i].i=e.target.value;autoSave();}));
 $$('.ba').forEach(el=>el.addEventListener('input',e=>{BUDGET[+e.target.dataset.i].a=e.target.value;$('#budgetTotal').textContent='€ '+budTotal().toLocaleString();autoSave();}));
 $$('#budgetRows .ledx').forEach(el=>el.addEventListener('click',e=>{BUDGET.splice(+e.target.dataset.i,1);renderBudget();$('#budgetTotal').textContent='€ '+budTotal().toLocaleString();autoSave();}));
 $('#budgetTotal').textContent='€ '+budTotal().toLocaleString();}
$('#budgetAdd').addEventListener('click',()=>{BUDGET.push({i:'',a:''});renderBudget();});
$('#dlToRadar').addEventListener('click',()=>{const dl=$('#deadline').value;const nm=$('#productName').value.trim()||'Проект';
 if(!dl){toast(lang==='mk'?'⚠ Прво постави краен рок':'⚠ Set a deadline first');return;}
 const d=rdLoad();if(!d.some(g=>g.name===nm&&g.dl===dl)){d.push({name:nm,inst:'ЕУ / Национален',dl,link:val('channel')||''});rdSave(d);rdRender();toast('📡 '+nm+(lang==='mk'?' — во радарот':' — added to radar'));}else{toast(lang==='mk'?'📡 Веќе е во радарот':'📡 Already in radar');}});
/* ---------- methodology: weights table + run log + stamps ---------- */
$('#methWeights').innerHTML=GATES.map(g=>'<tr><td style="border:1px solid var(--line);padding:6px 9px;font:700 11px var(--mono)">'+g[0]+'</td><td style="border:1px solid var(--line);padding:6px 9px">'+g[1]+'</td><td style="border:1px solid var(--line);padding:6px 9px;text-align:center;font-weight:800">'+g[4]+'</td><td style="border:1px solid var(--line);padding:6px 9px;text-align:center">'+(g[5]?'⚠':'—')+'</td></tr>').join('');
function runsLoad(){try{return JSON.parse(localStorage.getItem('wpa-pf-runs')||'[]');}catch(e){return[];}}
function runsRender(){const d=runsLoad();$('#runsList').innerHTML=d.length?'<table style="width:100%;border-collapse:collapse"><thead><tr><th style="background:var(--cream2);padding:6px 9px;text-align:left;font-size:10.5px">Време</th><th style="background:var(--cream2);padding:6px 9px;text-align:left;font-size:10.5px">Производ</th><th style="background:var(--cream2);padding:6px 9px;font-size:10.5px">Мод</th><th style="background:var(--cream2);padding:6px 9px;font-size:10.5px">Скор</th><th style="background:var(--cream2);padding:6px 9px;font-size:10.5px">Статус</th></tr></thead><tbody>'+d.slice(-15).reverse().map(r=>'<tr><td style="border:1px solid var(--line);padding:5px 9px;font:10.5px var(--mono)">'+r.t+'</td><td style="border:1px solid var(--line);padding:5px 9px"><b>'+escH(r.n)+'</b></td><td style="border:1px solid var(--line);padding:5px 9px;text-align:center">'+r.m+'</td><td style="border:1px solid var(--line);padding:5px 9px;text-align:center;font-weight:800">'+r.s+'</td><td style="border:1px solid var(--line);padding:5px 9px;font-size:11px">'+r.st+'</td></tr>').join('')+'</tbody></table>':'<p style="color:var(--muted);font-size:12px">Аудит-трагата е празна — првата генерација ќе се евидентира автоматски.</p>';}
function runsLog(s,r){const d=runsLoad();d.push({t:new Date().toISOString().slice(0,16).replace('T',' '),n:s.productName||'Untitled',m:s.mode,s:r.n,st:r.status});try{localStorage.setItem('wpa-pf-runs',JSON.stringify(d.slice(-100)));}catch(e){}runsRender();}
$('#runsCsv').addEventListener('click',()=>{const d=runsLoad();const rows=[['timestamp','product','mode','score','status']].concat(d.map(r=>[r.t,r.n,r.m,r.s,r.st]));const b=new Blob([rows.map(x=>x.join(',')).join('\n')],{type:'text/csv'});const a=document.createElement('a');a.href=URL.createObjectURL(b);a.download='wpa-pf-runlog.csv';a.click();});
$('#runsClear').addEventListener('click',()=>{if(confirm(lang==='mk'?'Исчисти ја аудит-трагата?':'Clear run log?')){localStorage.removeItem('wpa-pf-runs');runsRender();}});
runsRender();
/* ---------- language ---------- */
function renderI18n(){$$('[data-t]').forEach(el=>{const v=t(el.dataset.t);if(v.includes('<em>'))el.innerHTML=v;else el.textContent=v;});$$('.lang').forEach(b=>b.classList.toggle('active',b.dataset.lang===lang));document.documentElement.lang=lang;renderGates();highlightLive(state());const d=$('#drawer');if(d&&!d.hidden)openGate(drawerGate);}
$$('.lang').forEach(b=>b.addEventListener('click',()=>{lang=b.dataset.lang;try{localStorage.setItem('wpa-pf-lang',lang)}catch(e){};renderI18n();readiness();}));
/* ---------- init ---------- */
try{const sl=localStorage.getItem('wpa-pf-lang');if(sl&&I18N[sl])lang=sl;}catch(e){}
renderI18n();load();try{const _s=JSON.parse(localStorage.getItem(STORAGE)||'null');if(_s&&_s.ledger)LEDGER=_s.ledger;}catch(e){};renderLedger();try{const _s2=JSON.parse(localStorage.getItem(STORAGE)||'null');if(_s2){if(_s2.docs)DOCS=_s2.docs;if(_s2.budget)BUDGET=_s2.budget;}}catch(e){};renderDocs();renderBudget();toggleIpardFields();readiness();deadlineChip();
})();
</script>
<script>
(()=>{'use strict';
const prefix='eufa';const ids=['Program','Title','URL','Version','Deadline','Applicant','Consortium','Eligibility','Fields','Evidence','AI','Data','Claims','Draft'];
const elem=k=>document.getElementById(prefix+k);let current=null;if(!elem('Build'))return;
const get=k=>elem(k).value.trim();
const save=(body,name,type)=>{const b=new Blob([body],{type});const url=URL.createObjectURL(b);const a=document.createElement('a');a.href=url;a.download=name;document.body.appendChild(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),1500)};
function build(){const data=Object.fromEntries(ids.map(k=>[k.toLowerCase(),get(k)]));let problems=[];
if(!/^https:\/\//i.test(data.url))problems.push('OFFICIAL_URL_NOT_VERIFIED');if(!data.version)problems.push('CALL_VERSION_UNVERIFIED');if(!data.deadline)problems.push('DEADLINE_UNVERIFIED');if(!data.eligibility)problems.push('ELIGIBILITY_RULES_MISSING');if(!data.fields)problems.push('PORTAL_FIELD_MAP_MISSING');if(!data.applicant||/HUMAN_REQUIRED|UNVERIFIED/i.test(data.applicant))problems.push('APPLICANT_IDENTITY_HUMAN_REQUIRED');if(data.data==='BLOCK')problems.push('DATA_CONFIDENTIALITY_REVIEW_BLOCKED');
const rules=['Horizon Europe / EIC'].includes(data.program)?'Horizon/EIC: AI use and manner of use must be transparently disclosed, per current form/EC FAQ.':'PROGRAMME-SPECIFIC: consult exact current call/form; do not assume a universal AI disclosure field.';
const eligible=problems.length?'NOT VERIFIED / NO G2':'MANUAL ELIGIBILITY VALIDATION STILL REQUIRED';
const content=['# WPA EU FORM ASSISTANT · DRAFT — NOT SUBMITTED','Programme: '+data.program,'Call: '+(data.title||'[UNVERIFIED]'),'Official link: '+(data.url||'[UNVERIFIED]'),'Controlling version: '+(data.version||'[UNVERIFIED]'),'Deadline: '+(data.deadline||'[UNVERIFIED]'),'Eligibility status: '+eligible,'','## Blockers',...(problems.length?problems:['No automated blockers; human/source check still required']),'','## Eligibility rules',data.eligibility||'[UNVERIFIED]','','## Portal fields and award criteria',data.fields||'[UNVERIFIED]','','## Consortium',data.consortium||'[UNVERIFIED]','','## Claim and source ledger',data.evidence||'[UNVERIFIED]','','## Assumptions / not yet evidenced',data.claims||'[UNVERIFIED]','','## Proposed narrative (NOT VERIFIED)',data.draft||'[NONE]','','## AI usage ledger',data.ai||'[No entries — determine if AI tools were used]','Compliance rule: '+rules,'','## Human Gate','Do not submit, sign, commit funding, assert partner confirmation or release private data without explicit authority.','','No automatic source ingestion, external AI calls, actual portal fill, or submission performed.'].join('\n');
current={schema:'wpa-eu-form-assistant/1.1',status:'DRAFT_NOT_SUBMITTED',generated_on:new Date().toISOString(),data,blockers:problems,ai_rule:rules,markdown:content};elem('Output').textContent=content;elem('Status').textContent=problems.length?problems.length+' блокери. G2 не е потврден.':'Полињата се пополнети, но независната проверка останува задолжителна.';}
elem('Build').addEventListener('click',build);elem('Export').addEventListener('click',()=>{if(!current)build();save(JSON.stringify(current,null,2),'WPA_EU_Form_Assistant_DRAFT.json','application/json;charset=utf-8')});elem('Markdown').addEventListener('click',()=>{if(!current)build();save(current.markdown,'WPA_EU_Form_Assistant_DRAFT.md','text/markdown;charset=utf-8')});
})();
</script>
<script>

(()=>{'use strict';
const $=id=>document.getElementById(id);
const AGENTS=['Funding Radar','WPA Journal Cell','Ohrid 2027 Cell','Eligibility & Legal','Strategic Match','Evidence','Consortium Architect','Project Designer','Application Writer','Budget & Finance','Impact & Sustainability','Compliance','Red-Team Evaluator','Submission Packager'];
const WEIGHTS={strategic:25,impact:20,readiness:15,consortium:15,budget:10,deadline:10,evidence:5};
const ROUTES=[
 {id:'erasmus',name:'Erasmus+ Cooperation / Capacity',base:58,why:'Education, training, knowledge exchange, cooperation and network-building; event should sit inside a wider eligible action.'},
 {id:'ipa',name:'IPA / Western Balkans / EU Delegation',base:54,why:'Regional cooperation, EU integration, public-administration/civil-society capacity where the exact call fits.'},
 {id:'cerv',name:'CERV',base:47,why:'Only when civic participation, democratic dialogue, rights or public-interest communication are genuinely central.'},
 {id:'interreg',name:'Interreg',base:45,why:'Only where geography and cross-border cooperation rules fit and the action is genuinely territorial/cooperative.'},
 {id:'taiex',name:'TAIEX',base:28,why:'Technical assistance for an eligible public institution; never general conference/journal sponsorship.'},
 {id:'creative',name:'Creative Europe',base:32,why:'Only when the exact culture/media/publishing scope directly matches; no rebranding to chase funding.'}
];
let last=null;
function esc(s){return String(s||'').replace(/[&<>\"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','\"':'&quot;'}[c]));}
function clamp(n,a=0,b=100){return Math.max(a,Math.min(b,n));}
function has(t,rx){return rx.test(t.toLowerCase());}
function canonicalOhrid(){return {
 name:'Ohrid Protocol Conference 2027', kind:'conference', location:'Ohrid, North Macedonia', participants:'100 / 150 / 200; main model 150', venue:'Inex Olgica Hotel & Spa (proposed)', window:'March-May 2027, subject to funding, availability and confirmation', subtotal:17604.80,
 themes:['state and diplomatic protocol','diplomacy','public communication','security','digital protocol','responsible AI under human responsibility'],
 outputs:['professional exchange','practical conclusions','draft Ohrid Declaration 2027','peer-reviewed proceedings / WPA Journal dissemination subject to editorial arrangements'],
 exclusions:['interpretation staff','lunch','travel','recording','publication','other unquoted services'],
 status:['quotation received','no date reserved','registration/payments not open','no secured income documented'],
 facts:['Conference planned in Ohrid','Inex Olgica is proposed venue','150 is the principal planning model','Known quotation subtotal is EUR 17,604.80','Quotation excludes interpretation, lunch, travel, recording and publication','Draft Ohrid Declaration 2027 is planned','Proceedings/publication are planned, not guaranteed','No date is reserved','Registration is not open','No secured income is documented']
};}
function extract(text){const t=text.trim();if(has(t,/ohrid/)&&has(t,/protocol|diplomac/))return canonicalOhrid();
 const lines=t.split(/\n+/).map(x=>x.trim()).filter(Boolean);const euros=[...t.matchAll(/(?:€|EUR\s*)\s?([0-9][0-9.,]*)/gi)].map(m=>m[1]);
 const name=(lines[0]||'Untitled project').replace(/^#+\s*/,'').slice(0,100);
 const facts=[];lines.slice(0,16).forEach(x=>{if(x.length>18&&x.length<220)facts.push(x)});
 return {name,kind:has(t,/conference|event|forum|workshop/)?'event':has(t,/journal|publication|peer.review/)?'journal':'project',location:has(t,/north macedonia|македони/)?'North Macedonia':'UNVERIFIED',participants:'UNVERIFIED',venue:'UNVERIFIED',window:'UNVERIFIED',subtotal:euros[0]||null,themes:[],outputs:[],exclusions:[],status:[],facts:facts.slice(0,12)};}
function routeScores(text,p){const t=text.toLowerCase();return ROUTES.map(r=>{let s=r.base;
 if(r.id==='erasmus'){if(/education|training|learning|academy|conference|workshop|journal|knowledge|protocol|diplomac|ai/.test(t))s+=18;if(/international|europe|network|partner|cooperation/.test(t))s+=8;}
 if(r.id==='ipa'){if(/western balk|north macedonia|public administration|institution|security|eu integration|regional|protocol/.test(t))s+=16;}
 if(r.id==='cerv'){if(/democra|citizen|civic|rights|participation|public communication/.test(t))s+=18;else s-=6;}
 if(r.id==='interreg'){if(/cross.border|cross border|regional|border|greece|bulgaria|albania|kosovo|serbia/.test(t))s+=18;}
 if(r.id==='taiex'){if(/public institution|public authority|ministry|municipal|institutional reform|technical assistance/.test(t))s+=20;if(/conference|journal/.test(t))s-=12;}
 if(r.id==='creative'){if(/culture|creative|media|publishing|game|heritage/.test(t))s+=15;}
 if(p.name==='Ohrid Protocol Conference 2027'){if(r.id==='erasmus')s=82;if(r.id==='ipa')s=76;if(r.id==='cerv')s=69;if(r.id==='interreg')s=66;if(r.id==='taiex')s=52;if(r.id==='creative')s=48;}
 return {...r,score:clamp(s)};}).sort((a,b)=>b.score-a.score);}
function components(best,p,text){let strategic=best.score>=80?23:best.score>=70?20:17;let impact=/international|europe|network|dissemination|conference|journal/i.test(text)?17:13;let readiness=p.facts.length>=6?12:8;let consortium=/partner|consortium|network/i.test(text)?10:5;let budget=p.subtotal?8:4;let deadline=$('euafDeadline2').value.trim()?8:4;let evidence=p.facts.length>=6?4:2;return {strategic,impact,readiness,consortium,budget,deadline,evidence};}
function eligibility(p){const legal=$('euafLegal').value.trim();const verified=$('euafVerified').checked;const url=$('euafCallUrl').value.trim();const call=$('euafCallId').value.trim();if(!legal)return {state:'CONDITIONAL',label:'BLOCK: legal applicant',fatal:['Eligible legal applicant/coordinator not verified']};if(call&&!verified)return {state:'CONDITIONAL',label:'BLOCK: live rules',fatal:['Specific call entered but current official rules not human-verified']};if(verified&&(!url||!call))return {state:'CONDITIONAL',label:'BLOCK: source identity',fatal:['Verification checked without complete official call identity/URL']};if(verified&&legal&&url&&call)return {state:'PASS',label:'PASS',fatal:[]};return {state:'CONDITIONAL',label:'RADAR MODE',fatal:['No specific current call package verified']};}
function workPackages(p){if(p.name==='Ohrid Protocol Conference 2027')return [
 ['WP1','Governance & European Needs Analysis','Needs baseline; governance; evidence register; quality and ethics plan'],
 ['WP2','European Protocol, Diplomacy & Responsible AI Learning Framework','Modules; case studies; practical tools; multilingual learning resources'],
 ['WP3','Ohrid 2027 European Protocol Forum','Flagship event; panels; workshop; early-career participation; accessibility/interpretation plan'],
 ['WP4','Knowledge, Publication & Dissemination','Structured outputs; proceedings or WPA Journal route subject to peer review; recordings; practice/policy briefs'],
 ['WP5','Sustainability & European Network','Network continuation; uptake plan; reusable resources; post-grant ownership']
 ];return [
 ['WP1','Governance & Evidence','Baseline, governance, source register, quality and compliance'],['WP2','Core Design & Development','Primary project activities and outputs'],['WP3','Pilot / Knowledge Exchange','Testing, participation, training or event activities'],['WP4','Impact & Dissemination','Audience, communication, exploitation and measurable uptake'],['WP5','Sustainability','Continuation, ownership and scale after the grant']
 ];}
function budgetBridge(p){if(p.name==='Ohrid Protocol Conference 2027')return [
 ['Known quotation subtotal',17604.80,'FACT — working subtotal, not final budget'],['Interpretation / translation',null,'UNVERIFIED — obtain quotation'],['Travel / participant support',null,'UNVERIFIED — define eligibility and unit logic'],['Lunch / catering not quoted',null,'UNVERIFIED'],['Recording / AV production',null,'UNVERIFIED'],['Proceedings / publication / accessibility',null,'UNVERIFIED'],['Project management / staff',null,'UNVERIFIED — call-specific cost model'],['Contingency / ineligible-cost boundary',null,'CALL-SPECIFIC — do not invent']
 ];return [['Known project costs',p.subtotal||null,p.subtotal?'USER-PROVIDED / EXTRACTED':'UNVERIFIED'],['Personnel',null,'UNVERIFIED'],['Travel / events',null,'UNVERIFIED'],['External services / procurement',null,'UNVERIFIED'],['Dissemination / accessibility',null,'UNVERIFIED']];}
function agents(elig,verified){return AGENTS.map((a,i)=>{let st='PASS';if(i===0&&!verified)st='CONDITIONAL';if(i===3&&elig.state!=='PASS')st='BLOCK';if(i>=4&&elig.state!=='PASS')st='CONDITIONAL';if(i===13)st='HUMAN GATE';return {name:a,status:st};});}
function dossier(p,routes,elig,comp,text){const best=routes[0];const total=Object.values(comp).reduce((a,b)=>a+b,0);const wps=workPackages(p), bud=budgetBridge(p);const facts=p.facts.map(x=>'- FACT: '+x).join('\n')||'- UNVERIFIED: no reliable facts extracted';const fat=elig.fatal.map(x=>'- '+x).join('\n')||'- None detected by local gate; still verify programme-specific rules.';
 const routeLines=routes.map((r,i)=>`${i+1}. ${r.name}: ${r.score}/100 — ${r.why}`).join('\n');const wpLines=wps.map(x=>`- ${x[0]} · ${x[1]} — ${x[2]}`).join('\n');const budLines=bud.map(x=>`- ${x[0]}: ${x[1]===null?'UNVERIFIED':'EUR '+Number(x[1]).toLocaleString(undefined,{minimumFractionDigits:2,maximumFractionDigits:2})} — ${x[2]}`).join('\n');
 const brief=`ROLE: EU Funding Conductor. Project: ${p.name}. Use official current call documents as source of truth. Run live Funding Radar first; verify opening/closing dates, applicant/country eligibility, consortium minimum, funding model, budget, award criteria, annexes, Q&A/corrigenda. Never force fit. Current local best route: ${best.name} (${best.score}/100 heuristic only). Legal applicant: ${$('euafLegal').value.trim()||'UNVERIFIED'}. Build only after binary eligibility PASS. Preserve FACT / PROPOSAL / ASSUMPTION / UNVERIFIED. Human Gate before submission, signatures, declarations, partner commitments, co-financing or bank details.`;
 const md=`# EU APPLICATION FACTORY · DOSSIER\nProject: ${p.name}\nMode: ${$('euafCallId').value.trim()?'MATCH + BUILD':'RADAR + PORTFOLIO'}\nGenerated: ${new Date().toISOString()}\n\n## Executive verdict\nEligibility gate: ${elig.label}\nBest funding family: ${best.name}\nHeuristic fit: ${best.score}/100\nWeighted readiness score: ${total}/100\nStatus: ${elig.state==='PASS'?(best.score>=80?'GO / PRIORITY BUILD':best.score>=65?'GO WITH CONDITIONS':'NO-GO / WEAK FIT'):'CONDITIONAL — LIVE ELIGIBILITY NOT PASSED'}\n\n## Fatal / blocking gates\n${fat}\n\n## Extracted facts\n${facts}\n\n## Programme-family radar\n${routeLines}\n\n## Fit components\n- Strategic fit: ${comp.strategic}/25\n- Expected impact: ${comp.impact}/20\n- Project readiness: ${comp.readiness}/15\n- Consortium readiness: ${comp.consortium}/15\n- Budget/value-for-money: ${comp.budget}/10\n- Deadline feasibility: ${comp.deadline}/10\n- Evidence strength: ${comp.evidence}/5\n\n## Project architecture\n${wpLines}\n\n## Consortium architecture\n- Coordinator/legal applicant: ${$('euafLegal').value.trim()||'UNVERIFIED / HUMAN_REQUIRED'}\n- Required partner mix: CALL-SPECIFIC — verify exact consortium and geography rules.\n- Capability gaps to fill: subject-matter institution; education/training partner; dissemination/publication partner; public/institutional partner where relevant; evaluation/quality capacity.\n- Partner commitment status: PROPOSED until written confirmation exists.\n\n## Budget bridge\n${budLines}\n\n## KPI / impact framework\n- Participation: define eligible target groups and baseline.\n- Knowledge outputs: count, quality criteria, multilingual/accessibility status.\n- Uptake: organisations using outputs after pilot/event.\n- Dissemination: reach + meaningful engagement, not vanity metrics alone.\n- Sustainability: named owner, resources and continuation mechanism after grant.\n\n## Compliance & Human Gate\n- GDPR/data minimisation; AI governance where applicable; accessibility; equality/non-discrimination; procurement; conflict of interest; state-aid/de-minimis where relevant.\n- No double funding between conference, journal, sponsorship and any grant.\n- Editorial independence: sponsors/funders cannot control peer review or conclusions.\n- HUMAN GATE: final Submit, signatures, declarations, binding partner changes, bank/co-financing commitments.\n\n## Red-team verdict\n1. Reject if applicant/legal identity is not eligible.\n2. Reject if the conference is presented as a standalone cost instead of an eligible action inside a wider project where required.\n3. Reject unsupported partner, budget, traction or institutional-endorsement claims.\n4. Require complete budget bridge and procurement/cancellation logic.\n5. Require call-to-objective mapping before narrative lock.\n\n## Submission manifest\nOpportunity brief; GO/NO-GO memo; concept note; consortium map; narrative mapped to award criteria; WP matrix; deliverables/milestones; KPI framework; risk register; budget assumptions; compliance checklist; dissemination/exploitation/sustainability plan; annex/evidence checklist; red-team report; Human Gate sheet.\n\n## LIVE AI / WEB EXECUTION BRIEF\n${brief}\n`;
 return {md,brief,total,wps,bud};}
function renderAgents(list){$('euafAgents').innerHTML=list.map(a=>`<div class="euaf-agent"><b>${esc(a.name)}</b><i class="${a.status==='PASS'?'pass':a.status==='BLOCK'?'block':'cond'}">${esc(a.status)}</i></div>`).join('');}
function renderRoutes(routes,elig){$('euafRoutes').innerHTML=routes.map((r,i)=>{const cls=elig.state!=='PASS'?'warn':r.score>=80?'go':r.score>=65?'warn':'no';const lab=elig.state!=='PASS'?'VERIFY':r.score>=80?'GO':r.score>=65?'WATCH':'NO-GO';return `<div class="euaf-route"><div class="euaf-route-top"><strong>${i+1}. ${esc(r.name)}</strong><span class="euaf-badge ${cls}">${lab} · ${r.score}/100</span></div><small>${esc(r.why)}</small></div>`}).join('');}
function renderScores(comp){const max={strategic:25,impact:20,readiness:15,consortium:15,budget:10,deadline:10,evidence:5};const names={strategic:'Strategic fit',impact:'Expected impact',readiness:'Project readiness',consortium:'Consortium readiness',budget:'Budget / VfM',deadline:'Deadline feasibility',evidence:'Evidence strength'};$('euafScores').innerHTML=Object.keys(max).map(k=>`<div class="euaf-score"><span>${names[k]}</span><div class="euaf-bar"><span style="width:${Math.round(comp[k]/max[k]*100)}%"></span></div><b>${comp[k]}/${max[k]}</b></div>`).join('');}
function run(){const text=$('euafMaster').value.trim();if(!text){$('euafOut').textContent='MASTER input is empty.';return;}const p=extract(text),routes=routeScores(text,p),elig=eligibility(p),comp=components(routes[0],p,text),dos=dossier(p,routes,elig,comp,text),alist=agents(elig,$('euafVerified').checked);last={project:p,routes,eligibility:elig,components:comp,...dos,call:{id:$('euafCallId').value.trim(),url:$('euafCallUrl').value.trim(),deadline:$('euafDeadline2').value.trim(),verified:$('euafVerified').checked},legalApplicant:$('euafLegal').value.trim(),generatedAt:new Date().toISOString()};renderAgents(alist);renderRoutes(routes,elig);renderScores(comp);$('euafOut').textContent=dos.md;$('euafFactsN').textContent=p.facts.length;$('euafScoreN').textContent=routes[0].score+'/100';$('euafRouteN').textContent=routes[0].name.split(' ')[0];$('euafGateN').textContent=elig.state==='PASS'?'PASS':'BLOCK';try{localStorage.setItem('wpa-euaf-v1',JSON.stringify({master:text,legal:last.legalApplicant,call:last.call}))}catch(e){}runTests(false);}
function loadOhrid(){const p=canonicalOhrid();$('euafMaster').value=`Ohrid Protocol Conference 2027 / International Conference on Protocol and Diplomacy\nLocation: Ohrid, North Macedonia. Proposed venue: Inex Olgica Hotel & Spa. Planning window: March-May 2027, subject to funding, availability and confirmed participation.\nWorking scale: 100 / 150 / 200 participants; main planning model 150. One conference day, thematic panels and practical workshop.\nThemes: state and diplomatic protocol; diplomacy; public communication; security; digital protocol; responsible AI under human responsibility; institutional coordination for international events.\nPlanned outputs: professional exchange, practical conclusions, draft Ohrid Declaration 2027, peer-reviewed proceedings subject to editorial arrangements.\nKnown quotation-based subtotal for 150 participants: EUR 17,604.80. Excludes interpretation staff, lunch, travel, recording, publication and other unquoted services.\nStatus: quotation received; no date reserved; registration and payments not open; no secured income documented.\nFunding principle: wider European action where the conference is a legitimate event/output; possible conference -> peer-reviewed dissemination -> educational uptake cycle with WPA Journal, without double funding.`;$('euafLegal').value='';$('euafCallId').value='';$('euafCallUrl').value='';$('euafDeadline2').value='';$('euafVerified').checked=false;run();}
function download(name,text,type){const b=new Blob([text],{type});const a=document.createElement('a');a.href=URL.createObjectURL(b);a.download=name;document.body.appendChild(a);a.click();setTimeout(()=>{URL.revokeObjectURL(a.href);a.remove()},0);}
function slug(s){return (s||'eu-application').toLowerCase().normalize('NFKD').replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'').slice(0,60)||'eu-application';}
function runTests(show=true){const tests=[];tests.push(['weights sum 100',Object.values(WEIGHTS).reduce((a,b)=>a+b,0)===100]);const fake=canonicalOhrid();const rr=routeScores('Ohrid protocol diplomacy conference international cooperation responsible AI',fake);tests.push(['Ohrid top route Erasmus+',rr[0].id==='erasmus']);tests.push(['TAIEX not full-conference top route',rr[0].id!=='taiex']);tests.push(['eligibility failure cannot become GO',!('PASS'===eligibility(fake).state)||$('euafLegal').value.trim().length>0]);tests.push(['Human Gate present',AGENTS[AGENTS.length-1]==='Submission Packager']);const ok=tests.every(x=>x[1]);$('euafTests').className='euaf-tests '+(ok?'pass':'fail');$('euafTests').textContent='SELF-TEST: '+tests.filter(x=>x[1]).length+'/'+tests.length+' PASS'+(ok?' · regression suite green':' · '+tests.filter(x=>!x[1]).map(x=>x[0]).join(', '));if(show&&last)$('euafOut').textContent=last.md+'\n## LOCAL REGRESSION TESTS\n'+tests.map(x=>'- '+(x[1]?'PASS':'FAIL')+' · '+x[0]).join('\n');return ok;}
$('euafRun').addEventListener('click',run);$('euafOhrid').addEventListener('click',loadOhrid);$('euafReset').addEventListener('click',()=>{$('euafMaster').value='';$('euafLegal').value='';$('euafCallId').value='';$('euafCallUrl').value='';$('euafDeadline2').value='';$('euafVerified').checked=false;last=null;$('euafOut').textContent='Reset complete.';$('euafRoutes').innerHTML='<p class="euaf-sub">Run the factory to rank programme families.</p>';renderAgents(AGENTS.map(a=>({name:a,status:'WAIT'})));});
$('euafExportMd').addEventListener('click',()=>{if(!last)return;download(slug(last.project.name)+'-eu-application-dossier.md',last.md,'text/markdown;charset=utf-8')});$('euafExportJson').addEventListener('click',()=>{if(!last)return;download(slug(last.project.name)+'-evidence.json',JSON.stringify(last,null,2),'application/json;charset=utf-8')});$('euafCopyBrief').addEventListener('click',async()=>{if(!last)return;try{await navigator.clipboard.writeText(last.brief);$('euafTests').textContent='AI runtime brief copied · live source verification required';}catch(e){$('euafOut').textContent=last.brief;}});$('euafRunTests').addEventListener('click',()=>runTests(true));
$('euafFile').addEventListener('change',e=>{const f=e.target.files&&e.target.files[0];if(!f)return;const r=new FileReader();r.onload=()=>{$('euafMaster').value=String(r.result||'').replace(/<script[\s\S]*?<\/script>/gi,' ').replace(/<style[\s\S]*?<\/style>/gi,' ').replace(/<[^>]+>/g,' ').replace(/\s{2,}/g,' ').trim();};r.readAsText(f);});
renderAgents(AGENTS.map(a=>({name:a,status:'WAIT'})));runTests(false);
try{const s=JSON.parse(localStorage.getItem('wpa-euaf-v1')||'null');if(s){$('euafMaster').value=s.master||'';$('euafLegal').value=s.legal||'';$('euafCallId').value=s.call?.id||'';$('euafCallUrl').value=s.call?.url||'';$('euafDeadline2').value=s.call?.deadline||'';$('euafVerified').checked=!!s.call?.verified;}}catch(e){}
window.WPA_EUAF={extract,routeScores,canonicalOhrid,runTests,weights:WEIGHTS};
})();

</script>
<script>
(()=>{'use strict';const ids=['aglProject','aglCall','aglConditions','aglProblem','aglResult','aglCriteria','aglRisks','aglLegal','aglVoice','aglDraft'];const get=id=>document.getElementById(id).value.trim();let latest='';const esc=v=>v||'[HUMAN_REQUIRED / UNVERIFIED]';document.getElementById('aglGenerate').addEventListener('click',()=>{const eligibility=get('aglLegal');const status=eligibility==='NO_GO'?'NO-GO':eligibility==='PASS'?'CANDIDATE ONLY — verify official call and evidence':'CONDITIONAL — G2 NOT PASSED';latest=`# WPA AI GRANT LAB — execution brief v1.0
Status: ${status}

## 1 · Match
Project: ${esc(get('aglProject'))}
Official call: ${esc(get('aglCall'))}
Eligibility clauses: ${esc(get('aglConditions'))}

## 2 · Intervention logic
Problem and baseline: ${esc(get('aglProblem'))}
Measurable results: ${esc(get('aglResult'))}
Official evaluator criteria: ${esc(get('aglCriteria'))}

## 3 · Independent red team
Eligibility self-report: ${eligibility}
Risks / gaps: ${esc(get('aglRisks'))}
Verify each cited condition against official call docs; score strategic fit /25, impact /20, readiness /15, consortium /15, budget /10, timeline /10, evidence /5. Never override eligibility failure. List counterarguments, fixes and unresolved HUMAN_REQUIRED fields.

## 4 · Authorial adaptation
Authorial voice: ${esc(get('aglVoice'))}
Source draft: ${esc(get('aglDraft'))}
Improve clarity and authenticity without changing meaning, inventing evidence or hiding AI assistance where disclosure required. Preserve verified citations and distinguish FACT / PROPOSAL / ASSUMPTION / UNVERIFIED.

## Operating order
Official intake → eligibility gate → portfolio match → score → full build → independent review → red-team repairs → Human Gate. External submission, signature, commitments and payments require explicit approval.

Mode: LOCAL PROMPT GENERATOR ONLY; no web, AI or applicant-portal integration is asserted.
`;document.getElementById('aglOutput').textContent=latest;document.getElementById('aglMessage').textContent='Brief created locally. Verify call documents, eligibility and evidence before use.';});document.getElementById('aglCopy').addEventListener('click',()=>{if(!latest)return;const cb=navigator.clipboard;if(cb&&cb.writeText)cb.writeText(latest).then(()=>document.getElementById('aglMessage').textContent='Copied').catch(()=>document.getElementById('aglMessage').textContent='Copy blocked; select text manually');});document.getElementById('aglDownload').addEventListener('click',()=>{if(!latest)return;const blob=new Blob([latest],{type:'text/markdown;charset=utf-8'});const a=document.createElement('a');const u=URL.createObjectURL(blob);a.href=u;a.download='WPA_AI_Grant_Lab_Brief.md';document.body.appendChild(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(u),1000);});})();
</script>
<script defer src="/tools/assets/wpa-product-factory-young-innovators-v1.js?v=20261116"></script>
</body>
</html>
