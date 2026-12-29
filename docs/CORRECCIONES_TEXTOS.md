# Correcciones de texto — La Rebelión de las Bichas

Revisión de **todos** los textos visibles para el jugador: 520 cuadros de diálogo en 62 mapas, opciones, base de datos (habilidades, objetos, armas, armaduras, enemigos, estados, vocabulario), nombres de mapas y ficheros raíz.

Referencia de cada fila: `MapaNNN / EVnnn` tal como aparece en el editor de RPG Maker XP.

**Criterio:** se corrige ortografía, tildes, puntuación y erratas. **No** se toca el registro coloquial ni los chistes (p. ej. «demasiao», «follao», «Cawen todo», «KE PASA NEEENG», el «LES voy a capar / se dice LOS», el «Bas a morir / se escrive con V»): eso es voz del juego, no una falta. Lo dudoso va marcado con ❓ para que decidas tú.

---

## 1. Patrones que se repiten en todo el juego

| Patrón | Ejemplos | Regla |
|---|---|---|
| Interrogativos y exclamativos sin tilde | `¿Que es eso?`, `¿donde estoy?`, `¡Que bien…`, `no se quien eres`, `que tal nos va` | qué, quién, cómo, dónde, cuál llevan tilde siempre que preguntan o exclaman (también en indirectas) |
| Monosílabos diacríticos | `¿Qué eres tu?`, `¿Y a mi qué?`, `por el`, `no lo se`, `otro mas`, `aun`, `Si / No` | tú, mí, él, sé, más, aún, sí |
| `ti` con tilde | `para tí`, `SUPERIOR A TÍ` | **ti** nunca lleva tilde |
| Palabras en -ción / -ón sin tilde | `pocion`, `extincion`, `decision`, `legion`, `reunion`, `boton`, `accion`, `REBELION` | siempre con tilde |
| Vosotros sin tilde | `teneis`, `podeis`, `haceis`, `osais`, `cruzais`, `Temeis`, `ayudeis`, `Pareceis` | tenéis, podéis, hacéis, osáis, cruzáis, teméis, ayudéis, parecéis |
| Pretéritos sin tilde | `murio`, `se unio`, `fua` | murió, se unió, fue |
| Hiatos sin tilde | `rio`, `habia`, `deberia`, `podria`, `seria`, `Sabia`, `dia`, `mia`, `aqui`, `ahi`, `asi`, `vacio` | río, había, debería, podría, sería, sabía, día, mía, aquí, ahí, así, vacío |
| `esta` / `está` | `Esta cerrado`, `se esta muy bien`, `la bicha esta con una chica` | verbo → **está** |
| `a` / `ha` | `la tormenta a alterado`, `no a vuelto` (×2) | auxiliar → **ha** |
| Signos de apertura | `MOSQUIS!!!!`, `Quieres guardar`, `coño que me quemo!!`, `Orvan, no digas eso!` | abrir siempre con ¿ ¡ |
| Signos invertidos | `!!!QUE ERA ESO¡¡¡` | `¡¡¡QUÉ ERA ESO!!!` |
| Mayúscula tras coma / minúscula tras punto | `quemar este pueblo, ¿Te apuntas?`, `Tago B, Que se fue`, `generosidad. toma`, `vida. si cruzais` | minúscula tras coma, mayúscula tras punto |
| Coma del vocativo | `Adiós Yuffie`, `Estás muerto canijo`, `¿Me deja pasar buen hombre?` | `Adiós, Yuffie`, `Estás muerto, canijo` |
| Espacio tras signo | `contigo,mejor`, `buenas.¿Qué`, `quemarlo .` | un espacio después, ninguno antes |
| Punto final | la mitad de los cuadros no cierra con punto | cerrar siempre |
| `ostia(s)` | 7 diálogos + habilidad «Manta de ostias» | la RAE recoge **hostia**; ❓ si prefieres mantener la grafía popular, al menos que sea uniforme |
| Puntos suspensivos | `cansados....`, `.....`, `......` | siempre tres |

### Incoherencias de vocabulario (elegir una forma y usarla siempre)

| Concepto | Formas que conviven | Propuesta |
|---|---|---|
| Moneda | «gil» (cofres y curas), «monedas» (mendigo, Banzo), «Ansia» (vocabulario del menú y casino) | Una sola. «Ansia» es la original del juego; «gil» es de Final Fantasy |
| Jefe final | `bicha del speed`, `Bicha de speed`, `Bicha del speed`, `Bicha del Speed` | **Bicha del Speed** |
| La torre | `torre del speed`, `torre del SPEED`, `Torre del Speed`, `Torre de speed` (nombre de mapa) | **Torre del Speed** |
| Las bichas | `Bicha Agua`, `Bicha de Agua`, `bicha agua`, `Bicha tierra`, `Bicha de Fuego`, `Bicha fuego` | **Bicha de Agua / de Tierra / de Fuego** |
| Vida y magia | `PV`/`PM` (menú) frente a `HP`/`SP` (semillas) y `hp` (`-555hp`) | **PV / PM** |
| Objetos al recogerlos | `pocion x1`, `gran pocion`, `Gran poción`, `Gran Poción`, `1 pocion regenerativa` | nombre exacto de la base de datos: «Poción», «Gran Poción», «Poción Regenerativa» |
| Mensaje de cofre | `Encontraste…`, `Encuentras…`, `Obtienes…`, `Recibes…` | uno solo (p. ej. «Obtienes…») |
| El rey | `Rey Matusalen`, `Rey matusalen` | **Rey Matusalén** |
| La mula | `mula-yeli`, `Yeli`, `yeli` | **Yeli** |
| Su frase | `Cawen todo` (Ciudad), `Caguen todo` (Casino) | una sola |
| Los botones de la torre | `yonki pur`, `jonki pur` | una sola |
| El muerto | `Federico Branigans`, `"Obranigans"` | ❓ ¿chiste o errata? |
| Los dioses | `FEGARUR Y EL PADRINO` y, dos cuadros después, `FEGARUR Y EL PADRINO` | ❓ son los mismos dos personajes con nombres distintos |
| Cristal de guardado | `Quieres guardar` / `¿Quieres guardar?` | con signos |
| Sí / No | `Si / No` en Map005, Map021, Map022 | **Sí / No** |

