#!/usr/bin/env python3
"""
Build frontend/index.html.

Two times, one image:
  - Performance (chain, one-way): 100 Citizens upgrade to Leviathan over the run,
    irreversibly. The fill plays once, 0 -> 100. It never resets.
  - Exhibition (held undecided): once whole, the body will not settle. It breathes
    between its two readings of the same data — sovereign (body) and multitude
    (stars) — leaning to the body but forever grained with returning stars. The head
    is the least stable: a sovereign that cannot keep its head. The pulse is phased
    to blocks (real on chain, irregular in preview), never a clean rhythm.

Reads art/leviathan.txt (body) and art/constellations.json (packed 30 stars).
"""
import json

W, H, SIZE, PER, STEP, INV, TOTAL = 140, 90, 12600, 126, 127, 4663, 100
ARTIST = "Zeroichi Arakawa"
ARTIST_URL = "https://github.com/avcdsld/upgrade-to-leviathan"
YEAR = "2026"

body = open("art/leviathan.txt").read().rstrip("\n").split("\n")
assert len(body) == H and all(len(r) == W for r in body)

cons = json.load(open("art/constellations.json"))
stars = []
for c in cons:
    lo, hi = int(c["lo"], 16), int(c["hi"], 16)
    s = [(lo >> (14 * k)) & 0x3FFF for k in range(18)]
    s += [(hi >> (14 * k)) & 0x3FFF for k in range(12)]
    stars.extend(s)
assert len(stars) == TOTAL * 30

baseArt = "\n".join(body)
STARS = ",".join(str(x) for x in stars)

