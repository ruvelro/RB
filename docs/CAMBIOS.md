# Cambios respecto al original (`v1.0-2007`)

Registro de lo hecho en la rama `remaster`, fase a fase, siguiendo el plan de [AUDITORIA.md](AUDITORIA.md).
Nada de esto se ha probado todavía ejecutando el juego: son cambios comprobados sobre los datos y con `tools/lint`.

## Fase 3 — Fallos que rompen la partida

### Eventos (`tools/migrations/fase3_fallos.rb`)
- **Planta 17:** la escalera (`Map057/EV002`) lleva a la planta final en vez de a Xon.
- **Jefes y enemigos de mapa:** los 40 combates que terminaban en «Borrar evento» usan un interruptor local. Ya no reaparecen ni vuelven a sumar a la variable `Bichas`.
- **Bichas especiales (`Map036`):** cada una desaparece cuando cae ella. Se pueden hacer en cualquier orden.
- **Guardado:** salir de la Cueva de Fuego (`Map027/EV002`) reactiva el guardado desde el menú.
- **Cristales de la torre (`Map043`, `Map046`, `Map051`):** cada uno tiene su propia oportunidad.
- **Curanderas de `Map037`:** comprueban que tengas los 500 antes de curar.
- **Reunión (`Map007/EV010`):** arranca al pisar la casilla, mires hacia donde mires.
- **Botón de `Map042/EV006`:** ya no puede dejar la partida bloqueada al volver a la planta.
- 37 eventos decorativos pasan de «Inicio automático» a «Pulsar aceptar».

### Scripts
- **Día/noche por reloj real:** eliminado (script 093 entero, con su sistema de luces sin usar).
- **Alt+Intro al arrancar:** eliminado. La opción «Pantalla completa» del título usa `Graphics.fullscreen` si el runtime lo tiene.
- **Barra de combate (CP):** deja de correr en un hilo aparte; avanza una vez cada dos fotogramas.
- **Animación de impacto en los fallos:** corregida (`"Fallo"` / `"Fallo!"`).
- **Variables 4000+:** ya no se escriben al derrotar enemigos.
- **Menú:** vuelve a mostrar el dinero.
- **F12:** los `alias` de los scripts añadidos están protegidos contra la doble carga.
- **Blackjack:** no se juega con apuesta 0; la banca pide hasta 17 y se planta (el empate ya es posible); sus cartas cuarta y quinta se dibujan; un as de la banca se ajusta al pasarse; «¡Empate!».
- **Ruleta:** no se puede apostar en las dos casillas vacías; cancelar vuelve a las apuestas; salir restaura la música; docenas en español.
- **Borrados:** 060, 061, 062, 075, 093, 094, 098 y el módulo de recuperación tras la batalla de 100, que no hacía nada.

### Sin tocar, a propósito
- `Map010/EV005`: Velisa sigue impidiendo volver a Cobos tras la Bicha de Fuego. Parece decisión de guion.
- `Map040/EV008`: el cofre de las Espadas Speed sigue ahí; avisa de lo que es.
- `Map040/EV001`: desactivaría el guardado en la torre, pero nunca se ejecuta. Se deja como está: en la torre se puede guardar desde el menú.
- `Map005/EV009`: el mendigo da 200 netos; coincide con «toma el doble de lo recibido».

## Fase 4 — Textos

### Hecho
- **Diálogos:** aplicadas 166 de las 175 sustituciones literales de [CORRECCIONES_TEXTOS.md](CORRECCIONES_TEXTOS.md) de forma automática (250 cuadros) y el resto a mano (`tools/migrations/fase4_textos.rb`, `fase4b_textos.rb`, `fase4c_textos.rb`).
- **Acertijo de `Map033`:** queda con un solo hueco («LE / LA VOY A DAR DOS HOSTIAS CUANDO LA VEA CON MI NOVIO»). «LE» es ahora la respuesta correcta de verdad.
- **Vocabulario unificado:** «Bicha del Speed», «Torre del Speed», «Bicha de Agua / de Tierra / de Fuego», «Rey Matusalén», «Sí / No», «hostia».
- **Base de datos:** nombres y descripciones de habilidades, objetos, armas, armaduras y enemigos; espacios sobrantes; términos del sistema.
- **Nombres de mapa:** tildes, espacios, «Cueva bicha tierra final» (el 35 se llamaba como la de agua), «Cueva bicha fuego P3b» (el 19 repetía nombre).
- **Scripts:** «¡Fallo!», «Huir» en los tres sitios, «¡Sube de nivel!», «EXP», «En posesión», «Pantalla completa», textos del casino y de los créditos, la flecha rota de la subida de nivel, `×` en las tiendas.

