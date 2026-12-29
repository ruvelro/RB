#!/usr/bin/env ruby
# Fase 4 (segunda pasada): correcciones que no eran una sustitución literal de la tabla,
# unificación de vocabulario, base de datos y nombres de mapa.
require_relative '../migrations_lib'
include Mig

WIDTH = 30
miss = []

# --- 1. Diálogos concretos: [mapa, texto de una línea, sustituto] -------------
LINES = [
  [3,  'Norte: A la alberca', 'Norte: a la alberca'],
  [3,  'Este:  A las Bichas raras', 'Este:  a las bichas raras'],
  [3,  'Sur:   Al puerto (cerrado)', 'Sur:   al puerto (cerrado)'],
  [6,  '¿Que objetos deseas?', '¿Qué objetos deseas?'],
  [6,  '¿Que armaduras deseas?', '¿Qué armaduras deseas?'],
  [6,  '¿Que arma prefieres?', '¿Qué arma prefieres?'],
  [14, 'que nos podria ayudar a', 'que nos podría ayudar a'],
  [18, 'hasta que un dia, unas', 'hasta que un día unas'],
  [18, 'Sabia que aceptaríais. Mi', 'Sabía que aceptaríais. Mi'],
  [18, 'pero no ha vuelto aun. Por', 'pero no ha vuelto aún. Por'],
  [18, 'favor echa un vistazo.', 'favor, echad un vistazo.'],
  [18, 'favor, echa un vistazo.', 'favor, echad un vistazo.'],
  [18, 'Temeis por vuestra vida. si', 'Teméis por vuestra vida. Si'],
  [18, 'cruzais la puerta nada se', 'cruzáis la puerta, nada se'],
  [18, 'podrá evitar.', 'podrá cambiar.'],
  [30, 'ostias que te tragas 5 higos', 'hostias que te tragas 5 higos'],
  # El acertijo tenía dos huecos y una sola respuesta, y daba por buena la incorrecta.
  # Con un solo hueco (complemento indirecto), «LE» es la respuesta correcta.
  [33, 'DAR DOS OSTIAS CUANDO LE / LA', 'DAR DOS HOSTIAS CUANDO LA VEA'],
  [33, 'VEA CON MI NOVIO.', 'CON MI NOVIO.'],
  [35, 'adento y mirando para abajo', 'adentro y mirando para abajo'],
  [37, 'MAMÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁAÁÁÁÁ', 'MAMÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ'],
  [42, 'jonki pur?', 'yonki pur?'],
  [60, 'CONVERTIRÉ EN UN CERDO ASÍ', 'CONVERTIRÉ EN UN CERDO. ASÍ'],
  [60, 'HACEDOR', 'HACEDOR.'],
  [61, 'Banzo: Ey tu, ¿quieres una', 'Banzo: Ey, tú, ¿quieres una'],
  [61, 'Yeli: Caguen todo,', 'Yeli: Cawen todo,'],
  [61, 'he perdido todo mi dinero', 'he perdido todo mi dinero.']
].freeze

# --- 2. Vocabulario: una sola forma en todo el juego ---------------------------
# No se tocan los textos en mayúsculas (gritos).
VOCAB = [
  [/\b[Bb]icha de[l]? [Ss]peed\b/, 'Bicha del Speed'],
  [/\b[Tt]orre de[l]? (?:[Ss]peed|SPEED)\b/, 'Torre del Speed'],
  [/\b[Bb]icha (?:de )?[Aa]gua\b/, 'Bicha de Agua'],
  [/\b[Bb]icha (?:de )?[Tt]ierra\b/, 'Bicha de Tierra'],
  [/\b[Bb]icha (?:de )?[Ff]uego\b/, 'Bicha de Fuego'],
  [/\bRey [Mm]atusalen\b/, 'Rey Matusalén'],
  [/\bMatusalen\b/, 'Matusalén']
].freeze