---

## 2. Diálogos, mapa a mapa

### Map001 · Río (inicio)
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `¡Que bien se duerme a la orilla del rio Marmitaco! MOSQUIS!!!! Que tarde se ha puesto. Devería volver.` | `¡Qué bien se duerme a la orilla del río Marmitaco! ¡¡MOSQUIS!! Qué tarde se ha puesto. Debería volver.` |
| EV008 | `Voi a comer un poco` | `Voy a comer un poco.` |

### Map002 · Choza
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `Hay que ver como se ha puesto en un momento. Sera mejor que descanse.` | `Hay que ver cómo se ha puesto en un momento. Será mejor que descanse.` |
| EV001 | `¿Que es eso de ahi? Voy a ver` | `¿Qué es eso de ahí? Voy a ver.` |
| EV002 | `!!!QUE ERA ESO¡¡¡` | `¡¡¡QUÉ ERA ESO!!!` |
| EV002 | `Mmm algo pasa.` | `Mmm… algo pasa.` |
| EV003 | `Como llueve` | `Cómo llueve…` (igual que EV004) |
| EV005 | `Encontraste pocion x1` | `Obtienes una Poción.` |

### Map003 · Pueblo Cobos
| Evento | Dice | Debe decir |
|---|---|---|
| EV002 | `La Visi` | ❓ cartel sin terminar o referencia interna |
| EV003 | `A ti que te importa.` | `¿A ti qué te importa?` |
| EV003 | `¿Y a mi qué?` | `¿Y a mí qué?` |
| EV003 | `planeado quemar este pueblo, ¿Te apuntas?` | `…quemar este pueblo. ¿Te apuntas?` |
| EV003 | `¡CÓMO QUE VAS A QUEMAR COBOS! ESTE ES EL PUEBLO DE MI COLEGA RUVELRO, VAS A COBRAR.` | `¡CÓMO QUE VAS A QUEMAR COBOS! ESTE ES EL PUEBLO DE MI COLEGA RUVELRO. VAS A COBRAR.` |
| EV004 | `AHHHH, Qué daño me has hecho.` | `¡AHHHH, qué daño me has hecho!` |
| EV004 | `¡A QUE TE GANAS OTRAS 2 OSTIAS!` | `¡A QUE TE GANAS OTRAS 2 HOSTIAS!` |
| EV004 | `Mmm... "Benito Camela" Tengo una idea.` | `Mmm… "Benito Camela". Tengo una idea.` |
| EV004 | `Vamos a quemar "Benito Camela"` (va seguido de Sí/No) | `¿Vamos a quemar "Benito Camela"?` |
| EV004 p2 | `NOOOO "Benito Camela"` | `¡NOOOO, "Benito Camela"!` |
| EV005 | `Norte: A la alberca / Este: A las Bichas raras / Sur: Al puerto (cerrado)` | `Norte: a la alberca / Este: a las bichas raras / Sur: al puerto (cerrado)` |
| EV006 | `Pos eso seria irreal.` | `Pues eso sería irreal.` (❓ «Pos» si quieres mantener el habla) |
| EV007 | `PERO ERES TONTO, EN COBOS NO SE ROBA, CABRÓN.` | `¿PERO ERES TONTO? EN COBOS NO SE ROBA, CABRÓN.` |
| EV019 | `Esta cerrado` | `Está cerrado.` |

### Map004 · Río (tormenta)
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `OH NO, la tormenta a alterado el cauce del rio Marmitaco. Tenemos que salir de aqui.` | `¡OH, NO! La tormenta ha alterado el cauce del río Marmitaco. Tengo que salir de aquí.` (va solo: «Tenemos» no cuadra) |
| EV003 | `El puente esá roto` | `El puente está roto` |