### Pendiente (decisión tuya)
Las filas marcadas con ❓ en `CORRECCIONES_TEXTOS.md` no se han tocado:
- **Moneda:** siguen conviviendo «gil», «monedas» y «Ansia».
- **Localismos y frases dudosas:** «Ja te pudras», «Pos», «coguta terronera», «Vaisos», «La Visi», «¿Qué es esto uno?», «Qué susto más caja», «Es un pudiendo y no», «Té bueno», «UN UFO».
- **Nombres:** «Federico Branigans» / «Obranigans»; los dos acompañantes de Dios, con dos pares de nombres (unificados en la fase 13); armas «Espada Bronce» o «Espada de Bronce»; «Perro Tricabazo»; habilidades con nombres a medio traducir (*Regu*, *Sanda*, *Akusu*…), «Blink», «Sidewinder».
- **Descripciones que no coinciden con el efecto** (Poción Regenerativa, Cola de Fénix, Cura ++, Anillo Agua): van en la fase 6.

### No hecho
- **Nombre de quien habla en todos los cuadros:** hay que saber quién dice cada frase; no se puede deducir de los datos.
- **Fuente libre y proporcional:** sigue Lucida Console (más Tahoma y Arial en menús). Cambiarla obliga a recolocar todos los diálogos, que están partidos a 30 caracteres.
- **Módulo único de vocabulario para los scripts** y el «CRITICAL» que dibuja el motor.

## Fase 5 — Estructura de eventos

### Hecho (`tools/migrations/fase5_eventos.rb`, `fase5b_interruptores.rb`, `fase5c_intro.rb`)
- **Interruptores locales:** 46 marcas privadas de un solo evento (cofres, barriles, diálogos de una vez) dejan de usar interruptores globales. Antes había uno en todo el juego.
- **«Borrar evento»:** ya no queda ninguno; los 12 que faltaban usan interruptor local.
- **Interruptores de historia:** quedan 21, cada uno con un solo significado y un nombre que lo dice («Reunión terminada», «Princesa rescatada», «Bicha de Fuego derrotada»…). Cinco usos que compartían número con otra cosa tienen ahora el suyo (51–55).
- **Borrados en bloque:** eliminados los nueve. Existían para poder reutilizar los números.
- **Eventos comunes:** «Cristal de guardado» (6 copias), «Curar por 500» (3), «Agua sagrada» (18), «Curar por 500 (playa)» (4) y «Monja dormida» (14).
- **Restos:** 9 escrituras a interruptores que nadie leía y una página huérfana de la princesa.
- **Lint:** ahora da error si aparece un «Borrar evento», un cambio de interruptores en bloque o un interruptor sin nombre.

### Efectos que cambian respecto al original
- Los cofres ya no se rellenan al cambiar de zona (antes el borrado en bloque los reabría).
- El estado del palacio de Xon (rey, princesa, Yuffie, guardia del puente) ya no se reinicia al pasar la Cueva de Tierra. No se puede volver allí, así que no debería notarse.

### No hecho
- **Contador `Bichas`:** sigue siendo una variable. Ya no se puede inflar porque cada jefe cuenta una sola vez.
- **Variables reutilizadas:** la torre sigue usando las variables 2 y 4 para otra cosa y se ponen a cero al entrar (`Map010/EV007`).
- **Los 207 fuegos, las 56 antorchas y los eventos del final:** son gráficos que aparecen con un interruptor; en RPG Maker XP eso solo se puede hacer con un evento por casilla. Se quedan.
- **Tiendas duplicadas y cristales con texto distinto:** siguen siendo eventos separados.

## Fase 6 — Base de datos

### Hecho (`tools/migrations/fase6_base_de_datos.rb`)
- **Equipo de depuración:** vaciadas las armaduras 33–35 «Speed» (999 en todo) y quitadas de las clases. No se podían conseguir.
- **Espada Speed:** se conserva, porque el cofre de la torre que la da avisa de lo que es. Cambia la descripción «Espada para probar el juego».
- **Descripciones:** Poción Regenerativa, Ala y Cola de Fénix y Cura ++ dicen lo que hacen.
- **Escudos:** el de bronce (53/47) era mejor que el Caos (42/39), así que comprar uno superior bajaba la defensa. Hierro, Acero y Caos siguen ahora la misma escala que los yelmos (66/58, 82/73, 103/91). El de bronce no cambia: es el que llevan puesto al empezar.
- **Cueva de Fuego:** Goblin y Perro Tricabazo dan 250 de experiencia y 350 de oro; el Dragón, 500 y 700. Antes daban 1000 y 2000 cada uno, como un jefe.
- **Bichas especiales:** Sombra usa Oscuridad + y ++; Burns, Debilidad ++ y Maldición ++; Neng, Confusión y Patada en el culo. Antes solo atacaban.

