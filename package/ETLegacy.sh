#!/bin/bash
# ET: Legacy v1.6 para PortMaster (aarch64, H700).
# Wolfenstein: Enemy Territory libre: FPS por equipos con clases y
# objetivos, en espanol, con bots Omni-Bot para jugar solo, servidor
# local/LAN y online. Codigo GPLv3; datos originales BYOF gratuitos
# (pak0/1/2.pk3 en etlegacy/etmain/, ver LEEME-DATOS.txt).
# Controles: stick izq. moverse, stick der. mirar/cursor en menus,
# R2 disparar, L2 zoom de arma (mantener), B saltar/confirmar, A usar/atras, Y recargar,
# X tumbarse, L1/R1 arma anterior/siguiente, cruceta arriba mapa
# de objetivos (mantener), cruceta abajo limbo, cruceta izq/der
# asomarse, Start menu, Select marcador (mantener), Select+Start
# salir. La mira/arma alternativa (weapalt) va en la combinacion
# L2+X (cliente v1.6) y en el boton guide/FN si el firmware lo
# entrega: todos los botones tienen ya un trabajo y no se le
# quita nada a nadie.

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi
source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR=/$directory/ports/etlegacy
CONFDIR="$GAMEDIR/conf"
mkdir -p "$CONFDIR" "$GAMEDIR/etmain" "$GAMEDIR/legacy"
cd "$GAMEDIR" || exit 1
[ -f log.txt ] && mv -f log.txt log-anterior.txt
> log.txt && exec > >(tee log.txt) 2>&1
echo "=== ET: Legacy v1.6 (H700) ==="
echo "CFW_NAME=$CFW_NAME directory=$directory DISPLAY=${DISPLAY_WIDTH}x${DISPLAY_HEIGHT}"
free -m 2>/dev/null | head -2

# Datos BYOF: sin pak0 no hay juego. Se dice claro en el log.
if [ ! -f "$GAMEDIR/etmain/pak0.pk3" ]; then
  echo "ERROR: falta etlegacy/etmain/pak0.pk3 (datos gratuitos BYOF)."
  echo "Lee etlegacy/etmain/LEEME-DATOS.txt: descarga oficial gratuita"
  echo "de Splash Damage o espejo de ET: Legacy, y copia pak0/1/2.pk3."
  pm_finish 2>/dev/null
  exit 1
fi
for f in pak1.pk3 pak2.pk3; do
  [ -f "$GAMEDIR/etmain/$f" ] || echo "AVISO: falta $f (recomendado, algunos mods lo piden)"
done
ls -lh "$GAMEDIR/etmain/"*.pk3 2>/dev/null

export HOME="$CONFDIR"
export LANG="es_ES.UTF-8" LC_ALL="es_ES.UTF-8" LANGUAGE="es"
SDL_GAMECONTROLLERCONFIG="${SDL_GAMECONTROLLERCONFIG:-$sdl_controllerconfig}"
export SDL_GAMECONTROLLERCONFIG
echo "SDL_GAMECONTROLLERCONFIG=$SDL_GAMECONTROLLERCONFIG"

# Omni-Bot (libreria oficial aarch64) pide libstdc++ GLIBCXX_3.4.29.
# Solo se usa el runtime incluido si el del firmware no llega;
# forzarlo siempre ya rompio otros ports en firmwares nuevos.
export LD_LIBRARY_PATH="$LD_LIBRARY_PATH"
FW_LIBSTDCXX=$(ls /usr/lib/aarch64-linux-gnu/libstdc++.so.6 /usr/lib/libstdc++.so.6 /lib/aarch64-linux-gnu/libstdc++.so.6 2>/dev/null | head -1)
if [ -n "$FW_LIBSTDCXX" ] && grep -aq "GLIBCXX_3.4.29" "$FW_LIBSTDCXX"; then
  echo "libstdc++ del firmware OK para Omni-Bot: $FW_LIBSTDCXX"
else
  echo "libstdc++ del firmware sin GLIBCXX_3.4.29: uso runtime incluido"
  export LD_LIBRARY_PATH="$GAMEDIR/libs.aarch64:$LD_LIBRARY_PATH"
fi
if [ "$CFW_NAME" = "knulli" ]; then
  export SDL_VIDEODRIVER=mali
  echo "Knulli: SDL_VIDEODRIVER=mali (GLES)"