HTML = r"""<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>upgradeTo(Leviathan)</title>
<meta name="author" content="__ARTIST__" />
<meta name="description" content="upgradeTo(Leviathan) — 100 upgradeable contracts become one sovereign. On-chain conceptual art by __ARTIST__." />
<meta property="og:title" content="upgradeTo(Leviathan)" />
<meta property="og:type" content="website" />
<meta property="og:description" content="100 upgradeable contracts become one sovereign. On-chain conceptual art by __ARTIST__." />
<meta name="twitter:card" content="summary_large_image" />
<style>
  html,body{margin:0;height:100%;background:#000;overflow:hidden}
  svg{position:fixed;inset:0;width:100%;height:100%;display:block;pointer-events:none}
  text{text-shadow:0 0 8px rgba(255,255,255,.06)}
  #credit{position:fixed;right:11px;bottom:9px;z-index:3;color:rgba(255,255,255,.32);font:11px ui-monospace,SFMono-Regular,monospace;letter-spacing:.04em;text-decoration:none}
  #credit:hover{color:rgba(255,255,255,.72)}
  #slider{position:fixed;left:50%;bottom:16px;transform:translateX(-50%);width:min(70vw,620px);display:none;accent-color:#eee}
  body.preview #slider{display:block}
  #count{position:fixed;left:50%;bottom:34px;transform:translateX(-50%);display:none;color:rgba(255,255,255,.5);font:12px ui-monospace,monospace}
  body.preview #count,body.chain #count{display:block}
</style>
</head>
<body>
<svg id="art" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 900" preserveAspectRatio="xMidYMid meet">
  <rect width="100%" height="100%" fill="#000"/>
  <text id="txt" x="0" y="0" font-family="ui-monospace,SFMono-Regular,Menlo,Monaco,Consolas,monospace" font-size="10" fill="#f4f4f4" xml:space="preserve"></text>
</svg>
<div id="count"></div>
<input id="slider" type="range" min="0" max="100" step="1" value="0" />
<a id="credit" href="__ARTIST_URL__" target="_blank" rel="noopener">upgradeTo(Leviathan) · __ARTIST__ · __YEAR__</a>
<script src="./config.js"></script>
<script>
const W=140,H=90,SIZE=12600,PER=126,STEP=127,TOTAL=100;
const body = String.raw`__BASEART__`.split('\n');
const STARS = Int16Array.from([__STARS__]);
function bodyPos(i, j){ return (STEP * (PER*i + j)) % SIZE; }
function bodyChar(p){ return body[(p / W) | 0][p % W]; }
function h01(p){ const s = Math.sin(p*12.9898 + 78.233)*43758.5453; return s - Math.floor(s); }

let reveal = new Float32Array(TOTAL);   // current solidity of each Citizen, 0..1
let target = new Float32Array(TOTAL).fill(0);
let chainStates = new Array(TOTAL).fill(false);
let mode = 'fill';                       // 'fill' (one-way) -> 'breath' (perpetual)

const SVGNS = 'http://www.w3.org/2000/svg';
const txt = document.getElementById('txt');
const tspans = [];
let XS='0'; for (let i=1;i<W;i++) XS+=' '+(i*6);   // explicit per-char x — fills the box regardless of font
for (let y=0;y<H;y++){ const t=document.createElementNS(SVGNS,'tspan'); t.setAttribute('x',XS); t.setAttribute('dy','1em'); txt.appendChild(t); tspans.push(t); }

const grid = new Uint16Array(SIZE);
const shown = new Uint8Array(SIZE);
const starN = new Uint8Array(SIZE);
const SP = 32, COLL = [46,43,42,35]; // . + * #

const LADDER = [32,46,45,43,35];   // ' ' . - + #  — glyphs ordered by ink
const RANK = new Int8Array(128);
RANK[46]=1; RANK[45]=2; RANK[43]=3; RANK[35]=4;
const phi = new Float32Array(TOTAL);
for (let i=0;i<TOTAL;i++) phi[i]=Math.random()*6.2832;

// Exhibition breath: the whole body oscillates slowly and nearly in unison between
// its two readings — leaning to flesh, easing toward its stars and back. It never
// empties a cell (no holes); a breathing cell only lightens by a glyph or two.
const EASE = 0.12, OMEGA = 0.5, AMP = 0.26, BLEND = 0.5;
let bt = 0, ct = 0;
function frame(){
  ct += 0.016;
  if (mode === 'fill'){ for (let i=0;i<TOTAL;i++) target[i] = chainStates[i]?1:0; }
  else { bt += 0.016; for (let i=0;i<TOTAL;i++) target[i] = 1 - AMP*(0.5 - 0.5*Math.cos(bt*OMEGA + BLEND*phi[i])); }
  for (let i=0;i<TOTAL;i++) reveal[i] += (target[i]-reveal[i])*EASE;

  grid.fill(SP);
  if (mode === 'fill'){
    shown.fill(0); starN.fill(0);
    for (let i=0;i<TOTAL;i++){
      const r = reveal[i];
      if (r > .001){ for (let j=0;j<PER;j++){ const p=bodyPos(i,j); if (r > h01(p)){ grid[p]=bodyChar(p).charCodeAt(0); shown[p]=1; } } }
      if (r < .999){ const b=i*30; for (let m=0;m<30;m++){ const p=STARS[b+m]; if (starN[p]<255) starN[p]++; } }
    }
    for (let p=0;p<SIZE;p++){ if (!shown[p]){ const c=starN[p]; if (c) grid[p] = Math.sin(ct*0.3 + h01(p)*6.2832) > 0.9 ? SP : COLL[c>3?3:c-1]; } }
  } else {
    for (let i=0;i<TOTAL;i++){
      const dim = 1 - reveal[i];
      for (let j=0;j<PER;j++){ const p=bodyPos(i,j); const code=bodyChar(p).charCodeAt(0); const rk=RANK[code];
        if (rk>1 && dim>0.02){ const st=(dim*5*(0.3+1.2*h01(p)))|0; grid[p]=LADDER[rk-st>1?rk-st:1]; }
        else grid[p]=code; }
    }
  }
  for (let y=0;y<H;y++){ let s=''; const o=y*W; for (let x=0;x<W;x++) s+=String.fromCharCode(grid[o+x]); tspans[y].textContent=s; }
  requestAnimationFrame(frame);
}

const CFG = window.LEVIATHAN_CONFIG || null;
const params = new URLSearchParams(location.search);
const showSlider = params.has('preview');
const chainMode = !!(CFG && CFG.world) && !showSlider;

// ---- preview (no live chain): play the one-way fill once, then breathe forever ----
let count = 0, lastStep = 0;
const order = Array.from({length: TOTAL}, (_, i) => i);
for (let i=order.length-1;i>0;i--){ const j=Math.floor(Math.random()*(i+1)); [order[i],order[j]]=[order[j],order[i]]; }
const slider = document.getElementById('slider');
const countEl = document.getElementById('count');
function applyCount(){ chainStates.fill(false); for (let i=0;i<count;i++) chainStates[order[i]]=true; slider.value=count; countEl.textContent = count>=TOTAL ? 'whole · breathing' : count+' / '+TOTAL+' upgraded'; mode = count>=TOTAL ? 'breath' : 'fill'; }
function setCount(c){ count=Math.max(0,Math.min(TOTAL,Math.round(c))); applyCount(); }
slider.addEventListener('input', e=>{ scrubbing=true; setCount(e.target.value); });
let scrubbing = false;

const FILL_MS = 260;
function fillTick(ts){ if (mode!=='fill' || scrubbing) return; if (ts-lastStep<FILL_MS) return; lastStep=ts; if (count<TOTAL) setCount(count+1); }

// ---- chain: read the real one-way state — each Citizen's ERC-1967 implementation slot.
// executed == the implementation is no longer Commons (the citizen has left the commons).
async function ensureEthers(){ if (window.ethers) return; await new Promise((res,rej)=>{ const s=document.createElement('script'); s.src='https://cdn.jsdelivr.net/npm/ethers@6.13.4/dist/ethers.umd.min.js'; s.onload=res; s.onerror=rej; document.head.appendChild(s); }); }
const IMPL_SLOT = '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc';
async function startChain(){
  try { await ensureEthers(); } catch(_) { return; }
  // Several keyless public RPCs; rotate to the next whenever one errors out.
  const RPCS = (CFG.rpcUrls && CFG.rpcUrls.length) ? CFG.rpcUrls : [
    'https://ethereum-rpc.publicnode.com',
    'https://eth.llamarpc.com',
    'https://cloudflare-eth.com',
    'https://eth.drpc.org',
    'https://1rpc.io/eth',
    'https://eth-mainnet.public.blastapi.io'
  ];
  const providers = RPCS.map(u => new ethers.JsonRpcProvider(u));
  let ri = 0;
  const commons = (CFG.commons || '').toLowerCase();
  let addrs = CFG.citizens || null;
  if (!addrs){
    for (let k=0;k<providers.length && !addrs;k++){
      const p = providers[(ri+k)%providers.length];
      try {
        const wc = new ethers.Contract(CFG.world, ["function roster() view returns (address[])"], p);
        const r = await wc.roster(); addrs = r.map(a=>a.toLowerCase()); ri=(ri+k)%providers.length;
      } catch(_) {}
    }
  }
  if (!addrs) return;
  let lastBlock = 0;
  async function tick(){
    const p = providers[ri];
    try {
      const impls = await Promise.all(addrs.map(a => a ? p.getStorage(a, IMPL_SLOT).catch(()=>null) : Promise.resolve(null)));
      if (impls.every(x => x===null)) { ri=(ri+1)%providers.length; return; }  // provider down → rotate
      let n = 0;
      for (let i=0;i<TOTAL;i++){
        if (impls[i]==null){ if (chainStates[i]) n++; continue; }  // keep prior state on a dropped read
        const raw=String(impls[i]); const impl = raw.length>=42 ? ('0x'+raw.slice(-40)).toLowerCase() : '';
        const ex = !!impl && impl!==commons; chainStates[i]=ex; if (ex) n++;
      }
      countEl.textContent = n>=TOTAL ? (TOTAL+' / '+TOTAL+' · whole') : (n+' / '+TOTAL+' executed');
      mode = n>=TOTAL ? 'breath' : 'fill';
      if (mode==='breath'){ try { const b=await p.getBlockNumber(); if (b!==lastBlock){ lastBlock=b; bt += 0.6; } } catch(_){} }
    } catch(_) { ri=(ri+1)%providers.length; }  // this RPC errored → next tick uses the next one
  }
  tick(); setInterval(tick, CFG.pollMs || 12000);
}

if (chainMode){ document.body.classList.add('chain'); startChain(); }
else {
  if (showSlider) document.body.classList.add('preview');
  setCount(0);
  const step = ts => { fillTick(ts); requestAnimationFrame(step); };
  requestAnimationFrame(step);
}
requestAnimationFrame(frame);
</script>
</body>
</html>
"""

html = (HTML.replace("__BASEART__", baseArt).replace("__STARS__", STARS)
        .replace("__ARTIST_URL__", ARTIST_URL).replace("__ARTIST__", ARTIST).replace("__YEAR__", YEAR))
open("frontend/index.html", "w").write(html)
print(f"wrote frontend/index.html ({W}x{H}, {TOTAL} constellations, uniform breath)")
