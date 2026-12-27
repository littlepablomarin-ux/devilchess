# DEVIL CHESS — Código completo actualizado (v2.9 · dashboard rápido y ranking administrable)

- **Cuentas administrativas:** ADMIN CENTRAL puede crear cuentas desde el dashboard con usuario, contraseña inicial y selección entre ADMIN y ADMIN CENTRAL.
- **ADMIN:** dashboard de solo consulta, sin fichas personales ni acciones de gestión.
- **ADMIN CENTRAL:** gestión de usuarios, rangos y progreso. PMS permanece protegido.
- **PRIVILEGIADO:** permiso especial para saltar niveles, sin acceso al dashboard.
- **Niveles:** menú NIVELES entre RANKING MUNDIAL y TIENDA. Cada cuenta guarda sus desbloqueos de peón y caballo en Supabase; los jugadores normales solo pueden abrir niveles desbloqueados y ADMIN, ADMIN CENTRAL y PRIVILEGIADO pueden entrar directamente a cualquiera de los 10 niveles.
- **Economía:** recompensas únicas de 5/10/20 devils por nivel según dificultad, con tienda de fondos y skins.
- **Chat:** zona de mensajes entre cada jugador y el administrador.
- **Ajustes:** personalización de avanzar, izquierda, salto, paredes y pausa.
- **Seguridad:** validación de roles en la Edge Function; las contraseñas no se muestran ni se guardan en el HTML.

