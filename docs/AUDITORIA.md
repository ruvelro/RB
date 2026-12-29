# Auditoría — La Rebelión de las Bichas

Repositorio: `ruvelro/RB` · clonado el 29-12-2026 · RPG Maker XP (RGSS1), 2006-2007 · 4 commits, todos del 16-02-2015.

Se ha analizado **todo** el contenido: los 77 ficheros `.rxdata` decodificados uno a uno (62 mapas, 1.238 páginas de evento, base de datos completa), los 103 scripts, los 1.008 ficheros de gráficos y audio, y los ficheros raíz. Las correcciones de texto están aparte, en [CORRECCIONES_TEXTOS.md](CORRECCIONES_TEXTOS.md).

---

## 1. Veredicto

El juego **se puede terminar** de principio a fin: no falta ningún recurso, ningún teletransporte apunta a un mapa inexistente y los 62 mapas son alcanzables. Eso es mejor de lo esperable para un proyecto de 2007 recuperado desencriptando el ejecutable.

Lo que falla es todo lo que hay alrededor:

1. **El repositorio no es un proyecto, es un volcado.** Todo lo editable está en binarios que git no puede comparar; no hay forma de revisar un cambio ni de colaborar.
2. **La lógica de eventos se sostiene por casualidad.** 49 interruptores globales reutilizados para cosas sin relación y borrados en bloque en nueve sitios. Funciona porque el recorrido es casi lineal; cualquier cambio la rompe.
3. **Hay cinco fallos que rompen la partida** siguiendo caminos normales (sección 3).
4. **Legalmente no se puede publicar tal cual.** DLL y ejecutable de Enterbrain, el RTP entero, música de Final Fantasy y Golden Sun, y ninguna licencia.
5. **Los textos** tienen faltas en más de un tercio de los cuadros de diálogo.
6. **El 60 % del peso son recursos que el juego no usa.**

---

## 2. Qué hay en el repositorio

| Carpeta / fichero | Contenido | Observaciones |
|---|---|---|
| `Data/` | 77 `.rxdata` (1,2 MB) | Ruby Marshal binario. Aquí está el juego entero |
| `Graphics/` | 626 imágenes (17 MB) | RTP completo de RMXP + 25 ficheros propios |
| `Audio/` | 297 ficheros (19 MB) | RTP completo + 13 MIDI de Golden Sun + 6 MP3 |
| `Game.exe`, `RGSS100J.dll` | Runtime de RMXP | Propietarios (Enterbrain). La DLL es la **japonesa 1.00**, pero `Game.rxproj` dice `RPGXP 1.02` |
| `Graphics.exe` | 12 MB | Autoextraíble InstallShield sin identificar. No lo usa nada |
| `rgssad_sp.log` | 76 KB | Log del desencriptador: prueba de que el proyecto original se perdió y esto se sacó de `Game.rgssad`. Contiene rutas de `C:\Documents and Settings\Propietario\…` |
| `Quinquiluñes.mp3` | 376 KB | Suelto en la raíz, 24 kbps mono. No lo usa nada |
| `Game.ini` | — | En ISO-8859-1; `RTP1=` vacío (bien: no depende del RTP instalado) |
| `.gitattributes` | — | Plantilla de Visual Studio. `* text=auto` sobre un repo que es todo binario |
| `README.md` | 9 líneas | Solo en inglés, con errores (sección 8) |

No hay `.gitignore`, licencia, créditos, instrucciones para ejecutar, ni un solo fichero de texto con contenido del juego.

---

## 3. Fallos que rompen la partida

Ordenados por gravedad. Todos comprobados sobre los datos, no supuestos.

### 3.1 La escalera de la planta 17 te devuelve al principio del mundo de Xon
`Map057 / EV002` (casilla 11,2) teletransporta a `Map020 «A por la bicha»` en vez de a la planta final. Es un evento copiado de otro mapa. En ese punto todos los interruptores están a cero, así que el jugador aparece en Xon con la historia reiniciada, sin Yuffie y sin forma de volver a la torre. La única salida correcta es tocar a la «corneja plus» (9,6), que no se distingue de las otras 19 cornejas decorativas de la sala.