### Map005 · Ciudad
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `Por fin a salvo. ¿donde estoy? No habia estado aqui antes.` | `Por fin a salvo. ¿Dónde estoy? No había estado aquí antes.` |
| EV001 | `Deberia echar un vistazo a ver que pasa.` | `Debería echar un vistazo a ver qué pasa.` |
| EV001 p3 | `AQUI VIENEN` | `¡AQUÍ VIENEN!` |
| EV001 p3 | `Isaac, no nos falles` / `Isaac, se dice LOS` | añadir punto final |
| EV001 p3 | `esto no se acaba.` | `Esto no se acaba.` |
| EV002 | `Encontraste pocion x2` | `Obtienes 2 Pociones.` |
| EV003 | `Encontraste pocion regenerativa x1` | `Obtienes una Poción Regenerativa.` |
| EV004 | `Cerrado por el momento` | añadir punto |
| EV008 | `Rapido, la reunion va a empezar en la biblioteca` | `Rápido, la reunión va a empezar en la biblioteca.` |
| EV009 | `Por favor dame 200 monedas para, para... A TI NO TE INTERESA PARA QUE` | `Por favor, dame 200 monedas para, para… ¡A TI NO TE INTERESA PARA QUÉ!` |
| EV009 | `Si / No` | `Sí / No` |
| EV009 | `Gracias por tu generosidad. toma el doble de lo recibido` | `Gracias por tu generosidad. Toma el doble de lo recibido.` |
| EV009 | `Ja te pudras en la pobreza.` | ❓ «Ja te…» es habla local; si se normaliza: `Así te pudras en la pobreza.` |
| EV009 | `Pobre te robó 200 monedas` | `El pobre te ha robado 200 monedas.` |
| EV009 | `ADIOS, Me voy a pillar SPEED` | `ADIÓS, me voy a pillar SPEED.` |
| EV015 | `Mirale a este cabrón, este se ha muerto…` | `Mírale a este cabrón: este se ha muerto…` |
| EV016 | `Pierdes 10 pv` | `Pierdes 10 PV.` |
| EV016 | `Joder, ya no morderá mas.` | `Joder, ya no morderá más.` |
| EV022 | `Oye, ¿Que es eso?` | `Oye, ¿qué es eso?` |
| EV022 | `Esto es una mula-yeli Una especie en peligro de extincion que solo sabe deir "Cawen todo"` | `Esto es una mula Yeli, una especie en peligro de extinción que solo sabe decir "Cawen todo".` |
| EV022 (×2) | `Tago B, Que se fue hace un rato con la cabra de la legión y no a vuelto.` | `Tago B, que se fue hace un rato con la cabra de la Legión y no ha vuelto.` |
| EV025 | `Parece concentrado con la Zoofilia` | `Parece concentrado con la zoofilia.` |
| EV025 | `Oye, ¿Quieres que haga de mamporrero?` | `Oye, ¿quieres que haga de mamporrero?` |
| EV025 | `Anda, deja el cachondeo que llamo a Chuki y te mata` | `Anda, deja el cachondeo, que llamo a Chuki y te mata.` |
| EV026 | `Ahhh, ahora esta mejor` | `Ahhh, ahora está mejor.` |

### Map006 · Tienda
| Evento | Dice | Debe decir |
|---|---|---|
| EV002 / EV004 / EV006 | `¿Que objetos deseas?` · `¿Que armaduras deseas?` · `¿Que arma prefieres?` | `¿Qué…?` (en Map017 y Map032 las mismas frases ya están bien: son copias que se corrigieron a medias) |

### Map007 · Reunión
| Evento | Dice | Debe decir |
|---|---|---|
| EV002/4/5/6 | `¿¿Empezar el viaje??` | `¿Empezar el viaje?` |
| EV007/8/9 | `No se quien eres, pero ocupa tu sitio` | `No sé quién eres, pero ocupa tu sitio.` |
| EV010 | `Ya estamos todos. ¿Tu quien eres?` | `Ya estamos todos. ¿Tú quién eres?` |
| EV010 | `Vengo porque estan pasando cosas muy raras` | `…están pasando…` |
| EV010 | `Tu no te enteras de nada o que te pasa.` | `Tú no te enteras de nada, ¿o qué te pasa?` |
| EV010 | `Estamos aqui para evitarlo.` | `Estamos aquí para evitarlo.` |
| EV010 | `Pero solo somos tres y para viajar a Xon necesitamos a otro mas.` | `…necesitamos a otro más.` |
| EV010 | `Por probar que tal nos va no perdemos nada. Ademas, no tenemos otra opción asi que vale.` | `Por probar qué tal nos va no perdemos nada. Además, no tenemos otra opción, así que vale.` |
| EV010 | `Pues unamonos cuanto antes` | `Pues unámonos cuanto antes` |
| EV010 | `Garet, Nadia y Yuffie se unieron al equipo` | añadir punto |
| EV010 | `¿Que ha sido eso?` / `Vayamos a ver` | `¿Qué ha sido eso?` / `Vayamos a ver.` |

En este diálogo hay cuatro cuadros **sin nombre de quien habla** («Ya estamos todos…», «Me llamo Isaac…», «Por probar qué tal…»). El resto del juego usa `Nombre:`.

### Map008 · «Benito Camela»
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `Buf, esto me va a costar quemarlo .` | `Buf, esto me va a costar quemarlo.` |

### Map009 · Alberca
| Evento | Dice | Debe decir |
|---|---|---|
| EV005 p2 | `Esta vacio` | `Está vacío.` |

### Map010 · Zona Misteriosa
| Evento | Dice | Debe decir |
|---|---|---|
| EV005 p2 | `las bichas están enfadadas contigo,mejor que no vuelvas a Cobos` | `…enfadadas contigo, mejor que no vuelvas a Cobos.` |

### Map012 · Cueva bicha fuego P2
| Evento | Dice | Debe decir |
|---|---|---|
| EV020 | `Quieres guardar` | `¿Quieres guardar?` |

### Map014 · Viaje a Xon
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `Encontraste gran pocion` | `Obtienes una Gran Poción.` |
| EV002 | `Nadia, ¿donde estamos?` | `Nadia, ¿dónde estamos?` |
| EV002 | `Vamos a explorar` | añadir punto |
| EV004 | `Tranquila que te doy una ostia. ¿Qué eres tu?` | `Tranquila, que te doy una hostia. ¿Qué eres tú?` |
| EV004 | `Yo soy una corneja que he escapado de la torre del SPEED.` | `Yo soy una corneja que ha escapado de la Torre del Speed.` |
| EV004 | `quiero pediros que me ayudeis` | `…que me ayudéis` |
| EV004 | `Ven aqui cornejita...` | `Ven aquí, cornejita…` |
| EV004 p2 | `¿no has pensado que nos podria ayudar…?` | `…podría…` |
| EV004 p2 | `¿no la has visto? era una repelente, me daba nauseas.` | `¿No la has visto? Era una repelente, me daba náuseas.` |
| EV007 | `ya no saben que invertarse para traer a gente` | `ya no saben qué inventarse para traer a gente.` |

### Map016 · Fuerte exterior
| Evento | Dice | Debe decir |
|---|---|---|
| EV016 | `Aqui yace Cristo Rey Muerto por defender a la legion Española de los rojos` | `Aquí yace Cristo Rey, muerto por defender a la Legión Española de los rojos.` |