- **ADMIN CENTRAL:** puede fijar su saldo y el de cualquier jugador, regalar o retirar cosméticos y editar precios globales.
- **Nuevas skins:** negro, plateado y cristal transparente para peones y caballos.
- **Dashboard:** pestaña de ranking mundial por ficha, dificultad y nivel; los nombres abren la ficha de cada jugador.
- **Mensajes:** cada administrador aparece por su usuario; PMS aparece como «El Creador» únicamente en mensajes.
- **Rendimiento:** eliminada la descarga masiva de intentos y la actualización automática del dashboard cada 30 segundos.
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
.screen { position:absolute; inset:0; display:none; flex-direction:column; align-items:center; justify-content:center; background:linear-gradient(rgba(5,7,12,.76),rgba(5,7,12,.82)),url("data:image/webp;base64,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") center/cover no-repeat fixed; backdrop-filter:blur(4px); }
.screen.active { display:flex; }
h1 { font-size:clamp(2.5rem,6vw,4.5rem); letter-spacing:0.15em; font-weight:800; color:#fff; text-shadow:0 0 20px #ff2244; margin-bottom:0.5rem; }
.intro-screen { background:linear-gradient(rgba(5,7,12,.40),rgba(5,7,12,.58)),url("data:image/webp;base64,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") center/cover no-repeat fixed; }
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
#t-left{display:none}
#touch.k{grid-template-columns:72px 72px 1fr 72px 72px 72px}
#t-ca,#t-cd{display:none}
#touch.k #t-ca{display:block;grid-column:4;grid-row:1}
#touch.k #t-cd{display:block;grid-column:5;grid-row:1}
#touch.k #letters{display:none}
#touch.k #t-left{display:block;grid-column:1;grid-row:1}
#touch.k #t-right{grid-column:2;grid-row:1}
#touch.k #t-up{grid-column:6;grid-row:1}
button.btn.current{background:#ff2244;border-color:#ff2244}
.admin-secret{cursor:pointer;display:inline-block;user-select:none}.admin-secret:hover{color:#ff667c;text-shadow:0 0 12px rgba(255,102,124,.65)}.chat-log{width:min(620px,92vw);height:min(42vh,360px);overflow:auto;background:#08090d;border:1px solid #34343f;border-radius:10px;padding:12px;text-align:left}.chat-line{padding:9px 11px;margin:7px 0;border-radius:9px;max-width:90%;overflow-wrap:anywhere;white-space:pre-wrap}.chat-line.player{margin-left:auto;background:#25202a;border:1px solid #57404a}.chat-line.admin{margin-right:auto;background:#132638;border:1px solid #315a78}.chat-meta{font-size:.72rem;color:#aaa;margin-bottom:4px}.cosmetic-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;width:min(760px,94vw);margin:1rem 0}.cosmetic-card{background:#14141b;border:1px solid #393944;border-radius:12px;padding:14px;text-align:center}.cosmetic-preview{height:65px;border-radius:8px;margin-bottom:10px;border:1px solid #555}.keybind-row{display:flex;justify-content:space-between;align-items:center;gap:12px;width:min(500px,90vw);padding:8px 0;border-bottom:1px solid #333}.keybind-row button{min-width:120px}.wallet{color:#ffd76b;font-weight:700;margin:4px 0 12px}#devil-wallet-hud{position:fixed;top:12px;right:14px;z-index:1000;display:none;background:rgba(18,16,12,.94);border:1px solid #b78b35;color:#ffd76b;border-radius:999px;padding:8px 14px;font-weight:800;box-shadow:0 3px 18px #0008;pointer-events:none}.bind-tabs{display:flex;justify-content:center;gap:8px;flex-wrap:wrap;margin:12px 0}.bind-tabs .current{border-color:#ff667c;color:#ff9baa}
</style>
  <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
  <script src="supabase-config.js"></script>
</head>
<body>
<canvas id="c"></canvas><div id="devil-wallet-hud">0 devils</div>
<div id="ui">
  <div id="intro" class="screen intro-screen">
    <div class="intro-content">
      <h2 id="intro-title">ANTES DE EMPEZAR</h2>
      <p class="intro-lead" id="intro-lead">Una pieza. Dieciséis peones. Cada sacrificio cuenta.</p>
      <div class="intro-rules" id="intro-rules">
        <p><b>→</b> Avanza por el escenario. No se puede retroceder.</p>
        <p><b>ESPACIO</b> Súbete encima de otro peón cercano.</p>
        <p><b>A–P</b> Cambia el peón que controlas.</p>
        <p><b>PINCHOS Y HOYOS</b> Cada peón perdido desaparece para siempre.</p>
        <p><b>ESCALONES</b> El último peón se queda atascado: nadie le ayuda a subir.</p>
      </div>
      <p class="intro-hint" id="intro-hint">Observa cómo llega tu primer peón...</p>
      <button class="btn" id="intro-start" onclick="beginIntroLevel()" disabled>ESPERA...</button>
    </div>
  </div>
  <div id="name" class="screen active">
    <h1><span class="admin-secret" role="button" tabindex="0" aria-label="Acceso de administrador" onclick="openAdminLogin()">D</span>EVIL CHESS</h1>
    <p>¿Ya has jugado?</p>
    <button class="btn" onclick="authStart('login')">SÍ</button>
    <button class="btn" onclick="authStart('register')">NO</button>
  </div>
  <div id="authform" class="screen">
    <h2 id="auth-title"></h2>
    <input id="name-input" maxlength="16" autocomplete="off" placeholder="Nombre de usuario" onkeydown="if(event.key==='Enter')authSubmit()">
    <input id="pass-input" type="password" maxlength="32" autocomplete="off" placeholder="Contraseña" style="font-size:1.1rem;padding:.7rem;margin:.6rem;background:#16161a;color:#fff;border:1px solid #555;text-align:center" onkeydown="if(event.key==='Enter')authSubmit()">
    <p id="auth-error" style="color:#ff667c;min-height:1.4em"></p>
    <button class="btn" onclick="authSubmit()">ENTRAR</button>
    <button class="btn small" onclick="showScreen('name')">ATRÁS</button>
  </div>
  <div id="difficulty" class="screen">
    <h2>DIFICULTAD</h2>
    <p style="color:#aaa;margin:.5rem 0 1rem;text-align:center">Vidas extra: un peón que muere reaparece al inicio del nivel.<br>Cada dificultad tiene su propio ranking.</p>
    <button class="btn" onclick="pickDiff('easy')">FÁCIL · 5 vidas extra</button>
    <button class="btn" onclick="pickDiff('normal')">NORMAL · 2 vidas extra</button>
    <button class="btn" onclick="pickDiff('hard')">DIFÍCIL · 1 vida extra</button>
    <button class="btn small" onclick="showScreen('menu')">VOLVER</button>
  </div>
  <div id="ranking" class="screen">
    <h2>TUS PARTIDAS</h2>
    <p id="player"></p>
    <div id="normal-ranking-content">
    <div>
      <button class="btn small" id="rk-pawn" onclick="rkPiece('pawn')">♟ PEÓN</button>
      <button class="btn small" id="rk-knight" onclick="rkPiece('knight')">♞ CABALLO</button><button class="btn small" id="rk-bishop" onclick="rkPiece('bishop')">♝ ALFIL</button>
    </div>
    <div id="rk-diffs" style="display:none;margin-top:.5rem">
      <button class="btn small" id="rk-easy" onclick="rkDiff('easy')">FÁCIL</button>
      <button class="btn small" id="rk-normal" onclick="rkDiff('normal')">NORMAL</button>
      <button class="btn small" id="rk-hard" onclick="rkDiff('hard')">DIFÍCIL</button>
    </div>
    <div id="rk-levels" class="grid" style="display:none"></div>
    <div id="rk-box" style="display:none">
      <h3 id="rk-title" style="text-align:center;letter-spacing:.1em"></h3>
      <div class="ranks"><div><h3>TIEMPO</h3><ol id="rank-time"></ol></div><div><h3>MUERTES</h3><ol id="rank-deaths"></ol></div></div>
    </div>
    <p style="color:#888;font-size:.8rem;text-align:center">Tus 10 mejores intentos por nivel. Pulsa uno para ver su fecha y hora.<br>El tiempo cuenta desde que entras al nivel y no se reinicia al morir. Se guarda solo en este dispositivo.</p>
    </div>
    <button class="btn" onclick="showScreen('menu')">CONTINUAR</button>
  </div>
  <div id="speedrun" class="screen">
    <h2>SPEEDRUN</h2>
    <p style="color:#aaa;text-align:center;margin:.6rem 0 1rem">¿Qué quieres hacer?</p>
    <button class="btn" onclick="showScreen('speedrun-play')">JUGAR</button>
    <button class="btn" onclick="openSpeedrunRanking()">RANKING</button>
    <button class="btn small" onclick="showScreen('menu')">VOLVER</button>
  </div>
  <div id="speedrun-play" class="screen">
    <h2>SPEEDRUN · JUGAR</h2>
    <p style="color:#aaa;text-align:center;margin:.6rem 0 1rem">Elige el recorrido. El cronómetro y las muertes no se reinician entre niveles.</p>
    <button class="btn" onclick="startSpeedrun('all')">TODO EL JUEGO · 30 NIVELES</button>
    <button class="btn" onclick="startSpeedrun('pawn')">♟ PEÓN · 10 NIVELES</button>
    <button class="btn" onclick="startSpeedrun('knight')">♞ CABALLO · 10 NIVELES</button>
    <button class="btn" onclick="startSpeedrun('bishop')">♝ ALFIL · 10 NIVELES</button>
    <button class="btn small" onclick="showScreen('speedrun')">ATRÁS</button>
  </div>
  <div id="speedrun-rank" class="screen">
    <h2>SPEEDRUN · RANKING</h2>
    <p style="color:#aaa;text-align:center;margin:.5rem">Clasificación local. Se guarda en este dispositivo.</p>
    <div class="bind-tabs">
      <button class="btn small current" id="sr-rank-all" onclick="speedrunRankRoute('all')">TODO</button>
      <button class="btn small" id="sr-rank-pawn" onclick="speedrunRankRoute('pawn')">♟ PEÓN</button>
      <button class="btn small" id="sr-rank-knight" onclick="speedrunRankRoute('knight')">♞ CABALLO</button>
      <button class="btn small" id="sr-rank-bishop" onclick="speedrunRankRoute('bishop')">♝ ALFIL</button>
    </div>
    <h3 id="sr-rank-title" style="text-align:center">TODO EL JUEGO</h3>
    <div class="ranks"><div><h3>MEJORES TIEMPOS</h3><ol id="sr-rank-time"></ol></div><div><h3>MENOS MUERTES</h3><ol id="sr-rank-deaths"></ol></div></div>
    <button class="btn small" onclick="showScreen('speedrun')">ATRÁS</button>
  </div>
  <div id="levels" class="screen">
    <h2>NIVELES</h2>
    <p id="levels-access-note" style="color:#aaa;text-align:center;margin:.5rem 0 1rem"></p>
    <div>
      <button class="btn small current" id="levels-pawn" onclick="levelsPiece('pawn')">♟ PEÓN</button>
      <button class="btn small" id="levels-knight" onclick="levelsPiece('knight')">♞ CABALLO</button><button class="btn small" id="levels-bishop" onclick="levelsPiece('bishop')">♝ ALFIL</button>
    </div>
    <div id="levels-diffs" style="margin:.5rem 0">
      <button class="btn small" id="levels-easy" onclick="levelsDiff('easy')">FÁCIL</button>
      <button class="btn small current" id="levels-normal" onclick="levelsDiff('normal')">NORMAL</button>
      <button class="btn small" id="levels-hard" onclick="levelsDiff('hard')">DIFÍCIL</button>
    </div>
    <div id="levels-grid" class="grid"></div>
    <button class="btn" onclick="showScreen('menu')">VOLVER</button>
  </div>
  <div id="world-ranking" class="screen"><h2>RANKING MUNDIAL</h2><p id="world-rank-player" style="color:#aaa"></p><div><button class="btn small" id="wr-pawn" onclick="wrPiece('pawn')">♟ PEÓN</button><button class="btn small" id="wr-knight" onclick="wrPiece('knight')">♞ CABALLO</button><button class="btn small" id="wr-bishop" onclick="wrPiece('bishop')">♝ ALFIL</button></div><div id="wr-diffs" style="display:none;margin-top:.5rem"><button class="btn small" id="wr-easy" onclick="wrDiff('easy')">FÁCIL</button><button class="btn small" id="wr-normal" onclick="wrDiff('normal')">NORMAL</button><button class="btn small" id="wr-hard" onclick="wrDiff('hard')">DIFÍCIL</button></div><div id="wr-levels" class="grid" style="display:none"></div><div id="wr-box" style="display:none"><h3 id="wr-title" style="text-align:center;letter-spacing:.1em"></h3><div class="ranks"><div><h3>MEJORES TIEMPOS</h3><ol id="wr-time"></ol></div><div><h3>MENOS MUERTES</h3><ol id="wr-deaths"></ol></div></div></div><p style="color:#888;font-size:.8rem;text-align:center">Los diez mejores registros mundiales de cada nivel. Solo aparecen partidas de cuentas online.</p><button class="btn" onclick="showScreen('menu')">VOLVER</button></div>
<div id="menu" class="screen">
    <h1><span class="admin-secret" role="button" tabindex="0" aria-label="Acceso de administrador" onclick="openAdminLogin()">D</span>EVIL CHESS</h1>
    <p id="menu-player" style="color:#888;margin-bottom:1rem"></p>
    <button class="btn" onclick="playPawn(1, true)">JUGAR</button>
    <button class="btn" onclick="showScreen('ranking')">TUS PARTIDAS</button>
    <button class="btn" onclick="showScreen('speedrun')">SPEEDRUN</button>
    <button class="btn" onclick="showScreen('world-ranking')">RANKING MUNDIAL</button>
    <button class="btn" onclick="showScreen('levels')">NIVELES</button>
    <button class="btn" onclick="showScreen('shop')">TIENDA</button>
    <button class="btn" onclick="showScreen('messages')">HABLAR CON EL ADMIN</button>
    <button class="btn" onclick="showScreen('controls')">CONTROLES</button>
    <button class="btn" onclick="showScreen('settings')">AJUSTES</button>
    <button class="btn" onclick="showScreen('progress')">PROGRESO</button>
  </div>
  <div id="progress" class="screen">
    <h2>PROGRESO</h2>
    <div id="progress-content" style="text-align:left;max-width:560px;line-height:1.6;margin:1rem;padding:0 1rem">
      <h3 style="color:#ff667c;margin-top:.6rem">22/12/26 · Creado el juego. Empezamos por el peón</h3>
      <p><b>1.0</b> 1 peón blanco con varios obstáculos</p>
      <p><b>1.1</b> Creados más peones que se mueven por separado</p>
      <p><b>1.2</b> Los peones se mueven juntos y cada uno corresponde a una letra</p>
      <p><b>1.3</b> Mejorado diseño de peón, añadidas letras y mejorado el mapa</p>
      <h3 style="color:#ff667c;margin-top:1rem">23/12/26 · Centrando en el peón y empezando a idear el caballo</h3>
      <p><b>1.4</b> Si un peón muere se queda muerto; regalada 1 vida extra</p>
      <p><b>1.5</b> Regaladas varias vidas extra para facilitar el juego. Movimiento arruinado y más lento</p>
      <p><b>1.6</b> Movimiento mejorado, quitadas las vidas regaladas y el último peón no pasa los escalones. Añadida la pestaña Progreso</p>
      <p><b>1.7</b> Arreglado el pegado a la pared del caballo y el movimiento con teclado (las teclas se reseteaban en cada frame). Niveles del caballo rehechos, con hoyos en la pared con pinchos</p>
      <h3 style="color:#ff667c;margin-top:1rem">24/12/26</h3>
      <p><b>1.8</b> El nombre de usuario se guarda. Rankings por pieza y por nivel (tiempo y muertes) con cronómetro por nivel que no se reinicia al morir</p>
      <p><b>1.9</b> Caballo mejorado y completado (se puede pegar a la pared y subir por ellas) y mapas acabados (los 10 niveles diseñados). Empezando a trabajar más los rankings y que se guarde tu sesión. También mejoro las instrucciones</p>
      <p><b>2.0</b> Los rankings han sido mejorados (se puede ver el orden y fecha y hora). Cada ficha y sus niveles tienen su propio ranking. Y se puede guardar sesión</p>
      <h3 style="color:#ff667c;margin-top:1rem">24/12/26</h3>
      <p><b>2.2</b> Estoy mejorando los ajustes para mejorar el juego. También hacer que se pueda salir de la sesión y personalizar controles.</p>
      <h3 style="color:#ff667c;margin-top:1rem">25/12/26</h3>
      <p><b>2.3</b> Empezando a crear el alfil. Creé una cuenta admin y las primeras personas las prueban. Mejorando movimientos de peón y nerfeando niveles de caballo.</p>
      <p><b>2.4</b> Panel admin creado y cuentas creadas mediante Supabase. Mejorando el alfil. Pero el peón y el caballo han dejado de funcionar. Intento arreglarlos.</p>
      <p><b>2.5</b> Los he arreglado pero el panel y el alfil han sido eliminados.</p>
      <p><b>2.6</b> Añadidos los devils, tienda de fondos y skins, chat con el administrador y controles personalizables.</p>
      <p><b>2.7</b> Ranking mundial de tiempos y muertes, devils visibles en la esquina superior derecha, controles independientes para peón y caballo y respuestas del administrador desde el dashboard.</p>
      <p><b>2.8</b> Gestión central de devils y cosméticos, precios editables desde el dashboard y nuevas skins negra, plateada y de cristal para peón y caballo.</p>
      <p><b>2.9</b> Dashboard optimizado, ranking mundial administrable con acceso a las fichas de jugadores, cosméticos equipados visibles y nombres de administradores en mensajes.</p>
    </div>
    <button class="btn" onclick="showScreen('menu')">VOLVER</button>
  </div>
  <div id="controls" class="screen">
    <h2>CONTROLES</h2>
    <div style="margin-top:1rem; text-align:center"><button class="btn small" onclick="showPiece(0)">Peón</button><button class="btn small" onclick="showPiece(1)">Caballo</button><button class="btn small" onclick="showPiece(2)">Alfil</button><button class="btn small" onclick="showPiece(3)">Torre</button><button class="btn small" onclick="showPiece(4)">Reina</button><button class="btn small" onclick="showPiece(5)">Rey</button></div>
    <div style="text-align:left; max-width:480px; line-height:1.7; margin:1rem 0;">
      <div class="piece">
      <b>A-P</b> Poner ese peón al frente<br>
      <b>→</b> Avanzar (no se puede retroceder)<br>
      <b>Espacio</b> Subirse encima del peón de al lado<br>
      <b>Esc</b> Pausa<br><br>
      No hay salto. Al pulsar una letra controlas a ese peón donde está. Los de detrás le siguen; los de delante (en gris) esperan y se ponen detrás cuando los adelanta. Para pasar un muro, para el grupo contra él, elige el segundo peón y súbete encima del primero. El último peón que sirve de escalón se queda atascado y no puede pasar.
      </div>
      <div class="piece" hidden>
      <b>← →</b> Mover<br>
      <b>A / D</b> Mantén para pegarte a la pared izquierda / derecha. Si sueltas, caes<br>
      <b>Espacio</b> Saltar (avanza un poco hacia donde miras)<br>
      
      <b>Salto de pared:</b> si mantienes la flecha correcta en cada pared (izquierda o derecha; A / D) y estás en esa pared, al darle a Espacio subirás por esa pared.<br>
      <b>Esc</b> Pausa<br><br>
      Una sola pieza. Los pinchos, las sierras y los hoyos matan: reintenta el nivel hasta llegar a la bandera. 10 niveles.
      </div>
      <div class="piece" hidden>
       <b>← →</b> Mover. Cuanto más corres, más velocidad acumulas.<br>
       <b>ESPACIO</b> Saltar y mantenerte en el aire durante un tiempo limitado.<br>
       <b>Q</b> Dash rápido. Tiene 1,5 s de recarga. En el aire, cambia de dirección y vuelve a pulsar Q para hacer un segundo dash.<br>
       <b>W / S</b> Hacer que el alfil se vea más pequeño / más grande.<br>
       <b>Esc</b> Pausa.
       </div>
      <div class="piece" hidden><b>Torre:</b> controles próximamente.</div>
      <div class="piece" hidden><b>Reina:</b> controles próximamente.</div>
      <div class="piece" hidden><b>Rey:</b> controles próximamente.</div>
    </div>
    <button class="btn" onclick="showScreen('menu')">VOLVER</button>
  </div>
  <div id="settings" class="screen"><h2>AJUSTES</h2><div class="settings-row"><span>Sonido</span><input type="range" id="vol" min="0" max="100" value="70" oninput="setVolume(this.value)"></div><div class="settings-row"><label><input type="checkbox" id="mute" onchange="toggleMute(this.checked)"> Silenciar</label></div><h3 style="margin:1rem 0 .4rem">PERSONALIZAR CONTROLES</h3><p style="color:#aaa;text-align:center;max-width:480px">Configura los controles de cada ficha por separado. Pulsa una acción y después la tecla que quieras asignar. A–P siguen seleccionando peones.</p><div class="bind-tabs"><button id="bind-pawn" class="btn small current" onclick="setControlPiece('pawn')">♟ PEÓN</button><button id="bind-knight" class="btn small" onclick="setControlPiece('knight')">♞ CABALLO</button><button id="bind-bishop" class="btn small" onclick="setControlPiece('bishop')">♝ ALFIL</button></div><div id="keybind-list"></div><button class="btn small" onclick="resetControlBinds()">RESTABLECER ESTA FICHA</button><button class="btn" onclick="logout()">CERRAR SESIÓN</button><button class="btn" onclick="showScreen('menu')">VOLVER</button></div>
<div id="shop" class="screen"><h2>TIENDA DE COSMÉTICOS</h2><p style="color:#aaa;text-align:center">Compra fondos y skins con los devils que consigues superando niveles.</p><div id="shop-content" class="cosmetic-grid"></div><button class="btn" onclick="showScreen('menu')">VOLVER</button></div>
<div id="messages" class="screen"><h2>HABLAR CON EL ADMINISTRADOR</h2><p style="color:#aaa;text-align:center;max-width:500px">Escribe aquí tus dudas o mensajes. Las respuestas del administrador aparecerán en esta conversación.</p><div id="chat-log" class="chat-log"></div><textarea id="chat-input" rows="3" maxlength="2000" placeholder="Escribe un mensaje..." style="width:min(620px,92vw);margin:10px 0;background:#16161a;color:white;border:1px solid #555;padding:10px"></textarea><button class="btn" onclick="sendChatMessage()">ENVIAR MENSAJE</button><button class="btn small" onclick="showScreen('menu')">VOLVER</button></div>
  <div id="hud" class="hud" style="display:none">
    <div class="hud-box">
      <div id="level-info">Nivel 1</div>
      <div class="progress"><div class="progress-bar" id="prog"></div></div>
    </div>
    <div class="hud-box" id="ability-box">Peones: 16</div>
    <button class="btn small" onclick="pauseGame()">PAUSA</button>
  </div>
  <div id="bishop-tutorial" class="screen"><h2>PERSPECTIVA</h2><p style="max-width:520px;text-align:center;line-height:1.7;color:#ddd"><b>W</b> te hace más pequeño.<br><b>S</b> te hace más grande.<br>Adapta tu tamaño para superar los obstáculos.</p><button class="btn" onclick="continueBishopTutorial()">ENTENDIDO</button></div>
  <div id="pause" class="screen">
    <h2>PAUSA</h2>
    <button class="btn" onclick="resumeGame()">CONTINUAR</button>
    <button class="btn" onclick="restartLevel()">REINTENTAR</button>
    <button class="btn" id="pause-skip" onclick="nextLevel()">SALTAR NIVEL</button>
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
      <h2 id="win-title">NIVEL COMPLETADO</h2>
      <p id="win-stats">Tiempo: 0s</p>
      <button class="btn" id="next-btn" onclick="nextLevel()">SIGUIENTE NIVEL</button>
      <button class="btn" onclick="quitToMenu()">MENÚ</button>
    </div>
  </div>
</div>
<div id="touch">
  <button class="arrow" id="t-up" aria-label="Subir">↑</button>
  <button class="arrow" id="t-left" aria-label="Izquierda">←</button>
  <button class="arrow" id="t-ca" aria-label="Pared izquierda">A</button>
  <button class="arrow" id="t-cd" aria-label="Pared derecha">D</button>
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


function econKey(){return 'dc-economy-'+String(playerName||'guest').toLowerCase();}
function loadLocalEconomy(){try{const x=JSON.parse(localStorage.getItem(econKey())||'{}');devilBalance=Number(x.devils)||0;ownedCosmetics=x.owned||['background:default','skin:default'];equippedBackground=x.background||'default';equippedSkin=x.skin||'default';}catch(e){devilBalance=0;}}
function saveLocalEconomy(){store(econKey(),JSON.stringify({devils:devilBalance,owned:ownedCosmetics,background:equippedBackground,skin:equippedSkin}));}
function refreshEconomyUI(){const t=devilBalance+' devils';['wallet-menu','wallet-shop','devil-wallet-hud'].forEach(id=>{const e=document.getElementById(id);if(e)e.textContent=t;});updateDevilWalletVisibility();}
function updateDevilWalletVisibility(){const hud=document.getElementById('devil-wallet-hud');if(hud)hud.style.display=playerName&&!['play','pause','intro'].includes(state)?'block':'none';}
function backgroundColor(){return ({default:'#0c0c10',ember:'#24100d',frost:'#0c1a2a',void:'#080511'})[equippedBackground]||'#0c0c10';}
function skinColor(){return ({default:'#f5f2e9',ruby:'#d96b78',ice:'#83c9e8',gold:'#e8c35e',black:'#17191d',silver:'#c7cbd2',crystal:'rgba(170,225,255,.30)'})[equippedSkin]||'#f5f2e9';}
function skinStroke(){return ({default:'#aaa7a0',ruby:'#7c2638',ice:'#39728d',gold:'#92702d',black:'#050505',silver:'#f4f6fa',crystal:'#b9edff'})[equippedSkin]||'#aaa7a0';}
function skinFill(c,y,h){if(equippedSkin==='crystal'){const g=c.createLinearGradient(0,y,0,y+h);g.addColorStop(0,'rgba(255,255,255,.72)');g.addColorStop(.28,'rgba(150,225,255,.20)');g.addColorStop(.58,'rgba(255,255,255,.48)');g.addColorStop(1,'rgba(80,160,210,.26)');return g;}if(equippedSkin==='silver'){const g=c.createLinearGradient(0,y,0,y+h);g.addColorStop(0,'#ffffff');g.addColorStop(.35,'#9da4ae');g.addColorStop(.55,'#f5f7fb');g.addColorStop(1,'#646b75');return g;}if(equippedSkin==='black'){const g=c.createLinearGradient(0,y,0,y+h);g.addColorStop(0,'#55585e');g.addColorStop(.35,'#111216');g.addColorStop(.7,'#303238');g.addColorStop(1,'#050506');return g;}return skinColor();}
const COSMETICS=[{id:'background:ember',kind:'background',name:'Brasas',cost:50,preview:'linear-gradient(135deg,#4a160f,#e05b28)'},{id:'background:frost',kind:'background',name:'Hielo',cost:75,preview:'linear-gradient(135deg,#102b49,#79c9ec)'},{id:'background:void',kind:'background',name:'Vacío',cost:100,preview:'linear-gradient(135deg,#080511,#633e8c)'},{id:'skin:ruby',kind:'skin',name:'Rubí',cost:40,preview:'linear-gradient(135deg,#651c31,#e17b89)'},{id:'skin:ice',kind:'skin',name:'Hielo',cost:60,preview:'linear-gradient(135deg,#28546e,#a1e5ff)'},{id:'skin:gold',kind:'skin',name:'Oro',cost:90,preview:'linear-gradient(135deg,#76521a,#f4d36a)'},{id:'skin:black',kind:'skin',name:'Negro',cost:70,preview:'linear-gradient(135deg,#090909,#555)'},{id:'skin:silver',kind:'skin',name:'Plateado',cost:85,preview:'linear-gradient(135deg,#555b64,#f2f5fa)'},{id:'skin:crystal',kind:'skin',name:'Cristal',cost:120,preview:'linear-gradient(135deg,#b9eaffaa,#ffffff55)'}];
async function renderShop(){if(dcSupabase&&dcAuthUserId){const {data}=await dcSupabase.from('profiles').select('devils,owned_cosmetics,equipped_background,equipped_skin').eq('id',dcAuthUserId).single();if(data){devilBalance=Number(data.devils)||0;ownedCosmetics=data.owned_cosmetics||ownedCosmetics;equippedBackground=data.equipped_background||'default';equippedSkin=data.equipped_skin||'default';}const {data:catalog,error:catalogError}=await dcSupabase.from('cosmetic_catalog').select('item_id,kind,name,price,preview').order('kind').order('price');if(!catalogError&&catalog?.length){COSMETICS.splice(0,COSMETICS.length,...catalog.map(x=>({id:x.item_id,kind:x.kind,name:x.name,cost:Number(x.price),preview:x.preview||'linear-gradient(135deg,#333,#777)'})));}}else if(playerName)loadLocalEconomy();refreshEconomyUI();const h=document.getElementById('shop-content');if(!h)return;h.innerHTML=COSMETICS.map(c=>{const own=ownedCosmetics.includes(c.id),eq=(c.kind==='background'?equippedBackground:equippedSkin)===c.id.split(':')[1];return '<div class="cosmetic-card"><div class="cosmetic-preview" style="background:'+c.preview+'"></div><b>'+c.name+'</b><p style="color:#aaa;margin:6px 0">'+(c.kind==='background'?'FONDO':'SKIN')+' · '+c.cost+' devils</p><button class="btn small" '+(!own&&devilBalance<c.cost?'disabled':'')+' onclick="shopAction(\''+c.id+'\')">'+(eq?'EQUIPADO':own?'EQUIPAR':'COMPRAR')+'</button></div>';}).join('');}
async function shopAction(id){const c=COSMETICS.find(x=>x.id===id);if(!c)return;const own=ownedCosmetics.includes(id);try{if(!own){if(dcSupabase&&dcAuthUserId){const {data,error}=await dcSupabase.rpc('purchase_cosmetic',{p_item_id:id});if(error)throw error;if(!data.purchased){alert(data.reason==='funds'?'No tienes suficientes devils.':'Ya tienes este cosmético.');return;}devilBalance=data.balance;const {data:p}=await dcSupabase.from('profiles').select('owned_cosmetics').eq('id',dcAuthUserId).single();ownedCosmetics=p?.owned_cosmetics||ownedCosmetics;}else{if(devilBalance<c.cost){alert('No tienes suficientes devils.');return;}devilBalance-=c.cost;ownedCosmetics.push(id);saveLocalEconomy();}}const [kind,item]=id.split(':');if(dcSupabase&&dcAuthUserId){const {error}=await dcSupabase.rpc('equip_cosmetic',{p_kind:kind,p_item:item});if(error)throw error;}if(kind==='background')equippedBackground=item;else equippedSkin=item;saveLocalEconomy();refreshEconomyUI();await renderShop();}catch(e){alert('No se pudo completar la compra: '+(e.message||e));}}
async function awardLevelDevils(){if(!playerName||!lvlStat)return;const piece=mode==='pawn'?'pawn':mode==='bishop'?'bishop':'knight',diff=lvlStat.diff||difficulty;try{if(dcSupabase&&dcAuthUserId&&piece!=='bishop'){const {data,error}=await dcSupabase.rpc('claim_level_devils',{p_piece:piece,p_difficulty:diff,p_level:currentLevel});if(error)throw error;devilBalance=Number(data.balance)||devilBalance;refreshEconomyUI();if(data.awarded)dcToast('Has ganado '+data.reward+' devils por completar el nivel.');}else{loadLocalEconomy();let r={};try{r=JSON.parse(localStorage.getItem('dc-devil-rewards-'+playerName.toLowerCase())||'{}')}catch(e){}const k=piece+':'+currentLevel;if(!r[k]){const n=piece==='bishop'?15:diff==='easy'?5:diff==='hard'?20:10;devilBalance+=n;r[k]=true;store('dc-devil-rewards-'+playerName.toLowerCase(),JSON.stringify(r));saveLocalEconomy();dcToast('MENSAJE DE ADMINISTRACIÓN: Has ganado '+n+' devils por completar el nivel.');}refreshEconomyUI();}}catch(e){console.error('No se pudo entregar la recompensa de devils:',e);}}
function escChat(v){return String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));}
let dcChatRequest=0;
async function loadChat(){
 const h=document.getElementById('chat-log');if(!h)return;
 const request=++dcChatRequest,accountId=dcAuthUserId;
 h.innerHTML='';
 if(!dcSupabase||!accountId){h.innerHTML='<p style="color:#ffb7c1">Inicia sesión con una cuenta online para hablar con el administrador.</p>';return;}
 const {data:{user},error:authError}=await dcSupabase.auth.getUser();
 if(request!==dcChatRequest||dcAuthUserId!==accountId)return;
 if(authError||!user||user.id!==accountId){h.innerHTML='<p style="color:#ffb7c1">La sesión no coincide con la cuenta activa. Cierra sesión y vuelve a entrar.</p>';return;}
 const {data,error}=await dcSupabase.functions.invoke('admin-users',{body:{action:'get_my_messages'}});
 if(request!==dcChatRequest||dcAuthUserId!==accountId)return;
 if(error||data?.error){h.textContent='No se pudo cargar la conversación: '+(data?.error||error?.message||'Error');return;}
 const messages=data.messages||[];
 h.innerHTML=messages.map(m=>'<div class="chat-line '+(m.sent_by?'admin':'player')+'"><div class="chat-meta">'+(m.sent_by?escChat(m.author_name||'Administrador'):'TÚ')+' · '+new Date(m.created_at).toLocaleString('es-ES')+'</div>'+escChat(m.message)+'</div>').join('')||'<p style="color:#888">Todavía no hay mensajes. Puedes escribir al administrador aquí.</p>';
 h.scrollTop=h.scrollHeight;
 const ids=messages.filter(m=>m.sent_by&&!m.read_at).map(m=>m.id);
 if(ids.length&&request===dcChatRequest&&dcAuthUserId===accountId)await dcSupabase.from('player_messages').update({read_at:new Date().toISOString()}).in('id',ids).eq('user_id',accountId);
}
async function sendChatMessage(){
 const e=document.getElementById('chat-input'),message=e.value.trim(),accountId=dcAuthUserId;
 if(!message)return;
 if(!dcSupabase||!accountId){alert('Necesitas una cuenta online para enviar mensajes.');return;}
 const {data:{user},error:authError}=await dcSupabase.auth.getUser();
 if(authError||!user||user.id!==accountId){alert('La sesión no coincide con la cuenta activa. Cierra sesión y vuelve a entrar.');return;}
 const {error}=await dcSupabase.from('player_messages').insert({user_id:accountId,sent_by:null,message});
 if(error){alert('No se pudo enviar: '+error.message);return;}
 e.value='';await loadChat();
}

let wrk={piece:null,diff:null,level:null},wrRequest=0;
function buildWorldRanking(){wrk={piece:null,diff:null,level:null};renderWorldRanking();}
function wrPiece(piece){wrk={piece,diff:null,level:null};renderWorldRanking();}
function wrDiff(diff){wrk={piece:'pawn',diff,level:null};renderWorldRanking();}
async function renderWorldRanking(){
 const request=++wrRequest;
 const player=document.getElementById('world-rank-player');if(!player)return;player.textContent='Jugador: '+(playerName||'Invitado');
 ['pawn','knight','bishop'].forEach(p=>document.getElementById('wr-'+p).classList.toggle('current',wrk.piece===p));
 document.getElementById('wr-diffs').style.display=wrk.piece==='pawn'?'block':'none';
 ['easy','normal','hard'].forEach(d=>document.getElementById('wr-'+d).classList.toggle('current',wrk.diff===d));
 const lv=document.getElementById('wr-levels'),showLv=wrk.piece==='knight'||wrk.piece==='bishop'||(wrk.piece==='pawn'&&wrk.diff);
 lv.style.display=showLv?'flex':'none';lv.replaceChildren(...Array.from({length:10},(_,i)=>{const b=document.createElement('button');b.className='level-btn'+(wrk.level===i+1?' current':'');b.textContent=i+1;b.onclick=()=>{wrk.level=i+1;renderWorldRanking();};return b;}));
 const box=document.getElementById('wr-box'),open=!!(showLv&&wrk.level);box.style.display=open?'block':'none';if(!open)return;
 document.getElementById('wr-title').textContent=(wrk.piece==='pawn'?'♟ PEÓN · '+DIFF[wrk.diff].name:wrk.piece==='bishop'?'♝ ALFIL':'♞ CABALLO')+' · NIVEL '+wrk.level;
 const req=request,timeList=document.getElementById('wr-time'),deathList=document.getElementById('wr-deaths');
 const fill=(el,rows,kind)=>{el.replaceChildren();if(!rows||!rows.length){const li=document.createElement('li');li.textContent='Sin marcas todavía';el.append(li);return;}rows.forEach((r,i)=>{const li=document.createElement('li'),dateValue=kind==='time'?r.time_at:r.deaths_at,score=kind==='time'?Number(r.best_time).toFixed(1)+' s':r.least_deaths+' muertes';li.textContent='#'+(i+1)+' · '+r.username+' — '+score+' — '+new Date(dateValue).toLocaleString('es-ES',{dateStyle:'short',timeStyle:'short'});el.append(li);});};
 if(!dcSupabase){fill(timeList,[],'time');fill(deathList,[],'deaths');document.getElementById('wr-title').textContent+=' · Conexión online necesaria';return;}
 const diff=wrk.piece==='pawn'?wrk.diff:'-';
 const [t,d]=await Promise.all([
  dcSupabase.from('world_records').select('username,best_time,time_at,least_deaths,deaths_at').eq('piece',wrk.piece==='pawn'?'peon':wrk.piece==='bishop'?'alfil':'caballo').eq('diff',diff).eq('level',wrk.level).order('best_time',{ascending:true}).order('least_deaths',{ascending:true}).limit(10),
  dcSupabase.from('world_records').select('username,best_time,time_at,least_deaths,deaths_at').eq('piece',wrk.piece==='pawn'?'peon':'caballo').eq('diff',diff).eq('level',wrk.level).order('least_deaths',{ascending:true}).order('best_time',{ascending:true}).limit(10)
 ]);
 if(req!==wrRequest)return;
 if(t.error||d.error){fill(timeList,[],'time');fill(deathList,[],'deaths');document.getElementById('wr-title').textContent+=' · Error al cargar el ranking';console.error(t.error||d.error);return;}
 fill(timeList,t.data,'time');fill(deathList,d.data,'deaths');
}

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
let mode = 'pawn';
let currentLevel = 1;
let unlocked = 1;
let unlockedKnight = 1;
let unlockedBishop = 1;
let dcRole = 'player';
function canSkipLevels(){return ['admin','central_admin','privileged'].includes(dcRole);}
function allowedLevel(piece,lvl){return canSkipLevels() || lvl <= (piece==='knight'?unlockedKnight:piece==='bishop'?unlockedBishop:unlocked);}
let deaths = 0;
let levelStart = 0;
let lvlStat = null;
const DIFF = {easy: {name: 'FÁCIL', lives: 5}, normal: {name: 'NORMAL', lives: 2}, hard: {name: 'DIFÍCIL', lives: 1}};
let difficulty = 'normal', extraLives = 0, pendingPawn = null;
try { difficulty = localStorage.getItem('dc-diff') || 'normal'; if (!DIFF[difficulty]) difficulty = 'normal'; } catch (e) {}
function playPawn(lvl, intro) {
  if (lvl === 1) { pendingPawn = {lvl, intro}; showScreen('difficulty'); } else startGame(lvl, intro);
}
function pickDiff(d) {
  difficulty = d; store('dc-diff', d);
  const p = pendingPawn || {lvl: 1, intro: true}; pendingPawn = null;
  startGame(p.lvl, p.intro);
}
function addDeath() { deaths += 1; if (lvlStat) lvlStat.deaths += 1; if(speedrun)speedrun.totalDeaths += 1; }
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

const GAP = 17, SPEED = 3.6;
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

function continueBishopTutorial(){document.querySelectorAll('.screen').forEach(s=>s.classList.remove('active'));document.getElementById('hud').style.display='flex';state='play';paused=false;updateDevilWalletVisibility();}

function showScreen(id) {
  document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
  if (document.getElementById(id)) document.getElementById(id).classList.add('active');
  document.getElementById('hud').style.display = (id === 'menu' || id === 'select' || id === 'controls' || id === 'progress' || id === 'settings' || id === 'intro' || id === 'name' || id === 'authform' || id === 'difficulty' || id === 'ranking' || id === 'speedrun' || id === 'speedrun-play' || id === 'speedrun-rank' || id === 'levels') ? 'none' : 'flex';
  state = id;
  updateDevilWalletVisibility();
  if (document.activeElement) document.activeElement.blur();
  if (id === 'progress') loadCloudProgress();
  if (id === 'ranking') buildRanking();
}

function startGame(lvl, showIntro = false, m = 'pawn') {
  if(!speedrun && !allowedLevel(m,lvl)){alert('Todavía no has desbloqueado ese nivel.');showScreen('menu');return;}
  if(m==='bishop'){try{unlockedBishop=Math.max(1,Math.min(10,Number(localStorage.getItem('dc-bishop-unlocked-'+String(playerName||'guest').toLowerCase()))||1));}catch(e){unlockedBishop=1;}}
  if(!speedrun && !allowedLevel(m,lvl)){alert('Todavía no has desbloqueado ese nivel.');showScreen('menu');return;}
  mode = m; introFade = false;
  if(m==='bishop'){try{unlockedBishop=Math.max(1,Math.min(10,Number(localStorage.getItem('dc-bishop-unlocked-'+String(playerName||'guest').toLowerCase()))||1));}catch(e){unlockedBishop=1;}}
  run = (m === 'pawn' && lvl === 1) ? {deaths:0, frames:0} : null;
  initAudio();
  currentLevel = lvl;
  deaths = 0;
  survivingPawnIds = LETTERS.map((_, id) => id);
  firstDeathRevived = false;
  paused = false;
  if (showIntro) {
    introStart = performance.now();
    introLetterReady = false;
    setIntroText();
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
  if(!speedrun && !allowedLevel(mode,currentLevel)){alert('Todavía no has desbloqueado ese nivel.');showScreen('menu');return;}
  levelSnapshot = {ids:[...survivingPawnIds], revived:firstDeathRevived, deaths};
  loadLevel(currentLevel);
  document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
  document.getElementById('hud').style.display = 'flex';
  state = 'play';
  updateDevilWalletVisibility();
  if (document.activeElement) document.activeElement.blur();
  paused = false;
  levelStart = performance.now();
  extraLives = mode === 'pawn' ? DIFF[difficulty].lives : 0;
  lvlStat = {mode, level: currentLevel, t: 0, deaths: 0, diff: difficulty};
  syncCurrentLevel();
  if(mode==='bishop' && currentLevel===7 && !speedrun){showScreen('bishop-tutorial');}
}

function loadLevel(n) {
  currentLevel = n;
  if (mode === 'knight') {
    level = generateKnightLevel(n); knight = makeKnight(level);
    camera.x = level.camMinX; camera.y = -460; particles = []; updateHUD(); return;
  }
  if (mode === 'bishop') { level=generateBishopLevel(n); bishop=makeBishop(level); camera.x=0; camera.y=0; particles=[]; bishopDashQueued=false; updateHUD(); return; }
  level = generateLevel(n);
  createPawns(level.startX, level.startY);
  camera.x = 0; camera.y = 0;
  particles = [];
  updateHUD();
}

function nextLevel() {
  if (state === 'pause' && !canSkipLevels()) return;
  if (state === 'pause') run = null; // saltar nivel no puntúa
  if (currentLevel < 10) {
    currentLevel++;
    beginLevelNow();
  } else quitToMenu();
}
function restartLevel() { extraLives = mode === 'pawn' ? DIFF[difficulty].lives : 0; if (mode==='pawn') { survivingPawnIds=[...levelSnapshot.ids]; firstDeathRevived=levelSnapshot.revived; deaths=levelSnapshot.deaths; } loadLevel(currentLevel); document.querySelectorAll('.screen').forEach(s => s.classList.remove('active')); document.getElementById('hud').style.display='flex'; state='play'; updateDevilWalletVisibility(); paused=false; levelStart=performance.now(); }
function resumeGame() { paused=false; document.querySelectorAll('.screen').forEach(s => s.classList.remove('active')); document.getElementById('hud').style.display='flex'; state='play'; updateDevilWalletVisibility(); }
function pauseGame() { if (state !== 'play') return; paused=true; showScreen('pause'); const skip=document.getElementById('pause-skip'); if(skip)skip.style.display=canSkipLevels()?'inline-block':'none'; }
function quitToMenu() { speedrun=null; showScreen('menu'); state='menu'; }

function updateHUD() {
  const abilityBox = document.getElementById('ability-box');
  if (mode === 'bishop') { document.getElementById('level-info').textContent='Alfil · Nivel '+currentLevel; abilityBox.style.display='none'; return; }
  if (mode === 'knight') {
    document.getElementById('level-info').textContent = `Caballo · Nivel ${currentLevel}`;
    abilityBox.style.display = 'none';
    return;
  }
  abilityBox.style.display = '';
  document.getElementById('level-info').textContent = `Nivel ${currentLevel} · Peones vivos: ${pawns.length}`;
  document.getElementById('ability-box').textContent = `${DIFF[difficulty].name} · Extra: ${extraLives} · Al frente: ${pawns[0] ? LETTERS[pawns[0].id] : '-'}`;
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

const keys = {};let climbQueued=false;
const CONTROL_DEFAULTS={pawn:{right:'ArrowRight',jump:'Space',pause:'Escape'},knight:{right:'ArrowRight',left:'ArrowLeft',jump:'Space',wallLeft:'KeyA',wallRight:'KeyD',pause:'Escape'},bishop:{right:'ArrowRight',left:'ArrowLeft',jump:'Space',dash:'KeyQ',far:'KeyW',near:'KeyS',pause:'Escape'}};
let controlBinds={pawn:{...CONTROL_DEFAULTS.pawn},knight:{...CONTROL_DEFAULTS.knight},bishop:{...CONTROL_DEFAULTS.bishop}},controlSettingsPiece='pawn',bindingCapture=null;
try{const saved=JSON.parse(localStorage.getItem('dc-controls')||'{}');controlBinds={pawn:{...CONTROL_DEFAULTS.pawn,...(saved.pawn||{})},knight:{...CONTROL_DEFAULTS.knight,...(saved.knight||{})},bishop:{...CONTROL_DEFAULTS.bishop,...(saved.bishop||{})}};}catch(e){}
const CONTROL_LABELS={right:'Avanzar',left:'Mover a la izquierda',jump:'Saltar / subir',wallLeft:'Pegar a pared izquierda',wallRight:'Pegar a pared derecha',dash:'Dash',far:'Alejarse (perspectiva)',near:'Acercarse (perspectiva)',pause:'Pausa'};
const CONTROL_CANONICAL={right:'ArrowRight',left:'ArrowLeft',jump:'Space',wallLeft:'KeyA',wallRight:'KeyD',dash:'KeyQ',far:'KeyW',near:'KeyS',pause:'Escape'};
function activeControlMap(){return controlBinds[mode]||controlBinds.pawn;}
function virtualKey(code){const map=activeControlMap();const a=Object.keys(map).find(k=>map[k]===code);return a?CONTROL_CANONICAL[a]:code;}
function codeLabel(code){return ({ArrowRight:'→',ArrowLeft:'←',Space:'ESPACIO',Escape:'ESC',KeyA:'A',KeyD:'D'})[code]||code.replace(/^Key/,'').replace(/^Digit/,'');}
function setControlPiece(piece){controlSettingsPiece=piece;bindingCapture=null;renderControlSettings();}
function renderControlSettings(){const h=document.getElementById('keybind-list');if(!h)return;['pawn','knight','bishop'].forEach(p=>{const b=document.getElementById('bind-'+p);if(b)b.classList.toggle('current',controlSettingsPiece===p);});const map=controlBinds[controlSettingsPiece];h.innerHTML=Object.keys(map).map(a=>'<div class="keybind-row"><span>'+CONTROL_LABELS[a]+'</span><button class="btn small" onclick="captureControl(\''+a+'\')">'+(bindingCapture&&bindingCapture.piece===controlSettingsPiece&&bindingCapture.action===a?'PULSA UNA TECLA':codeLabel(map[a]))+'</button></div>').join('');}
function captureControl(a){bindingCapture={piece:controlSettingsPiece,action:a};renderControlSettings();}
function resetControlBinds(){controlBinds[controlSettingsPiece]={...CONTROL_DEFAULTS[controlSettingsPiece]};bindingCapture=null;store('dc-controls',JSON.stringify(controlBinds));renderControlSettings();}
window.addEventListener('keydown',e=>{if(bindingCapture){if(e.code==='Tab'||(e.code==='Escape'&&bindingCapture.action!=='pause')){e.preventDefault();bindingCapture=null;renderControlSettings();return;}e.preventDefault();const {piece,action}=bindingCapture;const duplicate=Object.entries(controlBinds[piece]).find(([k,v])=>k!==action&&v===e.code);if(duplicate){alert('Esa tecla ya está asignada a '+CONTROL_LABELS[duplicate[0]]+'.');return;}controlBinds[piece][action]=e.code;bindingCapture=null;store('dc-controls',JSON.stringify(controlBinds));renderControlSettings();return;}const vk=virtualKey(e.code);keys[vk]=true;if(vk==='Escape'){if(state==='play')pauseGame();else if(state==='pause')resumeGame();return;}if(state!=='play')return;if(['Space','ArrowUp','ArrowDown','ArrowLeft','ArrowRight'].includes(vk))e.preventDefault();if(!e.repeat&&vk==='Space')climbQueued=true;if(mode==='bishop'&&vk==='KeyQ'&&!e.repeat)bishopDashQueued=true;const idx=mode==='pawn'&&e.key.length===1?LETTERS.indexOf(e.key.toUpperCase()):-1;if(idx!==-1)selectPawn(idx);});
window.addEventListener('keyup',e=>{keys[virtualKey(e.code)]=false;});
window.addEventListener('blur', () => { for (const k in keys) keys[k] = false; });

// Cima de la pila de peones que hay al lado de p
function onWallTop(q) {
  return level.platforms.some(w => w.wall && q.x + q.w/2 >= w.x && q.x + q.w/2 <= w.x + w.w && Math.abs(q.y + q.h - w.y) < 3);
}
function supportOf(p) {
  let cur = p;
  for (let g = 0; g < 20; g++) {
    const r = pawns.find(o => o !== cur && o.x < cur.x + cur.w && o.x + o.w > cur.x && Math.abs(cur.y + cur.h - o.y) < 3);
    if (!r) break;
    cur = r;
  }
  return [...level.platforms, ...level.movers].find(pl => cur.x < pl.x + pl.w && cur.x + cur.w > pl.x && Math.abs(cur.y + cur.h - pl.y) < 3) || null;
}
function stackTop(p) {
  let top = null;
  const sp = supportOf(p);
  for (const q of pawns) {
    if (q === p || Math.abs(q.x - p.x) > 24 || supportOf(q) !== sp) continue;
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
  lead.vx += (dir * SPEED - lead.vx) * 0.3;
  if (!dir && Math.abs(lead.vx) < 0.05) lead.vx = 0;
  step(lead);
  let ahead = lead;
  pawns.filter(p => p !== lead).sort((a, b) => (b.x - a.x) * (dir || 1)).forEach(p => {
    const tv = Math.max(0, Math.min(SPEED + 0.8, (ahead.x - p.x - GAP) * 0.35));
    p.vx += (tv - p.vx) * (tv > p.vx ? 0.35 : 0.8);
    const wall = step(p);
    // Ante un muro, usan de escalón a otro peón (nunca a uno ya subido en el muro)
    if (wall && p.onGround) {
      const q = stackTop(p);
      if (q && q.y <= wall.y + 1) climb(p, q);
      else if (lead.x > wall.x + wall.w && !pawns.some(o => o !== p && o.x < p.x - 3)) p.stuck = true;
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
    addDeath();
    playTone(140, 0.2, 'sawtooth', 0.15);
    if (extraLives > 0) {
      extraLives--;
      Object.assign(p, {x: level.startX - p.id * GAP, y: level.startY, vx: 0, vy: 0, onGround: true, ride: null, stuck: false});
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
  if (state === 'cut') { stepParticles(dt); return; }
  if (state !== 'play' || paused) return;
  if (lvlStat) lvlStat.t += dt;
  if (run) run.frames++; // 60 pasos = 1 s de juego
  if (mode === 'knight') updateKnight(); else if(mode==='bishop') updateBishop(dt); else updatePawns(dt);
  particles.forEach(pt => { pt.x += pt.vx; pt.y += pt.vy; pt.life -= dt; });
  particles = particles.filter(pt => pt.life > 0);
}

function die() {
  playTone(80, 0.4, 'sawtooth', 0.2);
  screenShake = 0.25;
  document.getElementById('death-msg').textContent = mode === 'knight' ? 'EL CABALLO HA CAÍDO' : mode==='bishop'?'EL ALFIL HA CAÍDO':'TODOS MURIERON';
  document.getElementById('death-sub').textContent = mode === 'knight'||mode==='bishop' ? 'Vuelve a intentarlo.' : 'No queda ningún peón.';
  showScreen('death');
  state = 'death';
}

function completeLevel() {
  if(!speedrun)recordLevel();
  awardLevelDevils();
  if(mode==='pawn') unlocked=Math.max(unlocked,Math.min(10,currentLevel+1)); else if(mode==='knight') unlockedKnight=Math.max(unlockedKnight,Math.min(10,currentLevel+1)); else {unlockedBishop=Math.max(unlockedBishop,Math.min(10,currentLevel+1));store('dc-bishop-unlocked-'+String(playerName||'guest').toLowerCase(),String(unlockedBishop));}
  syncCurrentLevel();
  if (mode === 'pawn') survivingPawnIds = survivingPawnIds.filter(id => !(pawns.find(p => p.id === id) || {}).stuck);
  if(speedrun){advanceSpeedrun();return;}
  if (mode === 'pawn' && currentLevel === 10) { run = null; startCutscene(); return; }
  playTone(520, 0.1); setTimeout(() => playTone(660, 0.12), 90);
  document.getElementById('win-stats').textContent = `Tiempo: ${lvlStat ? lvlStat.t.toFixed(1) : '0.0'}s · Muertes: ${lvlStat ? lvlStat.deaths : 0}`;
  document.getElementById('win-title').textContent = currentLevel===10&&mode==='knight'?'CABALLO COMPLETADO':currentLevel===10&&mode==='bishop'?'ALFIL COMPLETADO':'NIVEL COMPLETADO';
  document.getElementById('next-btn').style.display = currentLevel < 10 ? 'inline-block' : 'none';
  showScreen('win');
  state = 'win';
}

function spawnParticles(x, y, n, col) {
  for (let i = 0; i < n; i++) particles.push({x, y, vx: (Math.random()-0.5)*5, vy: (Math.random()-1)*4, life: 0.5, col});
}

const camera = {x: 0, y: 0};

function draw() {
  ctx.fillStyle = backgroundColor();
  ctx.fillRect(0, 0, W, H);
  if (state === 'intro') { drawIntro(performance.now()); return; }
  if (!['play','death','win','pause','cut'].includes(state)) return;
  if (mode === 'knight') { drawKnightWorld(); return; }
  if (mode === 'bishop') { drawBishopWorld(); return; }

  ctx.save();
  ctx.translate(-camera.x, -camera.y);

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
    const p = pawns[k];
    if (state === 'cut' && cutLanded() && cutVictims.includes(p)) continue;
    const x = p.x + p.w/2, y = p.y + p.h;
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
  if (state === 'cut') drawCutExtras();
}

function drawPawn(c,x,y,w,h,letter,leader=false) {
  c.save(); c.translate(x,y); c.scale(w/40,h/54);
  c.lineJoin='round'; c.lineCap='round';
  c.shadowColor=leader?'rgba(255,55,80,.45)':'rgba(0,0,0,.35)'; c.shadowBlur=leader?9:4;
  c.fillStyle=skinFill(c,-2,56); c.strokeStyle=skinStroke();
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
  drawIntroBase(now);
  const a = introFade ? Math.max(0, 1 - (now - introStart) / 1000) : 0;
  if (a > 0) { ctx.fillStyle = `rgba(0,0,0,${a})`; ctx.fillRect(0, 0, W, H); }
}
function drawIntroBase(now) {
  const t=(now-introStart)/1000, groundY=405;
  const fall=Math.min(1,t/1.45), eased=1-Math.pow(1-fall,3);
  const y=-70+eased*(groundY+70), landing=Math.max(0,1-Math.abs(t-1.45)/0.28);
  ctx.save(); ctx.translate(W/2,y); ctx.rotate(t<1.45?Math.sin(t*7)*0.08:0);
  ctx.scale(1+landing*0.2,1-landing*0.22);
  if(mode==='knight') drawKnight(ctx,-40,-54,80,108,1); else drawPawn(ctx,-40,-54,80,108,t>=1.9?'A':'',true); ctx.restore();
  if(t>1.15){ctx.fillStyle='rgba(0,0,0,.42)';ctx.beginPath();ctx.ellipse(W/2,groundY+5,38+landing*12,7,0,0,Math.PI*2);ctx.fill();}
  if(t>=1.9&&!introLetterReady){
    introLetterReady=true;
    document.getElementById('intro-hint').textContent=mode==='knight'?'¡Ha llegado el caballo! Lee los controles y empieza cuando quieras.':'¡Ha nacido A! Lee las reglas y empieza cuando quieras.';
    const btn=document.getElementById('intro-start');btn.disabled=false;btn.textContent='EMPEZAR NIVEL 1';
  }
}
function showPiece(i) {
  document.querySelectorAll('.piece').forEach((d, k) => d.hidden = k !== i);
}

let run = null, playerName = '', scores = {};
try { playerName = localStorage.getItem('dc-name') || ''; scores = JSON.parse(localStorage.getItem('dc-scores')) || {}; } catch (e) {}
function store(k, v) { try { localStorage.setItem(k, v); } catch (e) {} }
let accounts = {};
try { accounts = JSON.parse(localStorage.getItem('dc-accounts')) || {}; } catch (e) {}
function hashPass(s) {
  let h1 = 0xdeadbeef, h2 = 0x41c6ce57;
  const t = 'devil-chess:' + s;
  for (let i = 0; i < t.length; i++) { const c = t.charCodeAt(i); h1 = Math.imul(h1 ^ c, 2654435761); h2 = Math.imul(h2 ^ c, 1597334677); }
  h1 = Math.imul(h1 ^ (h1 >>> 16), 2246822507) ^ Math.imul(h2 ^ (h2 >>> 13), 3266489909);
  h2 = Math.imul(h2 ^ (h2 >>> 16), 2246822507) ^ Math.imul(h1 ^ (h1 >>> 13), 3266489909);
  return (h2 >>> 0).toString(16) + (h1 >>> 0).toString(16);
}
const legacyName = playerName;
let authMode = 'login';
function legacyExists(k) {
  return legacyName.toLowerCase() === k || runs.some(r => r.name.toLowerCase() === k) || Object.values(records).some(m => Object.values(m).some(l => l[k]));
}
function authStart(m) {
  authMode = m;
  document.getElementById('auth-title').textContent = m === 'login' ? 'INICIAR SESIÓN' : 'CREAR USUARIO';
  document.getElementById('name-input').value = ''; document.getElementById('pass-input').value = '';
  document.getElementById('auth-error').textContent = '';
  showScreen('authform');
}
function openAdminLogin() { window.location.href = 'admin.html'; }
document.querySelectorAll('.admin-secret').forEach(el => {
  el.addEventListener('keydown', event => {
    if (event.key === 'Enter' || event.key === ' ') {
      event.preventDefault();
      openAdminLogin();
    }
  });
});
function cloudEmail(name) {
  const bytes = new TextEncoder().encode(name.toLowerCase());
  const local = Array.from(bytes, b => b.toString(16).padStart(2, '0')).join('');
  return 'u-' + local + '@players.devilchess.app';
}
let dcAuthUserId = null;
let devilBalance=0, ownedCosmetics=['background:default','skin:default'];let equippedBackground='default',equippedSkin='default';
const dcConfig = window.DEVIL_CHESS_SUPABASE || {};
const dcSupabase = window.supabase && dcConfig.url && dcConfig.anonKey
  ? window.supabase.createClient(dcConfig.url, dcConfig.anonKey) : null;


let dcPresenceTimer=null, dcMessageTimer=null, dcMessageIds=new Set();
function dcToast(message){
  let box=document.getElementById('dc-admin-message');
  if(!box){
    box=document.createElement('div');box.id='dc-admin-message';
    box.style.cssText='position:fixed;z-index:99999;right:18px;top:18px;max-width:min(390px,90vw);background:#14243a;border:1px solid #61c7ff;border-radius:12px;padding:14px 16px;color:#f4f7ff;box-shadow:0 12px 35px #0008;font:14px/1.5 system-ui;display:none';
    document.body.appendChild(box);
  }
  box.textContent='MENSAJE DE ADMINISTRACIÓN: '+message;
  box.style.display='block';
  clearTimeout(box._hideTimer);box._hideTimer=setTimeout(()=>box.style.display='none',12000);
}
async function touchPresence(){
  if(!dcSupabase||!dcAuthUserId)return;
  const {data:profile,error}=await dcSupabase.from('profiles').select('is_banned').eq('id',dcAuthUserId).single();
  if(error)return;
  if(profile?.is_banned){
    if(dcPresenceTimer)clearInterval(dcPresenceTimer);
    if(dcMessageTimer)clearInterval(dcMessageTimer);
    await dcSupabase.auth.signOut();
    dcAuthUserId=null;playerName='';store('dc-name','');
    dcToast('Tu cuenta ha sido bloqueada por un administrador.');
    showScreen('name');
    return;
  }
  const now=new Date().toISOString();
  await dcSupabase.from('profiles').update({last_seen:now,updated_at:now}).eq('id',dcAuthUserId);
}
async function pollPlayerMessages(){
  if(!dcSupabase||!dcAuthUserId)return;
  const {data,error}=await dcSupabase.from('player_messages')
    .select('id,message,created_at').eq('user_id',dcAuthUserId).is('read_at',null)
    .order('created_at',{ascending:true}).limit(20);
  if(error)return;
  for(const item of (data||[])){
    if(dcMessageIds.has(item.id))continue;
    dcMessageIds.add(item.id);dcToast(item.message);
    await dcSupabase.from('player_messages').update({read_at:new Date().toISOString()}).eq('id',item.id);
  }
  if(document.getElementById('messages')?.classList.contains('active'))loadChat();
}
function startPlayerServices(){
  if(!dcSupabase||!dcAuthUserId)return;
  if(dcPresenceTimer)clearInterval(dcPresenceTimer);
  if(dcMessageTimer)clearInterval(dcMessageTimer);
  touchPresence();pollPlayerMessages();
  dcPresenceTimer=setInterval(()=>{if(document.visibilityState==='visible')touchPresence()},30000);
  dcMessageTimer=setInterval(pollPlayerMessages,12000);
  document.addEventListener('visibilitychange',()=>{if(document.visibilityState==='visible'){touchPresence();pollPlayerMessages()}});
}

async function loadCloudUser(authUser, displayName, migrateLocal) {
  const { data: profile, error: profileError } = await dcSupabase
    .from('profiles').select('id,username,is_banned,role,unlocked_pawn_level,unlocked_knight_level,devils,owned_cosmetics,equipped_background,equipped_skin').eq('id', authUser.id).single();
  if (profileError) throw profileError;
  if (profile.is_banned) { const blocked = new Error('Esta cuenta está bloqueada por un administrador.'); blocked.code='ACCOUNT_BLOCKED'; throw blocked; }
  dcAuthUserId = authUser.id;
  dcRole = profile.role || 'player';
  unlocked = Math.max(1,Math.min(10,Number(profile.unlocked_pawn_level)||1));
  unlockedKnight = Math.max(1,Math.min(10,Number(profile.unlocked_knight_level)||1));
  devilBalance=Number(profile.devils)||0;ownedCosmetics=profile.owned_cosmetics||['background:default','skin:default'];equippedBackground=profile.equipped_background||'default';equippedSkin=profile.equipped_skin||'default';
  playerName = profile.username || displayName;
  refreshEconomyUI();
  store('dc-name', playerName);
  const key = playerName.toLowerCase();
  accounts[key] = {name: playerName, cloud: true};
  store('dc-accounts', JSON.stringify(accounts));

  const { data: cloudAttempts, error: attemptsError } = await dcSupabase
    .from('attempts').select('piece,diff,level,time_seconds,deaths,created_at')
    .eq('user_id', authUser.id).order('created_at');
  if (attemptsError) throw attemptsError;
  const local = runs.filter(r => r.name.toLowerCase() === key);
  if (migrateLocal && (!cloudAttempts || !cloudAttempts.length) && local.length) {
    const rows = local.map(r => ({
      user_id: authUser.id, piece: r.mode === 'pawn' ? 'peon' : r.mode === 'bishop' ? 'alfil' : 'caballo',
      diff: r.mode === 'pawn' ? (r.diff || 'normal') : '-',
      level: r.level, time_seconds: Number(r.time.toFixed(1)), deaths: r.deaths
    }));
    const { error } = await dcSupabase.from('attempts').insert(rows);
    if (error) console.error('No se pudieron migrar las partidas locales:', error);
  }
  const { data: latestAttempts, error: latestError } = await dcSupabase
    .from('attempts').select('piece,diff,level,time_seconds,deaths,created_at')
    .eq('user_id', authUser.id).order('created_at');
  if (latestError) throw latestError;
  const mapped = (latestAttempts || []).map(a => ({
    name: playerName, mode: a.piece === 'peon' ? 'pawn' : a.piece === 'alfil' ? 'bishop' : 'knight',
    diff: a.diff === '-' ? null : a.diff, level: a.level,
    time: Number(a.time_seconds), deaths: a.deaths,
    ts: new Date(a.created_at).getTime()
  }));
  runs = runs.filter(r => r.name.toLowerCase() !== key || r.mode==='bishop').concat(mapped);
  store('dc-runs', JSON.stringify(runs));
  await touchPresence();
  startPlayerServices();
}
async function syncCurrentLevel() {
  if (!dcSupabase || !dcAuthUserId) return;
  await dcSupabase.from('profiles').update({
    current_piece: mode === 'pawn' ? 'peon' : mode === 'bishop' ? 'alfil' : 'caballo',
    current_level: currentLevel,
    current_diff: mode === 'pawn' ? difficulty : '-',
    unlocked_pawn_level: unlocked,
    unlocked_knight_level: unlockedKnight,
    last_seen: new Date().toISOString(),
    updated_at: new Date().toISOString()
  }).eq('id', dcAuthUserId);
}
async function loadCloudProgress() {
  if (!dcSupabase) return;
  const {data,error}=await dcSupabase.from('progress_entries').select('version,entry_date,content').order('sort_order').order('entry_date');
  if (error || !data || !data.length) return;
  const esc = v => String(v ?? '').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  document.getElementById('progress-content').innerHTML = data.map(e =>
    '<div style="margin:.7rem 0"><h3 style="color:#ff667c;margin-top:.6rem">' +
    esc(new Date(e.entry_date + 'T12:00:00').toLocaleDateString('es-ES')) +
    '</h3><p><b>' + esc(e.version) + '</b> ' + esc(e.content) + '</p></div>'
  ).join('');
}
async function authSubmit() {
  if (dcSupabase) {
    const n = document.getElementById('name-input').value.trim(), p = document.getElementById('pass-input').value;
    const err = t => document.getElementById('auth-error').textContent = t;
    if (!/^[a-zA-Z0-9_-]{2,16}$/.test(n)) return err('Usa 2–16 caracteres: letras, números, guion o guion bajo.');
    if (p.length < 8) return err('La contraseña necesita al menos 8 caracteres.');
    const submit = document.querySelector('#authform button.btn');
    if (submit) submit.disabled = true;
    try {
      const email = cloudEmail(n);
      let result;
      if (authMode === 'register') {
        result = await dcSupabase.auth.signUp({email,password:p,options:{data:{username:n}}});
        if (result.error) throw result.error;
        if (!result.data.session) throw new Error('La confirmación de correo está activada. El administrador debe desactivarla en Supabase Auth.');
      } else {
        result = await dcSupabase.auth.signInWithPassword({email,password:p});
        if (result.error) throw result.error;
      }
      await loadCloudUser(result.data.user,n,authMode === 'register');
      document.getElementById('menu-player').textContent = 'Jugador: ' + playerName;
      document.getElementById('pass-input').value = '';
      showScreen('menu');
    } catch (e) {
      if (e.code === 'ACCOUNT_BLOCKED') { await dcSupabase.auth.signOut(); return err(e.message); }
      const localKey = n.toLowerCase(), localAccount = accounts[localKey];
      if (authMode === 'login' && localAccount?.hash && localAccount.hash === hashPass(p)) {
        try { await dcSupabase.auth.signOut({scope:'local'}); } catch(signOutError) { console.warn('No se pudo limpiar la sesión online anterior:',signOutError); }
        dcAuthUserId = null;
        playerName = localAccount.name;
        store('dc-name', playerName);
        document.getElementById('menu-player').textContent = 'Jugador: ' + playerName + ' · solo este dispositivo';loadLocalEconomy();refreshEconomyUI();
        document.getElementById('pass-input').value = '';
        showScreen('menu');
      } else {
        err(e.message || 'No se pudo iniciar sesión.');
      }
    } finally { if (submit) submit.disabled = false; }
    return;
  }
  const n = document.getElementById('name-input').value.trim(), p = document.getElementById('pass-input').value;
  const err = t => document.getElementById('auth-error').textContent = t;
  if (!n || !p) return err('Escribe tu nombre y tu contraseña.');
  const k = n.toLowerCase();
  if (authMode === 'register') {
    if (accounts[k]) return err('Ese usuario ya existe.');
    if (p.length < 8) return err('La contraseña necesita al menos 8 caracteres.');
    accounts[k] = {name: n, hash: hashPass(p)};
    store('dc-accounts', JSON.stringify(accounts));
  } else if (!accounts[k]) {
    if (!legacyExists(k)) return err('Ese usuario no existe en este dispositivo. Pulsa ATRÁS y elige NO para crearlo.');
    if (p.length < 8) return err('Es tu primera vez con contraseña: elige una de al menos 8 caracteres.');
    accounts[k] = {name: legacyName.toLowerCase() === k ? legacyName : n, hash: hashPass(p)};
    store('dc-accounts', JSON.stringify(accounts));
  } else if (accounts[k].hash !== hashPass(p)) return err('Contraseña incorrecta.');
  playerName = accounts[k].name; store('dc-name', playerName);loadLocalEconomy();refreshEconomyUI();
  document.getElementById('menu-player').textContent = `Jugador: ${playerName}`;
  showScreen('menu');
}
async function logout() {
  if (dcPresenceTimer) clearInterval(dcPresenceTimer);
  if (dcMessageTimer) clearInterval(dcMessageTimer);
  dcPresenceTimer=null; dcMessageTimer=null; dcMessageIds.clear();
  dcAuthUserId=null; playerName='';refreshEconomyUI();
  store('dc-name','');
  document.getElementById('menu-player').textContent='';
  document.getElementById('name-input').value='';
  document.getElementById('pass-input').value='';
  document.getElementById('auth-error').textContent='';
  showScreen('name');
  if (dcSupabase) {
    try { await dcSupabase.auth.signOut({scope:'local'}); }
    catch(e) { console.warn('La sesión se cerró localmente; el servidor no respondió.',e); }
  }
  try {
    localStorage.removeItem('sb-keumwwerciytwzybrhnh-auth-token');
  } catch(e) {}
}
let runs = [];
try { runs = JSON.parse(localStorage.getItem('dc-runs')) || []; } catch (e) {}
let records = {};
try { records = JSON.parse(localStorage.getItem('dc-records')) || {}; } catch (e) {}
function recordLevel() {
  if (!lvlStat || !playerName) return;
  runs.push({name: playerName, mode: lvlStat.mode, diff: lvlStat.diff, level: lvlStat.level, time: lvlStat.t, deaths: lvlStat.deaths, ts: Date.now()});
  if (runs.length > 1000) runs = runs.slice(-1000);
  store('dc-runs', JSON.stringify(runs));
  const m = (records[lvlStat.mode] = records[lvlStat.mode] || {});
  const l = (m[lvlStat.level] = m[lvlStat.level] || {});
  const k = playerName.toLowerCase(), old = l[k];
  const improvedTime=!old||lvlStat.t<old.time, improvedDeaths=!old||lvlStat.deaths<old.deaths;
  l[k] = {name: playerName, time: Math.min(lvlStat.t, old ? old.time : Infinity), deaths: Math.min(lvlStat.deaths, old ? old.deaths : Infinity)};
  store('dc-records', JSON.stringify(records));
  if(lvlStat.mode==='bishop'&&(improvedTime||improvedDeaths))dcToast('MENSAJE DE ADMINISTRACIÓN: ¡Nuevo récord personal del alfil!');
  if (dcSupabase && dcAuthUserId) {
    const piece=lvlStat.mode==='pawn'?'peon':lvlStat.mode==='bishop'?'alfil':'caballo',diff=lvlStat.mode==='pawn'?(lvlStat.diff||'normal'):'-',levelNo=lvlStat.level,timeValue=Math.round(lvlStat.t*10)/10,deathsValue=lvlStat.deaths;
    dcSupabase.from('attempts').insert({user_id:dcAuthUserId,piece,diff,level:levelNo,time_seconds:timeValue,deaths:deathsValue})
    .then(async({error})=>{
      if(error)console.error('No se pudo guardar el intento:',error);
      const {data,error:rankError}=await dcSupabase.rpc('submit_world_record',{p_piece:piece,p_diff:diff,p_level:levelNo,p_time:timeValue,p_deaths:deathsValue});
      if(rankError){console.error('No se pudo actualizar el ranking mundial:',rankError);return;}
      const candidates=[];
      if(data?.time_updated&&Number(data.time_rank)<=10)candidates.push({rank:Number(data.time_rank),what:'tiempo'});
      if(data?.deaths_updated&&Number(data.deaths_rank)<=10)candidates.push({rank:Number(data.deaths_rank),what:'muertes'});
      if(candidates.length){candidates.sort((a,b)=>a.rank-b.rank);const best=candidates[0];dcToast('Estas en el top '+best.rank+' del nivel '+levelNo+' del '+(piece==='peon'?'peón':piece==='alfil'?'alfil':'caballo')+' ('+best.what+').');}
    });
  }
}
function renameRecords(oldN, newN) {
  runs.forEach(r => { if (r.name.toLowerCase() === oldN.toLowerCase()) r.name = newN; });
  store('dc-runs', JSON.stringify(runs));
  const ok = oldN.toLowerCase(), nk = newN.toLowerCase();
  for (const m of Object.values(records)) for (const l of Object.values(m)) {
    const e = l[ok]; if (!e) continue;
    delete l[ok];
    const t = l[nk];
    l[nk] = {name: newN, time: Math.min(e.time, t ? t.time : Infinity), deaths: Math.min(e.deaths, t ? t.deaths : Infinity)};
  }
  store('dc-records', JSON.stringify(records));
}
function saveScore(r) {
  const k = '$' + playerName, old = scores[k], time = r.frames / 60;
  scores[k] = {name:playerName, deaths:Math.min(r.deaths, old ? old.deaths : Infinity), time:Math.min(time, old ? old.time : Infinity)};
  store('dc-scores', JSON.stringify(scores));
}
let levelPicker = {piece:'pawn', diff:'normal'};
function buildLevels(){
  try{unlockedBishop=Math.max(1,Math.min(10,Number(localStorage.getItem('dc-bishop-unlocked-'+String(playerName||'guest').toLowerCase()))||1));}catch(e){unlockedBishop=1;}
  levelPicker={piece:'pawn',diff:difficulty||'normal'};
  renderLevels();
}
function levelsPiece(piece){levelPicker.piece=piece;renderLevels();}
function levelsDiff(diff){levelPicker.diff=diff;renderLevels();}
function renderLevels(){
  const p=levelPicker.piece, d=levelPicker.diff;
  for(const piece of ['pawn','knight','bishop']) document.getElementById('levels-'+piece).classList.toggle('current',p===piece);
  document.getElementById('levels-diffs').style.display=p==='pawn'?'block':'none';
  for(const diff of ['easy','normal','hard']) document.getElementById('levels-'+diff).classList.toggle('current',d===diff);
  document.getElementById('levels-access-note').textContent=canSkipLevels()?'Acceso ADMIN: puedes jugar cualquier nivel.':'Los niveles se desbloquean al completar el anterior.';
  const grid=document.getElementById('levels-grid');
  const unlockedMax=p==='knight'?unlockedKnight:p==='bishop'?unlockedBishop:unlocked;
  grid.replaceChildren(...Array.from({length:10},(_,i)=>{
    const levelNumber=i+1, allowed=canSkipLevels()||levelNumber<=unlockedMax;
    const b=document.createElement('button');
    b.className='level-btn'+(allowed?'':' locked');
    b.textContent=allowed?String(levelNumber):'🔒';
    b.disabled=!allowed;
    b.title=allowed?'Jugar nivel '+levelNumber:'Completa los niveles anteriores para desbloquearlo';
    b.onclick=()=>{
      if(p==='pawn'){
        difficulty=d;store('dc-diff',d);
        startGame(levelNumber,false,'pawn');
      }else startGame(levelNumber,false,p);
    };
    return b;
  }));
}
let speedrun=null;
let speedrunRuns=[];
try{speedrunRuns=JSON.parse(localStorage.getItem('dc-speedrun-runs')||'[]');}catch(e){}
let speedrunRank='all';
function startSpeedrun(choice){
  const route=choice==='all'?['pawn','knight','bishop']:[choice];
  speedrun={choice,route,index:0,startedAt:performance.now(),totalDeaths:0};
  difficulty='normal';store('dc-diff','normal');
  startGame(1,false,route[0]);
}
function advanceSpeedrun(){
  if(currentLevel<10){startGame(currentLevel+1,false,mode);return;}
  speedrun.index++;
  if(speedrun.index<speedrun.route.length){startGame(1,false,speedrun.route[speedrun.index]);return;}
  finishSpeedrun();
}
function finishSpeedrun(){
  const result={name:playerName||'Invitado',route:speedrun.choice,time:(performance.now()-speedrun.startedAt)/1000,deaths:speedrun.totalDeaths,ts:Date.now()};
  speedrunRuns.push(result);if(speedrunRuns.length>2000)speedrunRuns=speedrunRuns.slice(-2000);
  store('dc-speedrun-runs',JSON.stringify(speedrunRuns));
  document.getElementById('win-title').textContent='SPEEDRUN COMPLETADO';
  document.getElementById('win-stats').textContent=`Tiempo total: ${result.time.toFixed(1)} s · Muertes totales: ${result.deaths}`;
  document.getElementById('next-btn').style.display='none';
  speedrun=null;playTone(520,.1);setTimeout(()=>playTone(660,.12),90);
  showScreen('win');state='win';
  dcToast('¡Speedrun completado! Tu resultado está en el ranking Speedrun.');
}
function openSpeedrunRanking(){speedrunRank='all';renderSpeedrunRanking();showScreen('speedrun-rank');}
function speedrunRankRoute(route){speedrunRank=route;renderSpeedrunRanking();}
function renderSpeedrunRanking(){
  for(const r of ['all','pawn','knight','bishop'])document.getElementById('sr-rank-'+r).classList.toggle('current',speedrunRank===r);
  const title={all:'TODO EL JUEGO',pawn:'♟ PEÓN',knight:'♞ CABALLO',bishop:'♝ ALFIL'};
  document.getElementById('sr-rank-title').textContent=title[speedrunRank];
  const data=speedrunRuns.filter(r=>r.route===speedrunRank);
  for(const [key,unit] of [['time',' s'],['deaths',' muertes']]){
    const list=[...data].sort((a,b)=>a[key]-b[key]||(key==='time'?a.deaths-b.deaths:a.time-b.time)).slice(0,10);
    document.getElementById('sr-rank-'+key).replaceChildren(...(list.length?list:[null]).map((r,i)=>{
      const li=document.createElement('li');
      if(!r){li.textContent='Sin partidas todavía';return li;}
      const base=`${r.name} · ${key==='time'?r.time.toFixed(1):r.deaths}${unit}`;
      li.textContent=base;li.style.cursor='pointer';
      const when=new Date(r.ts).toLocaleString('es-ES',{dateStyle:'short',timeStyle:'short'});
      let open=false;li.onclick=()=>{open=!open;li.textContent=open?`${base} · ${when}`:base;};
      return li;
    }));
  }
}
let rk = {piece: null, diff: null, level: null};
function buildRanking() { rk = {piece: null, diff: null, level: null}; renderRanking(); }
function rkPiece(p) { rk = {piece: p, diff: null, level: null}; renderRanking(); }
function rkDiff(d) { rk = {piece: 'pawn', diff: d, level: null}; renderRanking(); }
function renderRanking() {
  document.getElementById('player').textContent = `Jugador: ${playerName}`;
  for (const p of ['pawn', 'knight','bishop']) document.getElementById('rk-' + p).classList.toggle('current', rk.piece === p);
  document.getElementById('rk-diffs').style.display = rk.piece === 'pawn' ? 'block' : 'none';
  for (const d of ['easy', 'normal', 'hard']) document.getElementById('rk-' + d).classList.toggle('current', rk.diff === d);
  const lv = document.getElementById('rk-levels');
  const showLv = rk.piece === 'knight' || rk.piece === 'bishop' || (rk.piece === 'pawn' && rk.diff);
  lv.style.display = showLv ? 'flex' : 'none';
  lv.replaceChildren(...Array.from({length: 10}, (_, i) => {
    const b = document.createElement('button');
    b.className = 'level-btn' + (rk.level === i + 1 ? ' current' : '');
    b.textContent = i + 1;
    b.onclick = () => { rk.level = i + 1; renderRanking(); };
    return b;
  }));
  const box = document.getElementById('rk-box');
  const open = !!(showLv && rk.level);
  box.style.display = open ? 'block' : 'none';
  if (!open) return;
  document.getElementById('rk-title').textContent = `${rk.piece === 'pawn' ? '♟ PEÓN · ' + DIFF[rk.diff].name : rk.piece==='bishop'?'♝ ALFIL':'♞ CABALLO'} · NIVEL ${rk.level}`;
  const me = playerName.toLowerCase();
  const data = runs.filter(r => r.mode === rk.piece && r.level === rk.level && (rk.piece !== 'pawn' || (r.diff || 'hard') === rk.diff) && r.name.toLowerCase() === me);
  for (const [key, other, unit] of [['time', 'deaths', ' s'], ['deaths', 'time', ' muertes']]) {
    const top = [...data].sort((a, b) => a[key] - b[key] || a[other] - b[other]).slice(0, 10);
    document.getElementById('rank-' + key).replaceChildren(...(top.length ? top : [null]).map((e, i) => {
      const li = document.createElement('li');
      const base = e ? `${key === 'time' ? e.time.toFixed(1) : e.deaths}${unit}` : 'Sin partidas todavía';
      li.textContent = base;
      if (e) {
        li.style.cursor = 'pointer';
        const when = new Date(e.ts).toLocaleString('es-ES', {dateStyle: 'short', timeStyle: 'short'});
        let open = false;
        li.onclick = () => { open = !open; li.textContent = open ? `${base} · ${when}` : base; };
      }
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
hold(document.getElementById('t-ca'), () => keys.KeyA = true, () => keys.KeyA = false);
hold(document.getElementById('t-cd'), () => keys.KeyD = true, () => keys.KeyD = false);
hold(document.getElementById('t-left'), () => keys.ArrowLeft = true, () => keys.ArrowLeft = false);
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
  touch.classList.toggle('k', mode === 'knight');
  if (!show) { if (isTouch) { keys.ArrowRight = false; keys.ArrowLeft = false; keys.KeyA = false; keys.KeyD = false; } return; }
  if (mode === 'pawn') letterButtons.forEach((b, id) => b.disabled = !pawns.some(p => p.id === id));
}

const origShow = showScreen;
showScreen = function(id) {
  if (id === 'ranking') buildRanking();
  if (id === 'controls') showPiece(0);
  if (id === 'settings') renderControlSettings();
  if (id === 'shop') renderShop();
  if (id === 'messages') loadChat();
  if (id === 'world-ranking') buildWorldRanking();
  if (id === 'levels') buildLevels();
  origShow(id);
};


// ===================== CABALLO =====================
let knight = null, cutStart = 0, cutVictims = [], cutWall = null, cutLandedFlag = false, introFade = false;
const KW = 22, KH = 28, CORR_H = 240;
const PAWN_RULES = document.getElementById('intro-rules').innerHTML;
const BISHOP_RULES = '<p><b>← →</b> Corre y cambia de dirección. Cuanto más corres, más velocidad acumulas.</p><p><b>ESPACIO</b> Salta y mantente en el aire durante un tiempo limitado.</p><p><b>Q</b> Dash rápido, con 1,5 s de recarga. En el aire, cambia de dirección para hacer un segundo dash.</p><p><b>W / S</b> W te aleja (más pequeño) y S te acerca (más grande).</p><p>Rojo = cerca. Amarillo = lejos.</p>';
const KNIGHT_RULES = `
  <p><b>← →</b> Mover.</p>
  <p><b>ESPACIO</b> Saltar. Avanzas un poco hacia donde miras.</p>
  <p><b>A / D</b> Junto a una pared, mantén A (pared izquierda) o D (pared derecha) para pegarte. Si sueltas la tecla, caes.</p>
  <p><b>SALTO DE PARED</b> Si mantienes la flecha correcta en cada pared (izquierda o derecha; A / D) y estás en esa pared, al darle a Espacio subirás por esa pared.</p>
  <p><b>SIERRAS, PINCHOS Y HOYOS</b> Los hoyos de la pared tienen pinchos: si entras, mueres. Llega a la bandera.</p>`;
function setIntroText() {
  const k = mode === 'knight', isBishop = mode === 'bishop';
  document.getElementById('intro-title').textContent = isBishop ? 'EL ALFIL' : k ? 'EL CABALLO' : 'ANTES DE EMPEZAR';
  document.getElementById('intro-lead').textContent = isBishop ? 'Impulso y perspectiva.' : k ? 'Los peones han caído. Ahora queda una sola pieza: la que salta.' : 'Una pieza. Dieciséis peones. Cada sacrificio cuenta.';
  document.getElementById('intro-rules').innerHTML = isBishop ? BISHOP_RULES : k ? KNIGHT_RULES : PAWN_RULES;
  document.getElementById('intro-hint').textContent = isBishop ? '¡Prepárate para dominar el impulso!' : k ? 'Observa cómo cae el caballo...' : 'Observa cómo llega tu primer peón...';
  const b = document.getElementById('intro-start'); b.disabled = true; b.textContent = 'ESPERA...';
}
function stepParticles(dt) {
  particles.forEach(pt => { pt.x += pt.vx; pt.y += pt.vy; pt.life -= dt; });
  particles = particles.filter(pt => pt.life > 0);
}

// --- Escena: el muro cae sobre los peones restantes, pantalla negra, llega el caballo ---
function cutLanded() { return (performance.now() - cutStart) / 1000 > 1.05; }
function startCutscene() {
  state = 'cut'; cutStart = performance.now(); cutLandedFlag = false;
  document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
  document.getElementById('hud').style.display = 'none';
  const lead = pawns[0]; cutVictims = pawns.slice(1); cutWall = null;
  if (cutVictims.length) {
    const minX = Math.min(...cutVictims.map(p => p.x)) - 6;
    const maxX = Math.min(Math.max(...cutVictims.map(p => p.x + p.w)) + 6, lead.x - 1);
    const x = Math.min(minX, maxX - 30);
    cutWall = {x, w: maxX - x, h: 150};
  }
}
function drawCutExtras() {
  const t = (performance.now() - cutStart) / 1000;
  if (cutWall && t >= 0.5) {
    const p = Math.min(1, (t - 0.5) / 0.55), y = -180 + 450 * p * p;
    ctx.save(); ctx.translate(-camera.x, 0);
    ctx.fillStyle = '#5a5a6e'; ctx.fillRect(cutWall.x, y, cutWall.w, cutWall.h);
    ctx.strokeStyle = '#8a8aa0'; ctx.lineWidth = 2; ctx.strokeRect(cutWall.x, y, cutWall.w, cutWall.h);
    ctx.restore();
  }
  if (!cutLandedFlag && t > 1.05) {
    cutLandedFlag = true;
    cutVictims.forEach(p => spawnParticles(p.x + 8, p.y + 14, 14, '#c22'));
    if (cutVictims.length) playTone(60, 0.5, 'sawtooth', 0.25);
  }
  const a = Math.max(0, Math.min(1, (t - 2.4) / 1.2));
  if (a > 0) { ctx.fillStyle = `rgba(0,0,0,${a})`; ctx.fillRect(0, 0, W, H); }
  if (t >= 4.4) startKnightIntro();
}
function startKnightIntro() {
  mode = 'knight'; currentLevel = 1; deaths = 0; run = null; introFade = true;
  setIntroText();
  introStart = performance.now(); introLetterReady = false;
  showScreen('intro');
}

// --- Niveles del caballo ---
const KN = [
  {w:130, h:900, f:b => {}},
  {w:130, h:1300, f:b => { b.wl(300,70); b.wr(560,70); b.wl(820,70); b.wr(1000,70); }},
  {w:130, h:1800, f:b => { for (let i = 0; i < 7; i++) { const a = 200 + i * 190; if (i % 2 === 0) b.wl(a, 140); else b.wr(a, 140); } }},
  {w:130, h:2150, f:b => { b.wl(260,150); b.beam(560,'L',60); b.wr(660,150); b.beam(960,'R',60); b.wl(1060,150);
    b.beam(1330,'L',60); b.wr(1430,150); b.beam(1730,'R',60); b.wl(1830,150); }},
  {w:130, h:1700, f:b => { b.wr(180,70); b.beam(420,'L',56); b.wl(520,130); b.wr(640,60); b.beam(780,'R',56); b.wr(880,130); b.wl(1000,60); b.beam(1120,'L',50); b.wl(1200,90); b.wr(1340,100); }},
  {w:130, h:1500, f:b => { b.sawH(250,1.4); b.sawH(450,1.5); b.sawV('L',560,760,1.4); b.sawH(880,1.5); b.sawV('R',960,1120,1.5); b.sawH(1180,1.6); }},
  {w:140, h:1700, f:b => { b.wl(200,70); b.sawH(330,1.8); b.wr(430,80); b.sawH(560,2.0); b.sawV('L',650,820,1.8); b.wl(900,80); b.sawH(990,2.1); b.wr(1080,80); b.sawH(1170,2.2); b.sawV('R',1210,1320,2.0); b.sawH(1400,2.2); }},
  {w:150, h:1700, f:b => { b.hl(250,110); b.sawH(420,1.6); b.hr(520,110); b.sawV('R',650,820,1.6); b.hl(760,110); b.sawH(940,1.7);
    b.hr(1020,110); b.sawV('L',1120,1300,1.7); b.hl(1200,110); b.sawH(1380,1.8); }},
  {w:150, h:1900, f:b => { b.wl(220,70); b.hr(320,110); b.sawH(470,2.0); b.wr(560,80); b.hl(660,110); b.sawV('L',760,920,2.0); b.sawH(1000,2.1);
    b.hr(1100,110); b.wl(1220,80); b.sawH(1320,2.2); b.hl(1420,110); b.sawV('R',1540,1680,2.2); }},
  {w:150, h:2300, f:b => { for (let a = 200, i = 0; a <= 1700; a += 300, i++) {
      if (i % 2 === 0) { b.wl(a,80); b.hr(a+100,110); b.sawH(a+230,2.6); }
      else { b.wr(a,80); b.hl(a+100,110); b.sawV(i % 4 === 1 ? 'L' : 'R', a+170, a+290, 2.6); } } }}
];
const HOLE_D = 40;
function generateKnightLevel(n) {
  const sp0 = KN[n-1], W_ = sp0.w, H_ = sp0.h, sx0 = 0, sx1 = W_, top = -H_, BIG = 600;
  const L = {solids:[], spikes:[], saws:[], holes:[], W:W_, H:H_, cl:0, sx0, sx1, top, deathY:160};
  const S = (x,y,w,h) => L.solids.push({x,y,w,h});
  S(-BIG,0,sx1+2*BIG,300);
  S(sx0,top-400,W_,400);
  S(sx0,top+160,56,14);
  L.goal = {x:sx0+10, y:top+160-44, w:30, h:44};
  const sawAdd = (ax,ay,bx,by,s,r=13) => {
    const d = Math.hypot(bx-ax,by-ay);
    s *= 0.75; r = 11;
    L.saws.push({ax,ay,bx,by,d,s,r,p:d*((L.saws.length*0.37)%1),dir:1,x:ax,y:ay,a:0});
  };
  const b = {
    wl:(alt,h) => { h = Math.round(h*0.65); L.spikes.push({x:sx0,y:-alt-h,w:13,h,d:'r'}); },
    wr:(alt,h) => { h = Math.round(h*0.65); L.spikes.push({x:sx1-13,y:-alt-h,w:13,h,d:'l'}); },
    hl:(alt,h) => L.holes.push({side:-1, x:sx0-HOLE_D, y:-alt-h, w:HOLE_D, h}),
    hr:(alt,h) => L.holes.push({side:1, x:sx1, y:-alt-h, w:HOLE_D, h}),
    beam:(alt,side,gap) => { gap += 30; const bw = W_-gap, bx = side==='L' ? sx0 : sx0+gap; S(bx,-alt-14,bw,14); L.spikes.push({x:bx,y:-alt,w:bw,h:10,d:'d'}); },
    sawH:(alt,s) => sawAdd(sx0+15,-alt,sx1-15,-alt,s),
    sawV:(side,a0,a1,s) => { const x = side==='L' ? sx0+15 : sx1-15; sawAdd(x,-a0,x,-a1,s); }
  };
  sp0.f(b);
  const yTop = top - 400, yBot = 300;
  for (const side of [-1, 1]) {
    const hs = L.holes.filter(h => h.side === side).sort((a,c) => a.y - c.y);
    const sx = side < 0 ? sx0 - HOLE_D : sx1;
    const bigX = side < 0 ? sx0 - BIG : sx1 + HOLE_D;
    S(bigX, yTop, BIG - (side < 0 ? HOLE_D : 0), yBot - yTop);
    let y = yTop;
    for (const h of hs) { if (h.y > y) S(sx, y, HOLE_D, h.y - y); y = h.y + h.h; }
    S(sx, y, HOLE_D, yBot - y);
  }
  L.startX = sx0 + W_/2 - KW/2; L.startY = -KH;
  L.camMaxX = sx0 + W_/2 - W/2; L.camMinX = L.camMaxX;
  return L;
}
function makeKnight(L) {
  return {x:L.startX, y:L.startY, w:KW, h:KH, vx:0, vy:0, onGround:false, face:1, jbuf:0, coyote:0, wallT:0, wallSide:0, lock:0, noCling:0, clinging:false, squash:0};
}
function killKnight() {
  const k = knight;
  addDeath(); spawnParticles(k.x + 11, k.y + 14, 20, '#f44');
  playTone(140, 0.2, 'sawtooth', 0.15);
  updateHUD(); die();
}
function updateKnight() {
  const k = knight, L = level;
  const dir = (keys.ArrowRight ? 1 : 0) - (keys.ArrowLeft ? 1 : 0);
  for (const s of L.saws) {
    s.p += s.dir * s.s;
    if (s.p > s.d) { s.p = s.d; s.dir = -1; } else if (s.p < 0) { s.p = 0; s.dir = 1; }
    s.x = s.ax + (s.bx - s.ax) * s.p / s.d; s.y = s.ay + (s.by - s.ay) * s.p / s.d; s.a += 0.3;
  }
  if (climbQueued) { k.jbuf = 7; climbQueued = false; } else if (k.jbuf > 0) k.jbuf--;
  if (dir) k.face = dir;
  if (k.lock > 0) k.lock--;
  if (k.onGround) k.coyote = 6; else if (k.coyote > 0) k.coyote--;
  let wd = 0, wallSolid = null;
  if (!k.onGround) {
    const pl = {x:k.x-9, y:k.y+3, w:9, h:k.h-6}, pr = {x:k.x+k.w, y:k.y+3, w:9, h:k.h-6};
    const sl = L.solids.find(s => rectOverlap(pl, s)), sr = L.solids.find(s => rectOverlap(pr, s));
    if (sl && keys.KeyA) { wd = -1; wallSolid = sl; }
    else if (sr && keys.KeyD) { wd = 1; wallSolid = sr; }
    else if (sl) { wd = -1; wallSolid = sl; } else if (sr) { wd = 1; wallSolid = sr; }
  }
  if (wd) { k.wallT = 7; k.wallSide = wd; } else if (k.wallT > 0) k.wallT--;
  if (k.noCling > 0) k.noCling--;
  k.clinging = wd !== 0 && ((wd < 0 && keys.KeyA) || (wd > 0 && keys.KeyD)) && k.lock <= 0 && k.noCling <= 0;
  if (k.clinging && wallSolid) k.x = wd < 0 ? wallSolid.x + wallSolid.w : wallSolid.x - k.w;
  if (k.jbuf > 0) {
    if (k.coyote > 0) {
      k.vy = -11.2; k.vx = dir ? dir * 3.6 : k.face * 1.5; k.coyote = 0; k.jbuf = 0; k.onGround = false; k.squash = -0.2;
      playTone(420, 0.08, 'square', 0.06);
    } else if (k.wallT > 0) {
      const same = (k.wallSide < 0 && keys.KeyA) || (k.wallSide > 0 && keys.KeyD) || dir === k.wallSide;
      k.vy = -11.4; k.jbuf = 0; k.clinging = false; k.wallT = 0;
      if (same) { k.vx = k.wallSide * 1.5; k.face = k.wallSide; k.noCling = 12; }
      else { k.vx = -k.wallSide * 4.4; k.face = -k.wallSide; k.lock = 9; }
      playTone(520, 0.08, 'square', 0.06);
    }
  }
  if (k.onGround) k.vx += (dir * 3.1 - k.vx) * 0.4;
  else if (k.lock <= 0) { if (dir) k.vx += (dir * 3.2 - k.vx) * 0.08; else k.vx *= 0.985; }
  k.vy = Math.min(11, k.vy + 0.5);
  if (k.clinging) { k.vy = 0; k.vx = 0; }
  k.x += k.vx;
  for (const s of L.solids) if (rectOverlap(k, s)) { if (k.vx > 0) k.x = s.x - k.w; else if (k.vx < 0) k.x = s.x + s.w; k.vx = 0; }
  const fallV = k.vy, was = k.onGround;
  k.y += k.vy; k.onGround = false;
  for (const s of L.solids) if (rectOverlap(k, s)) {
    if (k.vy > 0) { k.y = s.y - k.h; k.onGround = true; } else if (k.vy < 0) k.y = s.y + s.h;
    k.vy = 0;
  }
  if (k.onGround && !was && fallV > 3) { k.squash = Math.min(0.3, fallV * 0.03); playTone(150, 0.05, 'triangle', 0.05); }
  k.squash *= 0.85;

  const hb = {x:k.x+3, y:k.y+3, w:k.w-6, h:k.h-5};
  for (const h of L.spikes) if (rectOverlap(hb, {x:h.x+4, y:h.y+4, w:Math.max(2,h.w-8), h:Math.max(2,h.h-7)})) { killKnight(); return; }
  for (const s of L.saws) {
    const cx = Math.max(hb.x, Math.min(s.x, hb.x + hb.w)), cy = Math.max(hb.y, Math.min(s.y, hb.y + hb.h));
    if (Math.hypot(s.x - cx, s.y - cy) < s.r - 4) { killKnight(); return; }
  }
  for (const h of L.holes) if (rectOverlap(hb, {x:h.x+3, y:h.y+3, w:h.w-6, h:h.h-6})) { killKnight(); return; }
  if (k.y > L.deathY) { killKnight(); return; }
  if (rectOverlap(k, L.goal)) { completeLevel(); return; }

  const tx = Math.max(L.camMinX, Math.min(L.camMaxX, k.x + k.w/2 - W/2));
  camera.x += (tx - camera.x) * 0.12;
  const ty = Math.max(L.top - 60, Math.min(-460, k.y - 300));
  camera.y += (ty - camera.y) * 0.12;
  const cf = L.cl ? L.cl / (L.cl + L.H * 0.7) : 0;
  const hf = L.cl ? Math.max(0, Math.min(1, (k.x - L.startX) / (L.sx0 - L.startX))) : 1;
  const vf = Math.max(0, Math.min(1, -k.y / (L.H - 60)));
  document.getElementById('prog').style.width = (100 * (cf * hf + (1 - cf) * vf)) + '%';
}

function drawKnight(c, x, y, w, h, face = 1) {
  c.save(); c.translate(x + w/2, y); c.scale(-face * w/40, h/54); c.translate(-20, 0);
  c.lineJoin = 'round'; c.lineCap = 'round';
  c.fillStyle = skinFill(c,0,h); c.strokeStyle = skinStroke();
  c.beginPath();
  c.moveTo(6,50); c.lineTo(34,50); c.bezierCurveTo(34,44,33,40,30,36); c.bezierCurveTo(36,30,35,18,28,10);
  c.lineTo(28,4); c.lineTo(24,8); c.bezierCurveTo(20,5,14,6,11,12); c.lineTo(3,24); c.lineTo(6,28);
  c.lineTo(12,25); c.lineTo(16,22); c.bezierCurveTo(10,30,8,40,6,50); c.closePath(); c.fill(); c.stroke();
  c.beginPath(); c.moveTo(4,52); c.lineTo(36,52); c.moveTo(8,47); c.lineTo(32,47); c.stroke();
  c.fillStyle = '#151218'; c.beginPath(); c.arc(17,13,1.8,0,Math.PI*2); c.fill();
  c.beginPath(); c.arc(5,24,1.2,0,Math.PI*2); c.fill();
  c.strokeStyle = '#8a867f'; c.beginPath(); c.moveTo(27,10); c.bezierCurveTo(31,18,31,26,28,32); c.stroke();
  c.restore();
}
function drawKnightWorld() {
  const L = level, now = performance.now();
  ctx.save(); ctx.translate(-Math.round(camera.x), -Math.round(camera.y));
  for (const s of L.solids) {
    ctx.fillStyle = '#34344a'; ctx.fillRect(s.x, s.y, s.w, s.h);
    ctx.save(); ctx.beginPath(); ctx.rect(s.x, s.y, s.w, s.h); ctx.clip();
    ctx.strokeStyle = 'rgba(0,0,0,.28)'; ctx.lineWidth = 2; ctx.beginPath();
    const y0 = Math.floor(camera.y / 48) * 48;
    for (let y = y0; y < camera.y + H + 48; y += 48) { ctx.moveTo(camera.x, y); ctx.lineTo(camera.x + W, y); }
    ctx.stroke(); ctx.restore();
    ctx.strokeStyle = '#6a6a86'; ctx.lineWidth = 2; ctx.strokeRect(s.x, s.y, s.w, s.h);
  }
  for (const h of L.holes) {
    ctx.fillStyle = '#050507'; ctx.fillRect(h.x, h.y, h.w, h.h);
    ctx.fillStyle = '#e22';
    const n = Math.max(1, Math.round(h.h / 13)), th = h.h / n, bx = h.side < 0 ? h.x : h.x + h.w;
    for (let i = 0; i < n; i++) {
      const y0 = h.y + i * th; ctx.beginPath();
      if (h.side < 0) { ctx.moveTo(bx, y0); ctx.lineTo(bx + h.w - 6, y0 + th/2); ctx.lineTo(bx, y0 + th); }
      else { ctx.moveTo(bx, y0); ctx.lineTo(bx - h.w + 6, y0 + th/2); ctx.lineTo(bx, y0 + th); }
      ctx.fill();
    }
    ctx.strokeStyle = '#e22'; ctx.lineWidth = 2; ctx.strokeRect(h.x, h.y, h.w, h.h);
  }
  ctx.fillStyle = '#e22';
  for (const h of L.spikes) {
    const sz = 13;
    if (h.d === 'u' || h.d === 'd') {
      const n = Math.max(1, Math.round(h.w / sz)), tw = h.w / n;
      for (let i = 0; i < n; i++) {
        const x0 = h.x + i * tw; ctx.beginPath();
        if (h.d === 'u') { ctx.moveTo(x0, h.y + h.h); ctx.lineTo(x0 + tw/2, h.y); ctx.lineTo(x0 + tw, h.y + h.h); }
        else { ctx.moveTo(x0, h.y); ctx.lineTo(x0 + tw/2, h.y + h.h); ctx.lineTo(x0 + tw, h.y); }
        ctx.fill();
      }
    } else {
      const n = Math.max(1, Math.round(h.h / sz)), th = h.h / n;
      for (let i = 0; i < n; i++) {
        const y0 = h.y + i * th; ctx.beginPath();
        if (h.d === 'r') { ctx.moveTo(h.x, y0); ctx.lineTo(h.x + h.w, y0 + th/2); ctx.lineTo(h.x, y0 + th); }
        else { ctx.moveTo(h.x + h.w, y0); ctx.lineTo(h.x, y0 + th/2); ctx.lineTo(h.x + h.w, y0 + th); }
        ctx.fill();
      }
    }
  }
  for (const s of L.saws) {
    ctx.save(); ctx.translate(s.x, s.y); ctx.rotate(s.a);
    ctx.fillStyle = '#d0d0da'; ctx.strokeStyle = '#e22'; ctx.lineWidth = 1.5;
    ctx.beginPath();
    for (let i = 0; i < 16; i++) {
      const ang = i * Math.PI / 8, r = i % 2 ? s.r * 0.68 : s.r;
      ctx.lineTo(Math.cos(ang) * r, Math.sin(ang) * r);
    }
    ctx.closePath(); ctx.fill(); ctx.stroke();
    ctx.fillStyle = '#2a2a32'; ctx.beginPath(); ctx.arc(0, 0, 3.5, 0, Math.PI*2); ctx.fill();
    ctx.restore();
  }
  const g = L.goal;
  ctx.fillStyle = '#fff'; ctx.fillRect(g.x, g.y, 6, g.h);
  ctx.beginPath(); ctx.moveTo(g.x + 6, g.y); ctx.lineTo(g.x + 26, g.y + 10); ctx.lineTo(g.x + 6, g.y + 20); ctx.fill();

  const k = knight, cx = k.x + k.w/2, by = k.y + k.h;
  const moving = k.onGround && Math.abs(k.vx) > 0.4;
  const bob = moving ? Math.abs(Math.sin(now / 80)) * 2.5 : 0;
  let face = k.clinging ? k.wallSide : k.face, tilt = 0;
  if (!k.onGround) tilt = Math.max(-0.35, Math.min(0.35, k.vy * 0.03)) * face * (k.clinging ? 0 : 1);
  const sy = 1 - k.squash, sx = 1 + k.squash * 0.8;
  if (state !== 'death') {
    ctx.save(); ctx.translate(cx, by - bob); ctx.rotate(tilt); ctx.scale(sx, sy);
    drawKnight(ctx, -17, -41, 34, 42, face); ctx.restore();
  }
  for (const pt of particles) { ctx.globalAlpha = Math.min(1, pt.life * 2); ctx.fillStyle = pt.col; ctx.fillRect(pt.x - 2, pt.y - 2, 4, 4); }
  ctx.globalAlpha = 1;
  ctx.restore();
}


/* ===================== ALFIL ===================== */
let bishop=null,bishopDashQueued=false;
const BW=22,BH=30;
const BISHOP_SPECS=[
 {len:1500,gaps:[],spikes:[],platforms:[]},
 {len:1700,gaps:[[420,105],[980,130]],spikes:[],platforms:[]},
 {len:1900,gaps:[[360,90],[920,115],[1450,100]],spikes:[[650,390,95],[1160,390,110],[1580,390,100]],fallers:[{x:760,w:90},{x:1280,w:110}]},
 {len:1900,gaps:[],spikes:[],platformOnly:true,platforms:[[0,420,360],[390,370,220],[650,330,220],[910,370,220],[1170,330,220],[1430,370,220],[1690,380,210]]},
 {len:2100,gaps:[[300,170],[760,190],[1280,200],[1710,160]],spikes:[[520,390,70],[970,390,80],[1480,390,90],[1880,390,70]],platforms:[[390,315,100],[850,285,110],[1390,300,110],[1800,275,100]]},
 {len:2300,gaps:[[340,130],[820,180],[1350,170],[1850,160]],spikes:[[600,390,80],[1080,390,90],[1600,390,100],[2070,390,90]],fallers:[{x:500,w:70},{x:1120,w:90},{x:1740,w:100}],platforms:[[410,330,90],[900,300,110],[1450,280,120],[1940,310,100]]},
 {len:2100,gaps:[],spikes:[],depthHazards:[[300,390,0.12],[700,390,0.88],[1200,390,0.15],[1500,390,0.85],[1850,390,0.2]],platformOnly:true,platforms:[[0,420,2100]]},
 {len:2650,gaps:[],spikes:[],fallers:[],platformOnly:true,depthFloor:true,platforms:[[0,420,400,.5],[250,420,400,.32],[500,420,400,.5],[750,420,400,.68],[1000,420,400,.5],[1250,420,400,.32],[1500,420,400,.5],[1750,420,400,.68],[2000,420,400,.5],[2250,420,400,.5]]},
 {len:2800,gaps:[[300,150],[760,180],[1250,170],[1770,190],[2290,180]],spikes:[[560,390,90],[1030,390,100],[1530,390,110],[2050,390,100],[2570,390,100]],fallers:[{x:650,w:90},{x:1150,w:100},{x:1660,w:110},{x:2180,w:110}],platforms:[[380,320,100],[850,290,110],[1350,300,120],[1880,280,120],[2390,300,110]],depthHazards:[[450,390,.12],[950,390,.88],[1450,390,.12],[1950,390,.88],[2450,390,.12]],flipAt:1450},
 {len:3300,gaps:[[350,160],[850,190],[1380,180],[1920,200],[2480,190],[2940,160]],spikes:[[620,390,100],[1120,390,110],[1660,390,110],[2200,390,120],[2750,390,110],[3120,390,90]],fallers:[{x:720,w:100},{x:1230,w:110},{x:1780,w:110},{x:2320,w:120},{x:2860,w:110}],platforms:[[440,320,100],[940,285,120],[1480,300,120],[2020,275,130],[2580,295,120],[3010,320,100]],depthHazards:[[500,390,.12],[1000,390,.88],[1540,390,.12],[2080,390,.88],[2640,390,.12],[3070,390,.88]],flipAt:1700}
];
function generateBishopLevel(n){
 const d=BISHOP_SPECS[n-1],ground=420,platforms=[],spikes=[],fallers=[],depthHazards=[];
 let x=0;
 if(!d.platformOnly){for(const [gx,gw] of d.gaps||[]){if(gx>x)platforms.push({x,y:ground,w:gx-x,h:120});x=gx+gw;}
 if(x<d.len)platforms.push({x,y:ground,w:d.len-x,h:120});}
 for(const [px,py,pw,pdepth] of d.platforms||[])platforms.push({x:px,y:py,w:pw,h:16,floating:true,...(pdepth==null?{}:{depth:pdepth})});
 for(const [sx,sy,sw] of d.spikes||[])spikes.push({x:sx,y:sy,w:sw,h:24,depth:null});
 for(const f of d.fallers||[])fallers.push({x:f.x,y:0,w:f.w,h:24,vy:0,trigger:f.x-170,active:false,done:false,depth:null});
 for(const [hx,hy,depth] of d.depthHazards||[])depthHazards.push({x:hx,y:hy,w:70,h:24,depth});
 let gravityFlipAt=d.flipAt||null;
 if(gravityFlipAt)platforms.push({x:gravityFlipAt+BW,y:70,w:d.len-gravityFlipAt-BW,h:38,ceiling:true});
 return {length:d.len,platforms,spikes,fallers,depthHazards,gravityFlipAt,goal:{x:d.len-62,y:gravityFlipAt?90:n===4?340:380,w:28,h:40},startX:35,startY:390,deathY:650};
}
function makeBishop(L){return{x:L.startX,y:L.startY,w:BW,h:BH,vx:0,vy:0,onGround:false,face:1,dashUntil:0,dashReadyAt:0,dashDir:1,secondDash:true,airTime:0,depth:.5,gravity:1,flipped:false};}
function killBishop(){if(!bishop)return;addDeath();spawnParticles(bishop.x+11,bishop.y+15,22,'#d7c36a');playTone(120,.2,'sawtooth',.16);die();}
function continueBishopTutorial(){document.querySelectorAll('.screen').forEach(s=>s.classList.remove('active'));document.getElementById('hud').style.display='flex';state='play';paused=false;updateDevilWalletVisibility();}
function updateBishop(dt){
 const b=bishop,L=level,now=performance.now(),dir=(keys.ArrowRight?1:0)-(keys.ArrowLeft?1:0),step=Math.max(.5,Math.min(2,dt*60));
 if(dir)b.face=dir;
 b.depth=Math.max(0,Math.min(1,b.depth+((keys.KeyS?1:0)-(keys.KeyW?1:0))*.012*step));
 if(b.onGround){b.airTime=0;b.secondDash=true;}
 else b.airTime+=dt;
 if(bishopDashQueued){
  bishopDashQueued=false;
  if(!b.onGround&&b.secondDash&&dir&&dir===-b.dashDir){b.vx=dir*16;b.vy*=.35;b.dashUntil=now+170;b.secondDash=false;playTone(620,.08,'sawtooth',.1);}
  else if(now>=b.dashReadyAt){const d=dir||b.face;b.vx=d*16;b.dashDir=d;b.dashUntil=now+190;b.dashReadyAt=now+1500;if(!b.onGround)b.secondDash=true;playTone(520,.09,'square',.1);}
 }
 if(climbQueued){if(b.onGround){b.vy=-8.5;b.onGround=false;b.airTime=0;b.secondDash=true;playTone(420,.08,'square',.06);}climbQueued=false;}
 const dashing=now<b.dashUntil;
 if(!dashing){b.vx=dir*4.2;}
 b.vy+=(!b.onGround&&b.airTime<1.65?.18:.52)*step*b.gravity;
 b.vy=Math.max(-12,Math.min(12,b.vy));
 const oldX=b.x,oldY=b.y;
 const platformDepthOK=p=>p.depth==null||Math.abs(b.depth-p.depth)<.19;
 b.x+=b.vx*step;
 for(const p of L.platforms)if(platformDepthOK(p)&&rectOverlap(b,p)){if(b.vx>0)b.x=p.x-b.w;else if(b.vx<0)b.x=p.x+p.w;b.vx=0;}
 b.y+=b.vy*step;b.onGround=false;
 for(const p of L.platforms)if(platformDepthOK(p)&&rectOverlap(b,p)){
  if(b.gravity>0&&b.vy>0&&oldY+b.h<=p.y+12){b.y=p.y-b.h;b.onGround=true;b.vy=0;}
  else if(b.gravity<0&&b.vy<0&&oldY>=p.y+p.h-12){b.y=p.y+p.h;b.onGround=true;b.vy=0;}
  else if(b.vy>0){b.y=p.y-b.h;b.vy=0;}else if(b.vy<0){b.y=p.y+p.h;b.vy=0;}
 }
 if(L.gravityFlipAt&&!b.flipped&&b.x>=L.gravityFlipAt){b.flipped=true;b.gravity=-1;b.y=108;b.vy=0;b.onGround=true;dcToast('¡Cambio de orientación! El suelo ahora está arriba.');}
 for(const f of L.fallers){if(!f.active&&!f.done&&b.x>f.trigger)f.active=true;if(f.active){f.vy=Math.min(12,f.vy+.5*step);f.y+=f.vy*step;if(f.y>470){f.active=false;f.done=true;}}}
 const hit=(a,z)=>rectOverlap({x:a.x+3,y:a.y+3,w:a.w-6,h:a.h-5},{x:z.x+3,y:z.y+3,w:z.w-6,h:z.h-5});
 for(const z of L.spikes)if(hit(b,z)){killBishop();return;}
 for(const z of L.fallers)if(z.active&&hit(b,z)){killBishop();return;}
 for(const z of L.depthHazards)if(Math.abs(b.depth-z.depth)<.24&&hit(b,z)){killBishop();return;}
 if((b.gravity>0&&b.y>L.deathY)||(b.gravity<0&&b.y<-100)){killBishop();return;}
 if(rectOverlap(b,L.goal)){completeLevel();return;}
 camera.x=Math.max(0,Math.min(L.length-W,b.x-W*.36));camera.y=0;
 document.getElementById('prog').style.width=Math.max(0,Math.min(100,b.x/(L.length-60)*100))+'%';
}
function drawBishop(c,x,y,w,h){
 c.save();c.translate(x+w/2,y);c.scale(w/32,h/48);c.translate(-16,0);c.fillStyle=skinFill(c,0,h);c.strokeStyle=skinStroke();c.lineWidth=2;
 c.beginPath();c.moveTo(5,45);c.lineTo(27,45);c.lineTo(25,39);c.lineTo(22,33);c.lineTo(25,25);c.lineTo(21,17);c.lineTo(19,8);c.lineTo(16,2);c.lineTo(13,8);c.lineTo(11,17);c.lineTo(7,25);c.lineTo(10,33);c.lineTo(7,39);c.closePath();c.fill();c.stroke();
 c.beginPath();c.moveTo(12,10);c.lineTo(20,18);c.strokeStyle='#17171b';c.lineWidth=3;c.stroke();c.fillStyle=skinStroke();c.fillRect(7,45,18,3);c.restore();
}
function drawBishopWorld(){
 const L=level,b=bishop,now=performance.now(),scale=.55+b.depth*.9;
 ctx.save();ctx.translate(-camera.x,0);
 ctx.fillStyle='#11151d';ctx.fillRect(camera.x-30,0,L.length+80,H);
 for(const p of L.platforms){
  if(p.depth!=null){
   ctx.fillStyle=p.depth<.5?'#304d69':'#586047';ctx.fillRect(p.x,p.y,p.w,p.h);
   ctx.fillStyle=p.depth<.5?'#668db1':'#a0a879';ctx.fillRect(p.x,p.y,p.w,4);
   ctx.strokeStyle='#aeb8c7';ctx.lineWidth=1.5;ctx.strokeRect(p.x,p.y,p.w,p.h);
  }else{ctx.fillStyle=p.ceiling?'#525a72':p.floating?'#4c5267':'#343b50';ctx.fillRect(p.x,p.y,p.w,p.h);ctx.strokeStyle='#9299aa';ctx.lineWidth=2;ctx.strokeRect(p.x,p.y,p.w,p.h);}
 }
 for(const z of L.spikes){ctx.fillStyle='#d82d43';for(let x=z.x;x<z.x+z.w;x+=14){ctx.beginPath();ctx.moveTo(x,z.y+z.h);ctx.lineTo(x+7,z.y);ctx.lineTo(x+14,z.y+z.h);ctx.fill();}}
 for(const z of L.fallers){if(!z.active||z.done)continue;ctx.fillStyle='#626b7d';ctx.fillRect(z.x-5,0,z.w+10,7);ctx.fillStyle='#e23';const top=z.y;for(let x=z.x;x<z.x+z.w;x+=14){ctx.beginPath();ctx.moveTo(x,top);ctx.lineTo(x+7,top+z.h);ctx.lineTo(x+14,top);ctx.fill();}}
 for(const z of L.depthHazards){ctx.fillStyle=z.depth<.5?'#e4bf36':'#e33a43';ctx.fillRect(z.x,z.y,z.w,z.h);}
 ctx.fillStyle='#fff';ctx.fillRect(L.goal.x,L.goal.y,5,L.goal.h);ctx.fillStyle='#e8e8e8';ctx.beginPath();ctx.moveTo(L.goal.x+5,L.goal.y);ctx.lineTo(L.goal.x+28,L.goal.y+10);ctx.lineTo(L.goal.x+5,L.goal.y+20);ctx.fill();
 if(state!=='death'){ctx.save();ctx.globalAlpha=now<b.dashUntil?.78:1;const sw=b.w*scale,sh=b.h*scale;drawBishop(ctx,b.x+(b.w-sw)/2,b.y+b.h-sh,sw,sh);ctx.restore();}
 ctx.restore();
}

function drawTimer() {
  if (!lvlStat || !['play', 'pause', 'death'].includes(state)) return;
  ctx.save(); ctx.fillStyle = '#fff'; ctx.font = '16px "Segoe UI", sans-serif'; ctx.textAlign = 'center';
  if(speedrun)ctx.fillText(`SPEEDRUN · ⏱ ${((performance.now()-speedrun.startedAt)/1000).toFixed(1)} s · ☠ ${speedrun.totalDeaths} · ${speedrun.index*10+currentLevel}/${speedrun.route.length*10}`,W/2,26);
  else ctx.fillText(`⏱ ${lvlStat.t.toFixed(1)} s · ☠ ${lvlStat.deaths}`, W / 2, 26);
  ctx.restore();
}
let last = performance.now();
function loop(now) {
  const dt = Math.min(0.033, (now - last) / 1000);
  last = now;
  update(dt);
  draw();
  drawTimer();
  updateTouch();
  requestAnimationFrame(loop);
}
requestAnimationFrame(loop);
async function bootSession() {
  if (dcSupabase) {
    try {
      const {data:{session}} = await dcSupabase.auth.getSession();
      if (session?.user) {
        const name = session.user.user_metadata?.username || session.user.email.split('@')[0];
        const {data: bootProfile}=await dcSupabase.from('profiles').select('role,username').eq('id',session.user.id).maybeSingle();
        dcRole=bootProfile?.role||'player';
        await loadCloudUser(session.user,name,false);
        document.getElementById('menu-player').textContent = 'Jugador: ' + playerName;
        showScreen('menu');
      } else showScreen('name');
    } catch (e) {
      console.error('No se pudo recuperar la sesión:',e);
      if (e.code === 'ACCOUNT_BLOCKED') await dcSupabase.auth.signOut();
      showScreen('name');
    }
  } else {
    if (playerName && !accounts[playerName.toLowerCase()]) playerName = '';
    document.getElementById('menu-player').textContent = playerName ? `Jugador: ${playerName}` : '';
    if(playerName){loadLocalEconomy();refreshEconomyUI();}
    showScreen(playerName ? 'menu' : 'name');
  }
}
bootSession();
</script>
</body>
</html>

```