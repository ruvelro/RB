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
- **Nombres:** «Federico Branigans» / «Obranigans»; «Fegarur y El Padrino» / «Fegarur y El Padrino»; armas «Espada Bronce» o «Espada de Bronce»; «Perro Tricabazo»; habilidades con nombres a medio traducir (*Regu*, *Sanda*, *Akusu*…), «Blink», «Sidewinder».
- **Descripciones que no coinciden con el efecto** (Poción Regenerativa, Cola de Fénix, Cura ++, Anillo Agua): van en la fase 6.

### No hecho
- **Nombre de quien habla en todos los cuadros:** hay que saber quién dice cada frase; no se puede deducir de los datos.
- **Fuente libre y proporcional:** sigue Lucida Console (más Tahoma y Arial en menús). Cambiarla obliga a recolocar todos los diálogos, que están partidos a 30 caracteres.
- **Módulo único de vocabulario para los scripts** y el «CRITICAL» que dibuja el motor.