def wrap(words)
  lines = ['']
  words.each do |w|
    if lines.last.empty? then lines.last << w
    elsif lines.last.size + 1 + w.size <= WIDTH - 1 then lines.last << ' ' << w
    else lines << w.dup
    end
  end
  lines
end

stats = Hash.new(0)
done = LINES.map { false }
maps do |id, m|
  m['events'].each_value do |ev|
    ev['pages'].each do |pg|
      list = pg['list']
      list.each do |c|
        case c['code']
        when 101, 401
          s = c['parameters'][0]
          LINES.each_with_index do |(mid, old, new), k|
            next unless mid == id && s.strip == old
            s = c['parameters'][0] = new
            done[k] = true
          end
          VOCAB.each do |re, new|
            t = s.gsub(re, new)
            next if t == s
            stats[new] += 1
            s = c['parameters'][0] = t
          end
        when 102
          ch = c['parameters'][0]
          if ch.include?('Si')
            c['parameters'][0] = ch.map { |x| x == 'Si' ? 'Sí' : x }
            stats['Sí / No'] += 1
          end
        when 402
          c['parameters'][1] = 'Sí' if c['parameters'][1] == 'Si'
        end
      end

      # Cuadros con alguna línea que ya no cabe: se recolocan (y se parten si pasan de 4 líneas).
      i = 0
      while i < list.size
        if list[i]['code'] == 101
          j = i
          j += 1 while list[j + 1] && list[j + 1]['code'] == 401
          lines = list[i..j].map { |x| x['parameters'][0].rstrip }
          if lines.any? { |l| l.size > WIDTH }
            new = wrap(lines.join(' ').split(' ')).each_slice(4).to_a
            list[i..j] = new.flat_map { |ls| text(list[i]['indent'], *ls) }
            stats['cuadros recolocados'] += 1
            j = i + new.sum(&:size) - 1
          end
          i = j
        end
        i += 1
      end
    end
  end
end
LINES.each_with_index { |l, k| miss << "línea no encontrada: Map#{l[0]} «#{l[1]}»" unless done[k] }

# --- 3. Base de datos ----------------------------------------------------------
def db(name)
  data = GameData.load(name)
  yield data
  GameData.save(name, data)
end

fix = lambda do |obj, field, old, new|
  raise "#{obj['id']}.#{field}: esperaba #{old.inspect}, hay #{obj[field].inspect}" unless obj[field] == old
  obj[field] = new
end
sub = lambda do |data, field, re, new, miss_list|
  n = 0
  data.compact.each { |o| t = o[field].gsub(re, new); (o[field] = t; n += 1) if t != o[field] }
  miss_list << "sin coincidencias: #{re.inspect}" if n.zero?
end
strip_all = ->(data) { data.compact.each { |o| %w[name description].each { |f| o[f] = o[f].strip if o[f] } } }

db('Skills') do |d|
  strip_all.(d)
  sub.(d, 'description', /daño elemento oscuro/, 'daño de elemento oscuro', miss)
  sub.(d, 'description', /todo los enemigos/, 'todos los enemigos', miss)
  sub.(d, 'description', /lavelocidad/, 'la velocidad', miss)
  sub.(d, 'description', /Inflinge/, 'Inflige', miss)
  sub.(d, 'description', /a Monstruos de/, 'a monstruos de', miss)
  sub.(d, 'name', /Manta de ostias/, 'Manta de hostias', miss)
  sub.(d, 'name', /Moco Rebenido/, 'Moco Revenido', miss)
end
db('Items') do |d|
  strip_all.(d)
  fix.(d[3], 'name', 'Super Poción', 'Superpoción')
  fix.(d[5], 'name', 'Super Éter', 'Superéter')
  fix.(d[17], 'description', 'Aumenta el HP máximo en 50', 'Aumenta los PV máximos en 50')
  fix.(d[18], 'description', 'Incrementa el SP máximo en 50', 'Aumenta los PM máximos en 50')
  fix.(d[23], 'name', 'LLave de una puerta', 'Llave de una puerta')
  fix.(d[24], 'name', 'LLave de...', 'Llave de...')
  fix.(d[24], 'description', 'Ítem de evento', 'Objeto de evento')