### Sin probar en partida
Los tres últimos puntos cambian la dificultad. Están razonados sobre los números, no jugados: si la Bicha de Fuego o las especiales se hacen cuesta arriba, son lo primero que hay que revisar.

### No hecho (decisión tuya)
- **Felix, Gema y Aeris:** siguen en la base de datos sin unirse nunca.
- **27 objetos sin forma de conseguirse:** 11 objetos (Mega Éter y diez «objetos de evento»), 9 armas (todas las Caos y la Escopeta) y 7 armaduras. Ni se borran ni se colocan.
- **Enemigos de la torre:** monjas, curas, gárgolas, zombis y Súper ZP siguen sabiendo solo atacar, y dan 1000 / 2000 cada uno.
- **Precios y costes:** «Cura» a 80 PM, Poción Regenerativa a 300.

## Fase 7 — Recursos y licencias

### Hecho
- **Recursos sin uso:** eliminados 495 ficheros que ni los datos ni los scripts referencian. `Graphics/` + `Audio/` pasan de 36 MB a 16 MB. `tools/lint --unused` los lista; el lint avisa si vuelve a aparecer alguno.
- **Música ajena** (`tools/migrations/fase7_musica.rb`): fuera los diez MIDI de Golden Sun, «Liberi Fatali» y la fanfarria de Final Fantasy III. En su lugar suenan pistas del RTP que ya estaban en el proyecto, elegidas por ambiente. La tabla de equivalencias está al principio de la migración.
- **Nombres de fichero** (`fase7_nombres.rb`): nueve ficheros con espacios, mayúsculas o eñes pasan a nombres portables. El lint da error ante nombres así y ante diferencias de mayúsculas.
- **`CREDITS.md`:** autores de los scripts de terceros, qué es del RTP y qué se ha retirado.

### No hecho (decisión tuya)
- **La música es provisional.** No he escuchado ninguna pista: está elegida por el nombre («Dungeon», «Town», «Castle»).
- **`Battle.mp3`, `Bicha.mp3` y `menu.mp3`:** no sé de dónde salen. Siguen en el juego.
- **RTP:** el juego sigue dependiendo de gráficos y música de Enterbrain. Sustituirlos por recursos libres es rehacer el apartado visual.
- **`LICENSE`:** no hay. Elegir licencia te toca a ti y a los otros dos autores.
- **Fuente:** sigue siendo Lucida Console, que no es libre ni viene en Linux o macOS.

## Fase 8 — Final, README y empaquetado

### Hecho
- **Final** (`tools/migrations/fase8_final.rb`): tras el «Continuará», el juego pasa a los créditos y de ahí al título. Antes mostraba la pantalla de Game Over, como si se hubiera perdido.
- **Casa de Dios:** tiene música propia (`034-Heaven01`) y al entrar se apaga el sonido ambiente de la torre. Antes seguía sonando la música de la torre.
- **README en español**, con aviso de contenido, versiones y cómo jugar.
- **Flujo `build`:** al crear una etiqueta `v*` genera un zip del juego sin motor. No se ha ejecutado nunca.

### No hecho
- **Probar el juego.** Nada de lo cambiado en las fases 3 a 8 se ha visto en marcha. Antes de publicar una versión hay que jugarlo entero.
- **mkxp-z:** ni instalado ni probado. El zip no lleva motor.
- **Publicar una versión** (etiqueta, descarga en GitHub).

## Fase 9 — Personajes y objetos que no salían

### Hecho (`tools/migrations/fase9_personajes_objetos.rb`)
- **Felix, Gema y Aeris** esperan en la Casa playera. Si hay hueco se unen; si el grupo está completo, sustituyen a un compañero, que se queda en la casa y se puede recoger de nuevo. Isaac no se cambia. Al unirse suben al nivel de Isaac.
- **Los diálogos de esos seis personajes en la casa son nuevos**, escritos ahora: no estaban en el juego de 2007. Son pocos y cortos; cámbialos si no suenan a vosotros.
- **Tienda de la Casa playera:** vende también la Escopeta y el Mega Éter.
- **Tienda de la Cueva de Tierra:** vende el Sombrero Tela.
- **Casa de Dios:** el lancero que no decía nada vende el equipo del Caos (8 armas y 6 armaduras, entre 5000 y 8500).
- **Borrados** los diez «Objeto de evento» que ningún evento daba ni comprobaba, y sus iconos.
- Ya no queda ningún objeto, arma o armadura imposible de conseguir.