elif [ "$CFW_NAME" = "rocknix" ]; then
  export SDL_VIDEODRIVER=kmsdrm
  echo "ROCKNIX: SDL_VIDEODRIVER=kmsdrm (GLES, sin probar)"
fi
export MALLOC_ARENA_MAX=1 MALLOC_TRIM_THRESHOLD_=65536 MALLOC_MMAP_THRESHOLD_=65536 MALLOC_TOP_PAD_=0
sync 2>/dev/null; echo 3 > /proc/sys/vm/drop_caches 2>/dev/null

# Perfil y config sembrados solo la primera vez: espanol, 640x480,
# detalle bajo para 1 GB, mando doble stick y bots activados.
# v1.1: el perfil pasa a llamarse Smok. Si existe el perfil Smok
# de la v1 y aun no existe Smok, se renombra conservando su config;
# el nombre en partida es la cvar name dentro de etconfig.cfg y el
# perfil por defecto va en profiles/defaultprofile.dat.
mkdir -p "$CONFDIR/legacy/profiles"
if [ -d "$CONFDIR/legacy/profiles/Smok" ] && [ ! -d "$CONFDIR/legacy/profiles/Smok" ]; then
  mv "$CONFDIR/legacy/profiles/Smok" "$CONFDIR/legacy/profiles/Smok"
  echo "perfil renombrado: Smok -> Smok"
fi
PROFILEDIR="$CONFDIR/legacy/profiles/Smok"
mkdir -p "$PROFILEDIR"
printf '"Smok"' > "$CONFDIR/legacy/profiles/defaultprofile.dat"
if [ ! -f "$PROFILEDIR/etconfig.cfg" ]; then
  cat > "$PROFILEDIR/etconfig.cfg" <<'CFG'
seta cl_lang "es"
seta name "Smok"
seta r_mode "-1"
seta r_customwidth "640"
seta r_customheight "480"
seta r_fullscreen "1"
seta r_picmip "2"
seta r_texturebits "16"
seta r_colorbits "16"
seta r_depthbits "24"
seta r_subdivisions "20"
seta r_lodscale "0"
seta r_ext_compressed_textures "1"
seta r_ext_texture_filter_anisotropic "0"
seta r_ext_multisample "0"
seta r_dynamiclight "0"
seta r_fastSky "1"
seta r_detailtextures "0"
seta r_texturemode "GL_LINEAR_MIPMAP_NEAREST"
seta cg_shadows "0"
seta cg_brassTime "0"
seta com_maxfps "60"
seta com_hunkmegs "128"
seta in_joystick "1"
seta in_joystickUseAnalog "1"
seta in_joystickThreshold "0.18"
seta j_forward "-0.004"
seta j_side "0.004"
seta j_yaw "-0.006"
seta j_pitch "0.005"
seta j_forward_axis "1"
seta j_side_axis "0"
seta j_yaw_axis "2"
seta j_pitch_axis "3"
seta cg_fov "90"
seta cg_weapzoomFov "60"
seta cg_quickchat "1"
seta com_recommendedSet "1"
seta com_introPlayed "1"
seta ui_glPreset "2"
seta ui_r_picmip "2"
seta ui_r_texturebits "16"
seta ui_r_colorbits "16"
seta ui_r_subdivisions "12"
seta ui_r_lodscale "5"
seta ui_r_ext_compressed_textures "1"
seta ui_r_ext_texture_filter_anisotropic "0"
seta ui_r_ext_multisample "0"
seta ui_r_dynamiclight "0"
seta ui_r_detailtextures "0"
seta ui_r_texturemode "GL_LINEAR_MIPMAP_NEAREST"
seta omnibot_enable "1"
seta sv_maxclients "16"
seta g_gametype "2"
seta rate "25000"
seta snaps "20"
seta cl_maxpackets "60"
bind PAD0_LEFTSTICK_UP "+forward"
bind PAD0_LEFTSTICK_DOWN "+back"
bind PAD0_LEFTSTICK_LEFT "+moveleft"
bind PAD0_LEFTSTICK_RIGHT "+moveright"
bind PAD0_RIGHTSTICK_LEFT "+left"
bind PAD0_RIGHTSTICK_RIGHT "+right"
bind PAD0_RIGHTSTICK_UP "+lookup"
bind PAD0_RIGHTSTICK_DOWN "+lookdown"
bind PAD0_A "+moveup"
bind PAD0_B "+activate"
bind PAD0_X "+reload"
bind PAD0_Y "+prone"
bind PAD0_LEFTSHOULDER "weapprev"
bind PAD0_RIGHTSHOULDER "weapnext"
bind PAD0_LEFTTRIGGER "+weapzoom"
bind PAD0_RIGHTTRIGGER "+attack"
bind PAD0_LEFTSTICK_CLICK "+sprint"
bind PAD0_RIGHTSTICK_CLICK "+movedown"
bind PAD0_DPAD_UP "+mapexpand"
bind PAD0_GUIDE "weapalt"
bind PAD0_DPAD_DOWN "openlimbomenu"
bind PAD0_DPAD_LEFT "+leanleft"
bind PAD0_DPAD_RIGHT "+leanright"
bind PAD0_START "togglemenu"
bind PAD0_BACK "+scores"
CFG
  echo "config sembrada: espanol, 640x480, doble stick, bots"
