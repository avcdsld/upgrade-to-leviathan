#!/usr/bin/env python3
"""
Build frontend/index.html: the raster rendered as an inline SVG (same layout as the
on-chain tokenURI, so proportions match the NFT exactly), animated (stars -> body
morph + twinkle), driven by live Citizen state.

Modes:
  - chain: reads WorldComputer.states() (when config.js has a `worldComputer` address
    and the URL has no ?preview).
  - preview: scrub the number of upgraded Citizens 0..100. Default when there is no
    chain (auto-plays the whole arc on a loop). `?preview` also shows a slider.

Usage: python3 frontend/build_index.py [path-to-source.html]
"""
import sys

W, H = 140, 90
# Authorship shown on the page (change to your name/handle + link).
ARTIST = "Zeroichi Arakawa"
ARTIST_URL = "https://github.com/avcdsld/upgrade-to-leviathan"
YEAR = "2026"
# The exhibition target is the same bytes embedded on-chain (art/embed_baseart.py).
baseArt = open("art/leviathan.txt").read().rstrip("\n")
assert baseArt.count("\n") + 1 == H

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
  svg{position:fixed;inset:0;width:100%;height:100%;display:block}
  text{text-shadow:0 0 8px rgba(255,255,255,.06)}
  #credit{position:fixed;right:11px;bottom:9px;z-index:3;color:rgba(255,255,255,.32);font:11px ui-monospace,SFMono-Regular,monospace;letter-spacing:.04em;text-decoration:none}
  #credit:hover{color:rgba(255,255,255,.72)}
  #slider{position:fixed;left:50%;bottom:16px;transform:translateX(-50%);width:min(70vw,620px);display:none;accent-color:#eee}
  body.preview #slider{display:block}
  #count{position:fixed;left:50%;bottom:34px;transform:translateX(-50%);display:none;color:rgba(255,255,255,.5);font:12px ui-monospace,monospace}
  body.preview #count{display:block}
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
const baseArt = String.raw`__BASEART__`;
const lines = baseArt.split('\n');
const height = lines.length, width = Math.max(...lines.map(l => l.length));
const target = lines.map(l => l.padEnd(width, ' '));
const COLS = 10, ROWS = 10, TILE_W = width / COLS, TILE_H = height / ROWS, TOTAL = COLS * ROWS;
const softness = 1.00, starDensity = 0.12;

let chainStates = new Array(TOTAL).fill(false);
let reveal = new Float32Array(TOTAL).fill(0);
let starSeed = [];

const SVGNS = 'http://www.w3.org/2000/svg';
const txt = document.getElementById('txt');
const tspans = [];
for (let y = 0; y < height; y++) {
  const t = document.createElementNS(SVGNS, 'tspan');
  t.setAttribute('x', '0'); t.setAttribute('dy', '1em');
  txt.appendChild(t); tspans.push(t);
}