### Map017 · Fuerte interior
| Evento | Dice | Debe decir |
|---|---|---|
| EV005 | `Pareceis cansados....` | `Parecéis cansados…` |

### Map018 · Habitación del rey
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `Rey Matusalen: Vosotros teneis que ser Isaac…` | `Rey Matusalén: Vosotros tenéis que ser Isaac…` |
| EV001 | `Fíjate que no lo se ni yo. ¿Por qué lo sabes tu?` | `Fíjate que no lo sé ni yo. ¿Por qué lo sabes tú?` |
| EV001 | `hasta que un dia, unas bichas invadieron` | `hasta que un día unas bichas invadieron` |
| EV001 | `pero teneis que tomar una decision:` | `pero tenéis que tomar una decisión:` |
| EV001 | `misión de salvar al mundo?` | `misión de salvar el mundo?` |
| EV001 y p2 | `Sabia que aceptaríais. Mi hija fua al sur a explorar pero no ha vuelto aún/aun. Por favor echa un vistazo.` | `Sabía que aceptaríais. Mi hija fue al sur a explorar, pero no ha vuelto aún. Por favor, echad un vistazo.` (habla a varios) |
| EV001 p3 | `hija fua al sur` | `hija fue al sur` |
| EV001 y p3 | `Temeis por vuestra vida. si cruzais la puerta nada se podrá evitar/cambiar.` | `Teméis por vuestra vida. Si cruzáis la puerta, nada se podrá cambiar.` (las dos copias dicen cosas distintas) |
| EV001 p4 | `Rey matusalen:` | `Rey Matusalén:` |
| EV001 p4 | `no os vayáis a un piso de 30 m.` | `…de 30 m².` |
| EV001 p4 | `Yuffie abandonó el eqipo` | `Yuffie abandonó el equipo.` |
| EV001 p4 | `Adiós Yuffie` | `Adiós, Yuffie.` |
| EV001 p5 | `Ya podeis seguir luchando` | `Ya podéis seguir luchando` |
| EV002 | `Reina Farias: El Rey Matusalen os espera.` | `Reina Farías: El rey Matusalén os espera.` |
| EV003/4/5 p3 | `Y asi el mundo se llenó de speed y todo ser murio de una sobredosis.` | `Y así el mundo se llenó de speed y todo ser murió de una sobredosis.` |

### Map020 · A por la bicha
| Evento | Dice | Debe decir |
|---|---|---|
| EV002 | `Encontraste 1 pocion regenerativa` | `Obtienes una Poción Regenerativa.` |

### Map021 · Cueva bicha agua (planta baja)
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 (y Map022/EV003) | `Inserten 200 gil y les curare.` · `Si / No` · `No tienes dinero` | `Inserten 200 gil y les curaré.` · `Sí / No` · `No tienes dinero.` (Map025 ya está bien) |
| EV005 | `Orvan: Yo ya he explorado esta cueva. No hay nada raro la bicha esta con una chica intentando...` | `Orvan: Yo ya he explorado esta cueva. No hay nada raro: la bicha está con una chica intentando…` |
| EV005 / EV006 | `Zurko: Orvan, no digas eso!` / `Orvan: Zurko, no digas eso!` | `¡Orvan, no digas eso!` / `¡Zurko, no digas eso!` |

### Map026 / Map035 · Salas de jefe
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `¿CÓMO OSAIS MOLESTAR EN MI CUEVA?` | `¿CÓMO OSÁIS MOLESTAR EN MI CUEVA?` |
| Map035/EV001 | `Te vamos a dar de ostias hasta en el carnet de identidad, eso si lo tienes.` | `…de hostias hasta en el carné de identidad, eso si lo tienes.` |
| Map035/EV002 | `nadie le quería y para no venir a verle le metieron muy adento y mirando para abajo` | `…le metieron muy adentro y mirando para abajo` |
| Map035/EV002 | `Vamos a rezar un Padre Nuestro por el.` | `Vamos a rezar un padrenuestro por él.` |
| Map035/EV002 | `para que la gente pueda rezar tambien.` | `…también.` |

### Map027 · Cueva bicha fuego (final)
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `Isaac: ¿quién eres tu?` | `Isaac: ¿Quién eres tú?` |
| EV001 | `SOY LA BICHA DE FUEGO, GILIPOLLAS` | añadir punto |

### Map029 · Entrada bicha tierra
| Evento | Dice | Debe decir |
|---|---|---|
| EV007 | `Aqui yace Federico Branigans.` | `Aquí yace…` (la copia de Map035 sí lleva tilde) |

### Map030 · Cueva bicha tierra (planta baja)
| Evento | Dice | Debe decir |
|---|---|---|
| EV002 | `¿Qué es esto uno? JODER.` | ❓ `¿Qué es esto? ¡JODER!` («uno» parece errata) |
| EV002 | `Qué susto más caja me he dado.` | ❓ frase rota; quizá `Qué susto más tonto me he dado.` |
| EV004 | `(-555hp)` | `(-555 PV)` |
| EV005 | `Hola, muy buenas.¿Qué haceis vosotros aquí?` | `Hola, muy buenas. ¿Qué hacéis vosotros aquí?` |
| EV005 | `Pos voy con vosotros.` | `Pues voy con vosotros.` (❓ o mantener «Pos») |
| EV005 | `te doy dos ostias que te tragas 5 higos chumbos` | `te doy dos hostias que te tragas 5 higos chumbos` |
| EV005 | `Vale, buen royo.` | `Vale, buen rollo.` |
| EV005 | `Ritz se unio al equipo` | `Ritz se unió al equipo.` |

