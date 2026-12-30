#!/usr/bin/env ruby
# Fase 12 — Quién habla en cada diálogo.
#
# Pone «Nombre: » delante de las frases que no decían quién las pronuncia y
# restaura nueve frases que la fase 4 dejó mutiladas con un «…» en medio.
# No se tocan carteles, cofres, avisos del juego ni narración.
#
# Cada regla: [mapa, evento (nil = cualquiera del mapa), primera línea actual, nombre, texto nuevo].
# Con texto nuevo se sustituye la frase entera; sin nombre, el texto se usa tal cual.
# Se puede repetir: una frase ya cambiada deja de coincidir con su regla.
require_relative '../migrations_lib'
include Mig

WIDTH = 29  # caracteres por línea al recolocar un texto
FITS = 30   # lo que cabe en una línea (las originales llegan a 30)
BOX = 4     # líneas por cuadro de mensaje

RULES = [
  [1, 8, 'MMM... fuegooo...', 'Isaac'],
  [2, 1, '¿Qué es eso de ahí?', 'Isaac'],
  [2, 2, '¡¡¡¡OH NO!!!!', 'Isaac'],
  [2, 3, 'Cómo llueve…', 'Isaac'],
  [2, 4, 'Cómo llueve...', 'Isaac'],
  [2, 5, 'Va a estar vacío...', 'Isaac'],
  [3, 4, 'Seguiremos con nuestro viaje.', 'Isaac'],
  [5, 8, 'Rápido, la reunión va a', 'Anciano'],
  [5, 8, 'Date prisa', 'Anciano'],
  [5, 9, 'Por favor, dame 200 monedas', 'Mendigo'],
  [5, 9, 'Gracias por tu generosidad.', 'Mendigo'],
  [5, 9, 'Ja te pudras en la pobreza.', 'Mendigo'],
  [5, 9, 'ADIÓS, me voy a pillar SPEED.', 'Mendigo'],
  [5, 12, 'Pobre perro', 'Isaac'],
  [5, 13, 'Oye, esta está dormida.', 'Isaac'],
  [5, 14, 'Pobrecito yo refiriéndome', 'Isaac'],
  [5, 15, 'Mírale a este cabrón: este', 'Isaac'],
  [5, 16, 'AHHHHHHHHHHHHHHHHHHHHHHHH,', 'Isaac', 'AHHHHHHHHHHHHHHHHHHHH, me ha mordido, será cabrón.'], # cuatro haches menos para que quepa con el nombre
  [5, 16, 'Ahora verás.', 'Isaac'],
  [5, 16, 'Joder, ya no morderá más.', 'Isaac'],
  [5, 24, 'Cawen todo', 'Mula Yeli'],
  [5, 26, 'Viva España y la legión', 'Cabra'],
  [5, 26, 'Caaaaabraaaaaaa', 'Cabra'],
  [5, 26, 'Ahhh, ahora está mejor.', 'Isaac'],
  [6, nil, '¿Qué objetos deseas?', 'Vendedor'],
  [6, nil, '¿Qué armaduras deseas?', 'Vendedor'],
  [6, nil, '¿Qué arma prefieres?', 'Vendedor'],
  [7, 10, 'Ya estamos todos.', 'Garet'],
  [7, 10, 'Me llamo Isaac. …están', 'Isaac', 'Me llamo Isaac. Vengo porque están pasando cosas muy raras en el campo.'],
  [7, 10, 'Yuffie: …necesitamos a otro', nil, 'Yuffie: Pero solo somos tres y para viajar a Xon necesitamos a otro más.'],
  [7, 10, 'Por probar qué tal nos va no', 'Nadia'],
  [8, 1, 'Pero si este pueblo está', 'Isaac'],
  [8, 1, 'Vamos a lo que vamos.', 'Isaac'],
  [8, 1, 'PIRO', 'Isaac'],
  [8, 1, 'NO HE DICHO CURA, HE DICHO:', 'Isaac'],
  [8, 1, 'Y ahora hay que acabarlo.', 'Isaac'],
  [13, 3, '¡Ah! Por aquí no es...', 'Isaac'],
  [14, 4, '¡¡¡¡¡QUÉ HACES MAJADERO!!!!!', 'Corneja'],
  [14, 4, 'Yo soy una corneja que ha', 'Corneja'],
  [14, 4, 'Corneja: No, …que me ayudéis,', nil, 'Corneja: No, quiero pediros que me ayudéis, por favor.'],
  [16, nil, 'Estamos asegurando el puente.', 'Guardia'],
  [16, 9, 'Lugar precintado. No puedes', 'Guardia'],
  [17, 2, '¿Qué objetos deseas?', 'Vendedora'],
  [17, 3, '¿Qué armaduras deseas?', 'Vendedor'],
  [17, 4, '¿Qué arma prefieres?', 'Vendedor'],
  [17, 5, 'Parecéis cansados…', 'Hada'],
  [18, 1, 'Sabía que aceptaríais. Mi', 'Rey Matusalén'],
  [18, 1, 'Es una decisión muy sabia.', 'Rey Matusalén'],
  [18, 1, '¿Queréis aceptar vuestra', 'Rey Matusalén'],
  [18, 1, 'Ya has acabado con una de las', 'Rey Matusalén'],
  [18, 1, 'Isaac: Si es tu elección', nil, 'Isaac: Si es tu elección adelante con ella. Pero os pido una cosa: por favor, no os vayáis a un piso de 30 m².'],
  [18, 2, 'Reina Farias: Gracias', nil, 'Reina Farías: Gracias'],
  [18, 6, 'Te quiero, Yuffie.', 'Princesa'],
  [18, 7, 'Te quiero, Yuna.', 'Yuffie'],
  [20, 7, 'Aquí debe de ser.', 'Isaac'],
  [21, 1, 'Inserten 200 gil y les curare.', nil, 'Inserten 200 gil y les curaré.'],
  [21, 5, '¡Orvan, no digas eso!', 'Zurko'],
  [21, 6, '¡Zurko, no digas eso!', 'Orvan'],
  [22, 1, 'COOF COOF. TE DIRÉ UN SECRETO:', 'Moribundo'],
  [26, 1, '¿CÓMO OSÁIS MOLESTAR EN MI', 'Bicha de Agua'],
  [27, 1, 'Habéis invadido el interior', '???'],
  [27, 1, 'SOY LA BICHA DE FUEGO,', 'Bicha de Fuego'],
  [30, 2, '¿Qué es esto uno? JODER.', 'Isaac'],
  [30, 2, 'Qué susto más caja me he', 'Isaac'],
  [30, 4, 'AHHHHHH! Me ha dado en los', 'Isaac'],
  [32, nil, '¿Qué objetos deseas?', 'Vendedor'],
  [32, nil, '¿Qué armaduras deseas?', 'Vendedor'],
  [32, nil, '¿Qué arma prefieres?', 'Vendedor'],
  [35, 1, '¿CÓMO OSÁIS MOLESTAR EN MI', 'Bicha de Tierra'],
  [35, 1, 'Isaac: …de hostias hasta en el', nil, 'Isaac: Te vamos a dar de hostias hasta en el carné de identidad, eso si lo tienes.'],
  [35, 2, 'Garet: Y luego sacaremos la', nil, 'Garet: Y luego sacaremos la tumba para que la gente pueda rezar también.'],
  [36, 5, 'Soy Burns, tú eres una mierda.', 'Burns'],
  [36, 6, '¿A que así no sabes quién soy?', '???'],
  [37, 1, '¿Me estoy poniendo rojo?', 'Bañista'],
  [37, 1, 'Por no levantarme...', 'Bañista'],
  [37, 1, 'Espero que sea verdad.', 'Bañista'],
  [37, 2, 'Aquí se está muy bien. Tengo', 'Niño'],
  [37, 3, 'Qué cojones hace aquí una', 'Isaac'],
  [37, 4, 'AHHHHHH SI AHHHHHH AHHHHHHH', 'Bañista'],
  [37, 4, 'Jo, si eres un tío.', 'Bañista'],
  [37, 4, 'Tú te lo pierdes.', 'Bañista'],
  [37, 5, '¿Quieres montar un trío?', 'Bañista'],
  [37, 5, 'Ostis, qué feo eres. Mejor no.', 'Bañista'],
  [37, 5, 'Vaisos de ¡AHHHH SI! de aquí.', 'Bañista'],
  [37, 10, '¿Puedes controlar a nuestro', 'Padre'],
  [37, 11, 'En esta playa …que no sé qué', 'Madre', 'En esta playa hay algo raro que no sé qué es…'],
  [39, 2, 'Gracias a ti nuestro hijo', 'Padre'],
  [39, 2, 'Pero ten en cuenta que en el', 'Padre'],
  [39, 2, '¿Qué deseas?', 'Padre'],
  [39, 3, 'Gracias por salvar a nuestro', 'Madre'],
  [39, 4, '¡Jo, tío! Tengo frío. Ese', 'Niño'],
  [40, 2, 'Ya eres libre, vete en paz.', 'Isaac'],
  [40, nil, 'Joder. Hay speed en el aire,', 'Isaac'],
  [40, nil, 'No me cabe un gramo más.', 'Isaac'],
  [40, nil, 'Tengo más speed que Pikachu', 'Isaac'],
  [40, nil, 'Ja...ja... me parto la caja', 'Isaac'],
  [40, nil, 'Esto es demasiao, voy follao.', 'Isaac'],
  [40, 5, 'Por aquí no se puede pasar.', 'Gárgola'],
  [40, 7, 'Me cago en la puta.', 'Isaac'],
  [40, 10, 'Súper ZP te desea feliz', 'Súper ZP'],
  [41, 3, 'Joder, es un yonki pur.', 'Isaac'],
  [41, 3, 'Este está atascado.', 'Isaac'],
  [41, 3, 'Joder cómo me he puesto de', 'Isaac'],
  [42, 4, '¿¿Y esta manguera??', 'Isaac'],
  [42, 6, '¿Para qué cojones valen los', 'Isaac'],
  [42, 6, 'Uno menos.', 'Isaac'],
  [42, 6, 'Joder cómo me he puesto de', 'Isaac'],
  [42, 7, 'De este sagrado cáliz has de', 'Voz'],
  [42, 7, '¿¿Quién coño habla??', 'Isaac'],
  [42, 7, 'Joder, me he transformado', 'Isaac'],
  [42, 10, 'No se puede pasar.', 'Zombi'],
  [42, 10, 'No sabía que viniera a', 'Zombi'],
  [43, 3, 'Pareces exhausto. Si me la', 'Conejita'],
  [43, 3, 'Me he quedado de puta madre', 'Isaac'],
  [43, 3, 'El ansia viva me matará', 'Isaac'],
  [43, 3, 'SERÁ PUTA, SE HA IDO.', 'Isaac'],
  [43, 4, 'Otro puto yonki pur', 'Isaac'],
  [43, 6, 'Ven aquí bonita cornejita...', 'Isaac'],
  [43, 6, 'Joder, era una puta rata.', 'Isaac'],
  [43, 7, '¿Me deja pasar, buen hombre?', 'Isaac'],
  [43, 7, 'Es un pudiendo y no.', 'Monje'],
  [44, 4, 'El amo me recompensará cuando', 'Monje'],
  [44, 4, 'Tonto que no te doy nada...', 'Isaac'],
  [44, 5, 'Estás muerto, canijo.', 'Monje'],
  [44, 6, 'Verás como acabamos mal...', 'Monje'],
  [44, 7, 'Reúnete con tus amigos', 'Isaac'],
  [44, 8, 'Se me ha pasado el efecto del', 'Isaac'],
  [45, 13, 'Hijo de puta me has', 'Monja'],
  [45, 13, '¿Por qué todas decís lo', 'Isaac'],
  [45, 20, 'A que lo adivino:', 'Isaac'],
  [45, 20, 'Hijo de puta, estaba', 'Monja'],
  [45, 20, 'Venga, no me jodas', 'Isaac'],
  [45, 21, 'Hijo de puta me has', 'Monje'],
  [45, 21, 'Pero tú no eres una monja.', 'Isaac'],
  [45, 21, '¿Que no?', 'Monje'],
  [45, 22, 'Yo no soy una monja y te lo', 'Conejita', 'Yo no soy una monja y te lo demostraré haciendo algo especial para ti.'],
  [45, 22, 'Me he quedado de puta madre', 'Isaac'],
  [45, 22, 'Desapareció la muy puta', 'Isaac'],
  [45, 23, '¿Has visto a mis amigas?', 'Conejita'],
  [45, 23, 'Me he quedado de puta madre', 'Isaac'],
  [45, 23, 'Estas son las cornejas que', 'Isaac'],
  [46, 3, '¿Qué haces en la bodega?', 'Monje'],
  [46, 4, 'Conviértete y cree en la', 'Monje'],
  [46, 4, 'Yo solo creo en mi hacedor', 'Isaac'],
  [46, 5, 'Te daré la unción de enfermos', 'Monje'],
  [46, 6, 'Nunca vencerás', 'Monje'],
  [46, 7, 'Aquí no se puede pasar', 'Gárgola'],
  [46, 8, 'Reúnete con tus amigos', 'Isaac'],
  [47, 3, 'Te espero en la azotea, …si', 'Bicha del Speed', 'Te espero en la azotea, si consigues llegar, pequeño bastardo hijo de puta.'],
  [48, 3, 'De aquí no pasas', 'Monja'],
  [49, 3, 'Bas a morir', 'Monje'],
  [49, 3, 'VAS, es del verbo ir y se', 'Isaac'],
  [50, 3, 'He rezado a la bicha para', 'Monja'],
  [51, 3, 'Uno de los dos morirá', 'Gárgola'],
  [52, 3, 'La muerte te espera', 'Monje'],
  [53, 3, 'Mi amo estará orgulloso', 'Monja'],
  [54, 3, 'Muerte y destrucción a los', 'Gárgola'],
  [55, 3, 'El sacramento de la muerte es', 'Monje'],
  [57, 22, 'Salva al mundo de la Bicha', 'Corneja'],
  [58, nil, '¡Coño, que me quemo!', 'Isaac'],
  [58, 16, '¡¡¡VIVA COBOS!!!', 'Isaac'],
  [58, 16, 'Hijos de puta…', 'Bicha del Speed'],
  [59, 3, 'Debo destruir la Torre del', 'Isaac'],
  [59, 3, 'Me cago en la puta, todas las', 'Isaac'],
  [60, 3, '¿Quién eres tú?', 'Isaac'],
  [60, 3, '¿Y NO ME CONOCES, INSENSATO?', 'Dios'],
  [60, 3, 'Y ESTOS SON FEGARUR Y EL', 'Dios'],
  [60, 3, '¿Cómo coño me vas a haber', 'Isaac'],
  [60, 3, '¡¡¡PERO QUÉ COJONES DICES!!!', 'Dios'],
  [60, 3, '¡A que te hago un piro!', 'Isaac'],
  [60, 3, 'TRANQUILOS, [nombres], LO', 'Dios', 'TRANQUILOS, FEGARUR Y EL PADRINO, LO TENGO CONTROLADO.'],
  [60, 3, 'SERÁS CABRÓN, TE DIGO QUE SOY', 'Dios'],
  [60, 3, 'Oinc, oinc, oinc…', 'Isaac'],
  [60, 3, 'ESTÁS ARREPENTIDO, ASÍ QUE', 'Dios'],
  [60, 3, 'Grandioso Dios, yo te alabo.', 'Isaac'],
  [60, 6, 'Material del Caos. Lo mejor', 'Mercader'],
  [61, 6, 'Ok, son 1 000 000 de monedas.', 'Banzo'],
  [61, 6, 'Bah, Vete a cagar', 'Banzo'],
  [61, 6, 'No serás maricón, ¿no?', 'Banzo'],
  [61, 16, 'Yo soy la gemela 2, Tica.', 'Tica'],
  [61, 17, 'Yo soy la gemela 1, Taca.', 'Taca'],
  [62, 3, 'Te espero en la Torre del', '???', 'Te espero en la Torre del Speed, si consigues llegar, pequeño bastardo hijo de puta.'],
  [62, 3, '¿Qué era esa cosa?', 'Isaac'],
  [:common, 5, '¿Quieres pasar un buen rato a', 'Bailarina'],
  [:common, 5, 'OHHHHH, sí. Qué bien. Espero', 'Bailarina'],
  [:common, 5, 'Marcha de aquí o llamo al', 'Bailarina'],
  [:common, 6, '¡Hijo de puta, me has', 'Monja'],
  [:troop, 26, 'KE PASA NEEEEEEEEENG', 'Neng'],
  [:troop, 32, '¡TALANTE!', 'Súper ZP'],
].freeze

