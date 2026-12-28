# ET: Legacy v1.6 — cómo se juega

*Wolfenstein: Enemy Territory* no es un duelo de disparos: es un FPS por equipos donde gana quien cumple los objetivos del mapa antes de que acabe el tiempo. Un equipo ataca —volar el cañón de Battery, escoltar el tanque en Goldrush, robar el oro, defender o asaltar el radar— y el otro defiende. Matar ayuda, pero sin clases haciendo su trabajo no se gana.

## Antes de jugar: los datos

El zip no lleva los datos originales porque su EULA lo prohíbe, aunque el juego sea gratuito. Descarga `pak0.pk3`, `pak1.pk3` y `pak2.pk3` desde https://mirror.etlegacy.com/etmain/ y cópialos **sin descomprimir** en `ports/etlegacy/etmain/`. Sin esos tres archivos el juego no arranca. Tu perfil y configuración viven en `ports/etlegacy/conf/`; no borres `etmain/` ni `conf/` al actualizar.

## Las clases

- **Soldado**: el arma gorda —ametralladora, lanzacohetes, mortero—. Fuego de apoyo.
- **Médico**: cura y revive compañeros caídos. Siempre hace falta; ideal para aprender el mapa ayudando.
- **Ingeniero**: planta y desactiva dinamita, repara el tanque, construye objetivos y pone minas. Sin ingeniero no hay objetivos que valgan.
- **Apoyo de campo (Field Ops)**: da munición y pide ataques aéreos y artillería.
- **Operaciones encubiertas (Covert Ops)**: se disfraza con el uniforme de un enemigo caído, pone cargas explosivas y abre puertas enemigas.

## Primera partida en solitario con bots

1. Menú principal → **Crear partida** (Host Game).
2. Elige uno de los seis mapas originales —Oasis, Battery, Goldrush, Railgun, Radar, Fueldump— y crea. Los bots Omni-Bot entran solos y rellenan los dos equipos, 5 contra 5 contigo.
3. Al cargar entras como **espectador**: es lo normal en Enemy Territory, no un fallo. Sale el menú limbo con el mapa.
4. Mueve la flecha con el **stick derecho**, elige **equipo** y **clase** haciendo clic con **B** y confirma con **Start** o con el botón OK de la pantalla.
5. Apareces en el siguiente despliegue con tu equipo. A jugar.

Para cambiar de equipo o clase en mitad de la partida, **cruceta ↓** reabre el limbo. En el menú de pausa está el apartado de bots para cambiar su número y dificultad.

## Cómo se gana una partida

- Lee el objetivo en pantalla y en el **mapa de objetivos** (mantén **cruceta ↑**): ahí ves qué hay que volar, construir, escoltar o robar, y dónde.
- Los despliegues son por oleadas: si caes, espera al siguiente o pide que un médico te reviva antes de reaparecer.
- El **marcador** (mantén **Select**) dice cómo va cada equipo.
- Consejos: quédate con tu equipo, revive y da munición siempre que puedas, y si eres ingeniero tu trabajo es el objetivo, no el tiroteo.

## Controles en la consola

| Botón | En partida | En menús y limbo |
|---|---|---|
| Stick izquierdo | Moverte | — |
| Stick derecho | Mirar | Mover la flecha |
| R2 | Disparar | — |
| L2 (mantener) | Zoom de arma (FOV 90→60) | — |
| L2 + X | Mira/arma alternativa o grito de equipo | — |
| B | Saltar | Aceptar / hacer clic |
| A | Usar/activar (puertas, MG42, tanque, objetivos) | Atrás / cerrar |
| Y | Recargar | — |
| X | Tumbarse y levantarse | — |
| L1 / R1 | Arma anterior / siguiente | — |
| Clic stick izquierdo | Esprintar | — |
| Clic stick derecho | Agacharse | — |
| Cruceta ↑ (mantener) | Mapa de objetivos | — |
| Cruceta ↓ | Menú limbo (equipo y clase) | — |
| Cruceta ←/→ | Asomarse | — |
| Start | Menú/pausa | Confirmar en el limbo |
| Select (mantener) | Marcador | — |
| Select + Start | Salir | Salir |

**B acepta a propósito**: es el botón de abajo, bajo el pulgar, y en partida también salta; aceptar en menús y saltar jugando es el mismo dedo. **A es usar/activar**, contextual: solo actúa junto a puertas, la MG42 fija, el tanque o un objetivo, por eso a veces parece que no hace nada.

## LAN entre consolas

Una consola crea la partida como en solitario y las demás, en la **misma red Wi-Fi**, la buscan en *Jugar* → pestaña local/LAN y se unen (puerto UDP 27960). Los bots rellenan los huecos, así que una partida entre dos o tres sigue siendo una partida entera.

## Online

Con Wi-Fi, *Jugar* → **Internet**: se descarga la lista de servidores de la comunidad y puedes unirte. Solo aceptan este cliente los servidores con mod Legacy de 64 bits; los de mods antiguos de 32 bits no, y eso es del servidor, no de la consola. La lista carga en consola; entrar a una partida online aún no está probado en RG40XX H, así que si lo pruebas, cuéntalo.

## Problemas frecuentes

- **No arranca**: casi seguro faltan `pak0.pk3`, `pak1.pk3` o `pak2.pk3` en `ports/etlegacy/etmain/`, o están descomprimidos. Van tal cual, sin abrir.
- **Entro como espectador**: normal; elige equipo y clase en el limbo y confirma con Start.
- **A no hace nada**: es usar/activar, solo junto a puertas, MG42, tanque u objetivos.
- **Se ve sencillo**: detalle gráfico bajo a propósito —texturas reducidas, sin sombras— para que cliente, servidor y bots convivan en 1 GB de RAM.
- **Algo más falla**: pasa `ports/etlegacy/log.txt` entero, con consola y firmware.