fi

# Migracion v1.1, una sola vez sobre la config ya guardada: la v1
# sembraba detalle bajo pero sin com_recommendedSet, asi que el
# primer arranque ejecuto preset_high.cfg y lo piso todo (picmip 0,
# texturas 32 bits, anisotropico 16, multisample 4): la carga local
# llego a 605 MB y se congelo en 1 GB. Se reaplica detalle bajo,
# se marca el preset como ya aplicado para que no vuelva, y el
# nombre pasa a Smok. No se borra ningun ajuste ni bind.
if [ ! -f "$CONFDIR/.v11-migrado" ]; then
  if [ -f "$PROFILEDIR/etconfig.cfg" ]; then
    sed -i 's/^seta name .*/seta name "Smok"/' "$PROFILEDIR/etconfig.cfg"
    grep -q '^seta name ' "$PROFILEDIR/etconfig.cfg" || echo 'seta name "Smok"' >> "$PROFILEDIR/etconfig.cfg"
    cat >> "$PROFILEDIR/etconfig.cfg" <<'CFG11'
seta com_recommendedSet "1"
seta com_introPlayed "1"
seta ui_glPreset "2"
seta r_picmip "2"
seta r_texturebits "16"
seta r_colorbits "16"
seta r_depthbits "24"
seta r_subdivisions "12"
seta r_lodscale "5"
seta r_ext_compressed_textures "1"
seta r_ext_texture_filter_anisotropic "0"
seta r_ext_multisample "0"
seta r_dynamiclight "0"
seta r_fastSky "1"
seta r_detailtextures "0"
seta r_texturemode "GL_LINEAR_MIPMAP_NEAREST"
seta ui_r_picmip "2"
seta ui_r_texturebits "16"
seta ui_r_colorbits "16"
seta ui_r_subdivisions "12"
seta ui_r_lodscale "5"
seta ui_r_ext_compressed_textures "1"
seta ui_r_ext_texture_filter_anisotropic "0"
seta ui_r_ext_multisample "0"
seta ui_r_dynamiclight "0"
seta ui_r_detailtextures "0"
seta ui_r_texturemode "GL_LINEAR_MIPMAP_NEAREST"
seta cg_shadows "0"
seta cg_brassTime "0"
CFG11
  fi
  touch "$CONFDIR/.v11-migrado"
  echo "migracion v1.1: detalle bajo reaplicado, preset alto desactivado, nombre Smok"
fi


# Migracion v1.3, una sola vez: el stick derecho movia el cursor en
# menus y limbo pero no miraba en partida. La causa estaba en el
# cliente (un segundo manejador de eventos SDL pisaba a 0 los ejes
# de mirada; corregido en el binario v1.3), pero de paso se
# reafirman aqui los binds y cvars analogicos por si la config
# guardada los hubiera perdido al reescribirse: sin ellos el sondeo
# del mando no traduce el stick derecho a mirada.
if [ ! -f "$CONFDIR/.v13-migrado" ]; then
  if [ -f "$PROFILEDIR/etconfig.cfg" ]; then
    cat >> "$PROFILEDIR/etconfig.cfg" <<'CFG13'
