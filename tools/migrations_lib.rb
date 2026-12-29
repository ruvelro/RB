# Utilidades para los cambios en bloque sobre src/data (tools/migrations/*.rb).
require_relative 'gamedata'

module Mig
  module_function

  def cmd(code, indent = 0, *params) = { '__class' => 'RPG::EventCommand', 'parameters' => params, 'indent' => indent, 'code' => code }
  def deep(o) = Marshal.load(Marshal.dump(o))

  # Texto de mensaje partido en comandos 101 + 401.
  def text(indent, *lines) = lines.each_with_index.map { |l, i| cmd(i.zero? ? 101 : 401, indent, l) }

  # Página vacía, sin gráfico: lo que queda de un evento «ya hecho».
  def blank_page(template, self_switch: nil, switch: nil)
    pg = deep(template)
    pg['list'] = [cmd(0)]
    pg['trigger'] = 0
    pg['move_type'] = 0
    pg['through'] = false
    pg['move_route'] = { '__class' => 'RPG::MoveRoute', 'list' => [{ '__class' => 'RPG::MoveCommand', 'parameters' => [], 'code' => 0 }], 'skippable' => false, 'repeat' => true }
    pg['graphic'].merge!('character_name' => '', 'tile_id' => 0, 'character_hue' => 0, 'opacity' => 255)
    c = pg['condition']
    c.merge!('switch1_valid' => false, 'switch2_valid' => false, 'variable_valid' => false, 'self_switch_valid' => false)
    c.merge!('self_switch_valid' => true, 'self_switch_ch' => self_switch) if self_switch
    c.merge!('switch1_valid' => true, 'switch1_id' => switch) if switch
    pg
  end

  # Abre cada mapa pedido, lo cede y lo guarda si ha cambiado.
  def maps(*ids)
    ids = GameData.map_ids if ids.empty?
    ids.each do |id|
      name = GameData.map_name(id)
      m = GameData.load(name)
      before = Marshal.dump(m)
      yield id, m
      GameData.save(name, m) unless Marshal.dump(m) == before
    end
  end

  def event(map, id) = map['events'].fetch(id)
  def page(map, id, n) = event(map, id)['pages'].fetch(n - 1)

  # Sustituye el único comando con ese código en la lista.
  def replace_code(list, code, *new_cmds)
    idx = list.each_index.select { |i| list[i]['code'] == code }
    raise "esperaba un comando #{code}, hay #{idx.size}" unless idx.size == 1
    ind = list[idx[0]]['indent']
    list[idx[0], 1] = new_cmds.map { |c| c.merge('indent' => ind) }
  end

  # Inserta comandos antes del primer comando con ese código (con su misma sangría).
  def insert_before(list, code, *new_cmds)
    i = list.index { |c| c['code'] == code } or raise "no hay comando #{code}"
    list.insert(i, *new_cmds.map { |c| c.merge('indent' => list[i]['indent']) })
  end

  SELF_ON = ->(ch = 'A') { cmd(123, 0, ch, 0) }
end
