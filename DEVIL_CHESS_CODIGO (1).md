# DEVIL CHESS — Código actualizado

Este archivo contiene el código completo de `index.html` tal como está en el repositorio. No se ha modificado el código del juego.

```html
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>DEVIL CHESS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=UnifrakturCook:wght@700&display=swap" rel="stylesheet">
<style>
* { margin:0; padding:0; box-sizing:border-box; }
body { background:#0a0a0c; color:#e0e0e0; font-family:'Segoe UI',system-ui,sans-serif; overflow:hidden; }
canvas { display:block; background:#111114; }
#ui { position:absolute; inset:0; pointer-events:none; }
#ui > * { pointer-events:auto; }
.screen { position:absolute; inset:0; display:none; flex-direction:column; align-items:center; justify-content:center; background:rgba(10,10,12,0.92); backdrop-filter:blur(4px); }
.screen.active { display:flex; }
h1 { font-size:clamp(2.5rem,6vw,4.5rem); letter-spacing:0.15em; font-weight:800; color:#fff; text-shadow:0 0 20px #ff2244; margin-bottom:0.5rem; }
.intro-screen { background:rgba(8,8,12,0.32); }
.intro-content { width:min(600px,92vw); margin-top:-170px; padding:24px 28px; text-align:center; background:rgba(10,10,14,0.91); border:1px solid #49434a; box-shadow:0 0 35px #000; }
.intro-content h2 { font-size:clamp(1.7rem,4vw,2.4rem); letter-spacing:.12em; color:#fff; }
.intro-lead { color:#ffb7c1; margin:10px 0 18px; }
.intro-rules { text-align:left; line-height:1.55; color:#ddd; }
.intro-rules p { margin:7px 0; }
.intro-rules b { color:#fff; font-family:inherit; }
.intro-hint { color:#ff667c; margin:14px 0 4px; font-size:.9rem; }
#intro-start:disabled { opacity:.45; cursor:wait; }
.subtitle { color:#888; letter-spacing:0.3em; font-size:0.9rem; margin-bottom:2.5rem; }
.btn { background:#1a1a1e; border:1px solid #333; color:#fff; padding:0.85rem 2.2rem; margin:0.4rem; font-size:1rem; letter-spacing:0.1em; cursor:pointer; transition:all 0.15s; min-width:220px; }
.btn:hover { background:#ff2244; border-color:#ff2244; transform:translateY(-1px); }
.btn:active { transform:translateY(0); }
.btn.small { padding:0.5rem 1rem; min-width:auto; font-size:0.85rem; }
.grid { display:flex; flex-wrap:wrap; gap:0.5rem; justify-content:center; max-width:700px; margin:1rem 0; }
.level-btn { width:52px; height:52px; background:#16161a; border:1px solid #333; color:#aaa; font-size:0.9rem; cursor:pointer; }
.level-btn:hover:not(.locked) { background:#ff2244; color:#fff; border-color:#ff2244; }
.level-btn.locked { opacity:0.35; cursor:not-allowed; }
.level-btn.current { border-color:#fff; color:#fff; }
.hud { position:absolute; top:12px; left:12px; right:12px; display:flex; justify-content:space-between; align-items:flex-start; pointer-events:none; font-size:0.85rem; }
.hud > * { pointer-events:auto; }
.hud-box { background:rgba(0,0,0,0.6); padding:0.4rem 0.8rem; border:1px solid #333; }
.progress { height:6px; background:#222; margin-top:4px; width:180px; }
.progress-bar { height:100%; background:#ff2244; width:0%; }
.overlay-msg { text-align:center; }
.overlay-msg h2 { font-size:2rem; margin-bottom:0.5rem; }
.overlay-msg p { color:#aaa; margin-bottom:1.5rem; }
.settings-row { display:flex; align-items:center; gap:1rem; margin:0.6rem 0; }
input[type=range] { accent-color:#ff2244; }
.screen { overflow-y:auto; justify-content:safe center; }
#name-input { font-size:1.1rem; padding:.7rem; margin:.6rem; background:#16161a; color:#fff; border:1px solid #555; text-align:center; }
.ranks { display:flex; flex-wrap:wrap; gap:2rem; justify-content:center; margin:1rem; }
.ranks ol { padding-left:1.6rem; min-width:200px; line-height:1.6; }
#touch { position:fixed; left:0; right:0; bottom:0; display:none; grid-template-columns:72px 1fr 72px; gap:6px; align-items:end; padding:6px; padding-bottom:calc(6px + env(safe-area-inset-bottom, 0px)); touch-action:none; user-select:none; -webkit-user-select:none; }
#touch button { background:rgba(30,30,36,.85); color:#fff; border:1px solid #555; border-radius:6px; font-size:1rem; min-height:36px; touch-action:none; -webkit-touch-callout:none; }
#touch button.on { background:#ff2244; }
#touch button:disabled { opacity:.25; }
#touch .arrow { height:64px; font-size:1.8rem; }
#letters { display:grid; grid-template-columns:repeat(8,1fr); gap:4px; }
@media (orientation:portrait) { #touch { grid-template-columns:1fr 1fr; } #letters { grid-column:1/-1; order:-1; } }
@media (max-height:500px), (max-width:500px) { .intro-content { margin-top:0; padding:12px; font-size:.85rem; } h1 { font-size:2.2rem; } .btn { padding:.45rem 1rem; margin:.2rem; } }
</style>
</head>
<body>
<canvas id="c"></canvas>
<div id="ui">
  <div id="intro" class="screen intro-screen">
    <div class="intro-content">
      <h2>ANTES DE EMPEZAR</h2>
      <p class="intro-lead">Una pieza. Dieciséis peones. Cada sacrificio cuenta.</p>
      <div class="intro-rules">
        <p><b>→</b> Avanza por el escenario. No se puede retroceder.</p>
        <p><b>ESPACIO / ↑</b> Súbete encima de otro peón cercano.</p>
        <p><b>A–P</b> Cambia el peón que controlas.</p>
        <p><b>PINCHOS Y HOYOS</b> La primera muerte se perdona. Después, cada peón perdido desaparece para siempre.</p>
      </div>
      <p class="intro-hint" id="intro-hint">Observa cómo llega tu primer peón...</p>
      <button class="btn" id="intro-start" onclick="beginIntroLevel()" disabled>ESPERA...</button>
    </div>
  </div>
  <div id="name" class="screen active">
    <h1>DEVIL CHESS</h1>
    <p>Escribe tu nombre de usuario</p>
    <input id="name-input" maxlength="16" autocomplete="off" onkeydown="if(event.key==='Enter')saveName()">
    <button class="btn" onclick="saveName()">ENTRAR</button>
  </div>
  <div id="ranking" class="screen">
    <h2>RANKING</h2>
    <p id="player"></p>
    <div class="ranks"><div><h3>MENOS MUERTES</h3><ol id="rank-deaths"></ol></div><div><h3>MENOS TIEMPO</h3><ol id="rank-time"></ol></div></div>
    <p style="color:#888;font-size:.8rem;text-align:center">Cuentan las partidas completas (niveles 1 a 10, sin saltar ninguno).<br>Se guarda solo en este dispositivo.</p>
    <button class="btn" onclick="showScreen('menu')">CONTINUAR</button>
    <button class="btn small" onclick="showScreen('name')">CAMBIAR NOMBRE</button>
  </div>
  <div id="menu" class="screen">
    <h1>DEVIL CHESS</h1>
    <button class="btn" onclick="startGame(1, true)">JUGAR</button>
    <button class="btn" onclick="showScreen('ranking')">RANKING</button>
    <button class="btn" onclick="showScreen('select')">SELECCIONAR NIVEL</button>
    <button class="btn" onclick="showScreen('controls')">CONTROLES</button>
    <button class="btn" onclick="showScreen('settings')">AJUSTES</button>
  </div>
  <div id="select" class="screen">
    <h2 style="margin-bottom:1rem">SELECCIONAR NIVEL</h2>
    <h3 style="letter-spacing:0.2em">PEÓN</h3>
    <div id="worlds"></div>
    <button class="btn" onclick="showScreen('menu')">VOLVER</button>
  </div>
  <div id="controls" class="screen">
    <h2>CONTROLES</h2>
    <div style="margin-top:1rem; text-align:center"><button class="btn small" onclick="showPiece(0)">Peón</button><button class="btn small" onclick="showPiece(1)">Caballo</button><button class="btn small" onclick="showPiece(2)">Alfil</button><button class="btn small" onclick="showPiece(3)">Torre</button><button class="btn small" onclick="showPiece(4)">Reina</button><button class="btn small" onclick="showPiece(5)">Rey</button></div>
    <div style="text-align:left; max-width:480px; line-height:1.7; margin:1rem 0;">
      <div class="piece">
      <b>A-P</b> Poner ese peón al frente<br>
      <b>→</b> Avanzar (no se puede retroceder)<br>
      <b>Espacio / ↑</b> Subirse encima del peón de al lado<br>
      <b>Esc</b> Pausa<br><br>
      No hay salto. Al pulsar una letra controlas a ese peón donde está. Los de detrás le siguen; los de delante (en gris) esperan y se ponen detrás cuando los adelanta. Para pasar un muro, para el grupo contra él, elige el segundo peón y súbete encima del primero.
      </div>
      <div class="piece" hidden><b>Caballo:</b> controles próximamente.</div>
      <div class="piece" hidden><b>Alfil:</b> controles próximamente.</div>
      <div class="piece" hidden><b>Torre:</b> controles próximamente.</div>
      <div class="piece" hidden><b>Reina:</b> controles próximamente.</div>
      <div class="piece" hidden><b>Rey:</b> controles próximamente.</div>
    </div>
    <button class="btn" onclick="showScreen('menu')">VOLVER</button>
  </div>
  <div id="settings" class="screen">
    <h2>AJUSTES</h2>
    <div class="settings-row">
      <span>Sonido</span>
      <input type="range" id="vol" min="0" max="100" value="70" oninput="setVolume(this.value)">
    </div>
    <div class="settings-row">
      <label><input type="checkbox" id="mute" onchange="toggleMute(this.checked)"> Silenciar</label>
    </div>
    <button class="btn" onclick="showScreen('menu')">VOLVER</button>
  </div>
  <div id="hud" class="hud" style="display:none">
    <div class="hud-box">
      <div id="level-info">Nivel 1</div>
      <div class="progress"><div class="progress-bar" id="prog"></div></div>
    </div>
    <div class="hud-box" id="ability-box">Peones: 16</div>
    <button class="btn small" onclick="pauseGame()">PAUSA</button>
  </div>
  <div id="pause" class="screen">
    <h2>PAUSA</h2>
    <button class="btn" onclick="resumeGame()">CONTINUAR</button>
    <button class="btn" onclick="restartLevel()">REINTENTAR</button>
    <button class="btn" onclick="nextLevel()">SALTAR NIVEL</button>
    <button class="btn" onclick="quitToMenu()">MENÚ</button>
  </div>
  <div id="death" class="screen">
    <div class="overlay-msg">
      <h2 id="death-msg">TODOS MURIERON</h2>
      <p id="death-sub">No queda ningún peón.</p>
      <button class="btn" onclick="restartLevel()">REINTENTAR</button>
      <button class="btn" onclick="quitToMenu()">MENÚ</button>
    </div>
  </div>
  <div id="win" class="screen">
    <div class="overlay-msg">
      <h2>NIVEL COMPLETADO</h2>
      <p id="win-stats">Tiempo: 0s</p>
      <button class="btn" id="next-btn" onclick="nextLevel()">SIGUIENTE NIVEL</button>
      <button class="btn" onclick="quitToMenu()">MENÚ</button>
    </div>
  </div>
</div>
<div id="touch">
  <button class="arrow" id="t-up" aria-label="Subir">↑</button>
  <div id="letters"></div>
  <button class="arrow" id="t-right" aria-label="Avanzar">→</button>
</div>
<script>
const canvas = document.getElementById('c');
const ctx = canvas.getContext('2d');
let W = 960, H = 540;
function resize() {
  const scale = Math.min(window.innerWidth / W, window.innerHeight / H);
  canvas.style.width = (W * scale) + 'px';
  canvas.style.height = (H * scale) + 'px';
  canvas.width = W; canvas.height = H;
}
window.addEventListener('resize', resize); resize();

let audioCtx, masterGain, muted = false, volume = 0.7;
function initAudio() {
  if (audioCtx) return;
  audioCtx = new (window.AudioContext || window.webkitAudioContext)();
  masterGain = audioCtx.createGain();
  masterGain.gain.value = volume;
  masterGain.connect(audioCtx.destination);
}
function playTone(freq, dur, type = 'square', vol = 0.12) {
  if (muted || !audioCtx) return;
  const o = audioCtx.createOscillator();
  const g = audioCtx.createGain();
  o.type = type; o.frequency.value = freq;
  g.gain.setValueAtTime(vol, audioCtx.currentTime);
  g.gain.exponentialRampToValueAtTime(0.001, audioCtx.currentTime + dur);
  o.connect(g); g.connect(masterGain);
  o.start(); o.stop(audioCtx.currentTime + dur);
}
function setVolume(v) { volume = v/100; if (masterGain) masterGain.gain.value = muted ? 0 : volume; }
function toggleMute(m) { muted = m; if (masterGain) masterGain.gain.value = muted ? 0 : volume; }

let state = 'menu';
let currentLevel = 1;
let unlocked = 1;
let deaths = 0;
let levelStart = 0;
let paused = false;
let particles = [];
let screenShake = 0;
let level;

const LETTERS = 'ABCDEFGHIJKLMNOP'.split('');
let pawns = [];
let activePawn = 0;
let survivingPawnIds = LETTERS.map((_, id) => id);
let firstDeathRevived = false;
let levelSnapshot = null;
let introStart = 0;
let introLetterReady = false;

const GAP = 17;
function createPawns(sx, sy) {
  pawns = survivingPawnIds.map(id => ({id, x:sx - id*GAP, y:sy, vx:0, vy:0, w:16, h:24, onGround:true, ride:null}));
}
// Se controla al peón donde está: los de delante esperan y se unen cuando los adelanta
function selectPawn(id) {
  const k = pawns.findIndex(p => p.id === id);
  if (k <= 0) return;
  pawns.unshift(pawns.splice(k, 1)[0]);
  pawns.forEach(p => p.vx = 0);
  updateHUD();
}

function showScreen(id) {
  document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
  if (document.getElementById(id)) document.getElementById(id).classList.add('active');
  document.getElementById('hud').style.display = (id === 'menu' || id === 'select' || id === 'controls' || id === 'settings' || id === 'intro' || id === 'name' || id === 'ranking') ? 'none' : 'flex';
  state = id;
  if (document.activeElement) document.activeElement.blur();
}

function startGame(lvl, showIntro = false) {
  run = lvl === 1 ? {deaths:0, frames:0} : null;
  initAudio();
  currentLevel = lvl;
  deaths = 0;
  survivingPawnIds = LETTERS.map((_, id) => id);
  firstDeathRevived = false;
  paused = false;
  if (showIntro) {
    introStart = performance.now();
    introLetterReady = false;
    document.getElementById('intro-start').disabled = true;
    document.getElementById('intro-start').textContent = 'ESPERA...';
    document.getElementById('intro-hint').textContent = 'Observa cómo llega tu primer peón...';
    showScreen('intro');
    if (document.activeElement) document.activeElement.blur();
    return;
  }
  beginLevelNow();
}
function beginIntroLevel() {
  if (!introLetterReady) return;
  beginLevelNow();
}
function beginLevelNow() {
  levelSnapshot = {ids:[...survivingPawnIds], revived:firstDeathRevived, deaths};
  loadLevel(currentLevel);
  document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
  document.getElementById('hud').style.display = 'flex';
  state = 'play';
  if (document.activeElement) document.activeElement.blur();
  paused = false;
  levelStart = performance.now();
}

function loadLevel(n) {
  currentLevel = n;
  level = generateLevel(n);
  createPawns(level.startX, level.startY);
  camera.x = 0;
  particles = [];
  updateHUD();
}

function nextLevel() {
  if (state === 'pause') run = null; // saltar nivel no puntúa
  if (currentLevel < 10) {
    currentLevel++;
    beginLevelNow();
  } else quitToMenu();
}
function restartLevel() { survivingPawnIds=[...levelSnapshot.ids]; firstDeathRevived=levelSnapshot.revived; deaths=levelSnapshot.deaths; loadLevel(currentLevel); document.querySelectorAll('.screen').forEach(s => s.classList.remove('active')); document.getElementById('hud').style.display='flex'; state='play'; paused=false; levelStart=performance.now(); }
function resumeGame() { paused=false; document.querySelectorAll('.screen').forEach(s => s.classList.remove('active')); document.getElementById('hud').style.display='flex'; state='play'; }
function pauseGame() { if (state !== 'play') return; paused=true; showScreen('pause'); }
function quitToMenu() { showScreen('menu'); state='menu'; }

function updateHUD() {
  document.getElementById('level-info').textContent = `Nivel ${currentLevel} · Peones vivos: ${pawns.length}`;
  document.getElementById('ability-box').textContent = `Al frente: ${pawns[0] ? LETTERS[pawns[0].id] : '-'}`;
}

// gaps: [x, ancho] con plataforma móvil. walls: [x, ancho, altura en peones]. spikes: [x, altura]
const LEVELS = [
  {len:800,  walls:[[330,90,1]]},
  {len:850,  walls:[[430,90,1]], spikes:[[260,0]]},
  {len:900,  gaps:[[300,100]], walls:[[560,90,1]]},
  {len:900,  walls:[[360,110,2]], spikes:[[580,0],[620,0]]},
  {len:950,  gaps:[[320,100]], walls:[[560,120,1]], spikes:[[220,0],[620,1]]},
  {len:950,  walls:[[280,70,1],[350,90,2]], spikes:[[560,0],[700,0]]},
  {len:1100, gaps:[[260,100],[760,110]], walls:[[540,90,2]], spikes:[[440,0]]},
  {len:1150, gaps:[[560,110]], walls:[[380,100,1],[800,90,2]], spikes:[[240,0],[280,0],[440,1]]},
  {len:1200, gaps:[[500,120]], walls:[[300,90,2],[720,60,1],[780,60,2]], spikes:[[960,0],[1000,0]]},
  {len:1400, gaps:[[470,110],[880,120]], walls:[[320,80,1],[680,100,2],[1120,80,1]], spikes:[[220,0],[740,2],[1050,0]]}
];
function generateLevel(n) {
  const d = LEVELS[n-1], groundY = 420, platforms = [], movers = [];
  let x = -320;
  for (const [gx, gw] of d.gaps || []) {
    platforms.push({x, y:groundY, w:gx - x, h:100});
    const w = 80, range = (gw - w) / 2 + 8, origin = gx + (gw - w) / 2;
    movers.push({x:origin, y:groundY - 4, w, h:18, vx:0.8 + n * 0.05, range, origin});
    x = gx + gw;
  }
  platforms.push({x, y:groundY, w:d.len - x, h:100});
  for (const [wx, w, h] of d.walls || [])
    platforms.push({x:wx, y:groundY - h*24, w, h:h*24, wall:true});
  const hazards = (d.spikes || []).map(([sx, h]) => ({x:sx, y:groundY - h*24 - 14, w:16, h:14, type:'spike'}));
  return {length:d.len, platforms, hazards, movers, startX:40, startY:groundY - 24,
    goalX:d.len - 80, goalY:groundY - 40};
}

const keys = {};
let climbQueued = false;
window.addEventListener('keydown', e => {
  keys[e.code] = true;
  if (e.code === 'Escape') { if (state === 'play') pauseGame(); else if (state === 'pause') resumeGame(); return; }
  if (state !== 'play') return;
  if (['Space','ArrowUp','ArrowLeft','ArrowRight'].includes(e.code)) e.preventDefault();
  if (!e.repeat && (e.code === 'Space' || e.code === 'ArrowUp')) climbQueued = true;
  const idx = e.key.length === 1 ? LETTERS.indexOf(e.key.toUpperCase()) : -1;
  if (idx !== -1) selectPawn(idx);
});
window.addEventListener('keyup', e => { keys[e.code] = false; });
window.addEventListener('blur', () => { for (const k in keys) keys[k] = false; });

// Cima de la pila de peones que hay al lado de p
function stackTop(p) {
  let top = null;
  for (const q of pawns) {
    if (q === p || Math.abs(q.x - p.x) > 24) continue;
    if (q.y > p.y + 12 || q.y < p.y - 72) continue;
    if (!top || q.y < top.y) top = q;
  }
  return top;
}
function climb(p, q) {
  Object.assign(p, {x:q.x, y:q.y - p.h, vy:0, onGround:true, ride:null});
  playTone(320, 0.08, 'square', 0.08);
}

// Gravedad, muros y apoyo sobre plataformas u otros peones
function step(p) {
  if (p.ride) p.x += p.ride.vx;
  p.x = Math.max(-300, p.x + p.vx);
  let blocked = null;
  for (const w of level.platforms) {
    if (w.wall && rectOverlap(p, w)) {
      p.x = p.x + p.w / 2 < w.x + w.w / 2 ? w.x - p.w : w.x + w.w;
      blocked = w;
    }
  }
  p.vy = Math.min(12, p.vy + 0.45);
  p.y += p.vy;
  p.onGround = false; p.ride = null;
  for (const pl of [...level.platforms, ...level.movers, ...pawns]) {
    if (pl !== p && rectOverlap(p, pl) && p.vy >= 0 && p.y + p.h - p.vy <= pl.y + 10) {
      p.y = pl.y - p.h; p.vy = 0; p.onGround = true;
      if (level.movers.includes(pl)) p.ride = pl;
    }
  }
  return blocked;
}

function updatePawns(dt) {
  const dir = keys['ArrowRight'] ? 1 : 0;
  for (const m of level.movers) {
    m.x += m.vx;
    if (Math.abs(m.x - m.origin) > m.range) m.vx *= -1;
  }
  const lead = pawns[0];
  if (climbQueued && lead.onGround) {
    const q = stackTop(lead);
    if (q && q.y <= lead.y + 4) climb(lead, q);
  }
  climbQueued = false;

  // Primero el líder, luego el grupo en fila
  lead.vx = dir * 2.8;
  step(lead);
  let ahead = lead;
  pawns.filter(p => p !== lead).sort((a, b) => (b.x - a.x) * (dir || 1)).forEach(p => {
    if (p.onGround) p.vx = dir ? dir * Math.max(0, Math.min(2.8, (ahead.x - p.x) * dir - GAP)) : 0;
    const wall = step(p);
    // Ante un muro, usan de escalón a otro peón
    if (wall && p.onGround) {
      const q = stackTop(p);
      if (q && q.y <= wall.y + 1) climb(p, q);
    }
    if ((lead.x - p.x) * (dir || 1) >= 0) ahead = p;
  });

  // Pinchos y hoyos: la primera muerte se perdona; las siguientes son permanentes.
  pawns = pawns.filter(p => {
    const i = level.hazards.findIndex(h => rectOverlap(p, h));
    if (i >= 0) {
      level.hazards.splice(i, 1);
      spawnParticles(p.x + 8, p.y + 12, 12, '#f44');
    } else if (p.y <= H + 50) return true;
    deaths++;
    if (run) run.deaths++;
    playTone(140, 0.2, 'sawtooth', 0.15);
    if (!firstDeathRevived) {
      firstDeathRevived = true;
      p.x = level.startX - p.id * GAP;
      p.y = level.startY;
      p.vx = 0;
      p.vy = 0;
      p.onGround = true;
      p.ride = null;
      return true;
    }
    survivingPawnIds = survivingPawnIds.filter(id => id !== p.id);
    return false;
  });
  updateHUD();
  if (!pawns.length) { die(); return; }
  const front = pawns[0];
  if (front.x > level.goalX) { completeLevel(); return; }

  camera.x = Math.max(-300, Math.min(Math.max(0, level.length - W), front.x - W * 0.45));
  document.getElementById('prog').style.width = Math.max(0, Math.min(100, front.x / level.goalX * 100)) + '%';
}

function rectOverlap(a, b) {
  return a.x < b.x + b.w && a.x + a.w > b.x && a.y < b.y + b.h && a.y + a.h > b.y;
}

function update(dt) {
  if (state !== 'play' || paused) return;
  if (run) run.frames++; // 60 pasos = 1 s de juego
  updatePawns(dt);
  particles.forEach(pt => { pt.x += pt.vx; pt.y += pt.vy; pt.life -= dt; });
  particles = particles.filter(pt => pt.life > 0);
}

function die() {
  playTone(80, 0.4, 'sawtooth', 0.2);
  screenShake = 0.25;
  showScreen('death');
  state = 'death';
}

function completeLevel() {
  if (currentLevel === 10 && run) { saveScore(run); run = null; }
  playTone(520, 0.1); setTimeout(() => playTone(660, 0.12), 90);
  const time = ((performance.now() - levelStart) / 1000).toFixed(1);
  document.getElementById('win-stats').textContent = `Tiempo: ${time}s · Sacrificios: ${deaths}`;
  document.getElementById('next-btn').style.display = currentLevel < 10 ? 'inline-block' : 'none';
  showScreen('win');
  state = 'win';
}

function spawnParticles(x, y, n, col) {
  for (let i = 0; i < n; i++) particles.push({x, y, vx: (Math.random()-0.5)*5, vy: (Math.random()-1)*4, life: 0.5, col});
}

const camera = {x: 0};

function draw() {
  ctx.fillStyle = '#0c0c10';
  ctx.fillRect(0, 0, W, H);
  if (state === 'intro') { drawIntro(performance.now()); return; }
  if (state !== 'play' && state !== 'death' && state !== 'win' && state !== 'pause') return;

  ctx.save();
  ctx.translate(-camera.x, 0);

  for (const pl of level.platforms) {
    ctx.fillStyle = pl.wall ? '#5a5a6e' : '#2a2a32';
    ctx.fillRect(pl.x, pl.y, pl.w, pl.h);
  }
  for (const m of level.movers) {
    ctx.fillStyle = '#3a3a48';
    ctx.fillRect(m.x, m.y, m.w, m.h);
  }

  for (const h of level.hazards) {
    ctx.fillStyle = '#e22';
    ctx.beginPath();
    ctx.moveTo(h.x, h.y + h.h);
    ctx.lineTo(h.x + h.w / 2, h.y);
    ctx.lineTo(h.x + h.w, h.y + h.h);
    ctx.fill();
  }

  ctx.fillStyle = '#fff';
  ctx.fillRect(level.goalX, level.goalY, 6, 40);
  ctx.beginPath();
  ctx.moveTo(level.goalX + 6, level.goalY);
  ctx.lineTo(level.goalX + 22, level.goalY + 10);
  ctx.lineTo(level.goalX + 6, level.goalY + 20);
  ctx.fill();

  // Peones con animación de pasos, balanceo y aterrizaje.
  for (let k = pawns.length - 1; k >= 0; k--) {
    const p = pawns[k], x = p.x + p.w/2, y = p.y + p.h;
    const moving = Math.abs(p.vx) > 0.15;
    const phase = performance.now()/105 + p.id*0.72;
    const bob = moving ? Math.abs(Math.sin(phase))*2.2 : Math.sin(performance.now()/420+p.id)*0.45;
    const tilt = moving ? Math.sin(phase)*0.075 : 0;
    const sx = moving ? 1 + Math.sin(phase*2)*0.045 : 1;
    const sy = moving ? 1 - Math.sin(phase*2)*0.045 : 1;
    ctx.save(); ctx.translate(x,y-bob); ctx.rotate(tilt); ctx.scale(sx,sy);
    drawPawn(ctx,-15,-39,30,40,LETTERS[p.id],k===0); ctx.restore();
    if (k===0) { ctx.strokeStyle='rgba(255,34,68,.85)'; ctx.lineWidth=1.5; ctx.strokeRect(x-18,p.y-5,36,34); }
  }

  for (const pt of particles) {
    ctx.globalAlpha = pt.life * 2;
    ctx.fillStyle = pt.col;
    ctx.fillRect(pt.x - 2, pt.y - 2, 4, 4);
  }
  ctx.globalAlpha = 1;
  ctx.restore();
}

function drawPawn(c,x,y,w,h,letter,leader=false) {
  c.save(); c.translate(x,y); c.scale(w/40,h/54);
  c.lineJoin='round'; c.lineCap='round';
  c.shadowColor=leader?'rgba(255,55,80,.45)':'rgba(0,0,0,.35)'; c.shadowBlur=leader?9:4;
  c.fillStyle='#f5f2e9'; c.strokeStyle='#aaa7a0'; c.lineWidth=2.2;
  c.beginPath(); c.arc(20,9,8,0,Math.PI*2);
  c.moveTo(15,17); c.lineTo(15,21); c.lineTo(11,23); c.lineTo(11,27);
  c.lineTo(7,29); c.lineTo(7,32); c.lineTo(12,34); c.lineTo(13,39);
  c.bezierCurveTo(12,45,7,48,5,50); c.lineTo(35,50);
  c.bezierCurveTo(33,48,28,45,27,39); c.lineTo(28,34); c.lineTo(33,32);
  c.lineTo(33,29); c.lineTo(29,27); c.lineTo(29,23); c.lineTo(25,21);
  c.lineTo(25,17); c.closePath(); c.fill(); c.stroke();
  c.beginPath(); c.moveTo(13,20); c.lineTo(27,20); c.moveTo(9,27); c.lineTo(31,27);
  c.moveTo(6,32); c.lineTo(34,32); c.moveTo(12,35); c.lineTo(28,35);
  c.moveTo(4,49); c.lineTo(36,49); c.moveTo(3,52); c.lineTo(37,52); c.stroke();
  c.shadowBlur=0; c.fillStyle='#151218'; c.textAlign='center'; c.textBaseline='middle';
  c.font='bold 13px "UnifrakturCook","Old English Text MT",serif';
  if(letter) c.fillText(letter,20,42);
  c.restore();
}
function drawIntro(now) {
  const t=(now-introStart)/1000, groundY=405;
  const fall=Math.min(1,t/1.45), eased=1-Math.pow(1-fall,3);
  const y=-70+eased*(groundY+70), landing=Math.max(0,1-Math.abs(t-1.45)/0.28);
  ctx.save(); ctx.translate(W/2,y); ctx.rotate(t<1.45?Math.sin(t*7)*0.08:0);
  ctx.scale(1+landing*0.2,1-landing*0.22);
  drawPawn(ctx,-40,-54,80,108,t>=1.9?'A':'',true); ctx.restore();
  if(t>1.15){ctx.fillStyle='rgba(0,0,0,.42)';ctx.beginPath();ctx.ellipse(W/2,groundY+5,38+landing*12,7,0,0,Math.PI*2);ctx.fill();}
  if(t>=1.9&&!introLetterReady){
    introLetterReady=true;
    document.getElementById('intro-hint').textContent='¡Ha nacido A! Lee las reglas y empieza cuando quieras.';
    const btn=document.getElementById('intro-start');btn.disabled=false;btn.textContent='EMPEZAR NIVEL 1';
  }
}
function showPiece(i) {
  document.querySelectorAll('.piece').forEach((d, k) => d.hidden = k !== i);
}

function buildSelect() {
  const cont = document.getElementById('worlds');
  cont.innerHTML = '';
  const g = document.createElement('div'); g.className = 'grid';
  for (let i = 1; i <= 10; i++) {
    const btn = document.createElement('button');
    btn.className = 'level-btn';
    btn.textContent = i;
    btn.onclick = () => startGame(i);
    g.appendChild(btn);
  }
  cont.appendChild(g);
}
let run = null, playerName = '', scores = {};
try { playerName = localStorage.getItem('dc-name') || ''; scores = JSON.parse(localStorage.getItem('dc-scores')) || {}; } catch (e) {}
function store(k, v) { try { localStorage.setItem(k, v); } catch (e) {} }
document.getElementById('name-input').value = playerName;
function saveName() {
  const n = document.getElementById('name-input').value.trim();
  if (!n) return;
  playerName = n; store('dc-name', n);
  showScreen('ranking');
}
function saveScore(r) {
  const k = '$' + playerName, old = scores[k], time = r.frames / 60;
  scores[k] = {name:playerName, deaths:Math.min(r.deaths, old ? old.deaths : Infinity), time:Math.min(time, old ? old.time : Infinity)};
  store('dc-scores', JSON.stringify(scores));
}
function buildRanking() {
  document.getElementById('player').textContent = `Jugador: ${playerName}`;
  for (const [key, unit] of [['deaths',' muertes'], ['time',' s']]) {
    const list = document.getElementById('rank-' + key);
    const top = Object.values(scores).sort((a, b) => a[key] - b[key]).slice(0, 10);
    list.replaceChildren(...(top.length ? top : [null]).map(e => {
      const li = document.createElement('li');
      li.textContent = e ? `${e.name}: ${key === 'time' ? e.time.toFixed(1) : e.deaths}${unit}` : 'Sin partidas todavía';
      return li;
    }));
  }
}

// Controles táctiles
const touch = document.getElementById('touch');
const isTouch = 'ontouchstart' in window || navigator.maxTouchPoints > 0;
function hold(btn, down, up) {
  btn.addEventListener('pointerdown', e => { e.preventDefault(); btn.classList.add('on'); down(); });
  for (const ev of ['pointerup','pointercancel','pointerleave'])
    btn.addEventListener(ev, () => { btn.classList.remove('on'); if (up) up(); });
}
hold(document.getElementById('t-right'), () => keys.ArrowRight = true, () => keys.ArrowRight = false);
hold(document.getElementById('t-up'), () => climbQueued = true);
const letterButtons = LETTERS.map((letter, id) => {
  const b = document.createElement('button');
  b.textContent = letter;
  hold(b, () => selectPawn(id));
  document.getElementById('letters').appendChild(b);
  return b;
});
touch.addEventListener('contextmenu', e => e.preventDefault());
function updateTouch() {
  const show = isTouch && state === 'play';
  touch.style.display = show ? 'grid' : 'none';
  if (!show) { keys.ArrowRight = false; return; }
  letterButtons.forEach((b, id) => b.disabled = !pawns.some(p => p.id === id));
}

const origShow = showScreen;
showScreen = function(id) {
  if (id === 'select') buildSelect();
  if (id === 'ranking') buildRanking();
  if (id === 'controls') showPiece(0);
  origShow(id);
};

let last = performance.now();
function loop(now) {
  const dt = Math.min(0.033, (now - last) / 1000);
  last = now;
  update(dt);
  draw();
  updateTouch();
  requestAnimationFrame(loop);
}
requestAnimationFrame(loop);
showScreen('name');
</script>
</body>
</html>
```