seta in_joystick "1"
seta in_joystickUseAnalog "1"
seta in_joystickThreshold "0.18"
seta j_forward "-0.004"
seta j_side "0.004"
seta j_yaw "-0.006"
seta j_pitch "0.005"
seta j_forward_axis "1"
seta j_side_axis "0"
seta j_yaw_axis "2"
seta j_pitch_axis "3"
bind PAD0_LEFTSTICK_UP "+forward"
bind PAD0_LEFTSTICK_DOWN "+back"
bind PAD0_LEFTSTICK_LEFT "+moveleft"
bind PAD0_LEFTSTICK_RIGHT "+moveright"
bind PAD0_RIGHTSTICK_LEFT "+left"
bind PAD0_RIGHTSTICK_RIGHT "+right"
bind PAD0_RIGHTSTICK_UP "+lookup"
bind PAD0_RIGHTSTICK_DOWN "+lookdown"
CFG13
  fi
  touch "$CONFDIR/.v13-migrado"
  echo "migracion v1.3: mirada analogica reafirmada (binds stick derecho, j_yaw/j_pitch)"
fi

# Migracion v1.4, una sola vez: L2 no hacia nada en partida. El bind
# sembrado era +zoom, que en ET es el zoom de prismaticos/mira
# (KB_WBUTTONS1) y con un arma normal no hace nada visible; el zoom
# de arma generico es +weapzoom (cgame, cg_weapzoomFov). Se reenlaza
# L2 y se siembra cg_weapzoomFov 60 (de 90 a 60, zoom claro en
# 640x480; el cgame v1.4 baja el minimo permitido de 75 a 50).
# No se borra ningun ajuste ni bind.
if [ ! -f "$CONFDIR/.v14-migrado" ]; then
  if [ -f "$PROFILEDIR/etconfig.cfg" ]; then
    cat >> "$PROFILEDIR/etconfig.cfg" <<'CFG14'
bind PAD0_LEFTTRIGGER "+weapzoom"
seta cg_fov "90"
seta cg_weapzoomFov "60"
CFG14
  fi
  touch "$CONFDIR/.v14-migrado"
  echo "migracion v1.4: L2 zoom de arma (+weapzoom, cg_weapzoomFov 60)"
fi


# Migracion v1.5, una sola vez: auditoria de controles. X fisico
# (PAD0_Y, norte) era weapalt y con un arma normal no hacia nada
# visible (solo mira de francotirador/prismaticos), y A fisico
# (PAD0_B, este) es +activate, contextual: puertas, MG42 fija,
# tanque y objetivos; fuera de ahi tampoco se ve. Faltaba una
# accion importante sin mapear: tumbarse (+prone). X pasa a
# +prone, la mira/arma alternativa se muda a Select (antes
# marcadores, lo menos util en partida) y cg_quickchat 1 hace que
# Select, con un arma sin mira, lance el grito de equipo segun el
# arma/herramienta en vez de no hacer nada. A se queda en
# +activate porque es imprescindible en objetivos.
if [ ! -f "$CONFDIR/.v15-migrado" ]; then
  if [ -f "$PROFILEDIR/etconfig.cfg" ]; then
    cat >> "$PROFILEDIR/etconfig.cfg" <<'CFG15'
bind PAD0_Y "+prone"
bind PAD0_BACK "weapalt"
seta cg_quickchat "1"
CFG15
  fi
  touch "$CONFDIR/.v15-migrado"
  echo "migracion v1.5: X tumbarse (+prone), Select mira/grito de equipo, A usar contextual"
fi

# Migracion v1.6, una sola vez: correccion de la v1.5 a peticion de
# Smok. Select era el marcador y no habia que quitarselo para
# meter la mira: Select vuelve a +scores (mantener para ver la
# tabla). X se queda en +prone (tumbarse). La mira/arma alternativa
# (weapalt, con cg_quickchat para el grito de equipo si el arma no
# tiene mira) se muda a cruceta arriba, que antes abria el mapa de
# objetivos (+mapexpand); ese mapa se sigue viendo en el menu limbo
# (cruceta abajo), asi que no se pierde informacion, solo el atajo.
# Vale igual si se viene de la v1.4 sin pasar por la v1.5, porque
# esta migracion reescribe los tres binds. No se borra ningun ajuste.
if [ ! -f "$CONFDIR/.v16-migrado" ]; then
  if [ -f "$PROFILEDIR/etconfig.cfg" ]; then
    cat >> "$PROFILEDIR/etconfig.cfg" <<'CFG16'