### 3.2 Los jefes reaparecen y cada victoria cuenta como una bicha nueva
El juego usa «Borrar evento» (53 veces) como si fuera permanente. No lo es: el evento vuelve al recargar el mapa. La Bicha de Agua (`Map026 / EV001`) se puede derrotar las veces que se quiera, y cada vez suma 1 a la variable `Bichas`, 400 de experiencia y 5.000 de oro. Con seis victorias contra el mismo jefe se abre la Torre del Speed sin pasar por tierra, fuego ni las bichas especiales. Con tres, la Cueva de Fuego se cierra antes de haber entrado y la partida queda bloqueada.

### 3.3 Las bichas especiales solo funcionan en un orden
`Map036`: Sombra desaparece con `Bichas ≥ 4`, Burns con `≥ 5`, Neng con `≥ 6`. Si se empieza por Burns, Sombra desaparece sin combatir y Burns sigue ahí para repetir. Las condiciones comparan el total, no qué jefe ha caído.

### 3.4 Tras la Bicha de Fuego no se puede volver a guardar desde el menú
`Map010 / EV004` desactiva el guardado al entrar en la cueva. Las cuevas de agua y tierra lo reactivan al salir (`Map026 / EV002`, `Map035 / EV002`); la de fuego no. Queda desactivado durante toda la Zona Misteriosa y las bichas especiales, donde no hay cristales.

### 3.5 Los tres cristales de la torre comparten una sola oportunidad
`Map043`, `Map046` y `Map051` usan el mismo interruptor (41). El texto dice «se te han gastado las oportunidades», en plural, pero guardar en uno inutiliza los tres.

### Fallos menores de lógica

| Dónde | Qué pasa |
|---|---|
| `Map005 / EV009` | El mendigo dice «toma el doble de lo recibido» pero no te quita los 200: te da 200 gratis |
| `Map037 / EV006-009` | Curan y cobran 500 sin comprobar que los tengas. Con 0 de oro, cura gratis |
| `Map040 / EV008` | Regala 4 «Espadas Speed», el arma de depuración (ATQ 999 y +999 a todo). El cofre vuelve cada vez que se entra en la planta |
| `Map010 / EV005` | Tras la Bicha de Fuego, Velisa bloquea la vuelta a Cobos para siempre: se pierden la tienda buena y el casino para el tramo final |
| `Map018 / EV007` | Yuffie se va del equipo tras el primer jefe llevándose puesto su equipo |
| `Map007 / EV010` | La escena de la reunión solo arranca si el jugador mira hacia la izquierda |
| `Map033` | Los cofres usan como marca los interruptores «Decisión fin del mundo» y «Decisión salvar el mundo». Con el primero activo, salir de la habitación del rey es Game Over. No se llega a dar porque la cueva es de un solo sentido |
| `Map042 / EV006` p2 | Inicio automático sin salida. No bloquea porque la página 1 borra el evento antes; al recargar el mapa sí bloquearía |
| `Map059` | El final es un Game Over. No hay créditos ni vuelta al título |
| `Map060` | No tiene música asignada (suena la del mapa anterior) |
| 37 eventos decorativos | Mariposas y pájaros con disparador «Inicio automático» y lista vacía. RMXP los ignora, pero es el disparador equivocado |

---

## 4. Estructura de eventos

