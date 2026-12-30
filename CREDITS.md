# Créditos

## El juego

*La Rebelión de las Bichas* (2006-2007) es obra de RW Labs: ruvelro, edkalrio y fegarur.

## Motor

Hecho con RPG Maker XP (Enterbrain). Los scripts 000–091 de `src/scripts/` son los que trae el programa, con cambios propios.

## Scripts de terceros

| Script | Qué es | Autoría según su cabecera |
|---|---|---|
| `095_FFVII_credits_Opening.rb` | Créditos de apertura | Squall789 |
| `100_Nueva_Batalla.rb` | Batalla con barra de turnos | Scripts de XRXS, fukuyama, Jack-R y TOMY, recopilados por MakirouAru. Otros nombres están en japonés y la codificación del fichero los dejó ilegibles |
| `101_Ring_Menu.rb` | Menú en anillo | 和希 (XRXS); arreglos de Maki; versión con ubicación del jugador de Dubealex |
| `096_Scene_Blackjack.rb`, `097_Scene_Roulette.rb`, `099_Window_table3.rb` | Casino | Sin cabecera de autor. No sé si son propios o copiados |

Ninguno de estos scripts trae licencia. En la comunidad de RPG Maker de la época se compartían para usarlos con mención al autor, pero eso no es una licencia.

## Gráficos y sonido

- **RTP de RPG Maker XP:** todos los ficheros de `Graphics/` y `Audio/` cuyo nombre empieza por tres cifras (`001-Fighter01.png`, `035-Dungeon01.mid`…). Son de Enterbrain y su licencia solo permite usarlos en juegos hechos con RPG Maker XP por quien tenga licencia del programa.
- **Propios o de origen desconocido:** el resto (`Principal.jpg`, `creditos.bmp`, `cards.png`, los personajes y enemigos de las bichas…). Sin revisar uno a uno.
- **Música propia del juego** (tres pistas, las tres con licencia [CC0](https://creativecommons.org/publicdomain/zero/1.0/deed.es), de OpenGameArt):

| Fichero | Suena en | Pista | Autor |
|---|---|---|---|
| `Audio/BGM/Battle.mp3` | Combates | [Battle Theme A](https://opengameart.org/content/battle-theme-a) | cynicmusic |
| `Audio/BGM/Bicha.mp3` | Jefes | [Boss Battle Theme](https://opengameart.org/content/boss-battle-theme) | Cleyton Kauffman |
| `Audio/BGM/menu.mp3` | Título | [Fantasy Orchestral Theme](https://opengameart.org/content/fantasy-orchestral-theme) | Joth |

Sustituyen a tres mp3 de origen desconocido que traía la versión de 2007. Están recodificadas a 128 kbps.

## Fuente

DejaVu Sans Mono (`Fonts/`), de [DejaVu Fonts](https://dejavu-fonts.github.io/) 2.37. Licencia libre propia, derivada de Bitstream Vera: [Fonts/LICENSE-DejaVu.txt](Fonts/LICENSE-DejaVu.txt). Sustituye a Lucida Console, que no es libre.

## Retirado en la rama `remaster`

La versión de 2007 (etiqueta `v1.0-2007`) incluía música de *Golden Sun* y *Golden Sun: La Edad Perdida* (Camelot / Nintendo) en MIDI, «Liberi Fatali» de *Final Fantasy VIII* y la fanfarria de victoria de *Final Fantasy III* (Square Enix). Aquí se han sustituido por pistas del RTP.

## Licencia

El código y los datos propios (herramientas de `tools/`, mapas, eventos, textos y los scripts escritos por RW Labs) están bajo la licencia MIT: ver [LICENSE](LICENSE).

La licencia MIT **no cubre** lo que no es de RW Labs: los scripts de terceros de la tabla de arriba, los scripts base de RPG Maker XP, los gráficos y la música del RTP de Enterbrain las tres pistas CC0 ni la fuente DejaVu.