bind PAD0_BACK "+scores"
bind PAD0_Y "+prone"
bind PAD0_DPAD_UP "weapalt"
seta cg_quickchat "1"
CFG16
  fi
  touch "$CONFDIR/.v16-migrado"
  echo "migracion v1.6: Select marcador (+scores), X tumbarse (+prone), cruceta arriba mira/grito (weapalt)"
fi

# Migracion v1.6 corregida, una sola vez: correccion a peticion de
# Smok ("pero eso era volver al mapa"). Cruceta arriba era el
# mapa de objetivos (+mapexpand) y no habia que tocarla, igual que
# Select era el marcador en la v1.5. Reparto sin quitar nada:
# cruceta arriba vuelve a +mapexpand, Select se queda en +scores,
# X se queda en +prone, y la mira/arma alternativa (weapalt, con
# cg_quickchat para el grito de equipo si el arma no tiene mira)
# va en la combinacion L2+X, que implementa el cliente v1.6
# (X solo sigue tumbando y L2 solo sigue con el zoom de arma;
# tumbarse con zoom sigue valiendo pulsando X primero y L2
# despues), y tambien en el boton guide/FN (PAD0_GUIDE) donde el
# firmware lo entregue al juego. Vale viniendo de cualquier
# version anterior porque reescribe los cuatro binds.
if [ ! -f "$CONFDIR/.v16b-migrado" ]; then
  if [ -f "$PROFILEDIR/etconfig.cfg" ]; then
    cat >> "$PROFILEDIR/etconfig.cfg" <<'CFG16B'
bind PAD0_DPAD_UP "+mapexpand"
bind PAD0_BACK "+scores"
bind PAD0_Y "+prone"
bind PAD0_GUIDE "weapalt"
seta cg_quickchat "1"
CFG16B
  fi
  touch "$CONFDIR/.v16b-migrado"
  echo "migracion v1.6 corregida: cruceta arriba mapa (+mapexpand), Select marcador, X tumbarse, mira L2+X (weapalt)"
fi

chmod +x "$GAMEDIR/etl.aarch64" "$GAMEDIR/etlded.aarch64" 2>/dev/null
if [ ! -x "$GAMEDIR/etl.aarch64" ]; then echo "ERROR: binario no ejecutable"; exit 1; fi

# gptokeyb vacio: solo combo Select+Start como watchdog de salida.
$GPTOKEYB "etl.aarch64" -c "$GAMEDIR/etlegacy.gptk" &
GPTO_PID=$!
sleep 2
WATCHDOG=0
kill -0 $GPTO_PID 2>/dev/null && WATCHDOG=1
echo "watchdog gptokeyb pid=$GPTO_PID armado=$WATCHDOG"

pm_platform_helper "$GAMEDIR/etl.aarch64" 2>/dev/null
./etl.aarch64 +set fs_basepath "$GAMEDIR" +set fs_homepath "$CONFDIR" \
  +set fs_game legacy +set cl_lang es +set in_joystick 1 \
  +set omnibot_enable 1 +set omnibot_path "$GAMEDIR/legacy/omni-bot" &
GAME_PID=$!
(
  while kill -0 $GAME_PID 2>/dev/null; do
    RSS=$(awk '/VmRSS/{print $2}' /proc/$GAME_PID/status 2>/dev/null)
    echo "memoria: cliente+servidor local $(( ${RSS:-0} / 1024 )) MB"
    sleep 5
  done
) &
MONITOR_PID=$!
EXIT=0
while kill -0 $GAME_PID 2>/dev/null; do
  if [ "$WATCHDOG" = "1" ] && ! kill -0 $GPTO_PID 2>/dev/null; then
    echo "Select+Start: cerrando ET: Legacy pid=$GAME_PID"
    kill -TERM $GAME_PID 2>/dev/null
    for i in 1 2 3; do kill -0 $GAME_PID 2>/dev/null || break; sleep 1; done
    kill -KILL $GAME_PID 2>/dev/null
    break
  fi
  sleep 1
done
wait $GAME_PID 2>/dev/null
EXIT=$?
kill $MONITOR_PID 2>/dev/null
echo "ET: Legacy exit code: $EXIT"
free -m 2>/dev/null | head -2
kill -9 $GPTO_PID 2>/dev/null
pm_finish 2>/dev/null
exit $EXIT