### Map031 y Map033 · Los acertijos de leísmo
| Evento | Dice | Debe decir |
|---|---|---|
| Map031/EV008 | `CÓMO SE DIRÍA: LE / LO TIENES QUE ACERTAR:` | `¿CÓMO SE DIRÍA? LE / LO TIENES QUE ACERTAR.` |
| Map033/EV007 | `COMÓ SE DIRÍA:` | `¿CÓMO SE DIRÍA?` (la tilde está en la letra equivocada) |
| Map033/EV007 | `LE / LA VOY A DAR DOS OSTIAS CUANDO LE / LA VEA CON MI NOVIO.` | ver nota |

**El segundo acertijo está mal planteado.** La frase tiene dos huecos y una sola respuesta para ambos. El primero es complemento indirecto («**le** voy a dar dos hostias»: correcto *le*), pero el segundo es complemento directo femenino («cuando **la** vea»: correcto *la*). La respuesta que el juego da por buena, «LE», produce «cuando *le* vea», que es leísmo; y la que castiga con Game Over llamándote «LAÍSTA» acierta el segundo hueco. Un acertijo que presume de gramática no puede tener la solución mal. Arreglo: dejar un solo hueco → `LE / LA VOY A DAR DOS HOSTIAS CUANDO LA VEA CON MI NOVIO.`

### Map034 · Cueva bicha tierra B3
| Evento | Dice | Debe decir |
|---|---|---|
| EV001 | `Usa el boton accion para saltar.` | `Usa el botón de acción para saltar.` |
| EV001 | `Cuando pierdas uno, dificilmente lo podrás recuperar` | `Cuando pierdas uno, difícilmente lo podrás recuperar.` |
| EV063 | `Encuentras Gran poción.` | `Obtienes una Gran Poción.` |

### Map036 · Bichas especiales
| Evento | Dice | Debe decir |
|---|---|---|
| EV005 | `Pareces una coguta terronera` | ❓ localismo (cogujada); se mantiene si es intencionado |
| EV006 | `A que así no sabes quién soy.` | `¿A que así no sabes quién soy?` |

### Map037 · Hacia la playa
| Evento | Dice | Debe decir |
|---|---|---|
| EV002 | `Aquí se esta muy bien. tengo el agua por los co...` | `Aquí se está muy bien. Tengo el agua por los co…` |
| EV002 | `MAMÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁAÁÁÁÁ` | hay una «A» sin tilde colada en medio |
| EV002 (×2) | `Qué estatua mas rara.` | `Qué estatua más rara.` |
| EV002 | `Gracias Isaac, por favor, acompañanos a nuestra casa.` | `Gracias, Isaac. Por favor, acompáñanos a nuestra casa.` |
| EV002 | `Puedes venir a nuestra a recuperarten` | `Puedes venir a nuestra casa a recuperarte.` (falta una palabra y sobra una «n») |
| EV004 | `Oye tu, ¿te quieres juntar?` | `Oye, tú, ¿te quieres juntar?` |
| EV005 | `Ostis qué feo eres.` | `Ostis, qué feo eres.` |
| EV005 | `Vaisos de ¡AHHHH SI! de aquí.` | ❓ «vaisos» es vulgarismo por «idos»; `¡AHHHH, SÍ!` |
| EV009 | `OHHHHH si. Que bien. Espero verte pronto` · `Recuperaste toda la vida` · `Marcha de aqui o llamo al chulo` | igual que EV006–008, que ya están corregidos: `OHHHHH, sí. Qué bien. Espero verte pronto.` · `…la vida.` · `Marcha de aquí o llamo al chulo.` |
| EV011 | `hay algo raro que no se qué es...` | `…que no sé qué es…` |

### Map039 · Casa playera
| Evento | Dice | Debe decir |
|---|---|---|
| EV004 | `¡QUE CABRÓN!` | `¡QUÉ CABRÓN!` |
| EV007 | `Recibes 10000 gil` | `Obtienes 10 000 gil.` |

### Map040–Map057 · Torre del Speed
| Evento | Dice | Debe decir |
|---|---|---|
| Map040/EV003-4 | `Esto es demasiao, voy follao.` | se mantiene (coloquial) |
| Map040/EV010 | `Súper ZP te desea feliz Navidad` | `Súper ZP te desea feliz Navidad` ✔ (pero el enemigo se llama «Super ZP» sin tilde) |
| Map041/EV003 · Map042/EV006 · Map043/EV004 | `yonki pur` / `jonki pur` / `yonki pur` | unificar |
| Map042/EV005 | `en honor de ruvelro` | `en honor de ruvelro` |
| Map042/EV011 | `Mi nardo exala su perfume... cnt,1-7` | `Mi nardo exhala su perfume… (Ct 1,12)` — además de la hache, la cita es del Cantar de los Cantares **1,12**, no 1,7 |
| Map043/EV003 | `Pareces exausto, si me la metes…` | `Pareces exhausto. Si me la metes…` |
| Map043/EV003 | `SERA PUTA, SE HA IDO` | `SERÁ PUTA, SE HA IDO.` |
| Map043/EV005 (y 046, 051) | `Se te han gastado las oportunidades` | añadir punto |
| Map043/EV006 | `Joder era una puta rata` | `Joder, era una puta rata.` |
| Map043/EV007 | `¿Me deja pasar buen hombre?` | `¿Me deja pasar, buen hombre?` |
| Map043/EV007 | `Es un pudiendo y no.` | ❓ no se entiende; quizá `Va a ser que no.` |
| Map044/EV003 | `Té bueno` | ❓ |
| Map044/EV005 · Map046/EV003 | `Estás muerto canijo` · `Qué haces en la bodega, estás muerto canijo` | `Estás muerto, canijo.` · `¿Qué haces en la bodega? Estás muerto, canijo.` |
| Map045/EV003 | `la habitación de las monjas..` | `La habitación de las monjas…` |
| Map045/EV004 | `cerrado, alguna monja tendrá la llave` | `Cerrado. Alguna monja tendrá la llave.` |
| Map045/EV005-019 (×14) | `hijo de puta me has despertado` | `¡Hijo de puta, me has despertado!` |
| Map045/EV021 | `Pero tu no eres una monja` | `Pero tú no eres una monja.` |
| Map045/EV022 | `algo especial para tí` | `…para ti.` |
| Map045/EV023 | `Has visto a mis amigas, teníamos que hacer una fiesta.... no me contestas, te haré hablar` | `¿Has visto a mis amigas? Teníamos que hacer una fiesta… ¿No me contestas? Te haré hablar.` |
| Map047/EV003 · Map062/EV003 | `si consigues llegar pequeño bastardo hijo de puta` | `…si consigues llegar, pequeño bastardo hijo de puta.` |
| Map049/EV003 | `Bas a morir` / `VAS, es del verbo ir y se escrive con V` | se mantiene: es el chiste |
| Map054/EV003 | `Nuerte y destrucción a los herejes` | `Muerte y destrucción a los herejes.` |
| Map057/EV022 | `salva al mundo de la bicha del speed y destruye toda la droga de la torre cueste lo que cueste` | `Salva al mundo de la Bicha del Speed y destruye toda la droga de la torre, cueste lo que cueste.` |

