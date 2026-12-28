# 🪖 ET: Legacy v1.6 para PortMaster (BYOF)

| Portada | Captura in-game |
|---|---|
| [![Portada](screenshots/cover.png)](screenshots/cover.png) | [![Captura in-game](screenshots/gameplay.jpg)](screenshots/gameplay.jpg) |

*Captura in-game: [ET: Legacy](https://www.etlegacy.com/blog/et-is-on-steam).*

*Wolfenstein: Enemy Territory* en la consola pequeña: el FPS por equipos de Splash Damage (2003), vivo gracias al proyecto libre **ET: Legacy**, nativo en H700 y en español. Aquí gana el equipo que cumple el objetivo —volar el cañón de la playa, escoltar el tanque, robar el oro del banco, defender el radar— con clases de verdad: médico que revive, ingeniero que planta y desactiva dinamita, apoyo que da munición, operaciones encubiertas que se disfraza de enemigo y soldado con el arma gorda.

- 🤖 **Solo con bots**: Omni-Bot rellena los dos equipos, 5 contra 5 contigo, en los seis mapas originales: Oasis, Battery, Goldrush, Railgun, Radar y Fueldump.
- 🏠 **LAN**: una consola crea la partida y las demás entran desde la misma Wi-Fi (UDP 27960); los bots tapan los huecos.
- 🌐 **Online**: navegador de servidores con Wi-Fi; la lista carga en consola.
- 🇪🇸 **En español** del propio proyecto, menús incluidos, desde el primer arranque.
- 🕹️ **Doble stick**: izquierdo moverse, derecho mirar y mover la flecha en menús y limbo; **B** acepta y salta, **A** usa y vuelve.

## 📦 Descarga e instalación

**[⬇️ Descargar etlegacy-v1.6.zip](https://github.com/Smok8/etlegacy-portmaster/releases/download/v1.6/etlegacy-v1.6.zip)** (21.026.440 bytes, MD5 `76a07f8075bbb3bb4d44dc4a5bcb0dfd`, SHA-256 `8e3615f35890ec2ccf605a67c6773625084acdde4d0b58e6598e3723c5cbe0ff`) · [Release v1.6](https://github.com/Smok8/etlegacy-portmaster/releases/tag/v1.6)

1. Copia `etlegacy-v1.6.zip` en `ports/autoinstall` de la SD y abre PortMaster.
2. Los datos originales son gratuitos pero no pueden ir en el zip (su EULA lo prohíbe): descarga `pak0.pk3`, `pak1.pk3` y `pak2.pk3` de https://mirror.etlegacy.com/etmain/ y cópialos **sin descomprimir** en `ports/etlegacy/etmain/`. Guía en el paquete, `etmain/LEEME-DATOS.txt`.
3. Lanza **ET: Legacy** desde el menú de ports. Sin `pak0.pk3` no arranca. No borres `etmain/` ni `conf/` al actualizar: ahí viven tus datos y tu perfil.

## 🎮 Controles

- **Stick izquierdo**: moverte · **stick derecho**: mirar; en menús y limbo, flecha
- **R2**: disparar · **L2** (mantener): zoom de arma · **L2+X**: mira o grito de equipo
- **B**: saltar y aceptar en menús · **A**: usar/activar y atrás
- **Y**: recargar · **X**: tumbarse · **L1/R1**: arma anterior y siguiente
- **Clic stick izquierdo**: esprintar · **clic stick derecho**: agacharse
- **Cruceta ↑** (mantener): mapa de objetivos · **cruceta ↓**: limbo · **cruceta ←/→**: asomarse
- **Start**: menú/pausa · **Select** (mantener): marcador · **Select+Start**: salir

Instrucciones completas de juego en [COMO-SE-JUEGA.md](COMO-SE-JUEGA.md).

## ⚠️ Estado honesto

Confirmado en **RG40XX H con Knulli**: arranque en español, partida local con diez bots, menú limbo con cursor, elección de equipo y clase, aparición en partida y mirada con stick derecho. **La lista de servidores online carga en consola —16 servidores y 314 jugadores en la prueba— pero entrar a una partida online aún no se ha probado**; solo aceptan este cliente los servidores con mod Legacy de 64 bits. **ROCKNIX sin probar.** Detalle gráfico bajo a propósito —texturas reducidas, sin sombras ni luces dinámicas— para que cliente, servidor y bots convivan en 1 GB de RAM, en torno a 510-525 MB en partida.

## 🔧 Técnica y documentación

Cliente y servidor nativos aarch64 desde ET: Legacy 2.86.2, renderer OpenGL ES 1 sobre la Mali, SDL2 del firmware y Omni-Bot 0.93 con rutas recortadas a los seis mapas originales. Menús de ratón adaptados a mando con parche propio. El cómo completo —compilación, parches, fallos por versión y pruebas— está en [COMO-SE-HIZO.md](COMO-SE-HIZO.md), la receta en [BUILD.md](BUILD.md) y el parche en [parches-codigo/](parches-codigo/). El paquete sin binarios ni datos va en [package/](package/).

- Proyecto base: https://github.com/etlegacy/etlegacy
- Juego original gratuito: https://www.splashdamage.com/games/wolfenstein-enemy-territory/
- Código GPLv3; datos originales © Splash Damage, gratuitos y BYOF, nunca en el zip ni en este repo.