USED = Hash.new(0)

def wrap(text)
  lines = ['']
  text.split.each do |w|
    if lines.last.empty? then lines.last << w
    elsif lines.last.size + 1 + w.size <= WIDTH then lines.last << ' ' << w
    else lines << w.dup
    end
  end
  lines
end

# Reparte un texto en cuadros de hasta BOX líneas. Se corta entre frases, y cada
# cuadro repite el nombre; una frase que no cabe en un cuadro se parte por la mitad.
def boxes(head, para)
  groups = [[]]
  para.scan(/\S.*?(?:[.!?…]+["»)]*(?=\s|\z)|\z)/).each do |s|
    if groups.last.empty? || wrap(head + (groups.last + [s]).join(' ')).size <= BOX then groups.last << s
    else groups << [s]
    end
  end
  groups.flat_map do |g|
    lines = wrap(head + g.join(' '))
    n = (lines.size / BOX.to_f).ceil
    lines.each_slice((lines.size / n.to_f).ceil).to_a
  end
end

# Bloque de mensaje que empieza en i: [líneas, índice siguiente].
def block(list, i)
  j = i + 1
  j += 1 while list[j] && list[j]['code'] == 401
  [list[i...j].map { |c| c['parameters'][0] }, j]
end

def rule_for(where, id, lines)
  first = lines.map(&:strip).find { |l| !l.empty? }
  RULES.find { |w, e, key, *| w == where && (e.nil? || e == id) && key == first }
end

def apply(list, where, id)
  i = 0
  while i < list.size
    unless list[i]['code'] == 101
      i += 1
      next
    end
    lines, j = block(list, i)
    rule = rule_for(where, id, lines)
    unless rule
      i = j
      next
    end
    _, _, _, name, text = rule
    head = name ? "#{name}: " : ''
    if text.nil? && !lines[0].strip.empty? && (head + lines[0].rstrip).size <= FITS
      USED[rule] += 1
      list[i]['parameters'][0] = head + lines[0]
      i = j
      next
    end
    para = text || lines.map(&:strip).reject(&:empty?).join(' ')
    # Si la frase seguía en el cuadro siguiente (cortada a media frase), se recoloca entera.
    while text.nil? && list[j] && list[j]['code'] == 101 && para !~ /[.!?…:)"»]\z/
      nxt, k = block(list, j)
      break if rule_for(where, id, nxt) || nxt[0] =~ /\A[^:]{1,16}:/
      para << ' ' << nxt.map(&:strip).reject(&:empty?).join(' ')
      j = k
    end
    ind = list[i]['indent']
    cmds = boxes(head, para).flat_map { |box| text(ind, *box) }
    USED[rule] += 1 unless cmds.map { |c| c['parameters'][0] } == lines
    list[i...j] = cmds
    i += cmds.size
  end
end

maps do |id, m|
  m['events'].each { |eid, ev| ev['pages'].each { |pg| apply(pg['list'], id, eid) } }
end
ce = GameData.load('CommonEvents')
before = Marshal.dump(ce)
ce.compact.each { |e| apply(e['list'], :common, e['id']) }
GameData.save('CommonEvents', ce) unless Marshal.dump(ce) == before
tr = GameData.load('Troops')
before = Marshal.dump(tr)
tr.compact.each { |t| t['pages'].each { |pg| apply(pg['list'], :troop, t['id']) } }
GameData.save('Troops', tr) unless Marshal.dump(tr) == before

puts "#{USED.values.sum} frases cambiadas"
puts "(nada que cambiar: ya estaba aplicada)" if USED.empty?
