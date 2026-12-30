#!/usr/bin/env ruby
# Fase 9: Felix, Gema y Aeris existían en la base de datos y no salían en el juego, y
# 27 objetos no se podían conseguir de ninguna forma.
#
# - Casa playera (Map039): los tres esperan allí. Se unen si hay hueco o sustituyen a un
#   compañero, que se queda en la casa y se puede volver a recoger. Isaac no se cambia.
# - Tiendas: lo que faltaba se vende donde toca por nivel.
# - Los diez «Objeto de evento» sin uso se borran.
#
# Los diálogos de este fichero son NUEVOS (no estaban en el juego de 2007).
require_relative '../migrations_lib'
include Mig

HOUSE = 39
# actor => [evento, x, y, espera en la casa desde el principio, saludo]
CAST = {
  6 => [8,  4, 5, true,  ['Felix: Llevo desde 2007', 'esperando a que alguien entre', 'por esa puerta.']],
  7 => [9,  6, 5, true,  ['Gema: Curo, revivo y no hago', 'preguntas. ¿Hay sitio?']],
  8 => [10, 8, 5, true,  ['Aeris: Sé fuego, hielo y', 'trueno. Y aquí, criando polvo.']],
  2 => [11, 17, 5, false, ['Nadia: ¿Ya me echas de menos?']],
  3 => [12, 19, 5, false, ['Garet: Di que sí, que aquí', 'me aburro.']],
  5 => [13, 21, 5, false, ['Ritz: NO TE HE DADO A ELEGIR.', 'Llévame.']]
}.freeze
actors = GameData.load('Actors')
name = ->(id) { actors[id]['name'] }

def script(indent, *lines) = lines.each_with_index.map { |l, i| cmd(i.zero? ? 355 : 655, indent, l) }

# El interruptor local A marca «no está donde empezó»: los tres nuevos se ven con A apagado
# y los tres de siempre con A encendido.
waiting = ->(id, on) { "$game_self_switches[[#{HOUSE}, #{CAST[id][0]}, 'A']] = #{CAST[id][3] ? !on : on}" }
join = lambda do |indent, id|
  script(indent, "a = $game_actors[#{id}]", "a.level = [a.level, $game_actors[1].level].max", 'a.recover_all',
         waiting.(id, false), '$game_map.need_refresh = true') + [cmd(129, indent, id, 0, 0)]
end

maps(HOUSE) do |_, m|
  raise 'la Casa playera ya tiene estos eventos' if m['events'].keys.max >= 8
  template = m['events'][4]
  CAST.each do |id, (eid, x, y, starts_here, hello)|
    raise "casilla ocupada #{x},#{y}" if m['events'].values.any? { |e| e['x'] == x && e['y'] == y }
    list = text(0, *hello)
    list << cmd(111, 0, 12, '$game_party.actors.size < 4')
    list << cmd(102, 1, ['Únete al grupo', 'Ahora no'], 2)
    list << cmd(402, 1, 0, 'Únete al grupo')
    list.concat(join.(2, id))
    list.concat(text(2, "#{name.(id)} se unió al equipo."))
    list << cmd(0, 2) << cmd(402, 1, 1, 'Ahora no') << cmd(0, 2) << cmd(404, 1) << cmd(0, 1)
    list << cmd(411, 0)
    list.concat(text(1, 'El grupo está completo.', "¿A quién sustituye #{name.(id)}?"))
    (CAST.keys - [id]).each do |other|
      list << cmd(111, 1, 4, other, 0)
      list.concat(text(2, "¿#{name.(other)} se queda en la casa?"))
      list << cmd(102, 2, ['Sí', 'No'], 2)
      list << cmd(402, 2, 0, 'Sí')
      list << cmd(129, 3, other, 1, 0)
      list.concat(script(3, waiting.(other, true), 'true'))
      list.concat(join.(3, id))
      list.concat(text(3, "#{name.(id)} se unió al equipo.", "#{name.(other)} se queda en la casa."))
      list << cmd(115, 3) << cmd(0, 3)
      list << cmd(402, 2, 1, 'No') << cmd(0, 3) << cmd(404, 2) << cmd(0, 2)
      list << cmd(412, 1)
    end
    list.concat(text(1, "#{name.(id)}: Pues aquí me quedo."))
    list << cmd(0, 1) << cmd(412, 0) << cmd(0, 0)
    list.each { |c| c['parameters'].each { |p| raise "línea larga: #{p}" if [101, 401].include?(c['code']) && p.size > 30 } }

    npc = deep(template['pages'][0])
    npc['list'] = list
    npc['trigger'] = 0
    npc['direction_fix'] = false
    npc['graphic'].merge!('character_name' => actors[id]['character_name'], 'character_hue' => actors[id]['character_hue'],
                          'direction' => 2, 'pattern' => 0, 'tile_id' => 0, 'opacity' => 255)
    hidden = blank_page(npc)
    pages = starts_here ? [npc, hidden] : [hidden, npc]
    pages[1]['condition'].merge!('self_switch_valid' => true, 'self_switch_ch' => 'A')
    m['events'][eid] = { '__class' => 'RPG::Event', 'id' => eid, 'name' => name.(id), 'x' => x, 'y' => y, 'pages' => pages }
  end

  # La tienda de la casa vende ya el arma de acero del pistolero y el mejor éter.
  shop = page(m, 2, 2)['list']
  add = lambda do |after, kind, id|
    i = shop.index { |c| c['code'] == 605 && c['parameters'] == after } or raise "no encuentro #{after}"
    shop.insert(i + 1, cmd(605, shop[i]['indent'], kind, id))
  end
  add.([1, 19], 1, 23) # Escopeta, tras el Arco Acero
  add.([0, 5], 0, 6)   # Mega Éter, tras el Superéter
end

# Sombrero Tela: en la tienda que ya vende la Túnica Tela.
maps(32) do |_, m|
  shop = page(m, 4, 1)['list']
  i = shop.rindex { |c| [302, 605].include?(c['code']) } or raise 'Map032/EV004 no es una tienda'
  raise 'no vende la Túnica Tela' unless shop[i]['parameters'] == [2, 22]
  shop.insert(i + 1, cmd(605, shop[i]['indent'], 2, 10))
end

# El equipo del Caos: lo vende un mercader en la Casa de Dios (evento que estaba vacío).
maps(60) do |_, m|
  pg = page(m, 6, 1)
  raise 'Map060/EV006 ya hace algo' unless pg['list'].size == 1
  goods = [4, 8, 12, 16, 20, 24, 28, 32].map { |i| [1, i] } + [4, 8, 12, 16, 20, 24].map { |i| [2, i] }
  pg['list'] = text(0, 'Material del Caos. Lo mejor', 'que hay, y se paga.') +
               goods.each_with_index.map { |g, i| cmd(i.zero? ? 302 : 605, 0, *g) } + [cmd(0)]
end

# Objetos de evento que ningún evento da ni comprueba.
items = GameData.load('Items')
(23..32).each do |i|
  raise "#{items[i]['name']} no es un objeto de evento" unless items[i]['description'] == 'Objeto de evento'
  items[i].merge!('name' => '', 'description' => '', 'icon_name' => '')
end
GameData.save('Items', items)
