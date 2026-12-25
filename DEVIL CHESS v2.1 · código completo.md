# DEVIL CHESS · v2.1 — EL ALFIL

Tercera pieza jugable: **el alfil**. Añadido en TODAS las secciones del juego (partidas, ajustes, controles, niveles y progreso).

## Habilidades del alfil
- **Dash (Q)**: impulso rapidísimo hacia donde te mueves. Dos cargas que se recargan al tocar el suelo.
- **Movimiento aéreo (Espacio)**: salto + planeo. Mantén Espacio en el aire para caer despacio y girar con ← →.
- **Velocidad acumulada**: cuanto más corres en la misma dirección, más velocidad alcanzas (hasta 5.6).
- **Cambio de perspectiva (W / S)**: en los niveles 7–10. Rojo = cerca, amarillo = lejos. W te aleja (te haces más pequeño), S te acerca. Solo puedes pisar plataformas de tu profundidad.

## Los 10 niveles
1. Plataforma larga para aprender el dash.
2. Hoyos: unos con salto, otros solo con dash.
3. Pasillo de la muerte: pinchos que caen del techo.
4. Parkour aéreo con dash sin caerte.
5. Plataformas con pinchos y doble dash.
6. Mezcla de todo lo aprendido.
7. Pop-up de perspectiva (rojo cerca / amarillo lejos, W y S).
8. Perspectiva + dash + pasillos que cambian a mitad.
9. Lo mismo, más complejo.
10. Todo junto, más difícil.

## Controles
← → moverse · Espacio saltar/planear · Q dash · W / S profundidad · ESC pausa

## Cómo publicarlo en GitHub
1. Sube `index.html` a tu repositorio (sustituye el anterior).
2. Abre la página y pulsa **Ctrl + F5** para limpiar la caché.

## Código completo (`index.html`)

