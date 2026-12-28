# Parches de código — ET: Legacy v1.6

Base: https://github.com/etlegacy/etlegacy
commit `5ad5dd2a65af708fbbdbfac0bdd3714f8908ca9b` (v2.86.2).

Aplicar desde la raíz del repo:

```sh
git apply parche-etlegacy-v1.6.patch
```

Parche completo y único de la v1.6 corregida (zoom L2 y controles
sin confirmar en consola; la v1.3 sí está confirmada), verificado
con `git apply --check --reverse` sobre el árbol exacto que compiló
la v1.6. Incluye, en `src/sdl/sdl_input.c`: cursor con
stick derecho y B=clic, A=Escape, Start=Enter en menús principales
y en el menú limbo (KEYCATCH_CGAME), cruceta como flechas solo en
interfaz/consola, mirada vertical analógica, retirada del manejador
`SDL_CONTROLLERAXISMOTION` que pisaba a cero los ejes de mirada, y
registro de pulsaciones con catcher y línea única de diagnóstico
de L2 en partida. En `src/cgame/cg_commandmap.c`: `hypotf`
sustituido para no pedir GLIBC_2.35; y en `src/cgame/cg_view.c`:
mínimo de cg_weapzoomFov de 75 a 50 para un zoom visible en
640x480 (el lanzador siembra 60 y reenlaza L2 a +weapzoom). El resto del trabajo (detalle bajo defendido del preset
alto, perfil Smok, migraciones y binds) va en el lanzador
`package/ETLegacy.sh`, que es fuente y va en el pack.

La v1.6 corregida añade en sdl_input.c la combinacion L2+X para la
mira (X con L2 mantenido encola GUIDE, enlazado a weapalt en el
lanzador), sin quitar cruceta arriba mapa ni Select marcador.
