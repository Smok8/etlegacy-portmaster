# ET: Legacy v1 para H700 — cómo se hizo

## Verificación previa (2026-12-28)

- Catálogo oficial PortMaster (`ports.json` de PortsMaster/PortMaster-Info,
  descargado hoy, 1.606 ports): no aparece ET: Legacy ni Enemy Territory;
  solo otros Wolfenstein (Return to Castle Wolfenstein, Wolfenstein 3D,
  Wolfenstein RPG). Re-verificar antes de publicar, el catálogo crece.
- Código GPLv3 (https://github.com/etlegacy/etlegacy), datos originales
  gratuitos pero bajo EULA: BYOF `pak0/1/2.pk3`, nunca dentro del zip.
  MD5 de referencia pak0: `9558347f477bfbdc65b06768ce2e31d1`.
- Español del proyecto: mod 2.025/2.085 cadenas (97,1 %), cliente 8/11.
  Se activa con `cl_lang es`.
- Renderer OpenGL ES 1 propio del proyecto (`FEATURE_RENDERER_GLES`),
  pensado para Raspberry Pi/aarch64. En la Mali-G31 debería entrar por
  SDL2 del firmware; sin confirmar en RG todavía.
- Bots: el build oficial aarch64 avisa «No Omni-Bot server support on
  AArch64», pero el archivo actual de bots del espejo oficial
  (https://mirror.etlegacy.com/omnibot/omnibot-linux-latest.tar.gz,
  Omni-Bot 0.93) ya incluye `omnibot_et.aarch64.so`. Se recortaron las
  rutas a los seis mapas originales (50 MB de navs → ~0,5 MB).

## Compilación

- Base: etlegacy/etlegacy commit `5ad5dd2a65af708fbbdbfac0bdd3714f8908ca9b`
  (v2.86.2) + submódulo `libs` (etlegacy-libs) para dependencias bundled.
- Cruzado clang `--target=aarch64-linux-gnu`, sysroot jammy, cortex-a53,
  lld, `-static-libstdc++ -static-libgcc`, toolchain en
  `work/toolchain-h700.cmake` (reutiliza wrappers/sysroot de Witch Blast
  y headers/stubs SDL2/EGL/GLES de DDNet).
- CMake: `FEATURE_RENDERER_GLES=ON`, renderer1/2 OFF, `RENDERER_DYNAMIC=OFF`
  (renderer estático en el cliente, sin dlopen), `FEATURE_OMNIBOT=ON`,
  y fuera para 1 GB: curl, SSL, autoupdate, auth, OpenAL (audio SDL),
  Theora, IRC, tracker. Bundled: zlib, minizip, jpeg, png, freetype,
  ogg/vorbis, lua, sqlite3, cJSON. SDL2 y GLESv1 del firmware.
- Stubs de enlace con símbolos reales (nunca PLT a cero): libX11 vacío
  solo para `find_package` (cabeceras SDL_syswm) y libGLESv1_CM generado
  desde los símbolos de la librería arm64 real, soname `libGLESv1_CM.so.1`.
  Ningún stub va en el zip.
- Resultado: cliente solo pide libSDL2, libGLESv1_CM, libm y libc;
  servidor y qagame solo libm/libc; GLIBC máximo 2.34 en todo.
  Omni-Bot pide libstdc++ GLIBCXX_3.4.29: el lanzador sonda el firmware
  y solo usa el runtime incluido (`libs.aarch64/`) si no llega.

## Parches propios (`parche-etlegacy-v1.patch`, verificado en reversa)

1. `src/sdl/sdl_input.c`: menús nacidos para ratón con mando — con la
   interfaz capturando teclas, el stick derecho mueve el cursor
   (SE_MOUSE), B física (SDL A) hace clic, A física (SDL B) es Escape,
   cruceta manda flechas y Start Enter; los binds de juego no se tocan.
   Cada pulsación de botón se registra en el log con índice y catcher.
2. `src/sdl/sdl_input.c`: `+lookup`/`+lookdown` analógicos hacia
   `j_pitch_axis` (el código solo traducía yaw/movimiento; sin esto el
   stick derecho no miraba en vertical de forma analógica).
3. `src/cgame/cg_commandmap.c`: `hypotf` → `sqrtf(w*w+h*h)`, porque
   hypotf pedía GLIBC_2.35 y el resto del paquete se queda en 2.34.

Sensibilidades sembradas calculadas desde `CL_JoystickMove`:
`j_yaw -0.006` (~197°/s a fondo), `j_pitch 0.005`, `j_forward -0.004`,
`j_side 0.004` (fondo ≈ 131 de 127), zona muerta 0,18. Los signos los
resuelve el propio `IN_KeyToAxisAndSign` según el signo de cada j_*.

## Paquete

- `ETLegacy.sh` + `etlegacy/` (cliente, servidor dedicado, mod
  `legacy_2.86.pk3` con cgame/ui dentro, `qagame.mp.aarch64.so`,
  omni-bot recortado, `etmain/` BYOF con guía, `conf/` como homepath).
- Perfil `Smok` sembrado (sin pedir nombre con teclado), config
  640×480 detalle bajo, bots `MaxBots=10` (tú + 9, 5v5), dificultad 3.
- gptokeyb vacío como watchdog Select+Start que mata por PID exacto,
  monitor de RSS en el log, metadatos en raíz, `port.json` esquema 4
  `exp:false`, cero symlinks, sin datos BYOF ni este documento en el zip.

## Pruebas en host (qemu-aarch64, pak oficiales solo para probar)

- Servidor dedicado + Oasis + `bot maxbots 8`: Omni-Bot 0.93 carga su
  librería aarch64, waypoints y 147 goals; 8 bots dentro.
- Paquete tal cual + Goldrush sin comandos: los bots entran solos desde
  `omni-bot.cfg` (7 dentro en 10 s de emulación lenta, camino de 9).
- Cliente con SDL dummy: carga pk3 y se para en crear ventana OpenGL,
  esperado sin GPU; no prueba Mali, sonido, mando ni velocidad.

## Pendiente de Smok en RG

Arranque e imagen entera en español, sonido, cursor B/A en menús,
crear partida con bots, doble stick y disparos, memoria/fps en
partida, Select+Start, LAN y online. Si falla, `log.txt` entero.

## v1.1 (2026-12-28): congelacion en partida local y perfil Smok

Log de Smok en RG40XX H/Knulli: arranco en espanol, GLES 1.1 en
Mali-G31, sonido ALSA, lista online cargada (16 servidores, 314
jugadores) y al crear partida local en Radar el servidor y Omni-Bot
inicializaron bien, pero la carga del cliente se congelo en
"LOADING... - items -" con 605 MB de RSS y 597 MB disponibles al
arrancar. Causa en el propio log: tras "Common Initialized" se
ejecuto preset_high.cfg (picmip 0, texturas y color 32 bits,
anisotropico 16, multisample 4, sombras y luces dinamicas) y hubo
vid_restart. Es Com_SetRecommended() en src/qcommon/common.c, que
se dispara en el primer arranque si com_recommendedSet es 0; la v1
sembraba detalle bajo pero no esa cvar, asi que el preset alto piso
la siembra y las texturas a resolucion completa en RAM compartida
agotaron la memoria. No era Omni-Bot (cargo en 0,62 s con
waypoints), ni el servidor, ni los pak.

Arreglo solo en el lanzador, binarios intactos: migracion una vez
(marcador conf/.v11-migrado) que reaplica detalle bajo al etconfig
guardado (r_picmip 2, textura/color 16 bits, subdivisiones 12,
lodscale 5, sin anisotropico/multisample/luces dinamicas/sombras,
fastSky, y equivalentes ui_) y pone com_recommendedSet 1 y
ui_glPreset 2 para que el preset alto no vuelva; la siembra nueva
lleva lo mismo. Perfil renombrado Smok -> Smok conservando la
config, defaultprofile.dat a "Smok" y seta name "Smok" (ahi se
cambia el nombre: conf/legacy/profiles/Smok/etconfig.cfg).
Migracion simulada en host sobre una config v1 con preset alto:
renombra, reescribe el nombre, anade el bloque bajo al final (la
ultima linea gana al ejecutar el cfg) y es idempotente.

## v1.2 (2026-12-28): cursor del menu limbo y salir de espectador

Log de Smok con la v1.1: Radar cargo con detalle bajo (picmip 2,
texturas 16 bits), Omni-Bot entro, diez bots se unieron a los dos
equipos y la memoria se mantuvo en torno a 513-525 MB, asi que la
congelacion de la v1 quedo resuelta. El problema fue que Smok
entro como espectador, que es el estado normal al unirse en Enemy
Territory hasta elegir equipo y clase, y en el menu limbo con el
mapa la flecha no se movia con el stick derecho.

La causa esta en los catcher del log y en el codigo. Los menus
principales capturan teclas como KEYCATCH_UI (catcher=2), pero el
menu limbo es CGAME_EVENT_GAMEVIEW y captura como KEYCATCH_CGAME
(catcher=8; defines en src/qcommon/q_shared.h y
CG_EventHandling en src/cgame/cg_newDraw.c). Nuestro parche de
mando en src/sdl/sdl_input.c solo generaba SE_MOUSE y convertia
B/A/Start en clic/Escape/Enter si el catcher era UI o consola, asi
que en el limbo el stick derecho seguia siendo mirada analogica y
B seguia siendo el bind de salto: ni cursor ni clic. Por eso el
log muestra pulsaciones catcher=8 sin ningun efecto util, y la
cruceta abajo alternaba catcher=8/0 porque su bind openlimbomenu
si llegaba al cgame.

Arreglo en src/sdl/sdl_input.c, recompilando solo el cliente:
cursor con stick derecho y mapeo B=clic, A=Escape, Start=Enter
tambien con KEYCATCH_CGAME. La cruceta solo se convierte en
flechas en UI/consola, para conservar sus binds en cgame y que
cruceta abajo siga cerrando/reabriendo el limbo. En partida
normal catcher=0 y los binds de juego no cambian. Flujo para
entrar: espectador -> menu limbo -> equipo y clase con stick
derecho + B -> Start o boton OK -> aparece en el despliegue.
Cliente aarch64 stripped, solo libSDL2/libGLESv1_CM/libm/libc del
firmware, GLIBC maximo 2.34. Parche completo actualizado en
parche-etlegacy-v1.2.patch, verificado en reversa.

## v1.3 (2026-12-28): el stick derecho no miraba en partida

Log de Smok con la v1.2: Radar cargo, diez bots entraron, el
cursor del menu limbo ya se movia, eligio equipo aliado como Smok,
aparecio en partida (botones catcher=0 en el log: hombros, X, Y,
cruceta) y la memoria se mantuvo en 510-520 MB, pero el stick
derecho no miraba dentro del juego aunque si movia el cursor en
menus y limbo.

Causa en el codigo, no en el mando ni en los binds: hay dos caminos
de entrada analogica que se pisan. IN_GamepadMove() sondea el mando
cada frame y traduce el stick derecho por los binds
PAD0_RIGHTSTICK_* a eventos SE_JOYSTICK_AXIS correctos para los ejes
j_yaw_axis=2 y j_pitch_axis=3. Pero IN_ProcessEvents(), que en
IN_Frame() corre despues de IN_JoyMove(), tenia el manejador
upstream SDL_CONTROLLERAXISMOTION que encolaba un segundo evento
para esos mismos ejes con valor abs(value/8000) * j_yaw/j_pitch.
Con nuestras sensibilidades (j_yaw -0.006, j_pitch 0.005) ese
producto es como mucho 0,024 y trunca a int 0 al pasar por
Com_QueueEvent, asi que el eje correcto quedaba pisado a cero antes
de que CL_JoystickMove() lo usara. El stick izquierdo (ejes 0/1) no
tenia ese manejador y movia bien, y el cursor de menus lee el stick
directamente con SDL_GameControllerGetAxis, por eso el sintoma era
exactamente "cursor si, mirada no".

Arreglo: el manejador SDL_CONTROLLERAXISMOTION queda ignorado a
proposito (el sondeo por binds es la via analogica autoritativa; sin
binds analogicos seguiria habiendo giro por teclas +left/+right).
Ademas, linea unica de diagnostico en el log la primera vez que el
stick derecho llega a los ejes de mirada con catcher=0 ("H700
mirada analogica: eje yaw 2=... eje pitch 3=..."), y migracion
v1.3 en el lanzador que reafirma in_joystickUseAnalog, j_* y los
binds de ambos sticks por si la config guardada los perdio al
reescribirse. Cliente recompilado incremental, solo librerias del
firmware, GLIBC maximo 2.34. Falta confirmacion de Smok en RG.

## Confirmacion final v1.3 (2026-12-28)

Smok confirmo en su RG40XX H con Knulli que la v1.3 funciona:
arranque en espanol, partida local con bots, menu limbo con cursor,
eleccion de equipo y clase, aparicion en partida y mirada con el
stick derecho dentro del juego. La lista de servidores online carga
en consola (16 servidores, 314 jugadores en su prueba), pero entrar
a jugar online todavia no se ha probado; solo servidores con mod de
64 bits (Legacy). ROCKNIX sin probar. El paquete final publicable
recompone la completa con README, post y metadatos actualizados sin
tocar los binarios confirmados; el hash final va en el post.

## v1.4 (2026-12-28): L2 no hacia zoom

Smok confirmo la v1.3 jugable y al probar el zoom dijo que L2 no
hacia nada; su log (Radar, diez bots, Smok, memoria 529-532 MB,
mirada analogica registrada) no muestra gatillos porque son ejes y
no botones, asi que el log no podia separar bind malo de eje muerto.
La causa esta en el bind sembrado: PAD0_LEFTTRIGGER "+zoom". En ET
+zoom es IN_ZoomDown (KB_WBUTTONS1), el zoom de prismaticos/mira de
francotirador, que con un arma normal no hace nada visible; el zoom
de arma generico es +weapzoom (CG_WeapzoomDown_f en cgame, FOV
cg_weapzoomFov). Ademas el minimo de cg_weapzoomFov estaba limitado
a 75 en CG_CalcFov (de 90 a 75, zoom flojo en 640x480).

Arreglo: lanzador reenlaza L2 a +weapzoom en siembra nueva y en
migracion v1.4 una sola vez sobre la config guardada, sembrando
cg_fov 90 y cg_weapzoomFov 60; cgame baja el clamp minimo de 75 a
50 (src/cgame/cg_view.c) y se sustituye solo cgame.mp.aarch64.so
stripped dentro de legacy_2.86.pk3; cliente recompilado con linea
unica de diagnostico "H700 L2 zoom: eje gatillo izquierdo=...
catcher=0" la primera vez que L2 llega en partida, para que el
proximo log pruebe el eje. Cliente solo librerias del firmware,
GLIBC maximo 2.34; cgame GLIBC maximo 2.29. Falta confirmacion de
Smok en RG: mantener L2 en partida debe acercar la vista de 90
a 60 de FOV y al soltar volver.

## v1.5 — auditoría de controles (2026-12-28)

Smok notó que X y A no hacían nada en partida. Auditoría contra
el código: X físico (PAD0_Y, norte SDL) era `weapalt`
(CG_AltWeapon_f), que sin mira de francotirador ni prismáticos no
hace nada salvo vsay si cg_quickchat>0 o recargar si
cg_weapaltReloads; A físico (PAD0_B, este SDL) es `+activate`
(IN_ActivateDown), contextual (puertas, MG42, vehículos,
objetivos). Acciones importantes sin mapear: `+prone`, VoiceChat,
`+objectives`, `+zoom` prismáticos (cubierto por weapalt con
prismáticos equipados), forcetapout. Remapeo lanzador-only:
X→`+prone`, Select (PAD0_BACK, antes `+scores`)→`weapalt` con
`cg_quickchat 1` para que sin mira lance vsay_team según arma;
A se queda `+activate`. Migración .v15-migrado una sola vez,
simulada en host sobre config v1.4 (idempotente, último bind
gana). Sin recompilar: binarios v1.4 intactos. Pendiente
confirmación RG de zoom L2 (v1.4) y controles v1.5.

## v1.6 — Select vuelve a ser el marcador (2026-12-28)

Corrección de la v1.5 a petición de Smok («pero select era el
marcador hombre»): quitarle el marcador a Select para meter la mira
era un mal reparto. Reparto final, solo lanzador, binarios byte a
byte los de la v1.4: Select (PAD0_BACK) vuelve a `+scores`
(mantener), X (PAD0_Y) se queda en `+prone` y la mira/arma
alternativa `weapalt` (con `cg_quickchat 1` para el grito de equipo
si el arma no tiene mira) se muda a cruceta arriba
(PAD0_DPAD_UP), que antes abría el mapa de objetivos
(`+mapexpand`); el mapa se sigue viendo en el menú limbo (cruceta
abajo), solo se pierde el atajo directo. Migración `.v16-migrado`
una sola vez que reescribe los tres binds, válida viniendo de la
v1.4 o de la v1.5; siembra de instalaciones nuevas ya con el
reparto final. Pendiente confirmación RG: zoom L2 (v1.4), X
tumbarse, Select marcador y cruceta arriba mira/grito. Post NO
PUBLICAR hasta esa prueba; online jugando y ROCKNIX sin probar.

## v1.6 corregida — mapa y marcador intactos, mira en L2+X (2026-12-28)

Smok corrigió también la v1.6 inicial («pero eso era volver al
mapa»): cruceta arriba era el mapa de objetivos y no había que
tocarla, igual que Select era el marcador. Reparto final sin quitar
nada: cruceta arriba `+mapexpand`, Select `+scores`, X `+prone`, y
la mira/arma alternativa `weapalt` (con `cg_quickchat 1` para el
grito de equipo si el arma no tiene mira) en la combinación L2+X,
implementada en el cliente (src/sdl/sdl_input.c): X con L2 mantenido
encola la tecla GUIDE, enlazada a `weapalt` en el lanzador; X solo
sigue tumbando y L2 solo sigue con el zoom de arma, y tumbarse con
zoom vale pulsando X primero y L2 después. Línea única de log
«H700 L2+X mira/arma alternativa (weapalt)». Migración
`.v16b-migrado` una sola vez que reescribe los cuatro binds, válida
viniendo de cualquier versión anterior. Por ser solo cambio de
teclas, a petición de Smok esta corrección se queda en la misma
v1.6 (completa y parche reemitidos, portada nueva
cover-etlegacy-v16-corregida.png). Parche completo
parche-etlegacy-v1.6.patch verificado en reversa. Pendiente
confirmación RG: zoom L2, X tumbarse, Select marcador, cruceta
arriba mapa y L2+X mira/grito. Post NO PUBLICAR; online jugando y
ROCKNIX sin probar.

## Luz verde de publicación — misma v1.6 (2026-12-28)

Smok pidió actualizar todo con los controles nuevos y marcó que
se puede publicar, sin subir de versión por ser solo cambio de
teclas. Post, README, metadatos `port.json` y pack git pasan a
SE PUEDE PUBLICAR con el reparto final de la v1.6 corregida:
cruceta arriba mapa de objetivos, Select marcador, X tumbarse,
L2 mantenido zoom de arma, mira/grito de equipo en L2+X, A
usar/activar contextual y B aceptar en menús y saltar en partida.
Binarios sin tocar; completa y parche reemitidos en la misma v1.6
solo por documentación y metadatos, con hashes refrescados.
Sigue honesto en post y README que entrar a jugar online y
ROCKNIX no se han probado; la lista de servidores online sí carga
en consola.