### Map058 · Planta final
| Evento | Dice | Debe decir |
|---|---|---|
| todas las antorchas | `coño que me quemo!!` | `¡Coño, que me quemo!` |
| EV016 | `Isaac: No si puedo evitarlo. ¡¡¡¡¡¡VIVA COBOS!!!!!!!` | igualar signos: `¡¡¡VIVA COBOS!!!` |
| EV016 | `Hijos de puta.......` | `Hijos de puta…` |

### Map059 · Final
| Evento | Dice | Debe decir |
|---|---|---|
| EV003 | `Debo destruir la torre del speed` | `Debo destruir la Torre del Speed.` |
| EV003 | `ISAAC: ¡OH NO! ¿QUE ES ESO?` | `ISAAC: ¡OH, NO! ¿QUÉ ES ESO?` |
| EV003 | `NADIA: UN UFO` | `NADIA: ¡UN OVNI!` (❓ «UFO» si es guiño al título de la secuela) |
| EV003 | `ISAAC: ¿DONDE VA?` | `ISAAC: ¿ADÓNDE VA?` |
| EV003 | `CONTINUARA` | `CONTINUARÁ` |
| EV003 | `LA REBELION DE LAS BICHAS 2` | `LA REBELIÓN DE LAS BICHAS 2` |
| EV003 | `LA ABDUCIÓN DE LOS UFOS` | `LA ABDUCCIÓN DE LOS OVNIS` |

Es la última pantalla del juego y tiene cuatro faltas en mayúsculas.

### Map060 · Casa de Dios
| Evento | Dice | Debe decir |
|---|---|---|
| EV003 | `Y NO ME CONOCES, INSENSATO.` | `¿Y NO ME CONOCES, INSENSATO?` |
| EV003 | `YO SOY EL MAS IMPORTANTE` | `YO SOY EL MÁS IMPORTANTE.` |
| EV003 | `Cómo coño me has creado, yo ni te conozco, yo estaba…` | `¿Cómo coño me vas a haber creado? Yo ni te conozco. Yo estaba…` |
| EV003 | `Me quieres decir que soy un personaje de no se qué bicha rara.` | `¿Me quieres decir que soy un personaje de no sé qué bicha rara?` |
| EV003 | `TRANQUILOS FEGARUR Y EL PADRINO LO TENGO CONTROLADO` | `TRANQUILOS, [nombres], LO TENGO CONTROLADO.` |
| EV003 | `SOY UN SER SUPERIOR A TÍ` | `…SUPERIOR A TI` |
| EV003 | `TE CONVERTIRÉ EN UN CERDO ASÍ APRENDERÁS A ADORAR A TU HACEDOR` | `…EN UN CERDO. ASÍ APRENDERÁS A ADORAR A TU HACEDOR.` |
| EV003 | `oinc oinc oinc...` | `Oinc, oinc, oinc…` |
| EV003 | `ESTAS ARREPENTIDO, ASÍ QUE…` | `ESTÁS ARREPENTIDO, ASÍ QUE…` |
| EV003 | `Grandioso Dios yo te alabo, siempre te rendiré culto` | `Grandioso Dios, yo te alabo. Siempre te rendiré culto.` |

### Map061 · Casino
| Evento | Dice | Debe decir |
|---|---|---|
| EV006 | `Banzo: Ey tu, ¿quieres…?` | `Banzo: Ey, tú, ¿quieres…?` |
| EV006 | `Ok, Son 1000000 de monedas` | `Ok, son 1 000 000 de monedas.` |
| EV006 | `No seras maricón, ¿¿no??` | `No serás maricón, ¿no?` |
| EV010 | `Yeli: Caguen todo, he perdido todo mi dinero` | unificar con «Cawen todo»; punto final |
| EV014 | `WOW! Qué facil es ganar a la ruleta.` | `¡Guau! Qué fácil es ganar a la ruleta.` |
| EV018 | `Keko: Oye, cuál es la mia...` | `Keko: Oye, ¿cuál es la mía…?` |
| EV019 | `Joder con las gemelas Tienen buen azote, ¿ehhh?` | `Joder con las gemelas. Tienen buen azote, ¿eh?` |
| EV020 | `Monela: Esta yeli no va a callar nunca.` | `Monela: Esta Yeli no va a callar nunca.` |
| EV021 | `Anka: Esque quiero tanto a Farko...` | `Anka: Es que quiero tanto a Farko…` |