### Interruptores y variables
- **49 interruptores**, de los cuales solo 25 tienen nombre, y los nombres no significan nada: «Barril 0» controla el incendio de Benito Camela (211 lecturas), un cofre de Xon, el cofre de la casa de la playa y la puerta de la torre.
- **Un único interruptor local** en todo el juego. Los cofres, barriles y diálogos de una sola vez usan interruptores globales.
- **Nueve borrados en bloque** (`Interruptores 1..25 = OFF`, `1..49 = OFF`, `10..20 = OFF`, `21..23 = OFF`) al cambiar de zona, para poder reutilizarlos. Las cuatro casillas de la chimenea de `Map007` hacen lo mismo pero una borra hasta el 49 y las otras tres hasta el 25.
- 19 interruptores se escriben y nunca se leen. Las variables 5 y 7–20 solo se usan para ponerlas a cero.
- El interruptor 50 «Correr» lo lee un script, no los eventos.

### Duplicación
Una sola función repetida en muchos eventos, cada copia con su texto y sus faltas:

| Qué | Copias |
|---|---|
| Antorchas de la planta final (mismo texto, mismo daño) | 56 eventos |
| Fuego de Benito Camela | 207 eventos |
| Agua sagrada de la cueva de tierra | 18 eventos |
| Monjas de la planta 5 | 17 eventos |
| Curandero de pago | 6 eventos |
| Cristal de guardado | 13 eventos |
| Tiendas (objetos / armaduras / armas) | 3 juegos de 3 |
| Casillas de salida de un mismo borde de mapa | 2–4 por borde |

`Map059` tiene 151 eventos, de los que 148 no hacen nada. `Map008` tiene 208.

Solo existe un evento común («Apocalipsis»). Curar, guardar, abrir cofre y tender deberían ser cuatro más.

---

## 5. Base de datos

### Contenido sin usar
- **3 de 8 personajes** nunca se unen: Felix, Gema y Aeris.
- **3 grupos de enemigos** sin usar; 3 enemigos solo aparecen en ellos.
- **46 objetos** no se pueden conseguir: 14 objetos (10 son «Objeto de evento» sin evento: llaves, carta, mapa, litografía…), 17 armas (todas las «Caos») y 15 armaduras.
- **31 de 50 tilesets** sin usar.
- El objeto 35 está vacío. «LLave de...» es un marcador sin terminar.

### Restos de depuración
- Arma 33 «Speed — Espada para probar el juego» (obtenible, ver 3).
- Armaduras 33–35 «Speed — Da Speed», 999 en todo.
- Armadura 1 «Escudo bronce»: descripción «Da Speed» y defensa 53, el doble que el Escudo Hierro (27) y más que el Escudo Caos (42).

### Equilibrio
- Los enemigos comunes de la Cueva de Fuego (goblin, perro, dragón) dan **1.000 de experiencia y 2.000 de oro cada uno**, lo mismo que un jefe. Un combate aleatorio de cuatro da 4.000 / 8.000. La Bicha de Agua da 400.
- 24 de 38 enemigos solo saben atacar. Entre ellos tres jefes (Sombra, Burns, Neng) y todos los de la torre.
- Casi todos los enemigos tienen las siete estadísticas con el mismo número (100/100/100/100…).
- «Cura» cuesta 80 PM y «Poción Regenerativa» da 1.000 PV + 1.000 PM por 300; el Éter da 50 PM por 50.
- La «Cola de Fénix» promete revivir con el 100 % y da 500 PV.
- Garet (Mercenario) aprende los 18 hechizos elementales; Aeris (Maga), que no se une nunca, aprende 8.

---

## 6. Scripts

103 scripts en `Scripts.rxdata`. 92 son los de serie de RMXP (de una traducción no oficial al español, con comentarios en japonés y español mezclados); 11 son añadidos de foros. `fichero:línea` se refiere a los scripts extraídos.

### Qué hay añadido

