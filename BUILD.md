# BUILD — ET: Legacy v1.6 H700

Base: https://github.com/etlegacy/etlegacy commit
`5ad5dd2a65af708fbbdbfac0bdd3714f8908ca9b` (v2.86.2) + submódulo
`libs` (etlegacy-libs) para dependencias bundled.
Aplicar `parches-codigo/parche-etlegacy-v1.6.patch` sobre ese commit.

Compilación nativa aarch64 con clang cruzado contra sysroot jammy,
cortex-a53, lld, `-static-libstdc++ -static-libgcc`. CMake:
`FEATURE_RENDERER_GLES=ON`, renderer1/2 OFF, `RENDERER_DYNAMIC=OFF`,
`FEATURE_OMNIBOT=ON`, y fuera para 1 GB: curl, SSL, autoupdate, auth,
OpenAL (audio SDL), Theora, IRC y tracker. Bundled: zlib, minizip,
jpeg, png, freetype, ogg/vorbis, lua, sqlite3 y cJSON. SDL2 y
GLESv1 del firmware; GLIBC máximo 2.34 en todo. Toolchain de
referencia en `parches-codigo/toolchain-h700.cmake` (rutas del host
de Mini; adaptar wrappers, sysroot y stubs SDL2/EGL/GLES, que deben
llevar símbolos reales, nunca PLT a cero, y no van en el zip).

Bots: Omni-Bot 0.93 del espejo oficial
(https://mirror.etlegacy.com/omnibot/omnibot-linux-latest.tar.gz),
librería `omnibot_et.aarch64.so` oficial, rutas recortadas a los seis
mapas originales. Pide libstdc++ GLIBCXX_3.4.29: el lanzador sonda el
firmware y solo usa el runtime incluido si no llega.

La v1.6 corregida recompila solo el cliente para la combinación
L2+X (mira sin quitar mapa ni marcador); por ser solo cambio de
teclas se queda en la misma v1.6. Parche de código vigente
`parche-etlegacy-v1.6.patch`, verificado en reversa.

Detalle completo, errores reales y arreglos v1 a v1.6 en
`COMO-SE-HIZO.md`. Los binarios, el pk3 del mod, el runtime y los
datos BYOF no van en este pack.