### Map062 · Río (este)
| Evento | Dice | Debe decir |
|---|---|---|
| EV003 p2 | `¿Que era esa cosa?` | `¿Qué era esa cosa?` |

---

## 3. Base de datos

### Habilidades
| ID | Dice | Debe decir |
|---|---|---|
| 28, 30 | `Causa daño elemento oscuro a…` | `Causa daño de elemento oscuro a…` |
| 44 | `Provoca parálisis en todo los enemigos` | `…en todos los enemigos` |
| 50 | `Disminuye lavelocidad de todos los enemigos` | `Disminuye la velocidad…` |
| 56 | `Blink` | nombre en inglés: `Destello` / `Parpadeo` |
| 57 | ` Ataque más efectivo en los No Creyentes` | espacio inicial sobrante; el elemento se llama «No Muerto», no «No Creyentes» |
| 60, 64, 70, 76, 80 | `Inflinge…` | **Inflige** (×5). «Inflingir» no existe |
| 62 | `Manta de ostias` | `Manta de hostias` |
| 69 | `Moco Rebenido` | `Moco Revenido` |
| 67 | `Causa mayor daño a Monstruos de tipo máquina` | minúscula: `monstruos` |
| 76 | `Sidewinder` | nombre en inglés |
| 61, 63, 68, 74, 78, 80 | `Barrido Regu`, `Pendiente Sanda`, `Akusu Rodante`, `Flecha Myuto`, `Disparo Ningu`, `Fuerza Kuresento` | restos de una traducción a medias de los nombres japoneses del RTP (*Regu* = leg, *Sanda* = thunder, *Akusu* = axe, *Myuto* = mute, *Kuresento* = crescent). O se traducen bien o se rebautizan con el humor del juego, como «Golpe Cipote» |
| 1–3 | «Cura ++» dice «gran cantidad» pero cura lo mismo que «Cura +» (300), solo que a todos | ajustar texto o potencia |
| 33–52 | las versiones de grupo saltan de «X» a «X ++» sin «X +» | renombrar a «X +» |

### Objetos
| ID | Dice | Debe decir |
|---|---|---|
| 3 | `Super Poción` | `Superpoción` (los prefijos van unidos) |
| 5 | `Super Éter` | `Superéter` |
| 7 | `Cura una pequeña cantidad de PV/PM` (cura 1000/1000) | no es «pequeña»: cura más que la Gran Poción |
| 10 | `Revive a un aliado caído con el 100% de su vida` (da 500 PV fijos) | el texto no coincide con el efecto |
| 17, 18 | `Aumenta el HP máximo en 50` · `Incrementa el SP máximo en 50` | `PV` · `PM` |
| 23, 24 | `LLave de una puerta` · `LLave de...` | `Llave…` (doble mayúscula). La 24 es un marcador sin terminar |
| 24 | `Ítem de evento` | `Objeto de evento` como el resto |
| 35 | (vacío) | borrar |

### Armas
| ID | Dice | Debe decir |
|---|---|---|
| 10, 11 | `Hacha fabricado en hierro` · `Hacha fabricado con el mejor acero` | `Hacha fabricada…` («hacha» es femenino) |
| 12 | `El hacha más poderoso` | `El hacha más poderosa` |
| 21 | `Buen arma de largo alcance` | `Buena arma de largo alcance` |
| 23 | `Uno de los mejores y más poderosos armas` | `Una de las mejores y más poderosas armas` |
| 24 | `Revolver Caos` · `El mejor arma de largo alcance` | `Revólver Caos` · `La mejor arma de largo alcance` |
| 33 | `Speed — Espada para probar el juego` | objeto de depuración (ATQ 999) que se puede conseguir en la torre |
| todas | `Espada Bronce`, `Lanza Hierro`… | ❓ `Espada de Bronce`, `Lanza de Hierro` |

### Armaduras
| ID | Dice | Debe decir |
|---|---|---|
| 1 | `Escudo bronce` — `Da Speed` | `Escudo Bronce` — `Escudo fabricado en bronce` (descripción de depuración olvidada) |
| 4 | `Escud Caos` | `Escudo Caos` |
| 12, 24 | `Sombrero Seinto` · `Túnica Seinto` | *Seinto* = «saint» mal transliterado: `Sombrero Santo` · `Túnica Santa` |
| 15 | `Armadurada fabricada con el mejor acero` | `Armadura fabricada…` |
| 22 | `…contra los golpes ` | espacio final sobrante |
| 27 | `Aumenta en gran modo la agilidad` | `Aumenta en gran medida la agilidad` |
| 32 | `Protege el cuerpo contra la humedad` | ❓ protege del elemento Agua |
| 33–35 | `Speed` — `Da Speed` (999 en todo) | equipo de depuración: borrar |

### Enemigos
| ID | Dice | Debe decir |
|---|---|---|
| 7, 14 | `Mimo2`, `Mimo3` | nombres internos que ve el jugador: `Mimo Mayor`, `Mimo Supremo`… |
| 10 | `Arbol` | `Árbol` |
| 11 | `Livelula` | `Libélula` |
| 18 / 34 | `Zombi` / `Zombie` | uno solo (`Zombi` es la forma española) |
| 19 / 20 | `Skeleton ` (con espacio final) / `Esqueleto` | en inglés y duplicado |
| 33 | `Gargola` | `Gárgola` |
| 35 | `Super ZP` | `Súper ZP` (así lo escribe su propio diálogo) |
| 36 | `goblin` | `Goblin` |
| 37 | `perro tricabazo` | ❓ `Perro Tricéfalo` |
| 38 | `Dragon` | `Dragón` |
| 6, 13, 26, 30 | `Bicha Agua`, `Bicha tierra`, `Bicha fuego`, `Bicha del speed` | `Bicha de Agua`, `Bicha de Tierra`, `Bicha de Fuego`, `Bicha del Speed` |