| Script | Qué hace | Autor | Estado |
|---|---|---|---|
| 092 Escenas primeras | Pantalla de presentación antes del título | — | En uso |
| 093 Day Night System | Oscurece la pantalla según la hora y sistema de luces | Deke, Near Fantastica, Silentdragon | En uso el tono; las luces y el reloj en pantalla, muertos |
| 094 KCG_Module | 4 líneas sueltas de otro script | KCG | Muerto |
| 095 FFVII credits Opening | Créditos del menú de título | Squall789 | En uso |
| 096 Scene_Blackjack, 097 Scene_Roulette, 098, 099 | Casino | sin cabecera | En uso. 098 es una copia de una clase de 096 |
| 100 Nueva Batalla | Combate por turnos activos (barra CP), ventana de subida de nivel y tres módulos más | recopilación XRXS (MakirouAru, fukuyama, TOMY) | CP y subida de nivel en uso; dos módulos inertes |
| 101 Ring_Menu | Menú en anillo | 和希 (XRXS), Maki, Dubealex | En uso; sustituye al menú de serie |
| 060, 061, 062 y cambio en 011 | Ventanas de resultado de batalla | David Schooley | Muertos: nada los llama |
| 102 Main | Arranque | de serie, modificado | En uso |

### Fallos graves

1. **El juego se oscurece según el reloj real del ordenador, y lo hace en los mapas equivocados.** `093:111` considera «exterior» cualquier mapa cuyo nombre contenga un espacio. Eso son 44 de 62, incluidas todas las cuevas, «Fuerte interior» y «Casa Dios»; y deja fuera a «Rio» o «Ciudad». A medianoche el tono es −150 sobre 255, casi negro, y se mantiene en los combates. Quien juegue de noche ve otro juego que quien juegue a mediodía.
2. **El mismo script recalcula el tono y fuerza un refresco del mapa 40 veces por segundo** por un error de precedencia: `conditional1 = a and b` asigna solo `a` (`093:173-174`).
3. **Al arrancar, el juego envía Alt+Intro al sistema** con `keybd_event` para ponerse a pantalla completa (`102:7-13`). Si la ventana no tiene el foco, la pulsación la recibe otra aplicación.
4. **La barra de combate corre en un hilo aparte con espera activa** (`100:430-438`): cuando está en pausa gira sin dormir. Su velocidad depende del reloj y no de los fotogramas, y el hilo queda vivo si un evento de batalla lleva a Game Over.
5. **La animación de impacto se reproduce también cuando el ataque falla**: un script escribe `"Fallo!"` (`009:91`) y el otro compara con `"Fallo"` (`087:299`).
6. **Cada enemigo derrotado escribe en la variable 4000 + su ID** (`085:149`), para un bestiario que no está en el proyecto. Infla cada partida guardada con más de 4.000 variables vacías.
7. **El menú no muestra el dinero.** El anillo sustituyó al menú de serie y se perdieron oro, pasos y tiempo de juego. El jugador solo ve su «Ansia» en tiendas y casino.
8. **Reiniciar con F12 cuelga el juego**: ningún alias de 093 ni de 100 está protegido contra la doble carga.

### Casino
- **Blackjack**: se puede jugar con apuesta 0; si la banca se pasa teniendo un as, la mano no se resuelve; la cuarta y quinta carta de la banca cuentan pero no se dibujan (`096:322`, `096:325` usan las variables del jugador); la banca roba mientras empate, así que el empate es inalcanzable; el mensaje de empate está en inglés (`Tie!`).
- **Ruleta**: el tablero tiene dos casillas vacías seleccionables y apostar en ellas pierde el dinero sin tirada; el botón de cancelar lleva a una de ellas; salir no restaura la música del mapa; el evento le pasa `"música"` como parámetro y el script lo ignora; las docenas están en inglés (`-1st 12-`).