function randHash(x, y, z = 0){ const s = Math.sin(x*12.9898 + y*78.233 + z*37.719)*43758.5453; return s - Math.floor(s); }
function buildStarSeed(){
  starSeed = new Array(height);
  for (let y = 0; y < height; y++){
    starSeed[y] = new Array(width);
    for (let x = 0; x < width; x++){
      const latent = target[y][x] !== ' ' ? 1.7 : 1.0;
      const density = Math.min(.45, starDensity*latent);
      const n = randHash(x+13, y+91, .7);
      let ch = ' ';
      if (n < density*.64) ch = '.'; else if (n < density*.83) ch = ':'; else if (n < density*.94) ch = '+'; else if (n < density) ch = '*';
      starSeed[y][x] = ch;
    }
  }
}
function morphChar(fromChar, toChar, x, y, t, phase){
  if (t <= .02) return fromChar; if (t >= .98) return toChar;
  const n = randHash(x*.91 + phase*13, y*1.07 + phase*29, 1.17);
  const threshold = t*(.78 + softness*.35);
  if (n < threshold) return toChar;
  if (toChar === ' '){ if (fromChar === ' ' && n < threshold+.03) return '.'; return fromChar; }
  if (fromChar === ' '){ if (n < threshold*.7) return '.'; if (n < threshold*.82) return ':'; return ' '; }
  if ('.:+*'.includes(fromChar) && '.:+*'.includes(toChar)){ if (n < threshold*.82) return toChar; return fromChar; }
  if ('.:+*'.includes(fromChar) && toChar !== ' '){ if (n < threshold*.48) return fromChar; if (n < threshold*.72) return '.'; if (n < threshold*.86) return '+'; return toChar; }
  return fromChar;
}
function frame(ts){
  const time = ts || 0;
  for (let i = 0; i < TOTAL; i++){
    const tr = chainStates[i] ? 1 : 0;
    reveal[i] += (tr - reveal[i])*(0.055 + softness*0.07);
    if (Math.abs(tr - reveal[i]) < .001) reveal[i] = tr;
  }
  for (let y = 0; y < height; y++){
    const row = (y / TILE_H) | 0;
    let s = '';
    for (let x = 0; x < width; x++){
      const id = row*COLS + ((x / TILE_W) | 0), r = reveal[id], tc = target[y][x];
      let sc = starSeed[y][x];
      if (sc !== ' '){ const tw = .5 + .5*Math.sin(time*.00145 + x*.17 + y*.11); if (tw > .975) sc = '*'; else if (tw > .9 && sc === '.') sc = ':'; }
      let ch = morphChar(sc, tc, x, y, r, id*.37);
      if (r > .95 && ch !== ' '){ const pulse = .5 + .5*Math.sin(time*.0018 + x*.12 + y*.08); if ((ch === '#' || ch === '+' || ch === '*') && pulse > .985) ch = '@'; else if ((ch === '.' || ch === ':') && pulse > .992) ch = '*'; }
      s += ch;
    }
    tspans[y].textContent = s;
  }
  requestAnimationFrame(frame);
}

// --- state sources ---------------------------------------------------------
const CFG = window.LEVIATHAN_CONFIG || null;
const params = new URLSearchParams(location.search);
const showSlider = params.has('preview');
const chainMode = !!(CFG && CFG.worldComputer) && !showSlider;

// preview: Citizens are upgraded in a random order (scattered, not top-to-bottom).
let count = 0, playing = true, lastStep = 0;
const order = Array.from({length: TOTAL}, (_, i) => i);
for (let i = order.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [order[i], order[j]] = [order[j], order[i]]; }
const slider = document.getElementById('slider');
const countEl = document.getElementById('count');
function setCount(c){
  count = Math.max(0, Math.min(TOTAL, Math.round(c)));
  chainStates.fill(false);
  for (let i = 0; i < count; i++) chainStates[order[i]] = true;
  slider.value = count;
  countEl.textContent = count + ' / ' + TOTAL + ' upgraded';
}
function previewTick(ts){
  if (!playing || ts - lastStep < 220) return;
  lastStep = ts;
  if (count < TOTAL) setCount(count + 1);
  else { playing = false; setTimeout(() => { setCount(0); playing = true; lastStep = 0; }, 1800); }
}
slider.addEventListener('input', e => { playing = false; setCount(e.target.value); });

async function ensureEthers(){ if (window.ethers) return; await new Promise((res, rej)=>{ const s = document.createElement('script'); s.src = 'https://cdn.jsdelivr.net/npm/ethers@6.13.4/dist/ethers.umd.min.js'; s.onload = res; s.onerror = rej; document.head.appendChild(s); }); }
async function startChain(){
  try { await ensureEthers(); } catch(_) { return; }
  const provider = new ethers.JsonRpcProvider(CFG.rpcUrl || 'http://127.0.0.1:8545');
  const worldComputer = new ethers.Contract(CFG.worldComputer, ["function states() view returns (bool[])"], provider);
  async function tick(){ try { const s = await worldComputer.states(); for (let i = 0; i < TOTAL; i++) chainStates[i] = !!s[i]; } catch(_) {} }
  tick(); setInterval(tick, 5000);
}

buildStarSeed();
if (chainMode){
  startChain();
} else {
  if (showSlider) document.body.classList.add('preview');
  setCount(0);
  const step = ts => { previewTick(ts); requestAnimationFrame(step); };
  requestAnimationFrame(step);
}
requestAnimationFrame(frame);
</script>
</body>
</html>
"""

html = (HTML.replace("__BASEART__", baseArt)
        .replace("__ARTIST_URL__", ARTIST_URL)
        .replace("__ARTIST__", ARTIST)
        .replace("__YEAR__", YEAR))
open("frontend/index.html", "w").write(html)
print(f"wrote frontend/index.html ({W}x{H})")