```html
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>DEVIL CHESS</title>
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=UnifrakturCook:wght@700&display=swap" rel="stylesheet">
<style>
* { margin:0; padding:0; box-sizing:border-box; }
body { background:#08080a; color:#e0e0e0; font-family:'Segoe UI',system-ui,sans-serif; overflow:hidden; display:flex; align-items:center; justify-content:center; min-height:100vh; }
canvas { display:block; background:#111114; box-shadow:0 0 60px rgba(0,0,0,.8); }
#ui { position:fixed; inset:0; pointer-events:none; }
#ui > * { pointer-events:auto; }
.screen { position:fixed; inset:0; display:none; flex-direction:column; align-items:center; justify-content:center; background:rgba(10,10,12,0.9); backdrop-filter:blur(4px); overflow-y:auto; justify-content:safe center; padding:18px 12px; }
.screen.active { display:flex; }
#intro { background:rgba(8,8,12,0.35); }
#intro .panel { background:rgba(10,10,14,.94); }
h1 { font-size:clamp(2.2rem,5.5vw,4rem); letter-spacing:0.14em; font-weight:800; color:#fff; text-shadow:0 0 20px #ff2244; margin-bottom:0.4rem; text-align:center; }
h2 { font-size:clamp(1.4rem,3vw,2rem); letter-spacing:0.12em; text-align:center; }
h3 { font-size:0.95rem; letter-spacing:0.22em; color:#ffb7c1; font-weight:600; margin:14px 0 8px; text-align:center; }
p { line-height:1.5; }
.sub { color:#8b8b95; font-size:0.85rem; text-align:center; margin:6px 0 4px; max-width:620px; }
.lead { color:#ffb7c1; margin:8px 0 14px; text-align:center; }
.btn { background:#1a1a1e; border:1px solid #333; color:#fff; padding:0.8rem 2rem; margin:0.35rem; font-size:0.98rem; letter-spacing:0.1em; cursor:pointer; transition:all 0.15s; min-width:230px; font-family:inherit; }
.btn:hover { background:#ff2244; border-color:#ff2244; transform:translateY(-1px); }
.btn:active { transform:translateY(0); }
.btn.small { padding:0.45rem 1rem; min-width:auto; font-size:0.82rem; }
.btn.ghost { background:transparent; border-color:#3a3a44; color:#bcbcc6; }
.btn.ghost:hover { background:#22222a; border-color:#666; color:#fff; }
.btn:disabled { opacity:.4; cursor:not-allowed; transform:none; background:#1a1a1e; border-color:#333; }
input[type=text], input[type=password] { font-size:1.02rem; padding:.65rem .8rem; margin:.35rem; background:#16161a; color:#fff; border:1px solid #4a4a54; text-align:center; width:min(320px,80vw); font-family:inherit; }
input:focus { outline:none; border-color:#ff2244; }
.tabs { display:flex; flex-wrap:wrap; gap:6px; justify-content:center; margin:10px 0 4px; }
.tab { background:#141418; border:1px solid #333; color:#9a9aa4; padding:.5rem 1.1rem; letter-spacing:.12em; font-size:.85rem; cursor:pointer; font-family:inherit; }
.tab.active { background:#ff2244; border-color:#ff2244; color:#fff; }
.tab:hover:not(.active) { border-color:#666; color:#ddd; }
.grid { display:flex; flex-wrap:wrap; gap:8px; justify-content:center; max-width:640px; margin:10px 0; }
.level-btn { width:54px; height:54px; background:#16161a; border:1px solid #333; color:#bbb; font-size:0.95rem; cursor:pointer; position:relative; font-family:inherit; }
.level-btn:hover { background:#ff2244; color:#fff; border-color:#ff2244; }
.level-btn.done { border-color:#2f7d4f; color:#8fe0b0; }
.level-btn.done:hover { background:#2f7d4f; color:#fff; border-color:#2f7d4f; }
.hud { position:absolute; top:10px; left:10px; right:10px; display:flex; justify-content:space-between; align-items:flex-start; gap:8px; pointer-events:none; font-size:0.82rem; }
.hud > * { pointer-events:auto; }
.hud-box { background:rgba(0,0,0,0.62); padding:0.4rem 0.7rem; border:1px solid #333; line-height:1.4; }
.progress { height:5px; background:#222; margin-top:5px; width:170px; }
.progress-bar { height:100%; background:#ff2244; width:0%; transition:width .1s linear; }
.overlay-msg { text-align:center; }
.overlay-msg h2 { font-size:2rem; margin-bottom:0.5rem; }
.overlay-msg p { color:#aaa; margin-bottom:1.2rem; }
.settings-row { display:flex; align-items:center; gap:1rem; margin:0.55rem 0; min-width:280px; justify-content:space-between; }
.settings-row label { display:flex; align-items:center; gap:.5rem; color:#ccc; font-size:.9rem; }
input[type=range] { accent-color:#ff2244; width:170px; }
input[type=checkbox] { accent-color:#ff2244; width:16px; height:16px; }
.panel { background:rgba(16,16,20,.85); border:1px solid #2c2c36; padding:16px 20px; margin:8px 0; max-width:660px; width:100%; }
.rules { text-align:left; line-height:1.6; color:#d6d6de; font-size:.92rem; }
.rules p { margin:6px 0; }
.rules b, .rules strong { color:#fff; }
.key { display:inline-block; background:#22222a; border:1px solid #4a4a54; border-radius:4px; padding:1px 7px; font-size:.85em; color:#fff; margin:0 1px; }
#touch { position:fixed; left:0; right:0; bottom:0; display:none; gap:8px; align-items:end; padding:8px; padding-bottom:calc(8px + env(safe-area-inset-bottom, 0px)); touch-action:none; user-select:none; -webkit-user-select:none; z-index:5; }
#touch button { background:rgba(30,30,36,.85); color:#fff; border:1px solid #555; border-radius:8px; font-size:1rem; min-height:44px; touch-action:none; -webkit-touch-callout:none; font-family:inherit; }
#touch button.on { background:#ff2244; }
#touch .arrow { height:66px; font-size:1.6rem; flex:1; }
table { border-collapse:collapse; width:100%; font-size:.85rem; }
th { text-align:left; color:#8b8b95; font-weight:600; letter-spacing:.08em; font-size:.72rem; padding:4px 6px; border-bottom:1px solid #333; }
td { padding:4px 6px; border-bottom:1px solid #1e1e26; }
tr.me td { color:#ff6b82; }
tr.rowbtn { cursor:pointer; }
tr.rowbtn:hover td { background:#17171d; }
.date-cell { color:#7b7b88; font-size:.75rem; padding:2px 6px 8px; }
.cols { display:flex; flex-wrap:wrap; gap:18px; justify-content:center; width:100%; }
#par-body { width:100%; max-width:780px; display:flex; flex-direction:column; align-items:center; }
.col { flex:1 1 260px; min-width:250px; max-width:340px; }
.hint-toggle { color:#6f6f7c; font-size:.72rem; }
.badge { display:inline-block; font-size:.68rem; letter-spacing:.12em; padding:1px 6px; border:1px solid #444; color:#bbb; margin-left:6px; vertical-align:middle; }
.popup-box { width:min(520px,92vw); background:#101014; border:1px solid #49434a; box-shadow:0 0 35px #000; padding:24px; text-align:center; }
.swatch { display:inline-block; width:12px; height:12px; margin-right:6px; vertical-align:middle; }
.err { color:#ff667c; font-size:.85rem; min-height:1.2em; text-align:center; margin-top:4px; }
.who { color:#8b8b95; font-size:.85rem; letter-spacing:.05em; }
.tag { color:#fff; background:#22222a; padding:2px 8px; border:1px solid #3c3c46; font-size:.75rem; letter-spacing:.06em; }
@media (max-width:640px) { .btn { min-width:190px; padding:.65rem 1rem; } .hud { font-size:.72rem; } .progress { width:110px; } .panel { padding:12px; } }

</style>
</head>
<body>
<canvas id="c"></canvas>
<div id="ui">
  <div id="auth" class="screen active">
    <h1>DEVIL CHESS</h1>
    <p class="sub">Una pieza. Dieciséis peones. Cada sacrificio cuenta.</p>
    <div id="auth-ask">
      <p class="lead" style="margin-top:18px">¿Ya has jugado?</p>
      <button class="btn" onclick="authChoice(true)">SÍ, YA TENGO CUENTA</button>
      <button class="btn ghost" onclick="authChoice(false)">NO, SOY NUEVO</button>
    </div>
    <div id="auth-form" style="display:none">
      <p class="lead" id="auth-title">Entra con tu cuenta</p>
      <input id="auth-name" type="text" maxlength="16" autocomplete="username" placeholder="Nombre de usuario">
      <input id="auth-pass" type="password" maxlength="32" autocomplete="current-password" placeholder="Contraseña">
      <p class="err" id="auth-err"></p>
      <button class="btn" id="auth-submit" onclick="authSubmit()">ENTRAR</button>
      <button class="btn ghost small" onclick="authBack()">ATRÁS</button>
    </div>
  </div>

  <div id="menu" class="screen">
    <h1>DEVIL CHESS</h1>
    <p class="who" id="menu-user"></p>
    <button class="btn" onclick="showScreen('pieces')">JUGAR</button>
    <button class="btn" onclick="openPartidas()">TUS PARTIDAS</button>
    <button class="btn" onclick="openSelect()">SELECCIONAR NIVEL</button>
    <button class="btn" onclick="openControls()">CONTROLES</button>
    <button class="btn" onclick="openSettings()">AJUSTES</button>
    <button class="btn" onclick="openProgreso()">PROGRESO</button>
    <button class="btn ghost small" onclick="logout()">CAMBIAR DE USUARIO</button>
  </div>

  <div id="pieces" class="screen">
    <h2>ELIGE PIEZA</h2>
    <p class="sub">Cada pieza tiene sus 10 niveles y su propio ranking.</p>
    <button class="btn" onclick="choosePiece('peon',true)">♟ PEÓN</button>
    <button class="btn" onclick="choosePiece('caballo',true)">♞ CABALLO</button>
    <button class="btn" onclick="choosePiece('alfil',true)">♝ ALFIL</button>
    <button class="btn ghost small" onclick="showScreen('menu')">VOLVER</button>
  </div>

  <div id="diff" class="screen">
    <h2>DIFICULTAD</h2>
    <p class="sub" id="diff-sub">Las vidas extra reviven al peón que muere. Se reinician en cada nivel.</p>
    <button class="btn" onclick="chooseDiff('facil')">FÁCIL · 5 VIDAS EXTRA</button>
    <button class="btn" onclick="chooseDiff('normal')">NORMAL · 2 VIDAS EXTRA</button>
    <button class="btn" onclick="chooseDiff('dificil')">DIFÍCIL · 1 VIDA EXTRA</button>
    <button class="btn ghost small" onclick="showScreen('menu')">VOLVER</button>
  </div>

  <div id="select" class="screen">
    <h2>SELECCIONAR NIVEL</h2>
    <div class="tabs" id="sel-tabs"></div>
    <div id="sel-diff" class="tabs"></div>
    <h3 id="sel-piece-name"></h3>
    <div id="sel-grid"></div>
    <p class="sub" id="sel-info"></p>
    <button class="btn ghost small" onclick="showScreen('menu')">VOLVER</button>
  </div>

  <div id="partidas" class="screen">
    <h2>TUS PARTIDAS</h2>
    <div class="tabs" id="par-tabs"></div>
    <div id="par-diff" class="tabs"></div>
    <div id="par-body"></div>
    <button class="btn ghost small" onclick="showScreen('menu')">VOLVER</button>
  </div>

  <div id="controls" class="screen">
    <h2>CONTROLES</h2>
    <div class="tabs" id="ctl-tabs"></div>
    <div class="panel" id="ctl-body"></div>
    <button class="btn ghost small" onclick="showScreen('menu')">VOLVER</button>
  </div>

  <div id="settings" class="screen">
    <h2>AJUSTES</h2>
    <div class="settings-row"><span>Sonido</span><input type="range" id="vol" min="0" max="100" value="70" oninput="setVolume(this.value)"></div>
    <div class="settings-row"><span>Silenciar</span><label><input type="checkbox" id="mute" onchange="toggleMute(this.checked)"> Todo el sonido</label></div>
    <div class="tabs" id="set-tabs"></div>
    <div class="panel" id="set-body"></div>
    <button class="btn ghost small" onclick="showScreen('menu')">VOLVER</button>
  </div>

  <div id="progreso" class="screen">
    <h2>PROGRESO</h2>
    <div class="panel" id="prog-body" style="max-height:70vh;overflow-y:auto"></div>
    <button class="btn ghost small" onclick="showScreen('menu')">VOLVER</button>
  </div>

  <div id="intro" class="screen">
    <div class="panel" style="max-width:560px;text-align:center;margin-top:auto;margin-bottom:auto">
      <h2 id="intro-title">ANTES DE EMPEZAR</h2>
      <p class="lead" id="intro-lead"></p>
      <div class="rules" id="intro-rules"></div>
      <p class="err" id="intro-hint" style="color:#ff667c">Observa cómo cae tu pieza...</p>
      <button class="btn" id="intro-start" onclick="beginIntroLevel()" disabled>ESPERA...</button>
      <button class="btn ghost small" onclick="quitToMenu()">MENÚ</button>
    </div>
  </div>

  <div id="popup" class="screen">
    <div class="popup-box">
      <h2 id="popup-title" style="margin-bottom:10px"></h2>
      <div class="rules" id="popup-body" style="text-align:left"></div>
      <button class="btn" style="margin-top:16px" onclick="closePopup()">ENTENDIDO</button>
    </div>
  </div>

  <div id="hud" class="hud" style="display:none">
    <div class="hud-box">
      <div id="level-info">Nivel 1</div>
      <div class="progress"><div class="progress-bar" id="prog"></div></div>
    </div>
    <div class="hud-box" id="stats-box">0.0 s · 0 muertes</div>
    <button class="btn small" onclick="pauseGame()">PAUSA</button>
  </div>

  <div id="pause" class="screen">
    <h2>PAUSA</h2>
    <p class="sub" id="pause-info"></p>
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
      <p id="win-stats">Tiempo: 0 s</p>
      <button class="btn" id="next-btn" onclick="nextLevel()">SIGUIENTE NIVEL</button>
      <button class="btn ghost" onclick="quitToMenu()">MENÚ</button>
    </div>
  </div>
</div>
<div id="touch"></div>

<script>
/* ================= NÚCLEO ================= */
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
  try {
    audioCtx = new (window.AudioContext || window.webkitAudioContext)();
    masterGain = audioCtx.createGain();
    masterGain.gain.value = muted ? 0 : volume;
    masterGain.connect(audioCtx.destination);
  } catch (e) { audioCtx = null; }
}
function playTone(freq, dur, type = 'square', vol = 0.12) {
  if (muted || !audioCtx) return;
  const o = audioCtx.createOscillator(), g = audioCtx.createGain();
  o.type = type; o.frequency.value = freq;
  g.gain.setValueAtTime(vol, audioCtx.currentTime);
  g.gain.exponentialRampToValueAtTime(0.001, audioCtx.currentTime + dur);
  o.connect(g); g.connect(masterGain);
  o.start(); o.stop(audioCtx.currentTime + dur);
}
function setVolume(v) { volume = v / 100; if (masterGain) masterGain.gain.value = muted ? 0 : volume; }
function toggleMute(m) { muted = m; if (masterGain) masterGain.gain.value = muted ? 0 : volume; }

/* Teclado: keys = mantenidas, just = pulsadas en este fotograma */
const keys = {}, just = {};
function clearJust() { for (const k in just) delete just[k]; }
window.addEventListener('keydown', e => {
  const c = e.code;
  if (['Space', 'ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight', 'KeyW', 'KeyA', 'KeyS', 'KeyD'].includes(c)) e.preventDefault();
  if (!keys[c]) just[c] = true;
  keys[c] = true;
  if (c === 'Escape') { if (Game.state === 'play') pauseGame(); else if (Game.state === 'pause') resumeGame(); }
  if (Game.state === 'menu' && c === 'Enter') { /* nada */ }
});
window.addEventListener('keyup', e => { keys[e.code] = false; });
window.addEventListener('blur', () => { for (const k in keys) keys[k] = false; });

/* Estado general */
const Game = {
  piece: null, level: 1, diff: 'normal', state: 'auth',
  elapsed: 0, deaths: 0, extraLives: 0, maxLives: 0,
  paused: false, introAt: 0, introReady: false, best: {}
};
let particles = [], screenShake = 0;
function spawnParticles(x, y, n, col) {
  for (let i = 0; i < n; i++) particles.push({ x, y, vx: (Math.random() - 0.5) * 5, vy: (Math.random() - 1) * 4, life: 0.55, col });
}
function updateParticles(dt) {
  for (const p of particles) { p.x += p.vx; p.y += p.vy; p.vy += 0.22; p.life -= dt; }
  particles = particles.filter(p => p.life > 0);
}
function drawParticles() {
  for (const p of particles) {
    ctx.globalAlpha = Math.max(0, p.life * 1.8);
    ctx.fillStyle = p.col;
    ctx.fillRect(p.x - 2, p.y - 2, 4, 4);
  }
  ctx.globalAlpha = 1;
}
function rectOverlap(a, b) { return a.x < b.x + b.w && a.x + a.w > b.x && a.y < b.y + b.h && a.y + a.h > b.y; }
function clamp(v, a, b) { return v < a ? a : v > b ? b : v; }
function lerp(a, b, t) { return a + (b - a) * t; }

/* Pantallas */
function showScreen(id) {
  document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
  const el = document.getElementById(id);
  if (el) el.classList.add('active');
  Game.state = id;
  document.getElementById('hud').style.display = ['play', 'pause', 'death', 'win'].includes(id) ? 'flex' : 'none';
  if (document.activeElement && document.activeElement.blur) document.activeElement.blur();
}

/* HUD */
function fmtTime(t) {
  if (t < 60) return t.toFixed(1) + ' s';
  const m = Math.floor(t / 60), s = Math.floor(t % 60);
  return m + ':' + String(s).padStart(2, '0');
}
function updateHUD() {
  const info = document.getElementById('level-info');
  const st = document.getElementById('stats-box');
  if (!info || !st) return;
  const pn = PIECES[Game.piece] ? PIECES[Game.piece].symbol + ' ' + PIECES[Game.piece].name : '';
  let line = pn + ' · NIVEL ' + Game.level;
  if (Game.piece === 'peon') line += ' · ' + DIFFS[Game.diff].name;
  info.textContent = line;
  let s = fmtTime(Game.elapsed) + ' · ☠ ' + Game.deaths;
  if (Game.piece === 'peon') s += ' · ♥ ' + Game.extraLives;
  st.textContent = s;
  const eng = ENGINES[Game.piece];
  if (eng && eng.progress) {
    const pr = clamp(eng.progress(), 0, 1);
    document.getElementById('prog').style.width = (pr * 100) + '%';
  }
}

/* ================= DATOS: PIEZAS, USUARIOS, PARTIDAS ================= */
const PIECES = {
  peon:    { name: 'PEÓN',    symbol: '♟', levels: 10, playable: true },
  caballo: { name: 'CABALLO', symbol: '♞', levels: 10, playable: true },
  alfil:   { name: 'ALFIL',   symbol: '♝', levels: 10, playable: true }
};
const PIECE_ORDER = ['peon', 'caballo', 'alfil'];
const DIFFS = {
  facil:   { name: 'FÁCIL',   lives: 5 },
  normal:  { name: 'NORMAL',  lives: 2 },
  dificil: { name: 'DIFÍCIL', lives: 1 }
};
const DIFF_ORDER = ['facil', 'normal', 'dificil'];

function store(k, v) { try { localStorage.setItem(k, v); } catch (e) {} }
function read(k, d) { try { const v = localStorage.getItem(k); return v === null ? d : v; } catch (e) { return d; } }
function readJSON(k, d) { try { const v = localStorage.getItem(k); return v ? JSON.parse(v) : d; } catch (e) { return d; } }

let users = readJSON('dc-users', {});
if (typeof users !== 'object' || users === null || Array.isArray(users)) users = {};
let sessionKey = read('dc-session', '') || null;

function hashPass(p) {
  let h = 5381;
  for (let i = 0; i < p.length; i++) h = ((h << 5) + h + p.charCodeAt(i)) | 0;
  return 'h' + (h >>> 0).toString(36) + p.length;
}
function saveUsers() { store('dc-users', JSON.stringify(users)); }
function currentUser() { return sessionKey ? users[sessionKey] || null : null; }
function normName(n) { return n.trim().replace(/\s+/g, ' '); }

/* Migración suave desde versiones antiguas */
(function migrate() {
  try {
    const oldName = read('dc-name', '');
    if (oldName && !Object.keys(users).length) {
      const key = oldName.toLowerCase();
      users[key] = { name: oldName, pass: '', attempts: [], legacy: true };
      store('dc-users', JSON.stringify(users));
    }
  } catch (e) {}
})();

function addAttempt(piece, diff, level, time, deaths) {
  const u = currentUser();
  if (!u) return;
  if (!Array.isArray(u.attempts)) u.attempts = [];
  u.attempts.push({
    piece, diff: piece === 'peon' ? diff : '-', level,
    time: Math.round(time * 10) / 10, deaths, ts: Date.now()
  });
  if (u.attempts.length > 1200) u.attempts = u.attempts.slice(-1200);
  saveUsers();
}
function attemptsFor(piece, diff, level) {
  const u = currentUser();
  if (!u || !Array.isArray(u.attempts)) return [];
  return u.attempts.filter(a => a.piece === piece && a.level === level &&
    (piece !== 'peon' || a.diff === diff));
}
function bestFor(piece, diff, level) {
  const list = attemptsFor(piece, diff, level);
  if (!list.length) return null;
  return {
    time: Math.min(...list.map(a => a.time)),
    deaths: Math.min(...list.map(a => a.deaths))
  };
}
function levelsDone(piece, diff) {
  const set = new Set();
  for (const a of attemptsFor(piece, diff, 0)) set.add(a.level);
  return set;
}
function doneSet(piece, diff) {
  const u = currentUser();
  const set = new Set();
  if (!u || !Array.isArray(u.attempts)) return set;
  for (const a of u.attempts) {
    if (a.piece === piece && (piece !== 'peon' || a.diff === diff)) set.add(a.level);
  }
  return set;
}

/* Ajustes por pieza */
let settings = Object.assign({
  volume: 70, muted: false,
  peonLetters: true, caballoWallHint: true, alfilDashMeter: true, alfilDepthAssist: true
}, readJSON('dc-settings', {}));
function saveSettings() { store('dc-settings', JSON.stringify(settings)); }

/* Fecha y hora */
function fmtDate(ts) {
  const d = new Date(ts);
  const p = n => String(n).padStart(2, '0');
  return p(d.getDate()) + '/' + p(d.getMonth() + 1) + '/' + String(d.getFullYear()).slice(2) + ', ' + p(d.getHours()) + ':' + p(d.getMinutes());
}

/* Progreso */
const PROGRESS = [
  { date: '22/12/26', items: [
    ['1.0', '1 peón blanco con varios obstáculos'],
    ['1.1', 'Creado más peones que se mueven por separado'],
    ['1.2', 'Los peones se mueven juntos y cada uno corresponde a una letra'],
    ['1.3', 'Mejorado diseño de peón y añadido letras y mejorado mapa']
  ]},
  { date: '23/12/26', items: [
    ['1.4', 'Añadido que si un peón muere se queda muerto y regalado 1 vida extra'],
    ['1.5', 'Regalado varias vidas extras para facilitar juego. Movimiento arruinado y más lento'],
    ['1.6', 'Movimiento del peón mejorado (más rápido y con frenada suave), quitadas las vidas regaladas, el peón que hace de escalón ya no pasa y añadido el menú Progreso'],
    ['1.7', 'Arreglado el pegado a la pared del caballo con A y D, saltos de pared más altos, pinchos más permisivos y niveles más fáciles'],
    ['1.8', 'Nombre guardado en el dispositivo y rankings por pieza y nivel, con tiempo y muertes de cada nivel']
  ]},
  { date: '24/12/26', items: [
    ['1.9', 'Caballo mejorado y completado (se puede pegar a la pared y subir por ellas) y mapas acabados (los 10 niveles diseñados). Empezando a trabajar más los rankings y que se guarde tu sesión. También mejoro las instrucciones'],
    ['2.0', 'Los rankings han sido mejorados (se puede ver el orden y fecha y hora). Cada ficha y sus niveles tienen su propio ranking. Y se puede guardar sesión'],
    ['2.0.1', 'Inicio de sesión con contraseña y dificultad del peón (fácil, normal y difícil) con su propio ranking']
  ]},
  { date: '25/12/26', items: [
    ['2.1', 'Añadido el alfil: dash con Q, planeo y cambio de dirección en el aire, velocidad acumulada y cambio de perspectiva con W y S. 10 niveles nuevos y apartados del alfil en Tus partidas, Ajustes y Niveles']
  ]}
];

/* ================= CUENTAS ================= */
let authMode = 'old';

function authChoice(already) {
  authMode = already ? 'old' : 'new';
  document.getElementById('auth-ask').style.display = 'none';
  document.getElementById('auth-form').style.display = 'block';
  document.getElementById('auth-title').textContent = already ? 'Entra con tu cuenta' : 'Crea tu cuenta';
  document.getElementById('auth-submit').textContent = already ? 'ENTRAR' : 'CREAR CUENTA';
  document.getElementById('auth-err').textContent = '';
  const nameEl = document.getElementById('auth-name');
  const passEl = document.getElementById('auth-pass');
  nameEl.value = already ? read('dc-lastname', '') : '';
  passEl.value = '';
  (nameEl.value ? passEl : nameEl).focus();
}
function authBack() {
  document.getElementById('auth-ask').style.display = 'block';
  document.getElementById('auth-form').style.display = 'none';
  document.getElementById('auth-err').textContent = '';
}
function authFail(msg) {
  document.getElementById('auth-err').textContent = msg;
  playTone(150, 0.12, 'sawtooth', 0.1);
}
function authSubmit() {
  const raw = document.getElementById('auth-name').value;
  const pass = document.getElementById('auth-pass').value;
  const name = normName(raw);
  if (name.length < 2) return authFail('Escribe un nombre de al menos 2 letras.');
  if (pass.length < 4) return authFail('La contraseña necesita 4 caracteres como mínimo.');
  const key = name.toLowerCase();
  const u = users[key];
  if (authMode === 'new') {
    if (u) return authFail('Ese nombre ya existe. Elige SÍ, YA TENGO CUENTA.');
    users[key] = { name, pass: hashPass(pass), attempts: [], created: Date.now() };
    saveUsers();
  } else {
    if (!u) return authFail('Ese usuario no existe en este dispositivo. Pulsa NO, SOY NUEVO para crearlo.');
    if (!u.pass) {
      u.pass = hashPass(pass);
      saveUsers();
    } else if (u.pass !== hashPass(pass)) {
      return authFail('Contraseña incorrecta.');
    }
  }
  sessionKey = key;
  store('dc-session', key);
  store('dc-lastname', name);
  initAudio();
  document.getElementById('auth-ask').style.display = 'block';
  document.getElementById('auth-form').style.display = 'none';
  document.getElementById('auth-pass').value = '';
  updateMenuUser();
  showScreen('menu');
  playTone(520, 0.09); setTimeout(() => playTone(700, 0.1), 80);
}
function logout() {
  sessionKey = null;
  store('dc-session', '');
  authBack();
  showScreen('auth');
}
function updateMenuUser() {
  const u = currentUser();
  document.getElementById('menu-user').textContent = u ? 'Jugador: ' + u.name : '';
}
document.getElementById('auth-name').addEventListener('keydown', e => { if (e.key === 'Enter') document.getElementById('auth-pass').focus(); });
document.getElementById('auth-pass').addEventListener('keydown', e => { if (e.key === 'Enter') authSubmit(); });

/* Sesión guardada: entra directo */
function bootSession() {
  if (sessionKey && users[sessionKey]) {
    updateMenuUser();
    showScreen('menu');
  } else {
    sessionKey = null;
    showScreen('auth');
  }
}

/* ================= INTERFAZ: NIVELES, PARTIDAS, CONTROLES, AJUSTES ================= */
const uiSel = { piece: 'peon', diff: 'normal' };
const uiPar = { piece: 'peon', diff: 'normal', level: null };
const uiCtl = { piece: 'peon' };
const uiSet = { piece: 'peon' };

function tabsHTML(items, active, handler) {
  return items.map(it => `<button class="tab ${it[0] === active ? 'active' : ''}" onclick="${handler}('${it[0]}')">${it[1]}</button>`).join('');
}
function pieceTabs(active, handler) {
  return tabsHTML(PIECE_ORDER.map(p => [p, PIECES[p].symbol + ' ' + PIECES[p].name]), active, handler);
}
function diffTabs(active, handler) {
  return tabsHTML(DIFF_ORDER.map(d => [d, DIFFS[d].name]), active, handler);
}

/* ---------- SELECCIONAR NIVEL ---------- */
function openSelect() {
  uiSel.piece = Game.piece || 'peon';
  renderSelect();
  showScreen('select');
}
function selPiece(p) { uiSel.piece = p; renderSelect(); }
function selDiff(d) { uiSel.diff = d; renderSelect(); }
function renderSelect() {
  document.getElementById('sel-tabs').innerHTML = pieceTabs(uiSel.piece, 'selPiece');
  const diffBox = document.getElementById('sel-diff');
  diffBox.innerHTML = uiSel.piece === 'peon' ? diffTabs(uiSel.diff, 'selDiff') : '';
  const done = doneSet(uiSel.piece, uiSel.diff);
  document.getElementById('sel-piece-name').textContent = PIECES[uiSel.piece].symbol + ' ' + PIECES[uiSel.piece].name;
  const grid = document.getElementById('sel-grid');
  grid.className = 'grid';
  grid.innerHTML = '';
  for (let i = 1; i <= 10; i++) {
    const b = document.createElement('button');
    b.className = 'level-btn' + (done.has(i) ? ' done' : '');
    b.textContent = i;
    b.title = PIECE_LEVEL_NAMES[uiSel.piece][i - 1] || '';
    b.onclick = () => startLevel(uiSel.piece, i, uiSel.diff, i === 1);
    grid.appendChild(b);
  }
  document.getElementById('sel-info').textContent = done.size
    ? 'Niveles completados: ' + [...done].sort((a, b2) => a - b2).join(', ')
    : 'Todavía no has completado ningún nivel con esta pieza.';
}

/* ---------- TUS PARTIDAS ---------- */
function openPartidas() {
  uiPar.piece = Game.piece || 'peon';
  uiPar.level = null;
  renderPartidas();
  showScreen('partidas');
}
function parPiece(p) { uiPar.piece = p; uiPar.level = null; renderPartidas(); }
function parDiff(d) { uiPar.diff = d; uiPar.level = null; renderPartidas(); }
function renderPartidas() {
  document.getElementById('par-tabs').innerHTML = pieceTabs(uiPar.piece, 'parPiece');
  document.getElementById('par-diff').innerHTML = uiPar.piece === 'peon' ? diffTabs(uiPar.diff, 'parDiff') : '';
  const body = document.getElementById('par-body');
  if (uiPar.level === null) {
    const done = doneSet(uiPar.piece, uiPar.diff);
    const wrap = document.createElement('div');
    wrap.className = 'grid';
    for (let i = 1; i <= 10; i++) {
      const b = document.createElement('button');
      b.className = 'level-btn' + (done.has(i) ? ' done' : '');
      b.textContent = i;
      b.onclick = () => { uiPar.level = i; renderPartidas(); };
      wrap.appendChild(b);
    }
    body.innerHTML = '<h3>ELIGE NIVEL</h3>';
    body.appendChild(wrap);
    body.insertAdjacentHTML('beforeend', '<p class="sub">Pulsa un nivel para ver tus 10 mejores intentos.</p>');
    return;
  }
  const list = attemptsFor(uiPar.piece, uiPar.diff, uiPar.level);
  const title = PIECES[uiPar.piece].symbol + ' ' + PIECES[uiPar.piece].name + ' · NIVEL ' + uiPar.level +
    (uiPar.piece === 'peon' ? ' · ' + DIFFS[uiPar.diff].name : '');
  let html = `<h3>${title}</h3><p class="sub">${list.length ? 'Pulsa un intento para ver la fecha y la hora.' : ''}</p><div class="cols">`;
  html += '<div class="col"><table><thead><tr><th>#</th><th>TIEMPO</th><th>MUERTES</th></tr></thead><tbody id="tb-time"></tbody></table></div>';
  html += '<div class="col"><table><thead><tr><th>#</th><th>MUERTES</th><th>TIEMPO</th></tr></thead><tbody id="tb-deaths"></tbody></table></div>';
  html += '</div>';
  body.innerHTML = html;
  const byTime = [...list].sort((a, b) => a.time - b.time || a.deaths - b.deaths).slice(0, 10);
  const byDeaths = [...list].sort((a, b) => a.deaths - b.deaths || a.time - b.time).slice(0, 10);
  fillAttemptTable('tb-time', byTime, 'time');
  fillAttemptTable('tb-deaths', byDeaths, 'deaths');
  body.insertAdjacentHTML('beforeend', '<div style="text-align:center;margin-top:10px"><button class="btn ghost small" onclick="uiPar.level=null;renderPartidas()">VOLVER A NIVELES</button></div>');
}
function fillAttemptTable(id, list, mode) {
  const tb = document.getElementById(id);
  if (!list.length) {
    tb.innerHTML = '<tr><td colspan="3" style="color:#7b7b88">Sin intentos todavía</td></tr>';
    return;
  }
  const frag = document.createDocumentFragment();
  list.forEach((a, i) => {
    const tr = document.createElement('tr');
    tr.className = 'rowbtn';
    tr.innerHTML = mode === 'time'
      ? `<td>${i + 1}</td><td>${fmtTime(a.time)}</td><td>${a.deaths}</td>`
      : `<td>${i + 1}</td><td>${a.deaths}</td><td>${fmtTime(a.time)}</td>`;
    const dateRow = document.createElement('tr');
    dateRow.style.display = 'none';
    dateRow.innerHTML = `<td colspan="3" class="date-cell">${fmtDate(a.ts)}</td>`;
    tr.onclick = () => { dateRow.style.display = dateRow.style.display === 'none' ? 'table-row' : 'none'; };
    frag.appendChild(tr); frag.appendChild(dateRow);
  });
  tb.replaceChildren(frag);
}

/* ---------- CONTROLES ---------- */
const CONTROLS = {
  peon: `<p><b>→</b> Avanzar. No se puede retroceder.</p>
    <p><b>ESPACIO</b> Subirte encima del peón de al lado para pasar un muro.</p>
    <p><b>A–P</b> Poner ese peón al frente.</p>
    <p><b>ESC</b> Pausa.</p>
    <p style="color:#9a9aa4">Los peones que van detrás siguen al líder. Los de delante esperan y se colocan detrás cuando los adelantas. Cada peón que muere desaparece; las vidas extra de la dificultad lo reviven al empezar el nivel.</p>`,
  caballo: `<p><b>← →</b> Moverse. Al saltar avanza un poco hacia donde mira.</p>
    <p><b>ESPACIO</b> Saltar.</p>
    <p><b>A / D</b> Mantén para pegarte a la pared izquierda (A) o a la derecha (D) y quedarte quieto. Si sueltas, caes.</p>
    <p><b>SALTO DE PARED</b> Si mantienes la flecha correcta en cada pared (izquierda o derecha; A / D) y estás en esa pared, al darle a Espacio subirás por esa pared.</p>
    <p><b>ESPACIO sin mantener la pared</b> Salta a la pared contraria y pégate con su tecla.</p>
    <p><b>ESC</b> Pausa.</p>`,
  alfil: `<p><b>← →</b> Moverse. Cuanto más tiempo corras en la misma dirección, más velocidad acumulas.</p>
    <p><b>ESPACIO</b> Saltar. Mantenlo en el aire para planear y girar con ← →.</p>
    <p><b>Q</b> Dash: impulso rapidísimo hacia donde te mueves. Tienes dos cargas y se recargan al tocar el suelo.</p>
    <p><b>W / S</b> Cambio de perspectiva (niveles 7 al 10): W te aleja y te hace más pequeño, S te acerca.</p>
    <p><b>PROFUNDIDAD</b> En los niveles de perspectiva el rojo es cerca y el amarillo lejos: solo puedes pisar las plataformas que están a tu profundidad.</p>
    <p><b>ESC</b> Pausa.</p>`
};
function renderControls() {
  document.getElementById('ctl-tabs').innerHTML = pieceTabs(uiCtl.piece, 'ctlPiece');
  document.getElementById('ctl-body').innerHTML = CONTROLS[uiCtl.piece];
}
function ctlPiece(p) { uiCtl.piece = p; renderControls(); }

/* ---------- AJUSTES ---------- */
const SETTINGS_UI = {
  peon: () => `<div class="settings-row"><span>Letras sobre los peones</span><label><input type="checkbox" ${settings.peonLetters ? 'checked' : ''} onchange="setSetting('peonLetters', this.checked)"> Mostrar</label></div>
    <p class="sub" style="text-align:left">Muestra la letra de cada peón para saber a quién controlas.</p>`,
  caballo: () => `<div class="settings-row"><span>Aviso de pared</span><label><input type="checkbox" ${settings.caballoWallHint ? 'checked' : ''} onchange="setSetting('caballoWallHint', this.checked)"> Mostrar</label></div>
    <p class="sub" style="text-align:left">Resalta la pared a la que puedes pegarte y la tecla que toca.</p>`,
  alfil: () => `<div class="settings-row"><span>Medidor de dash</span><label><input type="checkbox" ${settings.alfilDashMeter ? 'checked' : ''} onchange="setSetting('alfilDashMeter', this.checked)"> Mostrar</label></div>
    <div class="settings-row"><span>Ayuda de perspectiva</span><label><input type="checkbox" ${settings.alfilDepthAssist ? 'checked' : ''} onchange="setSetting('alfilDepthAssist', this.checked)"> Mostrar</label></div>
    <p class="sub" style="text-align:left">El medidor enseña tus cargas de dash. La ayuda de perspectiva marca las plataformas que están a tu profundidad.</p>`
};
function renderSettings() {
  document.getElementById('set-tabs').innerHTML = pieceTabs(uiSet.piece, 'setPiece');
  document.getElementById('set-body').innerHTML = SETTINGS_UI[uiSet.piece]();
  document.getElementById('vol').value = settings.volume;
  document.getElementById('mute').checked = settings.muted;
  volume = settings.volume / 100; muted = settings.muted;
  if (masterGain) masterGain.gain.value = muted ? 0 : volume;
}
function setPiece(p) { uiSet.piece = p; renderSettings(); }
function setSetting(k, v) { settings[k] = v; saveSettings(); }
function persistVolume(v) { settings.volume = +v; saveSettings(); }
function persistMute(m) { settings.muted = m; saveSettings(); }

/* ---------- PROGRESO ---------- */
function renderProgress() {
  document.getElementById('prog-body').innerHTML = PROGRESS.map(block =>
    `<h3 style="text-align:left;color:#fff">${block.date}</h3>` +
    block.items.map(([v, txt]) => `<p style="margin:6px 0;color:#d6d6de"><span class="badge">${v}</span> ${txt}</p>`).join('')
  ).join('');
}

/* ================= FLUJO DE JUEGO ================= */
const INTROS = {
  peon: {
    lead: 'Una pieza. Dieciséis peones. Cada sacrificio cuenta.',
    rules: [
      '<b>→</b> Avanza por el escenario. No se puede retroceder.',
      '<b>ESPACIO</b> Súbete encima del peón de al lado para hacer de escalón.',
      '<b>A–P</b> Controla al peón de esa letra donde esté.',
      '<b>PINCHOS Y HOYOS</b> Cada peón que muere desaparece. Las vidas extra de la dificultad lo reviven al empezar el nivel.',
      'El último peón no puede pasar solo: se queda atascado contra el muro.'
    ]
  },
  caballo: {
    lead: 'El caballo salta y trepa por las paredes de la torre.',
    rules: [
      '<b>← →</b> Moverse. Al saltar avanza un poco hacia donde mira.',
      '<b>ESPACIO</b> Saltar.',
      '<b>A / D</b> Mantén para pegarte a la pared izquierda (A) o derecha (D). Si sueltas, caes.',
      'SALTO DE PARED: Si mantienes la flecha correcta en cada pared (izquierda o derecha; A / D) y estás en esa pared, al darle a Espacio subirás por esa pared.',
      '<b>PINCHOS, SIERRAS Y HUECOS</b> Los huecos de la pared tienen pinchos: si te pegas dentro, mueres.'
    ]
  },
  alfil: {
    lead: 'El alfil se mueve en diagonal, pero aquí vuela y se impulsa.',
    rules: [
      '<b>← →</b> Moverse. Cuanto más corras sin cambiar de dirección, más velocidad acumulas.',
      '<b>ESPACIO</b> Saltar. Mantenlo en el aire para planear y cambiar de dirección.',
      '<b>Q</b> Dash: impulso rapidísimo. Tienes dos y se recargan al tocar el suelo.',
      '<b>W / S</b> Cambio de perspectiva en los niveles 7 al 10: W te aleja (más pequeño) y S te acerca.',
      '<b>PINCHOS Y HOYOS</b> Los pinchos que caen del techo avisan antes. El dash es tu escapatoria.'
    ]
  }
};

function choosePiece(piece, fromPlay) {
  Game.piece = piece;
  Game.diff = 'normal';
  if (fromPlay && piece === 'peon') { showScreen('diff'); return; }
  if (fromPlay) { startLevel(piece, 1, 'normal', true); return; }
  openSelect();
}
function chooseDiff(diff) {
  Game.diff = diff;
  startLevel('peon', 1, diff, true);
}

function startLevel(piece, level, diff, showIntro) {
  Game.piece = piece; Game.level = level; Game.diff = diff;
  Game.elapsed = 0; Game.deaths = 0;
  Game.maxLives = piece === 'peon' ? DIFFS[diff].lives : 0;
  Game.extraLives = Game.maxLives;
  Game.paused = false;
  initAudio();
  const eng = ENGINES[piece];
  if (!eng) return;
  if (showIntro) {
    startIntro();
    return;
  }
  eng.load(level, diff);
  particles = [];
  showScreen('play');
  updateHUD();
}
function startIntro() {
  const info = INTROS[Game.piece];
  document.getElementById('intro-title').textContent = 'ANTES DE EMPEZAR';
  document.getElementById('intro-lead').textContent = info.lead;
  document.getElementById('intro-rules').innerHTML = info.rules.map(r => '<p>' + r + '</p>').join('');
  document.getElementById('intro-hint').textContent = 'Observa cómo cae tu pieza...';
  const btn = document.getElementById('intro-start');
  btn.disabled = true; btn.textContent = 'ESPERA...';
  Game.introAt = performance.now();
  Game.introReady = false;
  showScreen('intro');
}
function beginIntroLevel() {
  if (!Game.introReady) return;
  const eng = ENGINES[Game.piece];
  eng.load(Game.level, Game.diff);
  particles = [];
  showScreen('play');
  updateHUD();
}

function pauseGame() {
  if (Game.state !== 'play') return;
  document.getElementById('pause-info').textContent =
    (PIECES[Game.piece] ? PIECES[Game.piece].symbol + ' ' + PIECES[Game.piece].name : '') +
    ' · Nivel ' + Game.level + ' · ' + fmtTime(Game.elapsed) + ' · ' + Game.deaths + ' muertes';
  showScreen('pause');
}
function resumeGame() {
  if (Game.state !== 'pause' && Game.state !== 'popup') return;
  showScreen('play');
}
function restartLevel() {
  startLevel(Game.piece, Game.level, Game.diff, false);
}
function nextLevel() {
  if (Game.level < 10) startLevel(Game.piece, Game.level + 1, Game.diff, false);
  else quitToMenu();
}
function quitToMenu() {
  Game.piece = null;
  updateMenuUser();
  showScreen('menu');
}
function noteDeath() {
  Game.deaths++;
  screenShake = 0.22;
  playTone(120, 0.22, 'sawtooth', 0.16);
  updateHUD();
}
function completeLevel() {
  playTone(520, 0.1); setTimeout(() => playTone(660, 0.12), 90);
  addAttempt(Game.piece, Game.diff, Game.level, Game.elapsed, Game.deaths);
  document.getElementById('win-stats').textContent =
    'Tiempo: ' + fmtTime(Game.elapsed) + ' · Muertes: ' + Game.deaths;
  document.getElementById('next-btn').style.display = Game.level < 10 ? 'inline-block' : 'none';
  showScreen('win');
}
function allPawnsDead(sub) {
  document.getElementById('death-msg').textContent = 'TODOS MURIERON';
  document.getElementById('death-sub').textContent = sub || 'No queda ningún peón.';
  showScreen('death');
  playTone(80, 0.4, 'sawtooth', 0.18);
}

/* Popup genérico (pausa la partida) */
let popupReturn = null;
let popupPrevState = 'play';
function showPopup(title, bodyHTML, cb) {
  document.getElementById('popup-title').textContent = title;
  document.getElementById('popup-body').innerHTML = bodyHTML;
  popupReturn = cb || null;
  popupPrevState = Game.state;
  Game.state = 'popup';
  showScreen('popup');
}
function closePopup() {
  const cb = popupReturn;
  popupReturn = null;
  if (Game.piece) { Game.state = popupPrevState === 'popup' ? 'play' : (popupPrevState || 'play'); if (Game.state !== 'play') Game.state = 'play'; showScreen('play'); if (cb) cb(); }
  else showScreen('menu');
}

/* ================= PIEZA: PEÓN ================= */
const PAWN_LETTERS = 'ABCDEFGHIJKLMNOP'.split('');
const PAWN_GAP = 17;
const PAWN_LEVELS = [
  { len: 800, walls: [[330, 90, 1]] },
  { len: 850, walls: [[430, 90, 1]], spikes: [[260, 0]] },
  { len: 900, gaps: [[300, 100]], walls: [[560, 90, 1]] },
  { len: 900, walls: [[360, 110, 2]], spikes: [[580, 0], [620, 0]] },
  { len: 950, gaps: [[320, 100]], walls: [[560, 120, 1]], spikes: [[220, 0], [620, 1]] },
  { len: 950, walls: [[280, 70, 1], [350, 90, 2]], spikes: [[560, 0], [700, 0]] },
  { len: 1100, gaps: [[260, 100], [760, 110]], walls: [[540, 90, 2]], spikes: [[440, 0]] },
  { len: 1150, gaps: [[560, 110]], walls: [[380, 100, 1], [800, 90, 2]], spikes: [[240, 0], [280, 0], [440, 1]] },
  { len: 1200, gaps: [[500, 120]], walls: [[300, 90, 2], [720, 60, 1], [780, 60, 2]], spikes: [[960, 0], [1000, 0]] },
  { len: 1400, gaps: [[470, 110], [880, 120]], walls: [[320, 80, 1], [680, 100, 2], [1120, 80, 1]], spikes: [[220, 0], [740, 2], [1050, 0]] }
];

const Pawn = {
  pawns: [], survivors: [], level: null, lvl: 1, climbQueued: false, camX: 0, started: false,
  load(lvl, diff) {
    this.lvl = lvl;
    this.survivors = PAWN_LETTERS.map((_, i) => i);
    this.level = this.generate(lvl);
    this.spawn();
    this.camX = 0;
    this.climbQueued = false;
    updateHUD();
  },
  generate(n) {
    const d = PAWN_LEVELS[n - 1], groundY = 420, platforms = [], movers = [];
    let x = -320;
    for (const [gx, gw] of d.gaps || []) {
      platforms.push({ x, y: groundY, w: gx - x, h: 100 });
      const w = 80, range = (gw - w) / 2 + 8, origin = gx + (gw - w) / 2;
      movers.push({ x: origin, y: groundY - 4, w, h: 18, vx: 0.8 + n * 0.05, range, origin });
      x = gx + gw;
    }
    platforms.push({ x, y: groundY, w: d.len - x, h: 100 });
    for (const [wx, w, h] of d.walls || []) platforms.push({ x: wx, y: groundY - h * 24, w, h: h * 24, wall: true });
    const hazards = (d.spikes || []).map(([sx, h]) => ({ x: sx, y: groundY - h * 24 - 14, w: 16, h: 14 }));
    return { length: d.len, platforms, hazards, movers, startX: 40, startY: groundY - 24, goalX: d.len - 80, goalY: groundY - 40 };
  },
  spawn() {
    const { startX, startY } = this.level;
    this.pawns = this.survivors.map(id => ({
      id, x: startX - id * PAWN_GAP, y: startY, vx: 0, vy: 0, w: 16, h: 24, onGround: true, ride: null
    }));
  },
  select(id) {
    const k = this.pawns.findIndex(p => p.id === id);
    if (k <= 0) return;
    this.pawns.unshift(this.pawns.splice(k, 1)[0]);
    this.pawns.forEach(p => { p.vx = 0; });
    playTone(420, 0.05, 'square', 0.06);
    updateHUD();
  },
  top(p) {
    let top = null;
    for (const q of this.pawns) {
      if (q === p) continue;
      if (Math.abs(q.x - p.x) > 26) continue;
      const dy = p.y - q.y;
      if (dy < 2 || dy > 120) continue;
      if (!top || q.y < top.y) top = q;
    }
    return top;
  },
  climb(p, q) {
    p.x = q.x; p.y = q.y - p.h; p.vx = 0; p.vy = 0; p.onGround = true; p.ride = null;
    playTone(320, 0.07, 'square', 0.07);
  },
  step(p) {
    if (p.ride) p.x += p.ride.vx;
    p.x = Math.max(-300, p.x + p.vx);
    let blocked = null;
    for (const w of this.level.platforms) {
      if (w.wall && rectOverlap(p, w)) {
        p.x = (p.x + p.w / 2 < w.x + w.w / 2) ? w.x - p.w : w.x + w.w;
        blocked = w;
      }
    }
    p.vy = Math.min(12, p.vy + 0.45);
    p.y += p.vy;
    p.onGround = false; p.ride = null;
    for (const pl of [...this.level.platforms, ...this.level.movers, ...this.pawns]) {
      if (pl === p) continue;
      if (rectOverlap(p, pl) && p.vy >= 0 && p.y + p.h - p.vy <= pl.y + 10) {
        p.y = pl.y - p.h; p.vy = 0; p.onGround = true;
        if (this.level.movers.includes(pl)) p.ride = pl;
      }
    }
    return blocked;
  },
  update() {
    if (!this.pawns.length) return;
    const dir = keys['ArrowRight'] ? 1 : 0;
    for (const m of this.level.movers) {
      m.x += m.vx;
      if (Math.abs(m.x - m.origin) > m.range) m.vx *= -1;
    }
    const lead = this.pawns[0];
    if (just['Space'] && lead.onGround) {
      const q = this.top(lead);
      if (q && q.y <= lead.y + 4) this.climb(lead, q);
    }
    lead.vx = dir * 3.6;
    this.step(lead);
    let ahead = lead;
    const others = this.pawns.filter(p => p !== lead).sort((a, b) => (b.x - a.x) * (dir || 1));
    for (const p of others) {
      if (p.onGround) {
        const target = dir ? Math.max(0, Math.min(3.6, (ahead.x - p.x) * dir - PAWN_GAP)) : 0;
        p.vx = lerp(p.vx, dir * target, 0.35);
      }
      const wall = this.step(p);
      if (wall && p.onGround) {
        const q = this.top(p);
        if (q && q.y <= wall.y + 1) this.climb(p, q);
      }
      if ((lead.x - p.x) * (dir || 1) >= 0) ahead = p;
    }
    /* Muertes: pinchos y caídas */
    const dead = [];
    for (const p of this.pawns) {
      const i = this.level.hazards.findIndex(h => rectOverlap(p, h));
      let killed = false;
      if (i >= 0) { this.level.hazards.splice(i, 1); killed = true; }
      else if (p.y > H + 40) killed = true;
      if (!killed) continue;
      spawnParticles(p.x + 8, p.y + 12, 12, '#f44');
      noteDeath();
      dead.push(p);
    }
    if (dead.length) {
      for (const p of dead) {
        if (Game.extraLives > 0) {
          Game.extraLives--;
          p.x = this.level.startX - p.id * PAWN_GAP;
          p.y = this.level.startY;
          p.vx = 0; p.vy = 0; p.onGround = true; p.ride = null;
        } else {
          this.survivors = this.survivors.filter(id => id !== p.id);
          this.pawns = this.pawns.filter(q => q !== p);
        }
      }
      updateHUD();
    }
    if (!this.pawns.length) { allPawnsDead('No queda ningún peón.'); return; }
    const front = this.pawns[0];
    if (front.x > this.level.goalX) { completeLevel(); return; }
    this.camX = Math.max(-300, Math.min(Math.max(0, this.level.length - W), front.x - W * 0.45));
    updateHUD();
  },
  progress() {
    if (!this.pawns.length || !this.level) return 0;
    return this.pawns[0].x / this.level.goalX;
  },
  draw() {
    if (!this.level) return;
    ctx.save();
    ctx.translate(-this.camX, 0);
    for (const pl of this.level.platforms) {
      ctx.fillStyle = pl.wall ? '#5a5a6e' : '#2a2a32';
      ctx.fillRect(pl.x, pl.y, pl.w, pl.h);
    }
    for (const m of this.level.movers) { ctx.fillStyle = '#3a3a48'; ctx.fillRect(m.x, m.y, m.w, m.h); }
    for (const h of this.level.hazards) {
      ctx.fillStyle = '#e22';
      ctx.beginPath();
      ctx.moveTo(h.x, h.y + h.h); ctx.lineTo(h.x + h.w / 2, h.y); ctx.lineTo(h.x + h.w, h.y + h.h);
      ctx.fill();
    }
    ctx.fillStyle = '#fff';
    ctx.fillRect(this.level.goalX, this.level.goalY, 6, 40);
    ctx.beginPath();
    ctx.moveTo(this.level.goalX + 6, this.level.goalY);
    ctx.lineTo(this.level.goalX + 22, this.level.goalY + 10);
    ctx.lineTo(this.level.goalX + 6, this.level.goalY + 20);
    ctx.fill();
    for (let k = this.pawns.length - 1; k >= 0; k--) {
      const p = this.pawns[k], x = p.x + p.w / 2, y = p.y + p.h;
      const moving = Math.abs(p.vx) > 0.15;
      const phase = performance.now() / 105 + p.id * 0.72;
      const bob = moving ? Math.abs(Math.sin(phase)) * 2.2 : Math.sin(performance.now() / 420 + p.id) * 0.45;
      const tilt = moving ? Math.sin(phase) * 0.075 : 0;
      const sx = moving ? 1 + Math.sin(phase * 2) * 0.045 : 1;
      const sy = moving ? 1 - Math.sin(phase * 2) * 0.045 : 1;
      ctx.save(); ctx.translate(x, y - bob); ctx.rotate(tilt); ctx.scale(sx, sy);
      drawPawnShape(ctx, -15, -39, 30, 40, settings.peonLetters ? PAWN_LETTERS[p.id] : '', k === 0);
      ctx.restore();
      if (k === 0) { ctx.strokeStyle = 'rgba(255,34,68,.85)'; ctx.lineWidth = 1.5; ctx.strokeRect(x - 18, p.y - 5, 36, 34); }
    }
    drawParticles();
    ctx.restore();
  }
};

function drawPawnShape(c, x, y, w, h, letter, leader) {
  c.save(); c.translate(x, y); c.scale(w / 40, h / 54);
  c.lineJoin = 'round'; c.lineCap = 'round';
  c.shadowColor = leader ? 'rgba(255,55,80,.45)' : 'rgba(0,0,0,.35)'; c.shadowBlur = leader ? 9 : 4;
  c.fillStyle = '#f5f2e9'; c.strokeStyle = '#aaa7a0'; c.lineWidth = 2.2;
  c.beginPath(); c.arc(20, 9, 8, 0, Math.PI * 2);
  c.moveTo(15, 17); c.lineTo(15, 21); c.lineTo(11, 23); c.lineTo(11, 27);
  c.lineTo(7, 29); c.lineTo(7, 32); c.lineTo(12, 34); c.lineTo(13, 39);
  c.bezierCurveTo(12, 45, 7, 48, 5, 50); c.lineTo(35, 50);
  c.bezierCurveTo(33, 48, 28, 45, 27, 39); c.lineTo(28, 34); c.lineTo(33, 32);
  c.lineTo(33, 29); c.lineTo(29, 27); c.lineTo(29, 23); c.lineTo(25, 21);
  c.lineTo(25, 17); c.closePath(); c.fill(); c.stroke();
  c.beginPath(); c.moveTo(13, 20); c.lineTo(27, 20); c.moveTo(9, 27); c.lineTo(31, 27);
  c.moveTo(6, 32); c.lineTo(34, 32); c.moveTo(12, 35); c.lineTo(28, 35);
  c.moveTo(4, 49); c.lineTo(36, 49); c.moveTo(3, 52); c.lineTo(37, 52); c.stroke();
  c.shadowBlur = 0; c.fillStyle = '#151218'; c.textAlign = 'center'; c.textBaseline = 'middle';
  c.font = 'bold 13px "UnifrakturCook","Old English Text MT",serif';
  if (letter) c.fillText(letter, 20, 42);
  c.restore();
}

/* ================= PIEZA: CABALLO ================= */
const H_WALL_L = 330, H_WALL_R = 630;
const H_GRAV = 0.62, H_JUMP = -11.5, H_SPEED = 3.6, H_CROSS_VX = 15.5, H_CROSS_VY = -6.5;

const HORSE_LEVELS = [
  { h: 1400, spikes: [], saws: [], holes: [], cps: [700] },
  { h: 1650, spikes: [['L', 450, 60], ['R', 850, 60], ['L', 1250, 60]], saws: [], holes: [], cps: [600, 1050] },
  { h: 1850, spikes: [['L', 380, 70], ['R', 650, 70], ['L', 950, 70], ['R', 1250, 70], ['L', 1550, 70]], saws: [], holes: [], cps: [700, 1300] },
  { h: 2000, spikes: [['R', 500, 60], ['R', 680, 80], ['L', 950, 80], ['R', 1250, 70], ['L', 1600, 80]], saws: [], holes: [], cps: [750, 1400] },
  { h: 2150, spikes: [['R', 450, 70], ['R', 640, 80], ['L', 900, 80], ['R', 1150, 70], ['L', 1400, 80], ['R', 1700, 70]], saws: [], holes: [], cps: [700, 1450] },
  { h: 2250, spikes: [['L', 400, 70], ['R', 700, 70], ['L', 1050, 70], ['R', 1400, 70], ['L', 1750, 70]], saws: [['x', 480, 700, 150, 0.022], ['x', 480, 1250, 170, 0.026]], holes: [], cps: [750, 1550] },
  { h: 2400, spikes: [['R', 400, 70], ['L', 650, 80], ['R', 950, 70], ['L', 1250, 80], ['R', 1550, 70], ['L', 1900, 80]], saws: [['x', 480, 560, 150, 0.03], ['x', 480, 1080, 160, 0.032], ['y', 620, 1500, 150, 0.028]], holes: [], cps: [800, 1650] },
  { h: 2550, spikes: [['L', 420, 70], ['R', 760, 70], ['L', 1100, 70], ['R', 1450, 70], ['L', 1800, 70], ['R', 2150, 70]], saws: [['x', 480, 600, 150, 0.03], ['x', 480, 1300, 160, 0.034], ['y', 620, 1900, 160, 0.03]], holes: [['L', 950, 70], ['R', 1650, 70], ['L', 2300, 70]], cps: [800, 1750] },
  { h: 2750, spikes: [['R', 380, 70], ['L', 620, 80], ['R', 900, 70], ['L', 1150, 80], ['R', 1430, 70], ['L', 1700, 80], ['R', 2000, 70], ['L', 2300, 80]], saws: [['x', 480, 520, 150, 0.032], ['x', 480, 1050, 160, 0.036], ['y', 620, 1500, 160, 0.032], ['x', 480, 2100, 150, 0.034]], holes: [['L', 800, 70], ['R', 1350, 70], ['L', 1900, 70], ['R', 2450, 70]], cps: [850, 1850] },
  { h: 3000, spikes: [['L', 350, 70], ['R', 580, 70], ['L', 820, 80], ['R', 1060, 70], ['L', 1300, 80], ['R', 1540, 70], ['L', 1780, 80], ['R', 2020, 70], ['L', 2260, 80], ['R', 2500, 70], ['L', 2740, 80]], saws: [['x', 480, 480, 150, 0.036], ['x', 480, 900, 160, 0.04], ['y', 620, 1350, 170, 0.036], ['x', 480, 1750, 150, 0.038], ['x', 480, 2200, 160, 0.042], ['y', 620, 2650, 170, 0.038]], holes: [['L', 700, 60], ['R', 1150, 60], ['L', 1600, 60], ['R', 2050, 60], ['L', 2500, 60]], cps: [900, 1950] }
];

const Horse = {
  lvl: 1, lv: null, player: null, respawn: null, t: 0, camY: 0, goalY: 100, floorY: 0, clock: 0,
  load(lvl) {
    this.lvl = lvl;
    const d = HORSE_LEVELS[lvl - 1];
    this.floorY = d.h - 40;
    this.goalY = 110;
    this.lv = {
      h: d.h,
      spikes: d.spikes.map(([s, y, h]) => ({ side: s, y, h })),
      holes: d.holes.map(([s, y, h]) => ({ side: s, y, h })),
      saws: d.saws.map(([axis, x, y, range, speed]) => ({ axis, x, y, range, speed, base: axis === 'x' ? x : y, phase: Math.random() * 6.28 })),
      cps: d.cps.map(y => ({ x: H_WALL_R - 110, y, w: 110, h: 14, side: 'R' }))
    };
    this.player = { x: H_WALL_L + 120, y: this.floorY - 30, w: 24, h: 30, vx: 0, vy: 0, onGround: true, clinging: false, clingSide: 0, wantCling: 0, crossing: false, facing: 1 };
    this.respawn = { x: this.player.x, y: this.player.y };
    this.camY = Math.max(0, Math.min(this.lv.h - H, this.player.y - H * 0.6));
    this.t = 0; this.clock = 0;
    updateHUD();
  },
  wallKey(side) { return side === 1 ? keys['KeyA'] : keys['KeyD']; },
  wallArrow(side) { return side === 1 ? keys['ArrowLeft'] : keys['ArrowRight']; },
  respawnNow() {
    const p = this.player;
    p.x = this.respawn.x; p.y = this.respawn.y;
    p.vx = 0; p.vy = 0; p.clinging = false; p.wantCling = 0; p.onGround = false;
    this.camY = Math.max(0, Math.min(this.lv.h - H, p.y - H * 0.6));
  },
  die() {
    noteDeath();
    spawnParticles(this.player.x + 12, this.player.y + 15, 14, '#f44');
    this.respawnNow();
  },
  update() {
    if (!this.lv) return;
    const p = this.player, lv = this.lv;
    this.t++;
    const dir = (keys['ArrowRight'] ? 1 : 0) - (keys['ArrowLeft'] ? 1 : 0);
    if (dir) p.facing = dir;

    /* Pegarse a la pared: solo con A (izquierda) o D (derecha) */
    if (p.clinging) {
      if (!this.wallKey(p.clingSide)) {
        p.clinging = false;
      } else {
        p.vx = 0; p.vy = 0;
        const near = p.clingSide === 1 ? Math.abs(p.x - H_WALL_L) < 4 : Math.abs(p.x + p.w - H_WALL_R) < 4;
        if (!near) p.clinging = false;
      }
    }

    /* Salto */
    if (just['Space']) {
      if (p.clinging) {
        const same = this.wallKey(p.clingSide) || this.wallArrow(p.clingSide);
        p.clinging = false;
        if (same) {
          p.vy = H_JUMP; p.vx = 0; p.wantCling = p.clingSide;
          playTone(430, 0.07, 'square', 0.07);
        } else {
          p.vx = p.clingSide === 1 ? H_CROSS_VX : -H_CROSS_VX;
          p.vy = H_CROSS_VY; p.wantCling = 0; p.crossing = true;
          playTone(360, 0.08, 'square', 0.07);
        }
      } else if (p.onGround) {
        p.vy = H_JUMP; p.vx = dir * H_SPEED;
        playTone(380, 0.07, 'square', 0.07);
      }
    }

    /* Física */
    if (!p.clinging) {
      if (!p.crossing) p.vx = dir * H_SPEED;
      p.vy = Math.min(15, p.vy + H_GRAV);
      p.x += p.vx;
      p.y += p.vy;
    }

    /* Topes de pared */
    if (p.x < H_WALL_L) { p.x = H_WALL_L; if (p.vx < 0) p.vx = 0; p.crossing = false; }
    if (p.x + p.w > H_WALL_R) { p.x = H_WALL_R - p.w; if (p.vx > 0) p.vx = 0; p.crossing = false; }

    /* Engancharse a la pared */
    if (!p.clinging && !p.onGround) {
      const nearL = p.x - H_WALL_L < 10 && p.x - H_WALL_L > -2;
      const nearR = H_WALL_R - (p.x + p.w) < 10 && H_WALL_R - (p.x + p.w) > -2;
      if (nearL && this.wallKey(1)) { p.x = H_WALL_L; this.cling(1); }
      else if (nearR && this.wallKey(2)) { p.x = H_WALL_R - p.w; this.cling(2); }
    }
    /* Volver a pegarse tras subir por la misma pared */
    if (!p.clinging && p.wantCling && p.vy >= 0) {
      if (p.wantCling === 1 && p.x - H_WALL_L < 8 && this.wallKey(1)) { p.x = H_WALL_L; this.cling(1); }
      if (p.wantCling === 2 && H_WALL_R - (p.x + p.w) < 8 && this.wallKey(2)) { p.x = H_WALL_R - p.w; this.cling(2); }
    }

    /* Suelo y repisas */
    p.onGround = false;
    if (p.y + p.h >= this.floorY && p.vy >= 0) {
      p.y = this.floorY - p.h; p.vy = 0; p.onGround = true;
    }
    for (const c of lv.cps) {
      if (p.vy >= 0 && p.x + p.w > c.x && p.x < c.x + c.w) {
        const prev = p.y + p.h - p.vy;
        if (prev <= c.y + 8 && p.y + p.h >= c.y) {
          p.y = c.y - p.h; p.vy = 0; p.onGround = true;
          this.respawn = { x: c.x + 40, y: c.y - p.h };
        }
      }
    }
    if (p.onGround) { p.wantCling = 0; p.crossing = false; }

    /* Pinchos, sierras y huecos */
    const px = p.x + 5, py = p.y + 4, pw = p.w - 10, ph = p.h - 6;
    for (const s of lv.spikes) {
      const r = s.side === 'L' ? { x: H_WALL_L, y: s.y, w: 12, h: s.h } : { x: H_WALL_R - 12, y: s.y, w: 12, h: s.h };
      if (px < r.x + r.w && px + pw > r.x && py < r.y + r.h && py + ph > r.y) { this.die(); return; }
    }
    for (const s of lv.holes) {
      const r = s.side === 'L' ? { x: H_WALL_L, y: s.y, w: 24, h: s.h } : { x: H_WALL_R - 24, y: s.y, w: 24, h: s.h };
      if (px < r.x + r.w && px + pw > r.x && py < r.y + r.h && py + ph > r.y) { this.die(); return; }
    }
    for (const s of lv.saws) {
      const sx = s.axis === 'x' ? s.base + Math.sin(this.t * s.speed + s.phase) * s.range : s.x;
      const sy = s.axis === 'y' ? s.base + Math.sin(this.t * s.speed + s.phase) * s.range : s.y;
      s.cx = sx; s.cy = sy;
      const dx = (p.x + p.w / 2) - sx, dy = (p.y + p.h / 2) - sy;
      if (dx * dx + dy * dy < 22 * 22) { this.die(); return; }
    }

    /* Meta: salir por arriba */
    if (p.y < this.goalY) { completeLevel(); return; }

    /* Cámara */
    const target = clamp(p.y - H * 0.62, 0, Math.max(0, lv.h - H));
    this.camY = lerp(this.camY, target, 0.12);
    updateHUD();
  },
  cling(side) {
    const p = this.player;
    p.clinging = true; p.clingSide = side; p.vx = 0; p.vy = 0; p.wantCling = 0; p.crossing = false;
    playTone(500, 0.04, 'sine', 0.05);
  },
  progress() {
    if (!this.player) return 0;
    return 1 - clamp((this.player.y - this.goalY) / (this.floorY - this.goalY), 0, 1);
  },
  draw() {
    if (!this.lv) return;
    const lv = this.lv, cam = this.camY;
    ctx.save();
    ctx.translate(0, -cam);
    /* fondo de torre */
    ctx.fillStyle = '#0e0e13'; ctx.fillRect(H_WALL_L, 0, H_WALL_R - H_WALL_L, lv.h);
    for (let y = 0; y < lv.h; y += 80) {
      ctx.strokeStyle = 'rgba(255,255,255,.03)';
      ctx.beginPath(); ctx.moveTo(H_WALL_L, y); ctx.lineTo(H_WALL_R, y); ctx.stroke();
    }
    /* paredes */
    ctx.fillStyle = '#26262f';
    ctx.fillRect(H_WALL_L - 70, 0, 70, lv.h);
    ctx.fillRect(H_WALL_R, 0, 70, lv.h);
    ctx.fillStyle = 'rgba(255,255,255,.05)';
    for (let y = 0; y < lv.h; y += 56) {
      ctx.fillRect(H_WALL_L - 70, y, 70, 2);
      ctx.fillRect(H_WALL_R, y, 70, 2);
    }
    /* salida */
    const grd = ctx.createLinearGradient(0, this.goalY - 40, 0, this.goalY + 50);
    grd.addColorStop(0, 'rgba(120,255,180,.35)');
    grd.addColorStop(1, 'rgba(120,255,180,0)');
    ctx.fillStyle = grd;
    ctx.fillRect(H_WALL_L, this.goalY - 40, H_WALL_R - H_WALL_L, 90);
    ctx.fillStyle = '#8ef0b8';
    ctx.font = '600 13px system-ui, sans-serif'; ctx.textAlign = 'center';
    ctx.fillText('SALIDA', (H_WALL_L + H_WALL_R) / 2, this.goalY - 6);
    /* suelo */
    ctx.fillStyle = '#2a2a34';
    ctx.fillRect(H_WALL_L - 70, this.floorY, (H_WALL_R - H_WALL_L) + 140, lv.h - this.floorY);
    /* repisas / checkpoints */
    for (const c of lv.cps) {
      ctx.fillStyle = '#3c3c4a';
      ctx.fillRect(c.x, c.y, c.w, c.h);
      ctx.fillStyle = 'rgba(120,255,180,.5)';
      ctx.fillRect(c.x, c.y, c.w, 2);
    }
    /* pinchos de pared */
    for (const s of lv.spikes) {
      ctx.fillStyle = '#e02b40';
      ctx.beginPath();
      if (s.side === 'L') {
        ctx.moveTo(H_WALL_L, s.y); ctx.lineTo(H_WALL_L + 16, s.y + s.h / 2); ctx.lineTo(H_WALL_L, s.y + s.h);
      } else {
        ctx.moveTo(H_WALL_R, s.y); ctx.lineTo(H_WALL_R - 16, s.y + s.h / 2); ctx.lineTo(H_WALL_R, s.y + s.h);
      }
      ctx.closePath(); ctx.fill();
    }
    /* huecos con pinchos dentro */
    for (const s of lv.holes) {
      const hx = s.side === 'L' ? H_WALL_L - 46 : H_WALL_R;
      ctx.fillStyle = '#08080a';
      ctx.fillRect(hx, s.y, 46, s.h);
      ctx.fillStyle = '#e02b40';
      for (let i = 0; i < 3; i++) {
        const yy = s.y + 6 + i * (s.h / 3);
        ctx.beginPath();
        if (s.side === 'L') {
          ctx.moveTo(H_WALL_L, yy); ctx.lineTo(H_WALL_L + 12, yy + 6); ctx.lineTo(H_WALL_L, yy + 12);
        } else {
          ctx.moveTo(H_WALL_R, yy); ctx.lineTo(H_WALL_R - 12, yy + 6); ctx.lineTo(H_WALL_R, yy + 12);
        }
        ctx.fill();
      }
    }
    /* sierras */
    for (const s of lv.saws) {
      const sx = s.axis === 'x' ? s.base + Math.sin(this.t * s.speed + s.phase) * s.range : s.x;
      const sy = s.axis === 'y' ? s.base + Math.sin(this.t * s.speed + s.phase) * s.range : s.y;
      this.drawSaw(sx, sy, 18, this.t);
    }
    /* caballo */
    const p = this.player;
    const bob = p.clinging ? 0 : (p.onGround ? Math.sin(this.t * 0.12) * 0.5 : 0);
    drawGlyph('♞', p.x + p.w / 2, p.y + p.h - 4 + bob, 40, p.clinging ? '#ffe3a0' : '#fff');
    ctx.restore();

    /* aviso de pared */
    if (settings.caballoWallHint && this.player && !this.player.clinging) {
      const p2 = this.player;
      const nearL = Math.abs(p2.x - H_WALL_L) < 70, nearR = Math.abs(H_WALL_R - (p2.x + p2.w)) < 70;
      if (nearL || nearR) {
        ctx.fillStyle = 'rgba(255,227,160,.85)';
        ctx.font = '600 12px system-ui, sans-serif'; ctx.textAlign = 'center';
        ctx.fillText((nearL ? 'A' : 'D') + ' para pegarte', nearL ? H_WALL_L + 60 : H_WALL_R - 60, p2.y - this.camY - 12);
      }
    }
  },
  drawSaw(x, y, r, t) {
    ctx.save(); ctx.translate(x, y); ctx.rotate(t * 0.16);
    ctx.fillStyle = '#c9c9d6';
    ctx.beginPath();
    for (let i = 0; i < 12; i++) {
      const a = (i / 12) * Math.PI * 2, a2 = a + Math.PI / 12;
      ctx.lineTo(Math.cos(a) * r, Math.sin(a) * r);
      ctx.lineTo(Math.cos(a2) * r * 0.62, Math.sin(a2) * r * 0.62);
    }
    ctx.closePath(); ctx.fill();
    ctx.fillStyle = '#7a1a28';
    ctx.beginPath(); ctx.arc(0, 0, r * 0.22, 0, Math.PI * 2); ctx.fill();
    ctx.restore();
  }
};

function drawGlyph(glyph, cx, cy, size, color) {
  ctx.save();
  ctx.textAlign = 'center'; ctx.textBaseline = 'alphabetic';
  ctx.font = size + 'px Georgia, "Times New Roman", serif';
  ctx.shadowColor = 'rgba(0,0,0,.6)'; ctx.shadowBlur = 8;
  ctx.fillStyle = color;
  ctx.fillText(glyph, cx, cy);
  ctx.restore();
}

/* ================= PIEZA: ALFIL ================= */
const B_GRAV = 0.62, B_JUMP = -12.4, B_BASE_MAX = 4.2, B_BOOST_MAX = 5.6, B_ACCEL = 0.72, B_AIR_ACCEL = 0.55;
const B_DASH_V = 16, B_DASH_FRAMES = 7, B_DASH_CD = 9;
const GROUND_Y = 430;
const DEPTH_COLORS = ['#c2354a', '#c98a2e', '#d8c33a'];
const DEPTH_NAMES = ['CERCA', 'MEDIO', 'LEJOS'];

function bp(x, y, w, d = 0, safe) { return { x, y, w, h: 16, d, safe: !!safe }; }
function bg(x, w, d = 0) { return { x, y: GROUND_Y, w, h: 130, d, safe: true }; }
function bs(x, y, w = 16, d = 0, dir = 'up') { return { x, y, w, h: 14, d, dir }; }
function bsw(x, y, axis, range, speed, d = 0) { return { x, y, axis, range, speed, base: axis === 'x' ? x : y, phase: Math.random() * 6.28, d }; }
function bem(x, y, period, d = 0) { return { x, y, period, t: Math.random() * period, d }; }

/* Niveles: plataformas, pinchos, sierras, emisores de pinchos que caen, hoyos */
const BISHOP_LEVELS = [
  /* 1 · Aprende el dash: plataforma larga y llana */
  { len: 3000, depth: false, start: 60, goal: 2860,
    platforms: [bg(0, 3000)],
    hints: [[260, '← → MOVERSE'], [640, 'ESPACIO SALTAR'], [1080, 'MANTÉN ESPACIO EN EL AIRE PARA PLANEAR'],
            [1520, 'Q DASH'], [1960, 'Q OTRA VEZ EN EL AIRE: DOBLE DASH'], [2420, 'CORRE PARA GANAR VELOCIDAD']] },
  /* 2 · Hoyos: unos se pasan con salto y otros con dash */
  { len: 3700, depth: false, start: 60, goal: 3540,
    platforms: [bg(0, 560), bg(680, 520), bg(1400, 460), bg(1980, 500), bg(2680, 900)],
    spikes: [bs(950, GROUND_Y - 14), bs(2200, GROUND_Y - 14)],
    hints: [[220, 'HUECO CORTO: SALTA'], [760, 'HUECO LARGO: DASH'], [1450, 'SALTO'], [2080, 'DASH LARGO'], [2760, 'SALTO']] },
  /* 3 · Pasillo de la muerte: pinchos que caen del techo */
  { len: 4200, depth: false, start: 60, goal: 4050,
    platforms: [bg(0, 700), bg(820, 600), bg(1620, 560), bg(2300, 700), bg(3200, 900)],
    spikes: [bs(400, GROUND_Y - 14), bs(1900, GROUND_Y - 14), bs(2650, GROUND_Y - 14), bs(3700, GROUND_Y - 14)],
    emitters: [bem(240, 40, 155), bem(470, 40, 165), bem(950, 40, 155), bem(1200, 40, 165),
               bem(1750, 40, 155), bem(2050, 40, 165), bem(2450, 40, 155), bem(2750, 40, 165),
               bem(3350, 40, 155), bem(3650, 40, 165), bem(3950, 40, 155)],
    hints: [[300, 'PINCHOS QUE CAEN: DASH PARA PASAR']] },
  /* 4 · Parkour aéreo con dash */
  { len: 3640, depth: false, start: 60, goal: 3480,
    platforms: [bg(0, 460), bp(580, 380, 180, 0, true), bp(880, 330, 170), bp(1170, 380, 180, 0, true),
                bp(1470, 330, 170), bp(1760, 380, 180, 0, true), bp(2060, 340, 170), bp(2350, 390, 180, 0, true),
                bp(2650, 340, 170), bg(2940, 600)],
    hints: [[300, 'SALTA Y DASH EN EL AIRE SIN CAERTE']] },
  /* 5 · Plataformas con pinchos y doble dash */
  { len: 4240, depth: false, start: 60, goal: 4080,
    platforms: [bg(0, 460), bp(580, 380, 240, 0, true), bp(940, 330, 240, 0, true), bp(1300, 380, 240, 0, true),
                bp(1660, 330, 240, 0, true), bp(2100, 330, 240, 0, true), bp(2460, 380, 240, 0, true),
                bp(2820, 350, 240, 0, true), bp(3180, 390, 240, 0, true), bg(3540, 600)],
    spikes: [bs(680, 366), bs(716, 366), bs(1040, 316), bs(1076, 316),
             bs(1400, 366), bs(1436, 366), bs(2560, 366), bs(2596, 366),
             bs(2920, 336), bs(2956, 336), bs(3280, 376), bs(3316, 376)],
    hints: [[260, 'SALTA LOS PINCHOS DE LA PLATAFORMA'], [1900, 'HUECO GRANDE: DOBLE DASH']] },
  /* 6 · Mezcla de todo lo aprendido */
  { len: 4090, depth: false, start: 60, goal: 3930,
    platforms: [bg(0, 500), bg(620, 460), bp(1200, 390, 190, 0, true), bp(1510, 350, 180), bp(1810, 370, 190, 0, true),
                bg(2120, 440), bp(2660, 390, 190, 0, true), bp(2980, 350, 180), bg(3290, 700)],
    spikes: [bs(850, GROUND_Y - 14), bs(2350, GROUND_Y - 14)],
    saws: [bsw(1290, 270, 'x', 70, 0.03), bsw(2300, 300, 'x', 80, 0.032)],
    emitters: [bem(700, 40, 160), bem(3400, 40, 150)],
    hints: [[260, 'TODO LO APRENDIDO, JUNTO']] },
  /* 7 · Perspectiva: rojo cerca, amarillo lejos */
  { len: 3980, depth: true, start: 60, goal: 3830,
    platforms: [bg(0, 560, 0), bg(690, 440, 1), bg(1260, 420, 0), bg(1810, 400, 1),
                bg(2340, 380, 2), bg(2850, 420, 0), bg(3400, 480, 1)],
    spikes: [bs(1500, GROUND_Y - 14, 16, 0), bs(2550, GROUND_Y - 14, 16, 2), bs(3600, GROUND_Y - 14, 16, 1)],
    hints: [[200, 'ROJO: CERCA'], [760, 'SALTA Y PULSA W O S EN EL AIRE'], [1300, 'AMARILLO: LEJOS (W)']] },
  /* 8 · Perspectiva, dash y cambio a mitad */
  { len: 4440, depth: true, start: 60, goal: 4270, shift: 2150,
    platforms: [bg(0, 480, 0), bg(600, 400, 1), bg(1120, 360, 2), bp(1600, GROUND_Y, 180, 1, true), bg(1900, 440, 0),
                bg(2460, 400, 1), bg(2980, 380, 2), bp(3480, GROUND_Y, 180, 0, true), bg(3780, 560, 1)],
    spikes: [bs(2650, GROUND_Y - 14, 16, 1), bs(3100, GROUND_Y - 14, 16, 2), bs(3950, GROUND_Y - 14, 16, 1)],
    saws: [bsw(2100, 300, 'x', 60, 0.03, 0)],
    hints: [[240, 'CAMBIA DE PROFUNDIDAD EN EL AIRE'], [2050, 'LA PERSPECTIVA CAMBIA A MITAD']] },
  /* 9 · Laberinto de perspectivas */
  { len: 4740, depth: true, start: 60, goal: 4570, shift: 2550,
    platforms: [bg(0, 460, 1), bg(580, 400, 0), bg(1100, 380, 2), bg(1600, 360, 1), bp(2080, 370, 180, 2, true),
                bg(2380, 380, 0), bg(2880, 360, 1), bg(3360, 340, 2), bp(3820, 370, 180, 1, true), bg(4120, 520, 0)],
    spikes: [bs(680, GROUND_Y - 14, 16, 0), bs(3050, GROUND_Y - 14, 16, 1), bs(4300, GROUND_Y - 14, 16, 0)],
    saws: [bsw(1180, 320, 'x', 60, 0.034, 2), bsw(3450, 300, 'x', 70, 0.036, 2)],
    emitters: [bem(2450, 40, 160, 0), bem(3900, 40, 150, 1)],
    hints: [[200, 'MEZCLA DE PROFUNDIDADES']] },
  /* 10 · El último vuelo */
  { len: 5150, depth: true, start: 60, goal: 4980, shift: 2400,
    platforms: [bg(0, 420, 0), bg(530, 360, 2), bg(1000, 360, 1), bg(1470, 320, 0), bp(1900, GROUND_Y, 160, 2, true),
                bg(2170, 320, 1), bg(2600, 320, 2), bp(3120, GROUND_Y, 160, 0, true), bg(3400, 320, 1),
                bp(3830, GROUND_Y, 160, 2, true), bg(4100, 320, 0), bg(4530, 520, 1)],
    spikes: [bs(640, GROUND_Y - 14, 16, 2), bs(1600, GROUND_Y - 14, 16, 0), bs(4300, GROUND_Y - 14, 16, 0),
             bs(4700, GROUND_Y - 14, 16, 1)],
    saws: [bsw(1150, 300, 'x', 70, 0.038, 1), bsw(2350, 290, 'x', 70, 0.04, 1),
           bsw(3550, 310, 'x', 70, 0.042, 1), bsw(4750, 300, 'x', 70, 0.044, 1)],
    emitters: [bem(1850, 40, 150, 0), bem(2700, 40, 145, 2), bem(3600, 40, 150, 1), bem(4400, 40, 145, 0)],
    hints: [[200, 'TODO A LA VEZ']] }
];


const Bishop = {
  lvl: 1, lv: null, p: null, camX: 0, t: 0, fallers: [], respawn: null, shiftMsg: 0, dashTrail: [],
  load(lvl) {
    this.lvl = lvl;
    const d = BISHOP_LEVELS[lvl - 1];
    this.lv = {
      len: d.len, depth: !!d.depth, goalX: d.goal, start: d.start,
      platforms: d.platforms.map(o => ({ ...o })),
      spikes: (d.spikes || []).map(o => ({ ...o })),
      saws: (d.saws || []).map(o => ({ ...o })),
      emitters: (d.emitters || []).map(o => ({ ...o })),
      hints: d.hints || [], shift: d.shift || 0, shiftDone: false
    };
    this.p = {
      x: d.start, y: GROUND_Y - 26, w: 20, h: 26, vx: 0, vy: 0, onGround: true,
      depth: 0, face: 1, dashT: 0, dashDir: 1, charges: 2, dashCD: 0, boost: 0,
      glide: 1, depthCD: 0
    };
    const startPlat = this.lv.platforms.find(pl => d.start >= pl.x && d.start < pl.x + pl.w && Math.abs(pl.y - GROUND_Y) < 40);
    if (startPlat) this.p.depth = startPlat.d;
    this.respawn = { x: d.start, y: GROUND_Y - 26, depth: this.p.depth };
    this.camX = 0; this.t = 0; this.fallers = []; this.shiftMsg = 0; this.dashTrail = [];
    updateHUD();
  },
  maxSpeed() { return B_BASE_MAX + (B_BOOST_MAX - B_BASE_MAX) * this.p.boost; },
  supportAt(x, bottom, depth) {
    for (const pl of this.lv.platforms) {
      if (pl.d !== depth) continue;
      if (x + 20 > pl.x && x < pl.x + pl.w && Math.abs(bottom - pl.y) < 6) return pl;
    }
    return null;
  },
  die() {
    noteDeath();
    spawnParticles(this.p.x + 10, this.p.y + 13, 14, '#f66');
    const r = this.respawn;
    Object.assign(this.p, {
      x: r.x, y: r.y, vx: 0, vy: 0, onGround: true, depth: r.depth,
      dashT: 0, dashCD: 0, charges: 2, glide: 1, boost: 0
    });
    this.fallers = [];
    updateHUD();
  },
  update() {
    if (!this.lv) return;
    const p = this.p, lv = this.lv;
    this.t++;
    const dir = (keys['ArrowRight'] ? 1 : 0) - (keys['ArrowLeft'] ? 1 : 0);
    if (dir) p.face = dir;

    /* Cambio de perspectiva: W aleja (más pequeño), S acerca */
    if (lv.depth) {
      if (p.depthCD > 0) p.depthCD--;
      const wantW = just['KeyW'] || just['ArrowUp'];
      const wantS = just['KeyS'] || just['ArrowDown'];
      if (p.depthCD === 0 && (wantW || wantS)) {
        const nd = clamp(p.depth + (wantW ? 1 : -1), 0, 2);
        if (nd !== p.depth) {
          if (p.onGround) {
            if (this.supportAt(p.x, p.y + p.h, nd)) { p.depth = nd; p.depthCD = 7; }
          } else { p.depth = nd; p.depthCD = 7; }
          playTone(wantW ? 300 : 480, 0.06, 'sine', 0.07);
        }
      }
    }

    /* Carrera con velocidad acumulada */
    const max = this.maxSpeed();
    if (p.dashT === 0) {
      if (dir) {
        if (Math.sign(p.vx) === -dir && Math.abs(p.vx) > 0.5) p.boost *= 0.3;
        p.vx += dir * (p.onGround ? B_ACCEL : B_AIR_ACCEL);
        p.vx = clamp(p.vx, -max, max);
        if (Math.abs(p.vx) > 3.4 && Math.sign(p.vx) === dir) p.boost = Math.min(1, p.boost + 0.022);
      } else if (p.onGround) {
        p.vx *= 0.78;
        if (Math.abs(p.vx) < 0.1) p.vx = 0;
      } else {
        p.vx *= 0.985;
      }
    }

    /* Salto y planeo */
    if (just['Space'] && p.onGround) {
      p.vy = B_JUMP; p.onGround = false;
      playTone(420, 0.06, 'square', 0.06);
    }
    if (!p.onGround && keys['Space'] && p.vy > 0 && p.glide > 0) {
      p.vy = Math.min(p.vy, 2.1);
      p.glide = Math.max(0, p.glide - 0.014);
    }

    /* Dash */
    if (p.dashCD > 0) p.dashCD--;
    if (just['KeyQ'] && p.charges > 0 && p.dashCD === 0) {
      p.dashT = B_DASH_FRAMES;
      p.dashDir = dir || p.face;
      p.face = p.dashDir;
      p.vy = 0;
      p.charges--;
      p.dashCD = B_DASH_CD;
      playTone(700, 0.09, 'sawtooth', 0.09);
      spawnParticles(p.x + 10, p.y + 13, 8, '#9fd0ff');
    }
    if (p.dashT > 0) {
      p.dashT--;
      p.vy = 0;
      p.vx = p.dashDir * B_DASH_V;
      this.dashTrail.push({ x: p.x + 10, y: p.y + 13, life: 0.25 });
      if (p.dashT === 0) p.vx = p.dashDir * Math.min(max, 5);
    }
    for (const d of this.dashTrail) d.life -= 0.03;
    this.dashTrail = this.dashTrail.filter(d => d.life > 0);

    /* Física */
    if (p.dashT === 0) p.vy = Math.min(14, p.vy + B_GRAV);
    const prevBottom = p.y + p.h;
    p.x += p.vx;
    p.y += p.vy;
    if (p.x < 0) { p.x = 0; p.vx = 0; }

    /* Aterrizaje */
    p.onGround = false;
    if (p.vy >= 0) {
      for (const pl of lv.platforms) {
        if (pl.d !== p.depth) continue;
        if (p.x + p.w <= pl.x || p.x >= pl.x + pl.w) continue;
        if (prevBottom <= pl.y + 8 && p.y + p.h >= pl.y) {
          p.y = pl.y - p.h; p.vy = 0; p.onGround = true;
          p.charges = 2; p.glide = 1;
          if (pl.w >= 120 || pl.safe) this.respawn = { x: clamp(p.x, pl.x + 10, pl.x + pl.w - 30), y: pl.y - p.h, depth: pl.d };
          break;
        }
      }
    }
    /* ¿Sigue de pie? */
    if (p.onGround) {
      const sup = this.supportAt(p.x, p.y + p.h, p.depth);
      if (!sup) { p.onGround = false; }
      else { p.charges = 2; p.glide = 1; }
    }

    /* Caída al vacío */
    if (p.y > H + 80) { this.die(); return; }

    /* Pinchos */
    for (const s of lv.spikes) {
      if (s.d !== p.depth) continue;
      const r = { x: s.x + 3, y: s.y + 3, w: s.w - 6, h: s.h - 3 };
      if (rectOverlap(p, r)) { this.die(); return; }
    }
    /* Sierras */
    for (const s of lv.saws) {
      const sx = s.axis === 'x' ? s.base + Math.sin(this.t * s.speed + s.phase) * s.range : s.x;
      const sy = s.axis === 'y' ? s.base + Math.sin(this.t * s.speed + s.phase) * s.range : s.y;
      s.cx = sx; s.cy = sy;
      if (s.d !== p.depth) continue;
      const dx = p.x + p.w / 2 - sx, dy = p.y + p.h / 2 - sy;
      if (dx * dx + dy * dy < 20 * 20) { this.die(); return; }
    }
    /* Pinchos que caen */
    for (const e of lv.emitters) {
      if (e.d !== p.depth) continue;
      e.t++;
      if (Math.abs(p.x - e.x) > 640) continue;
      if (e.t % e.period === 0) this.fallers.push({ x: e.x, y: e.y + 20, vy: 0, d: e.d });
    }
    for (const f of this.fallers) {
      f.vy = Math.min(13, f.vy + 0.55);
      f.y += f.vy;
      if (f.d === p.depth && rectOverlap(p, { x: f.x + 2, y: f.y, w: 12, h: 16 })) { this.die(); return; }
    }
    this.fallers = this.fallers.filter(f => f.y < H + 60);

    /* Cambio de perspectiva a mitad del nivel */
    if (lv.shift && !lv.shiftDone && p.x > lv.shift) {
      lv.shiftDone = true;
      for (const pl of lv.platforms) pl.d = 2 - pl.d;
      for (const s of lv.spikes) s.d = 2 - s.d;
      for (const s of lv.saws) s.d = 2 - s.d;
      for (const e of lv.emitters) e.d = 2 - e.d;
      p.depth = 2 - p.depth;
      this.respawn.depth = 2 - this.respawn.depth;
      this.fallers = [];
      this.shiftMsg = 150;
      playTone(220, 0.3, 'sine', 0.14);
      screenShake = 0.3;
    }
    if (this.shiftMsg > 0) this.shiftMsg--;

    /* Meta */
    if (p.x + p.w > lv.goalX) { completeLevel(); return; }

    this.camX = clamp(p.x - W * 0.38, 0, Math.max(0, lv.len - W));
    updateHUD();
  },
  progress() {
    if (!this.p || !this.lv) return 0;
    return (this.p.x - this.lv.start) / (this.lv.goalX - this.lv.start);
  },
  draw() {
    if (!this.lv) return;
    const lv = this.lv, p = this.p;
    /* fondo */
    const g = ctx.createLinearGradient(0, 0, 0, H);
    g.addColorStop(0, '#0b0b12'); g.addColorStop(1, '#14141c');
    ctx.fillStyle = g; ctx.fillRect(0, 0, W, H);
    /* suelo lejano decorativo */
    ctx.strokeStyle = 'rgba(255,255,255,.04)';
    for (let i = 0; i < 30; i++) {
      const x = (i * 140 - this.camX * 0.3) % (W + 140) - 70;
      ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, H); ctx.stroke();
    }
    ctx.save();
    ctx.translate(-this.camX, 0);

    /* plataformas */
    for (const pl of lv.platforms) {
      const col = lv.depth ? DEPTH_COLORS[pl.d] : '#2a2a34';
      const active = !lv.depth || pl.d === p.depth;
      ctx.globalAlpha = active ? 1 : 0.22;
      ctx.fillStyle = col;
      ctx.fillRect(pl.x, pl.y, pl.w, pl.h);
      if (lv.depth) {
        ctx.fillStyle = 'rgba(255,255,255,.35)';
        ctx.fillRect(pl.x, pl.y, pl.w, 2);
      }
      ctx.globalAlpha = 1;
    }
    /* pinchos */
    for (const s of lv.spikes) {
      const active = !lv.depth || s.d === p.depth;
      ctx.globalAlpha = active ? 1 : 0.2;
      ctx.fillStyle = lv.depth ? DEPTH_COLORS[s.d] : '#e02b40';
      ctx.beginPath();
      ctx.moveTo(s.x, s.y + s.h); ctx.lineTo(s.x + s.w / 2, s.y); ctx.lineTo(s.x + s.w, s.y + s.h);
      ctx.closePath(); ctx.fill();
      ctx.globalAlpha = 1;
    }
    /* emisores del techo */
    for (const e of lv.emitters) {
      const active = !lv.depth || e.d === p.depth;
      const near = (e.t % e.period) > e.period - 26;
      ctx.globalAlpha = active ? 1 : 0.2;
      ctx.fillStyle = near ? '#ff5566' : '#3a3a46';
      ctx.fillRect(e.x - 6, e.y, 24, 16);
      ctx.fillStyle = 'rgba(255,60,90,' + (near ? 0.35 : 0.1) + ')';
      ctx.beginPath(); ctx.moveTo(e.x - 4, e.y + 16); ctx.lineTo(e.x + 18, e.y + 16); ctx.lineTo(e.x + 7, e.y + 60); ctx.closePath(); ctx.fill();
      ctx.globalAlpha = 1;
    }
    /* sierras */
    for (const s of lv.saws) {
      const sx = s.axis === 'x' ? s.base + Math.sin(this.t * s.speed + s.phase) * s.range : s.x;
      const sy = s.axis === 'y' ? s.base + Math.sin(this.t * s.speed + s.phase) * s.range : s.y;
      const active = !lv.depth || s.d === p.depth;
      ctx.globalAlpha = active ? 1 : 0.2;
      this.drawSaw(sx, sy, 16, this.t);
      ctx.globalAlpha = 1;
    }
    /* pinchos que caen */
    for (const f of this.fallers) {
      ctx.fillStyle = '#e02b40';
      ctx.beginPath(); ctx.moveTo(f.x, f.y + 16); ctx.lineTo(f.x + 8, f.y - 10); ctx.lineTo(f.x + 16, f.y + 16); ctx.closePath(); ctx.fill();
    }
    /* meta */
    const gx = lv.goalX;
    ctx.fillStyle = '#fff'; ctx.fillRect(gx, GROUND_Y - 120, 6, 120);
    ctx.fillStyle = '#8ef0b8';
    ctx.beginPath(); ctx.moveTo(gx + 6, GROUND_Y - 118); ctx.lineTo(gx + 46, GROUND_Y - 104); ctx.lineTo(gx + 6, GROUND_Y - 88); ctx.closePath(); ctx.fill();
    /* pistas */
    ctx.textAlign = 'center'; ctx.font = '600 13px system-ui, sans-serif';
    for (const [hx, txt] of lv.hints) {
      ctx.fillStyle = 'rgba(190,190,210,.5)';
      ctx.fillText(txt, hx, 180);
    }
    /* rastro de dash */
    for (const d of this.dashTrail) {
      ctx.globalAlpha = d.life;
      ctx.fillStyle = '#9fd0ff';
      ctx.beginPath(); ctx.arc(d.x, d.y, 6, 0, Math.PI * 2); ctx.fill();
    }
    ctx.globalAlpha = 1;
    /* alfil */
    const psc = 1 - p.depth * 0.13;
    const aura = lv.depth ? DEPTH_COLORS[p.depth] : '#9fd0ff';
    ctx.save();
    ctx.translate(p.x + p.w / 2, p.y + p.h + 2);
    ctx.scale(psc, psc);
    ctx.globalAlpha = 0.5;
    ctx.strokeStyle = aura; ctx.lineWidth = 2;
    ctx.beginPath(); ctx.ellipse(0, 2, 18, 5, 0, 0, Math.PI * 2); ctx.stroke();
    ctx.globalAlpha = 1;
    drawGlyph('♝', 0, 0, 40, '#fff');
    ctx.restore();
    ctx.restore();

    /* aviso de cambio de perspectiva */
    if (this.shiftMsg > 0) {
      ctx.globalAlpha = Math.min(1, this.shiftMsg / 40);
      ctx.fillStyle = 'rgba(216,195,58,.92)';
      ctx.font = '700 26px system-ui, sans-serif'; ctx.textAlign = 'center';
      ctx.fillText('LA PERSPECTIVA HA CAMBIADO', W / 2, 120);
      ctx.globalAlpha = 1;
    }
    /* estado de profundidad */
    if (lv.depth) {
      ctx.textAlign = 'left';
      ctx.font = '600 13px system-ui, sans-serif';
      ctx.fillStyle = DEPTH_COLORS[p.depth];
      ctx.fillText('PROFUNDIDAD: ' + DEPTH_NAMES[p.depth] + '  (W lejos · S cerca)', 16, H - 60);
    }
    /* cargas de dash */
    if (settings.alfilDashMeter) {
      for (let i = 0; i < 2; i++) {
        ctx.fillStyle = i < p.charges ? '#9fd0ff' : 'rgba(120,140,170,.25)';
        ctx.fillRect(W - 76 + i * 30, H - 58, 22, 8);
      }
      ctx.textAlign = 'right';
      ctx.font = '600 11px system-ui, sans-serif';
      ctx.fillStyle = 'rgba(200,210,225,.6)';
      ctx.fillText('DASH', W - 84, H - 51);
    }
    /* ayuda de perspectiva */
    if (lv.depth && settings.alfilDepthAssist) {
      ctx.textAlign = 'center';
      ctx.font = '600 12px system-ui, sans-serif';
      ctx.fillStyle = DEPTH_COLORS[p.depth];
      ctx.globalAlpha = 0.8;
      ctx.fillText('Solo puedes pisar las plataformas ' + DEPTH_NAMES[p.depth].toLowerCase(), W / 2, H - 34);
      ctx.globalAlpha = 1;
    }
  },
  drawSaw(x, y, r, t) {
    ctx.save(); ctx.translate(x, y); ctx.rotate(t * 0.18);
    ctx.fillStyle = '#c9c9d6';
    ctx.beginPath();
    for (let i = 0; i < 12; i++) {
      const a = (i / 12) * Math.PI * 2, a2 = a + Math.PI / 12;
      ctx.lineTo(Math.cos(a) * r, Math.sin(a) * r);
      ctx.lineTo(Math.cos(a2) * r * 0.62, Math.sin(a2) * r * 0.62);
    }
    ctx.closePath(); ctx.fill();
    ctx.fillStyle = '#7a1a28';
    ctx.beginPath(); ctx.arc(0, 0, r * 0.22, 0, Math.PI * 2); ctx.fill();
    ctx.restore();
  }
};

/* ================= ARRANQUE Y BUCLE ================= */
const ENGINES = { peon: Pawn, caballo: Horse, alfil: Bishop };
const PIECE_LEVEL_NAMES = {
  peon: ['Primeros pasos', 'Pinchos', 'Hoyos', 'Muro alto', 'Doble muro', 'Escalones', 'Huecos y pinchos', 'Tres muros', 'Pasillo', 'El gran sacrificio'],
  caballo: ['La torre', 'Primeros pinchos', 'Más pinchos', 'Mismo lado', 'Presión', 'Sierras', 'Mezcla', 'Huecos en la pared', 'Todo junto', 'La cima'],
  alfil: ['Aprende el dash', 'Hoyos', 'Pasillo de la muerte', 'Parkour aéreo', 'Doble dash', 'Mezcla', 'Perspectiva', 'Cambio a mitad', 'Laberinto', 'El último vuelo']
};

function openControls() { renderControls(); showScreen('controls'); }
function openSettings() { renderSettings(); showScreen('settings'); }
function openProgreso() { renderProgress(); showScreen('progreso'); }

/* Introducción: la pieza cae al fondo y aparecen las instrucciones */
function drawIntroScene(now) {
  ctx.fillStyle = '#0c0c10';
  ctx.fillRect(0, 0, W, H);
  /* suelo */
  ctx.fillStyle = '#1c1c24';
  ctx.fillRect(0, 405, W, H - 405);
  ctx.fillStyle = 'rgba(255,34,68,.12)';
  ctx.fillRect(0, 405, W, 2);

  const t = (now - Game.introAt) / 1000;
  const fall = Math.min(1, t / 1.45), ease = 1 - Math.pow(1 - fall, 3);
  const y = -90 + ease * (405 + 90);
  const landing = Math.max(0, 1 - Math.abs(t - 1.45) / 0.3);
  ctx.save();
  ctx.translate(W / 2, y);
  ctx.rotate(t < 1.45 ? Math.sin(t * 7) * 0.08 : 0);
  ctx.scale(1 + landing * 0.18, 1 - landing * 0.2);
  if (Game.piece === 'peon') drawPawnShape(ctx, -40, -54, 80, 108, t >= 1.9 ? 'A' : '', true);
  else {
    const glyph = Game.piece === 'caballo' ? '♞' : '♝';
    drawGlyph(glyph, 0, 44, 108, '#fff');
  }
  ctx.restore();
  if (t > 1.1) {
    ctx.fillStyle = 'rgba(0,0,0,.45)';
    ctx.beginPath();
    ctx.ellipse(W / 2, 410, 40 + landing * 14, 8, 0, 0, Math.PI * 2);
    ctx.fill();
  }
  if (t >= 1.9 && !Game.introReady) {
    Game.introReady = true;
    document.getElementById('intro-hint').textContent = 'Lee las reglas y empieza cuando quieras.';
    const btn = document.getElementById('intro-start');
    btn.disabled = false;
    btn.textContent = 'EMPEZAR NIVEL ' + Game.level;
  }
}

/* Controles táctiles */
function buildTouch() {
  const box = document.getElementById('touch');
  box.innerHTML = '';
  const isTouch = 'ontouchstart' in window || navigator.maxTouchPoints > 0;
  if (!isTouch) { box.style.display = 'none'; return; }
  box.style.display = Game.state === 'play' ? 'flex' : 'none';
  const mk = (label, code, cls) => {
    const b = document.createElement('button');
    b.textContent = label;
    if (cls) b.className = cls;
    b.addEventListener('pointerdown', e => {
      e.preventDefault(); b.classList.add('on');
      keys[code] = true; just[code] = true;
    });
    const up = () => { b.classList.remove('on'); keys[code] = false; };
    ['pointerup', 'pointercancel', 'pointerleave'].forEach(ev => b.addEventListener(ev, up));
    box.appendChild(b);
    return b;
  };
  if (Game.piece === 'peon') {
    const grid = document.createElement('div');
    grid.style.cssText = 'display:grid;grid-template-columns:repeat(8,1fr);gap:4px;width:100%';
    for (let i = 0; i < 16; i++) {
      const b = document.createElement('button');
      b.textContent = PAWN_LETTERS[i];
      b.addEventListener('pointerdown', e => { e.preventDefault(); Pawn.select(i); });
      grid.appendChild(b);
    }
    box.appendChild(grid);
    mk('→', 'ArrowRight', 'arrow');
    mk('SUBIR', 'Space', 'arrow');
  } else if (Game.piece === 'caballo') {
    mk('←', 'ArrowLeft', 'arrow');
    mk('A', 'KeyA', 'arrow');
    mk('SALTO', 'Space', 'arrow');
    mk('D', 'KeyD', 'arrow');
    mk('→', 'ArrowRight', 'arrow');
  } else {
    mk('←', 'ArrowLeft', 'arrow');
    mk('Q', 'KeyQ', 'arrow');
    mk('SALTO', 'Space', 'arrow');
    mk('W', 'KeyW', 'arrow');
    mk('S', 'KeyS', 'arrow');
    mk('→', 'ArrowRight', 'arrow');
  }
  box.style.display = 'flex';
}

/* El motor arranca su nivel cuando se entra a jugar */
const _startLevel = startLevel;
startLevel = function (piece, level, diff, showIntro) {
  _startLevel(piece, level, diff, showIntro);
  if (Game.state === 'play') buildTouch();
  if (Game.state === 'play' && piece === 'alfil' && level === 7 && !Game.seenPersp) {
    Game.seenPersp = true;
    showPopup('CAMBIO DE PERSPECTIVA',
      '<p><b>Rojo es cerca</b> y <b>amarillo es lejos</b>. Cada plataforma está a una profundidad.</p>' +
      '<p>Pulsa <span class="key">W</span> para ir más lejos (te haces más pequeño) y <span class="key">S</span> para acercarte.</p>' +
      '<p>Solo puedes pisar las plataformas de tu misma profundidad, así que cambia en el aire mientras saltas.</p>' +
      '<p style="color:#9a9aa4">El suelo, al fondo, también cambia: si no coincides con su profundidad lo atraviesas y caes.</p>');
  }
};
const _showScreen = showScreen;
showScreen = function (id) {
  _showScreen(id);
  const t = document.getElementById('touch');
  if (t) t.style.display = (id === 'play' && ('ontouchstart' in window || navigator.maxTouchPoints > 0)) ? 'flex' : 'none';
};

/* Ajustes guardados */
(function applySettings() {
  setVolume(settings.volume);
  muted = settings.muted;
  document.getElementById('vol').value = settings.volume;
  document.getElementById('mute').checked = settings.muted;
})();
const _setVolume = setVolume;
setVolume = function (v) { _setVolume(v); settings.volume = +v; saveSettings(); };
const _toggleMute = toggleMute;
toggleMute = function (m) { _toggleMute(m); settings.muted = m; saveSettings(); };

/* Bucle principal */
let lastT = performance.now(), acc = 0;
function loop(now) {
  const dt = Math.min(0.05, (now - lastT) / 1000);
  lastT = now;
  if (Game.state === 'play') Game.elapsed += dt;
  acc += dt;
  let steps = 0;
  while (acc >= 1 / 60 && steps < 4) {
    if (Game.state === 'play') {
      const eng = ENGINES[Game.piece];
      if (eng) eng.update(1 / 60);
      updateParticles(1 / 60);
      updateHUD();
    }
    clearJust();
    acc -= 1 / 60;
    steps++;
  }
  /* dibujo */
  if (Game.state === 'intro') {
    drawIntroScene(now);
  } else if (Game.state === 'play' || Game.state === 'pause' || Game.state === 'death' || Game.state === 'win' || Game.state === 'popup') {
    const eng = ENGINES[Game.piece];
    if (eng && eng.lv || eng && eng.level) eng.draw();
    else { ctx.fillStyle = '#0c0c10'; ctx.fillRect(0, 0, W, H); }
  } else {
    ctx.fillStyle = '#0c0c10';
    ctx.fillRect(0, 0, W, H);
  }
  requestAnimationFrame(loop);
}
bootSession();
buildTouch();
requestAnimationFrame(loop);

</script>
</body>
</html>

```