### Menor
- `100:137` dibuja `¨` donde había una flecha «→»: se ve en cada subida de nivel.
- Tres formas de decir lo mismo: «Huir» (`100:612`), «Escapar» (`055:13`), «Escape» (`087:158`); y tres de subir nivel.
- El signo de cantidad en las tiendas es `~` en vez de `×` (`049:44`).
- Créditos: «El Padrino» y «Fegarur» se pisan; «Gracias» sale dos veces; «Proximo juego» sin tilde; en «Música» pone «De mi cosecha» cuando la música es de Golden Sun y Final Fantasy.
- Fuente global Lucida Console a 25 px, monoespaciada. Más Tahoma, Arial y Arial Black. Ninguna va incluida.
- 20 variables globales (`$fontface`, `$defaultfonttype`, `$fontname` para lo mismo).
- Sin restos de `p` ni `print` de depuración. El modo debug no es accesible desde el juego publicado.

### Para ejecutarlo con un runtime moderno (mkxp-z)
| Problema | Dónde |
|---|---|
| `nil.id` solo existe en Ruby 1.8: **cierre al empezar partida** | `093:252` |
| `Win32API` no existe fuera de Windows | `102:7`, `073:128` |
| El hilo con espera activa compite con el principal | `100:430` |
| Hay que incluir las fuentes | — |
| Casi toda la música es MIDI: necesita *soundfont* o convertir a OGG | — |
| Tres recursos pedidos con otras mayúsculas: `First_Back`, `001-battle01`, `LE.PNG` | `092:6`, `097:10`, `093:356` |

Ninguno es difícil; el primero y el tercero desaparecen al aplicar la fase 3 del plan.

---

## 7. Recursos

### Peso
| | Total | Sin usar |
|---|---|---|
| Música (BGM) | 79 | 61 |
| Efectos (SE) | 180 | 74 |
| Sonido ambiente (BGS) | 20 | 17 |
| Jingles (ME) | 17 | 14 |
| Personajes | 213 | 130 |
| Enemigos (battlers) | 104 | 63 |
| Tilesets | 50 | 31 |
| Autotiles | 81 | 27 |
| Fondos de batalla | 50 | 31 |
| Transiciones | 20 | 19 |

Son 13 MB de recursos sin referencia en datos ni scripts, de 36 MB. Además: `Principal.bmp` (922 KB) duplica a `Principal.jpg` (84 KB); `Second_back.bmp` (937 KB) y `Game over.png` (717 KB) sin comprimir; dos `Thumbs.db`.

### Nombres de fichero
- `Sombra.png` (personaje) y `sombra.png` (enemigo) conviven; los datos los piden con mayúsculas distintas a las del disco. En Windows da igual; en Linux o en un runtime moderno, no.
- Dos ficheros con caracteres no ASCII (`Quinquiluñes.mp3`, `disparos posición y salto.png`): git los guarda con la codificación de macOS y en Windows salen con otro nombre.
- Espacios y mayúsculas arbitrarias: `BICHA DE BURNS 02.png`, `neng RPG maker.png`, `windowskin verde 1.png`.

### Propiedad intelectual
| Qué | Origen | Situación |
|---|---|---|
| `RGSS100J.dll`, `Game.exe` | Enterbrain | No redistribuibles en un repo público |
| ~950 gráficos y sonidos `NNN-Nombre` | RTP de RPG Maker XP | Licencia solo para juegos hechos con RMXP por quien tenga licencia; no se pueden relicenciar como «open source» |
| 13 MIDI `GoldenSun*`, `DR_GS2_*`, `gs_Tolbi` | Golden Sun (Nintendo / Camelot) | Suenan en 11 de las zonas del juego |
| `Liberi Fatali (Orchestrated).mp3` | Final Fantasy VIII | 4,5 MB |
| `FF III - Victory.mp3` | Final Fantasy | Suena al ganar cada combate |
| `Battle.mp3`, `Bicha.mp3`, `menu.mp3` | Sin identificar | Batalla y título |
| Enemigos «Burns», «Neng», «Super ZP» | Los Simpson, un personaje de TV, un político real | Parodia |
| Nombres Isaac, Garet, Felix / Yuffie, Aeris, Yuna / Ritz | Golden Sun, Final Fantasy | Solo nombres |
| Scripts de terceros | Foros de RMXP | Ver sección 6 |

