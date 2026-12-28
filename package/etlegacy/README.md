# ET: Legacy v1.6 — PortMaster H700

✅ **SE PUEDE PUBLICAR la v1.6** — Smok dio la luz verde el
2026-12-28 con los controles nuevos de esta misma v1.6 corregida,
sin subir de versión por ser solo cambio de teclas: cruceta arriba
mapa de objetivos, Select marcador, X tumbarse, L2 zoom de arma y
la mira/arma alternativa en la combinación L2+X, sin quitarle el
botón a ninguna acción. La base quedó confirmada por Smok en
RG40XX H con Knulli (español, partida local con bots, limbo,
equipo/clase y mirada con stick derecho). La lista de servidores
online carga (16 servidores y 314 jugadores en su prueba), pero
entrar a jugar online todavía no se ha probado.

*Wolfenstein: Enemy Territory* en la consola pequeña: FPS por equipos
con clases (médico, ingeniero, apoyo, operaciones encubiertas, soldado)
y objetivos por mapa — volar el cañón de la playa, escoltar el tanque,
robar el oro — en español, con bots para jugar solo, servidor local/LAN
para cooperar contra bots o contra amigos, y servidores online con Wi-Fi.

## Instalación

1. Mete `etlegacy-v1.6.zip` en la carpeta **autoinstall** de PortMaster.
2. Copia los datos originales gratuitos en `ports/etlegacy/etmain/`:
   `pak0.pk3`, `pak1.pk3` y `pak2.pk3`, sin descomprimirlos. Directos
   del espejo oficial de ET: Legacy:
   - https://mirror.etlegacy.com/etmain/pak0.pk3 (el grande, ~218 MB)
   - https://mirror.etlegacy.com/etmain/pak1.pk3
   - https://mirror.etlegacy.com/etmain/pak2.pk3

   También valen los de la descarga oficial gratuita de Splash Damage
   (https://www.splashdamage.com/games/wolfenstein-enemy-territory/),
   copiados desde su carpeta `etmain`. El código es libre (GPLv3),
   pero los datos siguen bajo su EULA y no pueden ir en el zip.
   Guía dentro del paquete en `etmain/LEEME-DATOS.txt`.
3. Lanza **ET: Legacy** desde el menú de ports.

Sin `pak0.pk3` no arranca y el `log.txt` lo dice claramente.
No borres `etmain/` ni `conf/` al actualizar: ahí viven tus datos,
tu perfil y tu configuración.

## Cómo jugar solo en local con bots

1. Menú principal → **Crear partida** (Host Game).
2. Elige mapa: Oasis, Battery, Goldrush, Railgun, Radar o Fueldump,
   y crea la partida. No hace falta tocar nada más: los bots de
   Omni-Bot entran solos y rellenan los dos equipos, 5 contra 5
   contigo, equilibrados.
3. Al cargar entras como **espectador**, que es lo normal en Enemy
   Territory y no un fallo. Sale el menú limbo con el mapa: mueve la
   flecha con el **stick derecho**, elige **equipo** y **clase**
   haciendo clic con **B**, y confirma con **Start** o con el botón
   OK de la pantalla.
4. Apareces en el siguiente despliegue con tu equipo, ya a jugar:
   stick izquierdo para moverte, stick derecho para mirar y R2 para
   disparar.
5. Para cambiar de equipo o de clase en mitad de la partida, cruceta
   abajo reabre el menú limbo. En el menú de pausa (Start) tienes el
   apartado de bots para cambiar su número y su dificultad.

## Cómo jugar en LAN y online

- **LAN**: una consola crea la partida como arriba y las demás buscan
  el servidor en *Jugar* → pestaña local/LAN, misma Wi-Fi, puerto
  UDP 27960. Los bots rellenan los huecos que falten.
- **Online**: *Jugar* → Internet, con Wi-Fi. La lista de servidores
  carga en la RG (confirmado en consola), pero **entrar a jugar una
  partida online todavía no se ha probado**. Ojo honesto: los
  servidores con mods antiguos de 32 bits no aceptan clientes de
  64 bits como este; los de mod Legacy sí.

## Controles

| Mando | Acción |
|---|---|
| Stick izquierdo | Moverse |
| Stick derecho | Mirar / cursor en menús y limbo |
| R2 | Disparar |
| L2 (mantener) | Zoom de arma |
| B | Saltar / aceptar y hacer clic en menús |
| A | Usar-activar (contextual: puertas, MG42, tanque, objetivos) / atrás en menús |
| Y | Recargar |
| X | Tumbarse / levantarse |
| L1 / R1 | Arma anterior / siguiente |
| Clic stick izq. | Esprintar |
| Clic stick der. | Agacharse |
| Cruceta ↑ (mantener) | Mapa de objetivos |
| L2 + X | Mira/arma alternativa; sin mira, grito de equipo según el arma |
| Cruceta ↓ | Menú limbo (equipo y clase) |
| Cruceta ←/→ | Asomarse |
| Start | Menú / pausa / confirmar en el limbo |
| Select (mantener) | Marcador / tabla de puntuaciones |
| Select+Start | Salir |

**X y A parecían no hacer nada y tenía explicación**: X era el arma
alternativa, que solo actúa con mira de francotirador o prismáticos,
y A es usar/activar, que solo actúa junto a puertas, la MG42 fija,
el tanque o un objetivo. Ahora X pasa a **tumbarse**, que faltaba
por mapear. La mira no le quita el botón a nadie: va en la
**combinación L2+X** (mantén L2 y pulsa X), que con un arma sin
mira lanza el grito de equipo según lo que lleves en la mano
(«¡Necesito munición!», «¡Soy médico!»…), y también en el botón
guide/FN donde el firmware lo entregue. X solo sigue tumbándote,
L2 solo sigue con el zoom de arma, y tumbarte con zoom sigue
valiendo pulsando X primero y L2 después. **Select es el
marcador** y **cruceta arriba es el mapa de objetivos**, como
siempre: en la v1.5 le quitamos el marcador a Select y en la
v1.6 el mapa a cruceta arriba para meter la mira, y Smok
corrigió las dos con razón. A se queda como
usar porque sin él no se abren puertas ni se usa la MG42. Quedan
sin mapear por falta de botones el menú completo de chat de voz y
los objetivos en pantalla; si se echan de menos, se pueden
intercambiar por la cruceta.

**B acepta en los menús y salta en partida a propósito**: es el botón
de abajo, bajo el pulgar, y así aceptar y saltar es el mismo dedo,
más cómodo que aceptar con A y luego saltar con otro botón. A queda
para usar/activar en partida y para volver atrás o cerrar el limbo
en los menús.

## Nombre de jugador

El perfil se llama **Smok**. Se cambia en
`ports/etlegacy/conf/legacy/profiles/Smok/etconfig.cfg`, en la línea
`seta name "Smok"`, y el perfil por defecto va en
`conf/legacy/profiles/defaultprofile.dat`.

## Honesto

- ✅ Controles finales de la v1.6 corregida, con luz verde de
  Smok para publicar el 2026-12-28 y sin subir de versión por
  ser solo cambio de teclas: L2 mantenido es zoom de arma de 90 a
  60 de FOV (antes estaba enlazado al zoom de prismáticos, que con
  arma normal no hace nada), X te tumba y te levanta, Select
  mantenido es el marcador, cruceta arriba mantenida es el mapa de
  objetivos y la mira/grito de equipo va en la combinación L2+X.
  A es usar/activar junto a puertas, la MG42, el tanque y los
  objetivos, que es lo del icono de mano. B acepta en los menús y
  salta en partida, el mismo dedo para las dos cosas.
- ✅ Confirmado en RG40XX H con Knulli (2026-12-28, v1.3): arranque en
  español, imagen entera a 640×480, sonido, partida local en Radar
  con diez bots, menú limbo con cursor, elección de equipo y clase,
  aparición en partida y mirada con el stick derecho funcionando.
  Memoria en partida en torno a 510-525 MB.
- 🌐 La lista de servidores online carga en consola; jugar online
  todavía no se ha probado. Solo servidores con mod de 64 bits.
- ROCKNIX sin probar.
- Si algo falla, pasa el `ports/etlegacy/log.txt` entero sin
  relanzar, con consola y firmware, y lo miramos.

## Técnica en corto

Cliente y servidor nativos aarch64 desde
https://github.com/etlegacy/etlegacy (v2.86.2), renderer OpenGL ES 1
sobre la Mali, SDL2 del firmware, detalle gráfico bajo a 640×480 y
bots Omni-Bot 0.93 con su librería oficial aarch64 y rutas de los seis
mapas originales. Español del propio proyecto (97 % del mod).
Código GPLv3; datos originales © Splash Damage, gratuitos y BYOF.