### No hecho
- **Yuffie** se marcha en el palacio y no vuelve. No la he metido en la casa porque su salida es parte de la historia.
- **Equipo de los nuevos:** llegan con su arma y armadura de bronce. Hay que comprarles lo demás.

## Fase 10 — Pruebas en marcha con mkxp-z

- El juego se ha ejecutado en el motor con un jugador automático (`tools/autotest/`). Resultados, fallos encontrados y límites en [PRUEBAS.md](PRUEBAS.md).
- Corregidos los dos fallos que aparecieron (`tools/migrations/fase10_pruebas_en_marcha.rb`): un combate que no avanzaba y tres frases mutiladas en la fase 4.

## Fase 11 — Música libre y licencia

- `Battle.mp3`, `Bicha.mp3` y `menu.mp3` son ahora tres pistas CC0 de OpenGameArt (autores y enlaces en `CREDITS.md`). Elegidas por su función (combate, jefe, título); no las he escuchado.
- Licencia MIT para el código y los datos propios (`LICENSE`). No cubre los scripts de terceros ni el RTP.

## Fase 12 — Fuente incluida y quién habla en cada diálogo

### Hecho
- **Fuente:** el juego usa DejaVu Sans Mono, libre e incluida en `Fonts/`. Tiene el mismo ancho que Lucida Console, así que los diálogos no cambian de sitio. Los créditos y algún rótulo de combate siguen pidiendo Arial y Arial Black.
- **Quién habla** (`tools/migrations/fase12_quien_habla.rb`): 248 frases que no decían quién las pronunciaba llevan ahora «Nombre:» delante. Carteles, cofres, avisos del juego y narración siguen sin nombre.
- **Once frases restauradas.** La fase 4 dejó diez con un «…» donde había palabras y una con el marcador «[nombres]» en vez de los nombres de los acompañantes de Dios. Estaban a la vista en el juego. El lint da error ahora con las dos cosas, con una línea de más de 30 caracteres y con un cuadro de más de 4 líneas.
- Cuando el nombre no cabía, la frase se ha recolocado, y las que pasaban de un cuadro se han partido entre frases repitiendo el nombre.

### Nombres puestos por deducción
El juego no decía quién hablaba, así que estos son una lectura mía y conviene repasarlos:
- **Reunión (mapa 7):** «Ya estamos todos. ¿Tú quién eres?» se lo he dado a Garet y «Por probar qué tal nos va…» a Nadia.
- **Cueva de agua (mapa 21):** «¡Orvan, no digas eso!» lo dice Zurko, y al revés.
- **Torre:** «Tonto que no te doy nada...» (mapa 44) y las frases a las cornejas («Ya eres libre, vete en paz», «Reúnete con tus amigos») son de Isaac.
- **Personajes sin nombre propio:** Anciano, Mendigo, Guardia, Vendedor, Vendedora, Hada, Moribundo, Bañista, Niño, Padre, Madre, Conejita, Monje, Monja, Gárgola, Zombi, Voz, Mercader, Bailarina, Cabra, Mula Yeli.
- **«???»** en tres sitios donde el personaje aún no se ha presentado: la Bicha de Fuego, la Bicha de Neng y la aparición del río.
- **Dios** para ruvelro en su casa.

### No hecho
- **Frases de Isaac pensando en voz alta frente a descripciones:** «Está cerrado.» o «El puente está roto…» se quedan sin nombre; «Me cago en la puta. Está cerrada.» lleva «Isaac:». El criterio es si suena a alguien hablando.
- **Los acompañantes de Dios:** los presenta con unos nombres y dos cuadros después los llama con otros. Unificado en la fase 13 como Fegarur y El Padrino.

## Fase 13 — Cambio de nombres

A petición del autor: 30 cuadros de texto y tres líneas de los créditos.

- **Secundarios con nombre inventado:** Velisa (Veli), Narda, Tago B, Orvan, Zurko, Banzo, Yeli (la del casino y la mula), Solena, Farko, Ilvara, Yorko, Tica y Taca (las gemelas), Keko, Galorna, Monela, Anka y Chuki.
- **Fegarur y El Padrino:** los dos acompañantes de Dios se llaman así siempre, en su diálogo y en los créditos. Antes aparecían con dos pares de nombres distintos.
- **ruvelro:** es el nombre del autor dentro del juego (Dios, el monumento, la frase de Cobos) y en la firma de los créditos.
- Tres cuadros se han vuelto a partir en líneas porque el nombre nuevo no cabía en los 30 caracteres.
- **Documentación e historial:** los nombres anteriores se han sustituido también en estos documentos (incluidas las citas del texto original de 2007), en las migraciones y en todos los commits de la rama `remaster`. La rama `master` y la etiqueta `v1.0-2007` conservan el juego original tal cual.