end
db('Weapons') do |d|
  strip_all.(d)
  sub.(d, 'description', /Hacha fabricado/, 'Hacha fabricada', miss)
  sub.(d, 'description', /El hacha más poderoso/, 'El hacha más poderosa', miss)
  sub.(d, 'description', /Buen arma/, 'Buena arma', miss)
  sub.(d, 'description', /Uno de los mejores y más poderosos armas/, 'Una de las mejores y más poderosas armas', miss)
  sub.(d, 'description', /El mejor arma/, 'La mejor arma', miss)
  sub.(d, 'name', /Revolver/, 'Revólver', miss)
end
db('Armors') do |d|
  strip_all.(d)
  fix.(d[1], 'name', 'Escudo bronce', 'Escudo Bronce')
  fix.(d[1], 'description', 'Da Speed', 'Escudo fabricado en bronce')
  fix.(d[4], 'name', 'Escud Caos', 'Escudo Caos')
  fix.(d[12], 'name', 'Sombrero Seinto', 'Sombrero Santo')
  fix.(d[24], 'name', 'Túnica Seinto', 'Túnica Santa')
  fix.(d[15], 'description', 'Armadurada fabricada con el mejor acero', 'Armadura fabricada con el mejor acero')
  fix.(d[27], 'description', 'Aumenta en gran modo la agilidad', 'Aumenta en gran medida la agilidad')
end
db('Enemies') do |d|
  strip_all.(d)
  { 6 => ['Bicha Agua', 'Bicha de Agua'], 13 => ['Bicha tierra', 'Bicha de Tierra'], 26 => ['Bicha fuego', 'Bicha de Fuego'],
    30 => ['Bicha del speed', 'Bicha del Speed'], 7 => ['Mimo2', 'Mimo Mayor'], 14 => ['Mimo3', 'Mimo Supremo'],
    10 => %w[Arbol Árbol], 11 => %w[Livelula Libélula], 19 => %w[Skeleton Esqueleto], 33 => %w[Gargola Gárgola],
    34 => %w[Zombie Zombi], 35 => ['Super ZP', 'Súper ZP'], 36 => %w[goblin Goblin],
    37 => ['perro tricabazo', 'Perro Tricabazo'], 38 => %w[Dragon Dragón] }.each { |id, (a, b)| fix.(d[id], 'name', a, b) }
end
db('States') { |d| strip_all.(d) }
db('Troops') { |d| sub.(d, 'name', /aletorio/, 'aleatorio', miss) }
db('Tilesets') { |d| sub.(d, 'name', /Sotano/, 'Sótano', miss) }
db('System') do |s|
  s['words'].each { |k, v| s['words'][k] = v.strip if v.is_a?(String) }
  raise 'words.weapon' unless s['words']['weapon'] == 'Armas'
  s['words']['weapon'] = 'Arma'
  s['elements'].map!(&:strip)
  s['switches'][21] = 'Decisión fin del mundo'
end
db('MapInfos') do |infos|
  infos.each_value { |i| i['name'] = i['name'].strip }
  { 1 => %w[Rio Río], 4 => %w[Rio Río], 62 => %w[Rio Río], 7 => %w[Reunion Reunión], 14 => ['viaje a XON', 'Viaje a Xon'],
    15 => %w[Cienaga Ciénaga], 19 => ['Cueva bicha fuego P3', 'Cueva bicha fuego P3b'],
    35 => ['Cueva bicha agua final', 'Cueva bicha tierra final'], 29 => ['Entrada Bicha tierra', 'Entrada bicha tierra'],
    38 => ['Torre de speed', 'Torre del Speed'], 59 => ['Torre de speed', 'Torre del Speed'] }.each { |id, (a, b)| fix.(infos[id], 'name', a, b) }
end

stats.sort.each { |k, v| puts "#{k}: #{v}" }
puts miss
