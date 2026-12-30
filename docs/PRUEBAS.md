# Pruebas en marcha

El juego se ha ejecutado dentro de [mkxp-z](https://github.com/mkxp-z/mkxp-z) (compilación `dev-a8f9d9e` para macOS, Ruby 3.1) con un jugador automático: `tools/autotest/`. No es una partida de principio a fin jugada a mano; es cada pieza del juego ejecutada por separado en el motor real.

```bash
tools/autotest/run /ruta/a/mkxp-z boot,maps,battles,scenes,swap,ending,snap
```

La etapa `events` tarda unos 25 minutos y se pide aparte (`events`, o `events,choices` para repetir solo las páginas con elecciones).

## Resultado (30 de diciembre de 2026)

| Etapa | Qué ejecuta | Resultado |
|---|---|---|
| `boot` | Portada, título, «Comenzar» y la intro hasta poder moverse | Bien |
| `maps` | Carga de los 62 mapas con sus eventos automáticos y en paralelo | 62 de 62 |
| `events` | Cada página de cada evento (545 ejecuciones; las elecciones, una vez por opción) y los 6 eventos comunes | 532 terminan, 9 acaban en Game Over, 4 sin terminar |
| `battles` | Las 37 tropas con el grupo al máximo; los jefes y una de cada cuatro tropas comunes, además, a nivel 35 usando habilidades; una huida | Todas terminan en victoria |
| `scenes` | Menú en anillo, objetos, habilidades, equipo, estado, guardar, cargar, tienda, nombre, blackjack, ruleta, créditos, Game Over | Sin errores |
| `swap` | Cambio de compañeros en la Casa playera, comprobando el grupo y quién queda en la casa | Bien |
| `ending` | El desenlace del mapa 59 hasta los créditos | Llega a los créditos |

- **Los 9 Game Over** son trampas del propio juego: `Map003/EV006` y `EV007`, `Map018/EV003`–`EV005`, `Map031/EV008` y el evento común «Apocalipsis».
- **Los 4 sin terminar** son la ruleta y el blackjack del casino: el jugador automático sigue apostando y no sale. Las dos pantallas se abren y se juegan sin errores.
- **Las tiendas de los mapas 6, 17 y 32** se abren bien; en la tanda completa el jugador automático no sabía salir de ellas y no se repitieron después. La pantalla de tienda se prueba aparte en `scenes`.
- **Los 95 scripts** cargan en Ruby 3.1 sin errores de sintaxis ni de ejecución.

## Fallos que aparecieron al ejecutarlo

- **Tropa 33 «Cura raro»:** el combate no avanzaba nunca. Tenía un evento de batalla vacío que se relanzaba sin parar. Ningún mapa usa esa tropa. Corregido.
- **Tres frases mutiladas en la fase 4** (Tomoko en Cobos, Velisa en la Zona Misteriosa y Dios en su casa): se habían colado unos «…» de la tabla de correcciones y faltaban palabras. Restauradas; el lint da error si una línea de diálogo empieza por «…».

## Lo que estas pruebas no cubren

- **Una partida seguida.** Cada evento se lanza con una partida recién creada (grupo de cuatro, nivel 60, 99 999 de oro). No se comprueba que la historia se pueda recorrer en orden, ni las ramas que dependen de interruptores, variables o de no tener dinero.
- **Moverse por los mapas.** El jugador automático no camina: no detecta pasos cerrados, cofres inalcanzables ni teletransportes que dejan al jugador en una casilla mala.
- **La dificultad.** Que un combate se gane con el grupo al máximo no dice nada de cómo se juega a su nivel.
- **El sonido.** No se ha escuchado nada. Sin un SoundFont configurado (`midiSoundFont` en `mkxp.json`), mkxp-z no reproduce los MIDI.
- **La fuente.** Lucida Console no está en macOS; las capturas salen con la fuente de reserva de mkxp-z.

## mkxp-z en macOS 27

En este Mac (macOS 27.3, Apple M5), mkxp-z no arranca el juego de la forma normal: se cierra al indexar las carpetas (`PHYSFS_enumerate` dentro de `FileSystem::createPathCache`). Pasa igual con la compilación de octubre (`dev-37a04d1`), con la versión `.app` y con una carpeta sin juego, así que es un fallo de mkxp-z con este sistema y no del proyecto. Con `"pathCache": false` no se cierra, pero no encuentra los ficheros de las subcarpetas.

`tools/autotest/run` y `tools/play` lo esquivan: montan cada carpeta por separado y leen los datos directamente del disco. Con `tools/play` el juego abre y llega al título en este Mac. En Windows y Linux no se ha probado.