El README dice que se publica «all the game source code», pero sin licencia el código es «todos los derechos reservados» y los recursos no son tuyos para licenciarlos.

---

## 8. Documentación y repositorio

- README solo en inglés para un juego que solo existe en español.
- Dice «Game Maker XP» (es RPG Maker XP) y traduce el título como «Rise of the bichas».
- Los dos enlaces (`rvdeveloper.com`, `lunaticgeek.com`) no responden.
- No explica cómo jugar: hace falta Windows, y quien clone el repo en Mac o Linux no puede abrir nada.
- El historial son 4 commits del mismo día: «Hi, OpenSource».
- 44 MB de historial en binarios; cada cambio en un mapa o en los scripts duplicará el fichero entero.

---

## 9. Contenido

No es un fallo técnico, pero condiciona si esto se republica y cómo.

- **Personas reales con nombre**: ruvelro, Tago B, Chuki, Narda, Velisa, Yeli, Solena, Farko, Anka, Keko, Galorna, Monela, Ilvara, Yorko, Tica, Taca, Zurko, Orvan, Banzo, Tomoko, ruvelro, Fegarur. Varias en contextos sexuales o insultantes (zoofilia, proxenetismo, «las gemelas tienen buen azote»).
- **Un pueblo real** (Cobos) y otro reconocible bajo seudónimo, al que el protagonista quema con sus habitantes dentro.
- Insultos homófobos usados como chiste en tres sitios (`Map037 / EV004`, `Map040 / EV008`, `Map061 / EV006`).
- Prostitución como mecánica de curación; la droga como eje del argumento; chistes sobre monjas, curas, Zapatero y «los rojos».

Es humor de instituto de 2006 y esa es la gracia del juego. La decisión no es técnica: o se conserva como pieza de época con un aviso, o se hace una edición revisada. Lo que sí conviene resolver en cualquier caso es el consentimiento de las personas nombradas, porque en 2007 lo descargaban sus amigos y hoy lo indexa un buscador.

---

## 10. Plan de renovación

### Decisión previa: qué motor

| Opción | Qué supone | Valoración |
|---|---|---|
| **A. Conservar los datos de RMXP y ejecutarlos con mkxp-z** | mkxp-z es un runtime libre compatible con RGSS1 para Windows, macOS y Linux. Los mapas, eventos y base de datos se quedan como están; se sustituyen la DLL y el `.exe` | **Recomendada.** Conserva el juego, elimina los dos binarios propietarios y lo hace jugable en Mac |
| B. Portar a RPG Maker MZ | Rehacer 62 mapas y todos los eventos a mano; los scripts no sirven | Meses de trabajo para acabar con el mismo juego |
| C. Reescribir en un motor web | Juego nuevo | Solo si lo que quieres es otro proyecto |

El resto del plan asume la opción A.

### Fase 0 — Congelar el original
- Etiquetar el estado actual como `v1.0-2007` y publicar ese árbol como *release* descargable.
- Rama `remaster` para todo lo demás.

### Fase 1 — Convertir el volcado en un proyecto
- `tools/unpack` y `tools/pack`: conversión `.rxdata` ↔ YAML en ambos sentidos (ya hay un decodificador funcionando, hecho para esta auditoría, que sirve de base).
- Scripts fuera de `Scripts.rxdata`: un fichero `.rb` por script en `scripts/`, cargados por un cargador mínimo.
- El repo versiona el YAML y los `.rb`; los `.rxdata` se generan.
- `.gitattributes` correcto (binarios marcados, sin `text=auto`), `.gitignore`, `Game.ini` en UTF-8.
- Fuera: `Graphics.exe`, `rgssad_sp.log`, `Thumbs.db`, `Game.exe`, `RGSS100J.dll`, `Quinquiluñes.mp3` de la raíz.
- Arrancar con mkxp-z y completar una partida entera como prueba de humo.

