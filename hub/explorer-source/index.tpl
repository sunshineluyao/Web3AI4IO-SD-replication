<!doctype html><html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="color-scheme" content="dark">
<title>Web3AI4IO · Market Observatory</title>
<style>/*FACES*/
:root{--ink:#142f43;--low:#506375;--teal:#006e65;--mut:#e3e9e6;--bg:#f4f6f2;--white:#fff;--br:#d6dfdf}
*{box-sizing:border-box}body{margin:0;background:var(--bg);font:15px/1.45 "Avenir Next","Helvetica Neue",Arial,"PingFang SC","Microsoft YaHei",sans-serif;color:var(--ink);-webkit-font-smoothing:antialiased}
a{color:var(--teal);text-underline-offset:3px;text-decoration-thickness:1px}h1,h2,h3,p{margin:0}button,a,input,summary{touch-action:manipulation}
button{border:none;font:inherit;border-radius:7px;background:transparent;cursor:pointer;color:inherit;transition:background .2s}button:hover{background:#e7efec}button:focus-visible,summary:focus-visible,a:focus-visible,input:focus-visible,canvas:focus-visible{outline:3px solid #f59748;outline-offset:3px}
button.active{background:#12384a;color:#fff}.shell{width:min(1420px,95%);margin:auto}.bar,.row,.menu,.sub,.line,.links,.group,.logo,.ctrl,.tools,.split{display:flex;align-items:center}.bar,.split,.line{justify-content:space-between}.bar{height:68px;border-bottom:1px solid var(--br)}
.logo{gap:11px;font-size:19px;letter-spacing:-.7px}.logo span{font-size:15px;letter-spacing:.1px;color:var(--low);border-left:1px solid var(--br);padding-left:12px}
.links,.group{gap:14px}.links a{font-size:14px;text-decoration:none;font-weight:600}.links a:hover{text-decoration:underline}.links button{font-size:14px;background:white;border:1px solid var(--br);padding:6px 12px}
.hero{padding:23px 0 20px;gap:20px}.super,.eyebrow{font:600 11px/1.4 ui-monospace,"Courier New",monospace;letter-spacing:1.35px;text-transform:uppercase;color:var(--teal)}
h1{font:normal clamp(32px,3vw,46px)/1.14 Georgia,"Times New Roman",serif;letter-spacing:-1.15px;margin:6px 0 0}.meta{font-size:14px;color:var(--low);text-align:right;white-space:nowrap}.meta b{font-size:18px;color:var(--ink)}
.menu{gap:4px;border:1px solid var(--br);background:#fff;padding:5px;border-radius:12px}.menu button{flex:1;text-align:left;padding:10px 9px;display:flex;gap:10px;align-items:center;font-size:14px;line-height:1.15;font-weight:600;min-height:42px}.menu i{font:500 12px/1 monospace;color:var(--teal)}.active i{color:#84e5d6}
.sub{gap:5px;flex-wrap:wrap;min-height:57px;padding:8px 0}.sub button,.btn{padding:7px 12px;font-size:14px;border:1px solid transparent}.sub button.active{color:#005c52;background:#daede6;border-color:#a3d4c7}.sub .subtag{margin-right:9px}
.panel{display:grid;grid-template-columns:minmax(0,2.1fr) minmax(330px,1fr);background:white;border:1px solid #d8e0e0;border-radius:17px;overflow:hidden}
.stage{background:radial-gradient(ellipse at 42% 38%,#17394a 0%,#0e2738 51%,#0b1d2e 95%);color:#eff6f8;display:flex;min-width:0;flex-direction:column;position:relative}
.tools{padding:17px 20px 0;justify-content:space-between;gap:8px;flex-wrap:wrap}.tools .group{gap:4px}.tools button{border:1px solid #466073;background:#10283d;font-size:12px;padding:5px 9px;color:#d7e6eb}.tools button:hover,.tools button.active{background:#315462;color:white}
.stage .eyebrow{color:#93d8d0}.visual{position:relative;flex:1;min-height:330px;width:100%}
canvas{position:absolute;inset:0;width:100%;height:100%;touch-action:none;cursor:grab}canvas:active{cursor:grabbing}
#bubble{position:absolute;display:none;z-index:1;border-radius:7px;padding:8px 12px;color:#143344;background:#fff;box-shadow:0 6px 18px #03111d35;pointer-events:none;max-width:240px;font-size:13px;line-height:1.5}
#bubble b{font-size:15px}#scale{padding:0 21px 8px;color:#b9d2dc;font-size:12.5px;line-height:1.35}
#legend{display:flex;gap:11px;flex-wrap:wrap;padding:0 17px 14px}#legend button{font-size:13px;padding:5px 7px;border:1px solid #496073;border-radius:6px}
#legend button[aria-pressed=false]{opacity:.5;border-color:transparent}#legend button:hover{background:#2f5064}.dot{display:inline-block;width:9px;height:9px;border-radius:50%;margin-right:6px}.side{padding:23px 24px 18px;display:flex;flex-direction:column}
#metric{font:normal 42px/1.15 Georgia,serif;letter-spacing:-1.4px;margin:9px 0 5px;color:var(--teal)}.side h2{font-size:17px;letter-spacing:-.25px}.side p{font-size:14px;color:var(--low);margin-top:8px;line-height:1.47}#summary{min-height:44px}
#data{margin:12px 0}table{width:100%;border-collapse:collapse;font-size:13.5px;font-variant-numeric:tabular-nums}td,th{border-bottom:1px solid #e5ebe9;text-align:right;padding:6px 2px}th{color:#506679;font-size:12px;font-weight:600}td:first-child,th:first-child{text-align:left}td:first-child{font-weight:600}
#caution{padding:10px 11px;background:#f0f5f3;font-size:13px;color:#33545a;border-radius:7px}.side footer{margin-top:auto;padding-top:15px;font-size:13px;display:flex;gap:13px;align-items:center;flex-wrap:wrap}.side footer button{padding:5px 10px;border:1px solid #b8c9c9;font-size:13px;font-weight:600}
#controls{margin-top:11px;display:flex;gap:5px;flex-wrap:wrap}#controls:empty{display:none}#controls button{font-size:13px;padding:6px 9px;line-height:1.1;border:1px solid #c5d2d1}
.lower{margin:15px 0 25px;display:grid;grid-template-columns:1fr 1fr;gap:15px}.lower>div{padding:18px 20px;border:1px solid var(--br);background:#fff;border-radius:13px}
summary{font-weight:600;cursor:pointer;font-size:15px}.lower p{margin:7px 0;font-size:14px;color:var(--low)}.lower a{font-size:13px}#quizBtn{color:var(--teal);font-weight:600;padding:3px 0;font-size:14px}#layers{padding-top:8px}.layer{display:grid;grid-template-columns:32px 1fr;gap:4px;padding:7px 0;font-size:13px;border-top:1px solid var(--mut)}.layer strong{color:var(--teal)}
.bottom{padding:0 0 24px;display:flex;justify-content:space-between;font-size:12px;color:var(--low);gap:12px;flex-wrap:wrap}html[lang=zh] h1,html[lang=zh] #metric{font-family:"Songti SC","STSong","Noto Serif CJK SC",serif;letter-spacing:0}html[lang=zh] .side p{line-height:1.7}
@media(max-width:990px){.menu{display:grid;grid-template-columns:repeat(3,1fr)}.menu button{min-height:34px}.panel{grid-template-columns:minmax(0,1fr) 310px}.side{padding:17px}.tools{padding:13px 13px 0}.meta{font-size:12px}.meta b{font-size:15px}.logo span{display:none}.hero{padding:16px 0}.visual{min-height:315px}}
@media(max-width:755px){.shell{width:94%}.bar{height:55px}.logo{font-size:16px;gap:6px}.links{gap:10px}.links a{font-size:12px}.links button{font-size:12px;padding:5px 8px}.hero{align-items:flex-start;gap:7px;flex-wrap:wrap}.hero .meta{text-align:left;font-size:12px}.hero .meta b{font-size:12px}.meta br{display:none}h1{font-size:29px}.menu button{font-size:12px;gap:5px;padding:6px 4px}.sub .subtag{display:none}.sub button{padding:5px 8px;font-size:13px}.sub{min-height:47px}.panel,.lower{grid-template-columns:1fr}.side{padding:19px}.visual{min-height:265px}.tools{font-size:11px}.tools .eyebrow{letter-spacing:.8px;font-size:10px}.tools button{padding:5px 7px;font-size:11px}.links{gap:8px}#legend{gap:4px;padding:0 8px 13px}#legend button{font-size:11px;flex-grow:1}#scale{font-size:11px;padding-left:13px}.lower{margin-top:12px;gap:12px}.lower>div{padding:15px}.logo svg{width:23px}#metric{font-size:37px}}@media(max-width:355px){.links a:nth-child(2){display:none}.logo{font-size:14px}}

#paperBtn{border-color:#79b8b7;color:#adede3}
#paperBtn[aria-pressed=true]{color:#0c3041;background:#93e5d8}
#paper{position:absolute;inset:0;overflow:auto;overscroll-behavior:contain;scrollbar-width:thin}
#paper svg{display:block;margin:auto;max-width:none;font-variant-numeric:tabular-nums}
#paper [data-tip]{cursor:help;outline:none}
#paper [data-tip]:is(:hover,:focus-visible){filter:brightness(1.25)}
#paper [data-tip]:focus-visible .mark{stroke:#fff}
#paper [data-hour]:focus-visible{stroke:#f7dc8b;stroke-width:1.5}
#paper text{paint-order:stroke fill;stroke:#10283d;stroke-width:3;stroke-linejoin:round}
@media(max-width:355px){.hero .meta{white-space:normal}.hero .meta br{display:block}}
#controls .exploreLabel{display:block;flex-basis:100%;font-size:12px;color:#4c6873;font-weight:600}
#data tr.dim td{color:#627485;background:#f1f5f5}
#data tr.dim .dot{opacity:.25}
#paper [data-hour]{cursor:crosshair}
#paper .ribbons:has([data-tip]:is(:hover,:focus-visible)) [data-tip]:not(:hover,:focus-visible){opacity:.35}
.visual.printChart{min-height:410px}
@media(max-width:755px){.visual.printChart{min-height:376px}.visual.printChart.double{min-height:466px}}
/* Native disclosure keeps the data views and their CSVs independently accessible. */
#f6More{margin-bottom:13px;border:1px solid #b5d5ce;border-radius:12px;background:#fff}
#f6More summary{display:flex;align-items:center;gap:16px;padding:11px 17px;font-size:15px;border-radius:12px;list-style:none;cursor:pointer;background:#e6f3ed;line-height:1.32}
#f6More summary::-webkit-details-marker{display:none}
#f6More summary:after{content:'+';color:var(--teal);margin-left:auto;font-size:21px;line-height:1}
#f6More[open] summary{border-radius:12px 12px 0 0}
#f6More[open] summary:after{content:'−'}
#f6More summary:hover{background:#d9ede6}
#f6More summary .eyebrow{white-space:nowrap}
#f6Body{display:grid;grid-template-columns:minmax(310px,1fr) minmax(0,1.05fr);align-items:center;gap:25px;padding:18px 20px;font-size:14px}
#f6Body p{color:#345466;line-height:1.5;margin-bottom:8px}
#f6Body a{font-weight:600;font-size:13px}
#f6Viz{min-width:0}
#f6Viz caption{color:#345466;text-align:left;font-size:12px;padding-bottom:4px}
#f6Viz table{font-size:13px}
#f6Viz th{font-size:12px}
#f6Viz th small{display:block;font-weight:400;color:#43616e;font-size:11px}
#f6Viz td,#f6Viz th{padding:6px 4px}
#f6Viz .best{color:#005e52;background:#e1f6ea;font-weight:700}
#f6Viz .cloud{display:flex;align-items:baseline;justify-content:center;gap:7px 17px;flex-wrap:wrap;padding:13px 10px;border-radius:10px;line-height:1.05;background:#102d40}
#f6Viz .cloud span{font-weight:600;white-space:nowrap}
#f6Viz .cloud b{font-size:.66em;font-variant-numeric:tabular-nums;color:#eff9fa}
#f6Viz .subtext{color:#3d596b;font-size:12.5px;padding-top:6px}
#f6Viz .signed{display:grid;grid-template-columns:minmax(119px,1.15fr) 1fr 60px;align-items:center;gap:10px;padding:5px 0;font-size:13px}
#f6Viz .signed b{text-align:right;font-variant-numeric:tabular-nums}
#f6Viz .track{position:relative;height:9px;border-radius:4px;background:#edf2f3}
#f6Viz .track span{position:absolute;top:0;height:100%;border-radius:3px}
#f6Viz .signed .track:after{content:'';position:absolute;left:50%;top:-4px;height:17px;border-left:1px solid #577082}
#f6Viz .signed.placebo{margin-top:3px;padding-top:8px;border-top:1px dashed #adc0bc}
#f6Viz .amount{font-size:14px;font-weight:600;display:flex;justify-content:space-between;gap:5px;flex-wrap:wrap}
#f6Viz output{color:var(--teal);font-variant-numeric:tabular-nums}
#f6Order{accent-color:var(--teal);width:100%;height:26px;margin:3px 0;cursor:pointer}
#f6Order:focus-visible{outline:2px solid #bd5c00;outline-offset:3px}
#f6Viz .feeLine{display:grid;grid-template-columns:minmax(86px,1fr) minmax(50px,1.5fr) 56px 91px;align-items:center;gap:6px;font-size:13px;padding:4px 0}
#f6Viz .feeLine b,#f6Viz .feeLine output{text-align:right;font-variant-numeric:tabular-nums}
@media(max-width:880px){#f6Body{grid-template-columns:minmax(0,1fr);gap:12px;padding:14px}#f6More summary{padding:11px 13px;font-size:14px;gap:10px}}
@media(max-width:450px){#f6Body{padding:11px 10px;font-size:13px}#f6More summary .eyebrow{font-size:10px;letter-spacing:.3px}#f6Viz .feeLine{grid-template-columns:76px minmax(25px,1fr) 47px 82px;font-size:12px;gap:3px}#f6Viz .signed{gap:5px;font-size:12px}#f6Viz table{font-size:12px}#f6Viz th{font-size:11px}#f6Viz td,#f6Viz th{padding:6px 1px}#f6Viz .cloud{gap:7px 11px;padding:12px 5px}}
#f6Trial{width:100%;margin:9px 0;accent-color:#087c70}#f6Search{font-size:13px;font-weight:600;color:#26535a}/*SKIN*/</style></head><body>
<div class="shell">
<header class="bar"><button class="logo" id="brand" aria-label="Web3AI4IO home"><svg viewBox="0 0 34 32" width="34" height="32" aria-hidden="true"><path fill="#79f4dd" d="M0 8 16 0 33 8 16 16Z"/><path stroke="#50c9bd" fill="none" stroke-width="3" d="m1 15 15 8 16-8M1 22l15 8 16-8"/></svg><b>Web3AI4IO</b><span>Market Observatory</span></button>
<div class="links"><a id="repo" target="_blank" rel="noopener" href="https://github.com/Global-Nomad-Nexus/Web3AI4IO-SD-replication">GitHub ↗</a><a id="dataset" target="_blank" rel="noopener" href="https://huggingface.co/datasets/global-nomad-nexus/web3ai4io-sd">Dataset ↗</a><button id="lang">中文</button><button id="expand" aria-label="Full screen"><svg viewBox="0 0 24 24"><path d="M3 9V3h6m6 0h6v6m0 6v6h-6m-6 0H3v-6"/></svg></button></div></header>
<section id="cover" aria-label="Market Observatory">
 <section id="landing">
   <div class="lede">
    <div class="overline"><i></i><span id="lDate"></span></div>
    <h1 id="lTitle"></h1>
    <p id="lIntro"></p>
    <div class="calls">
      <button id="explore"><span></span><svg viewBox="0 0 22 22"><path d="M2 11h17M12 4l7 7-7 7"/></svg></button>
      <button id="trace"><span></span><svg viewBox="0 0 22 22"><path d="M5 17 17 5M5 5h12v12"/></svg></button>
    </div>
   </div>
   <section class="landViz">
    <div class="scopebar">
     <div class="seg"><button id="launchLens" aria-pressed="true"></button><button id="addressLens" aria-pressed="false"></button></div>
     <div id="orbitHint"><svg viewBox="0 0 24 24"><ellipse cx="12" cy="12" rx="10" ry="5" transform="rotate(-28 12 12)"/><circle cx="12" cy="12" r="2"/><path d="m4.5 20 -3 -1.8 1.7 -3.4"/></svg><span></span></div>
    </div>
    <div id="lensArea">
     <canvas id="ocean" role="img" tabindex="0"></canvas>
     <div id="bands"></div>
    </div>
    <div id="timebar">
     <button id="runOcean"></button><div id="timeLine"><div class="rangeStrip"><input type="range" min="0" max="167" step="1" id="hr"></div><div id="dates"></div></div>
     <output id="hourLabel" for="hr"></output>
    </div>
    <div id="normText"></div>
   </section>
 </section>
 <section class="atlas">
  <div class="atlasHead"><b id="atlasLabel"></b><div></div><span id="galleryScope"></span></div>
  <nav id="atlasLinks"></nav>
 </section>
</section>
<div id="inside" hidden><div class="breadcrumb"><button id="goHome"></button><div></div><span id="chapterNo"></span></div>
<section class="hero split"><div><div class="super" id="super"></div><h1 id="question"></h1></div><div class="meta" id="meta"></div></section>
<nav class="menu" id="menu" aria-label="Figures"></nav>
<div class="switchRow"><div class="sub" id="modes"></div>
<div id="lensSwitch"><div id="storyTools"><button id="artTab"></button><button id="dataTab"></button></div><a id="original" target="_blank" rel="noopener"></a></div></div>
<section id="art" hidden></section>
<main class="panel">
 <section class="stage"><div class="tools"><span id="axis" class="eyebrow"></span><div class="group"><button id="paperBtn" aria-controls="paper" aria-pressed="false" hidden>Paper view</button><button id="flat">2D</button><button id="zoomOut" aria-label="Zoom out">−</button><button id="zoomIn" aria-label="Zoom in">+</button><button id="reset">Reset</button></div></div>
 <div class="visual"><canvas id="plot" tabindex="0" role="img" aria-label="Data plot, arrow keys to rotate"></canvas><div id="paper" hidden></div><div id="bubble" role="tooltip"></div></div>
 <div id="scale"></div><div id="legend"></div></section>
 <section class="side" aria-live="polite"><div class="eyebrow" id="step"></div><div id="metric"></div><h2 id="finding"></h2><p id="summary"></p><div id="controls"></div><div id="data"></div><div id="caution"></div>
 <footer><button id="export">CSV ↓</button><a id="hf" target="_blank" rel="noopener"></a><a id="table" target="_blank" rel="noopener"></a><a id="figure" target="_blank" rel="noopener"></a></footer>
 </section>
</main>
<details id="f6More" hidden>
 <summary><span id="f6Code" class="eyebrow"></span><span id="f6Title"></span></summary>
 <div id="f6Body"><div id="f6Viz"></div><div><div id="f6Explain"></div><a id="f6Link" rel="noopener" target="_blank"></a></div></div>
</details>
<div class="lower">
 <div><div class="super" id="try"></div><p id="exercise"></p><button id="quizBtn"></button><p id="answer" hidden></p></div>
 <div><details><summary id="layerTitle"></summary><div id="layers"></div></details><p id="note"></p><a id="fields" rel="noopener" target="_blank">Field dictionary ↗</a></div>
</div>
<footer class="bottom"><span id="bottom"></span><a id="next" href="#"></a></footer></div></div>
<script>/*SCRIPT*/</script>
</body></html>