### Vocabulario, estados y sistema
| Dónde | Dice | Debe decir |
|---|---|---|
| Sistema › Términos | `Def. Física  ` (dos espacios al final) | `Def. Física` |
| Sistema › Términos | `Armas` (los demás en singular: Escudo, Cabeza, Cuerpo…) | `Arma` |
| Sistema › Elementos | `Espíritu Maligno   ` (tres espacios al final) | sin espacios |
| Estados | `Reducción   ` (tres espacios al final) | sin espacios |
| Tilesets | `Castillo Imperial Sotano` | `…Sótano` |
| Grupos de enemigos | `aletorio 1` | `aleatorio 1` |
| Interruptores | `Decision fin del mundo` | `Decisión…` |

### Nombres de mapas
| ID | Dice | Debe decir |
|---|---|---|
| 1, 4, 62 | `Rio` | `Río` |
| 7 | `Reunion` | `Reunión` |
| 14 | ` viaje a XON ` (espacios delante y detrás) | `Viaje a Xon` |
| 15 | `Cienaga` | `Ciénaga` |
| 13 y 19 | los dos se llaman `Cueva bicha fuego P3` | renombrar el 19 |
| 26 y 35 | los dos se llaman ` Cueva bicha agua final` | **el 35 es la sala de la Bicha de Tierra** |
| 38, 59 | `Torre de speed` | `Torre del Speed` |
| 40–58 | `PB`, `P1`… `P FINAL` | `Torre del Speed – P1`… |

---

## 4. Textos dentro de los scripts

| Script:línea | Dice | Debe decir |
|---|---|---|
| 009:91 y otras 4 | `Fallo!` | `¡Fallo!` (y que coincida con la comparación de 087:299) |
| 049:44 | `~` | `×` |
| 050:36 | `El número que tienes` | `En posesión` |
| 056:35 / 100:128 | `¡Sube Nivel!` / `¡SUBE DE NIVEL!` | una sola forma |
| 057:29 / 044:40 | `EXP` / `Exp.` | una sola forma |
| 081:8 | `Elige un Archivo para guardar la partida` | `…un archivo…` (082:22 ya va en minúscula) |
| 087:158 / 100:612 / 055:13 | `Escape` / `Huir` / `Escapar` | una sola forma |
| 095:450 | `Testers: Fegarur Y El padrino` | `Testers: Fegarur y El Padrino` |
| 095:452 | `Proximo juego: La Rebelión de las Bichas 2` | `Próximo juego:…` |
| 095:402, 418 | `Gracias` dos veces | una |
| 095:353 | `De mi cosecha` (bajo «Música») | acreditar la música real |
| 096:404, 410 | `¡Tú Ganas!` · `¡Tú Pierdes!` | `¡Tú ganas!` · `¡Tú pierdes!` |
| 096:417 | `Tie!` | `¡Empate!` |
| 096:479 | `Tu Mano: ` | `Tu mano: ` |
| 097:66 | `¿A qué apuestas?` (al elegir cantidad) | `¿Cuánto apuestas?` |
| 099:20-22 | `-1st 12-`, `-2nd 12-`, `-3rd 12-` | `1.ª docena`, `2.ª docena`, `3.ª docena` |
| 100:137 | `¨` (codificación rota) | `→` |
| 102:30 | `File … was not found.` | `No se encontró el fichero …` |
| 073:31 | `Cambiar tamaño` | `Pantalla completa` (es lo que hace) |
| DLL | `CRITICAL` | `¡CRÍTICO!` (requiere redefinir `RPG::Sprite#damage`) |

Los nombres del menú en anillo («La saca», «Cosas para hacer», «Llevar puesto», «Irse a cagar») son intencionados y se mantienen.

---

## 5. Fuera del juego

| Fichero | Problema |
|---|---|
| `Game.ini` | `Title=La Rebelión de las Bichas` está guardado en ISO-8859-1; en cualquier herramienta UTF-8 se ve `Rebeli�n` |
| `README.md` | «La rebelion» sin tilde; dice que corre en «Game Maker XP» (es **RPG Maker XP**); traduce el título como «Rise of the bichas»; solo en inglés para un juego que solo existe en español; los dos enlaces del final están caídos |
| Descripción del repo en GitHub | `"La rebelion de las bichas", a RPGMaker Game` |
| `Graphics/Characters/payaso fornikadorrr.png`, `mascota xD.png`, `yo.png`, `minime.png` | nombres de fichero de andar por casa (y ninguno se usa) |

---

## 6. Resumen

- Las faltas más repetidas son, por este orden: tildes que faltan (interrogativos, monosílabos diacríticos, -ción, formas de vosotros), signos de apertura, puntos finales y haches (`a alterado`, `no a vuelto`, `exala`, `exausto`, `ostia`).
- Erratas de tecleo: `Devería`, `Voi`, `esá`, `deir`, `fua` (×3), `eqipo`, `adento`, `invertarse`, `recuperarten`, `Nuerte`, `Livelula`, `Escud`, `Armadurada`, `lavelocidad`, `aletorio`, `royo`, `Rebenido`, `Esque`.
- Tildes que sobran: `tí` (×2) y `COMÓ`.
- Concordancia de género con «hacha» y «arma»: 6 descripciones.
- «Inflinge» por «inflige»: 5 habilidades.
- Hay textos duplicados que se corrigieron en una copia y no en las demás (tiendas, curanderos, prostitutas de la playa, lápida de Branigans, discurso del rey): al arreglar la estructura de eventos (ver `AUDITORIA.md`) cada texto debería existir una sola vez.
- Seis fallos son de contenido y no de ortografía: el acertijo de Map033, la cita del Cantar de los Cantares, y cuatro descripciones de la base de datos que no coinciden con lo que hace el objeto o la habilidad.