### Fase 2 — Comprobaciones automáticas
Un `tools/lint` que falle si:
- se referencia un recurso que no existe, o con distinta capitalización;
- un teletransporte apunta fuera del mapa o a un mapa inexistente;
- un interruptor se lee y nunca se activa;
- hay un evento de inicio automático sin salida;
- un jefe usa «Borrar evento» en vez de un interruptor local.

Ejecutado en GitHub Actions en cada cambio. Son las mismas comprobaciones con las que se ha hecho esta auditoría.

### Fase 3 — Arreglar lo que rompe la partida
- Los cinco fallos de la sección 3, en ese orden, más los menores. Cada uno es un cambio pequeño y aislado.
- Scripts: quitar el día/noche por reloj real (o dejarlo con lista explícita de exteriores y tiempo de juego), quitar el Alt+Intro automático, mover la barra CP del hilo a la actualización por fotograma, unificar `"Fallo"`, quitar la escritura en la variable 4000+, devolver el dinero al menú.
- Borrar el código muerto: 060, 061, 062, 094, 075, 098, las luces de 093 y los dos módulos inertes de 100.
- Casino: los fallos de blackjack y ruleta de la sección 6.

### Fase 4 — Textos
- Aplicar [CORRECCIONES_TEXTOS.md](CORRECCIONES_TEXTOS.md).
- Resolver las dudas marcadas con ❓ y fijar un glosario (moneda, mayúsculas de Bicha / Torre / Speed, PV / PM).
- Corregir el acertijo de `Map033`.
- Nombre de quien habla en todos los cuadros.
- Textos fijos de los scripts a un único módulo de vocabulario.
- Una fuente libre y proporcional, incluida en el proyecto.

### Fase 5 — Rehacer la estructura de eventos
- Cofres, barriles y diálogos de una vez → interruptores locales.
- Interruptores de historia con nombre real («Reunión terminada», «Princesa rescatada», «Bicha de Fuego derrotada»).
- Eliminar los nueve borrados en bloque.
- Un interruptor por bicha en lugar de un contador.
- Eventos comunes para curar, guardar y cofre.
- Las 56 antorchas, 207 fuegos y 148 eventos vacíos: un evento por zona o directamente en el mapa.

Es la fase más larga y la que más se beneficia de tener la fase 2 hecha.

### Fase 6 — Base de datos
- Borrar el equipo de depuración y lo inalcanzable, o hacerlo alcanzable.
- Decidir qué pasa con Felix, Gema y Aeris.
- Recompensas de la Cueva de Fuego; habilidades para los jefes que solo atacan.
- Descripciones que coincidan con el efecto.

### Fase 7 — Recursos y licencias
- Eliminar los 13 MB sin usar.
- Sustituir la música de Golden Sun y Final Fantasy por música libre o propia.
- Decidir la relación con el RTP: o se exige tener RMXP instalado, o se sustituyen los gráficos usados por un conjunto libre.
- Normalizar nombres de fichero (minúsculas, sin espacios ni eñes) y actualizar referencias.
- Convertir los MIDI que se conserven a OGG.
- `LICENSE` para el código y los textos, `CREDITS.md` para todo lo ajeno, incluidos los autores de los scripts de terceros.

### Fase 8 — Lo que el juego no tiene
- Un final con créditos (la escena de créditos ya existe; solo se llega a ella desde el título).
- README en español: qué es, cómo se juega, cómo se compila, historia del proyecto.
- Aviso de contenido.
- *Builds* automáticas para Windows, macOS y Linux.

### Orden y dependencias
Las fases 0–2 son la base y no cambian nada de lo que ve el jugador. La 3 y la 4 se pueden hacer en cuanto exista la 1 y dan el mayor resultado visible por menos esfuerzo. La 5 necesita la 2. La 7 es la única imprescindible para poder publicar; si el objetivo es solo conservarlo jugable para ti y tus amigos, se puede dejar para el final.
