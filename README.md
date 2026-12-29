# La Rebelión de las Bichas

*La Rebelión de las Bichas* (RB para los amigos) es un RPG de humor hecho con RPG Maker XP por RW Labs (ruvelro, edkalrio y fegarur) entre 2006 y 2007. Fue seguramente el primer proyecto del grupo y superó las 3000 descargas.

El protagonista es Isaac. Está a la orilla del río Marmitaco cuando rompe a llover; vuelve a su choza, ve cosas raras y acaba en una ciudad que no conocía. Allí se une a un grupo de aventureros y viaja al mundo de Xon para acabar con las Bichas, lideradas por la Bicha del Speed.

Página original: http://rvdeveloper.com/ · http://www.lunaticgeek.com

## Aviso de contenido

Es un juego de humor adolescente de 2007 y se nota: lenguaje soez constante, bromas sexuales, de drogas y de religión, y chistes que hoy no se escribirían. Los textos se han corregido de ortografía, no de tono.

## Versiones

- **`v1.0-2007`** (etiqueta): el juego tal como se publicó, con el ejecutable de Windows.
- **`remaster`** (rama): la versión revisada. Fallos corregidos, textos repasados, eventos rehechos y sin la música de otros juegos. El detalle de cada cambio está en [docs/CAMBIOS.md](docs/CAMBIOS.md) y el análisis de partida en [docs/AUDITORIA.md](docs/AUDITORIA.md).

La rama `remaster` no se ha jugado de principio a fin: los cambios están comprobados con `tools/lint`, no con una partida.

## Cómo jugar

La rama `remaster` no incluye motor. Primero hay que generar los datos (`tools/pack`, ver más abajo) y después abrir la carpeta con una de estas dos opciones:

- **RPG Maker XP** (Windows): abrir `Game.rxproj` y pulsar F12.
- **[mkxp-z](https://github.com/mkxp-z/mkxp-z)** (Windows, macOS, Linux): copiar su ejecutable en la carpeta del juego. Sin probar todavía; el menú en anillo y la batalla son los scripts con más riesgo de fallar.

No hace falta instalar el RTP: los recursos que usa el juego están en el repositorio. Sí hace falta la fuente Lucida Console. `Game.ini` apunta a `RGSS100J.dll`, que ya no está en el repositorio: con RPG Maker XP hay que poner en `Library` la DLL de tu instalación. Créditos y licencias, en [CREDITS.md](CREDITS.md).

## Desarrollo (rama `remaster`)

El juego original de 2007 está congelado en la etiqueta `v1.0-2007`.

En esta rama los datos del juego se versionan como texto:

- `src/data/*.yaml`: mapas, eventos y base de datos.
- `src/scripts/*.rb`: los scripts, uno por fichero, en el orden de `_scripts.yaml`.

Los `Data/*.rxdata` que lee el motor se generan y no están en el repositorio. Hace falta Ruby 3 o posterior.

```bash
tools/pack
```

Si se edita el proyecto con el editor de RPG Maker XP, hay que volcar los cambios a `src/` antes de hacer commit:

```bash
tools/unpack
```

Antes de cada commit conviene pasar las comprobaciones (recursos que faltan, teletransportes rotos, interruptores que nunca se activan, eventos que bloquean, sintaxis de los scripts). GitHub Actions las ejecuta en cada cambio.

```bash
tools/lint
```

La auditoría del proyecto y el plan de trabajo están en `docs/`.

Para preparar una versión, el flujo `build` de GitHub Actions (al crear una etiqueta `v*` o a mano) genera un zip con `Data/`, `Graphics/` y `Audio/`.

Los cambios hechos sobre los datos están guardados como migraciones en `tools/migrations/`: cada una dice qué cambia y por qué, y falla si el dato ya no es el que esperaba.
