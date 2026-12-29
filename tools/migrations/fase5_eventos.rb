#!/usr/bin/env ruby
# Fase 5: estructura de eventos (docs/AUDITORIA.md, sección 4).
#  A. Marcas privadas de un evento (cofres, barriles, diálogos de una vez) -> interruptores locales.
#  B. Los «Borrar evento» que quedaban -> interruptor local.
#  C. Eventos idénticos repetidos -> eventos comunes.
require_relative '../migrations_lib'
include Mig

log = []
all = GameData.maps
LETTERS = %w[A B C D].freeze

# --- 0. Artefacto de la fase 4: las cuatro curanderas de Map037 dicen lo mismo --
m37 = all[37]
ref = page(m37, 9, 1)['list']
ref.each { |c| c['parameters'][0] = 'Recuperaste toda la vida.' if c['code'] == 101 && c['parameters'][0] == '…la vida.' }
[6, 7, 8].each do |eid|
  l = page(m37, eid, 1)['list']
  raise "Map037/EV#{eid}: estructura distinta" unless l.map { |c| [c['code'], c['indent']] } == ref.map { |c| [c['code'], c['indent']] }
  page(m37, eid, 1)['list'] = deep(ref)
end

# --- A. Marcas privadas ---------------------------------------------------------
use = Hash.new { |h, k| h[k] = Hash.new { |g, m| g[m] = { set: [], off: [], rd: [] } } }
def each_switch(ev)
  ev['pages'].each do |pg|
    c = pg['condition']
    yield :rd, c['switch1_id'] if c['switch1_valid']
    yield :rd, c['switch2_id'] if c['switch2_valid']
    pg['list'].each do |x|
      p = x['parameters']
      case x['code']
      when 111 then yield :rd, p[1] if p[0] == 0
      when 121 then yield((p[2] == 0 ? :set : :off), p[0]) if p[0] == p[1]
      end
    end
  end
end
all.each { |mid, m| m['events'].each { |eid, ev| each_switch(ev) { |kind, s| use[s][mid][kind] << eid } } }

# Interruptores que algún mapa lee sin activarlos: son de historia (un mapa depende de otro).
# Solo se convierten las marcas que, mirado el evento, no tienen que ver con esa historia.
story = use.select { |_s, maps| maps.any? { |_m, h| h[:set].empty? && !h[:rd].empty? } }.keys
WHITELIST = [
  [5, 7, 4],   # barril de la Ciudad; el 4 lo lee la torre (Map040), dos mundos después
  [33, 6, 22], # cofre de la cueva de tierra que usaba «Decisión salvar el mundo»
  [34, 51, 16] # cofre trampa de la cueva de tierra; el 16 lo leen la habitación del rey y la torre
].freeze

private_flags = []
use.each do |s, maps|
  maps.each do |mid, h|
    next unless h[:set].uniq.size == 1 && h[:off].empty? && h[:rd].uniq == h[:set].uniq
    eid = h[:set].first
    next if story.include?(s) && !WHITELIST.include?([mid, eid, s])
    private_flags << [mid, eid, s]
  end
end

private_flags.group_by { |mid, eid, _| [mid, eid] }.each do |(mid, eid), flags|
  ev = event(all[mid], eid)
  used = ev['pages'].flat_map do |pg|
    a = pg['condition']['self_switch_valid'] ? [pg['condition']['self_switch_ch']] : []
    a + pg['list'].select { |c| c['code'] == 123 }.map { |c| c['parameters'][0] } +
      pg['list'].select { |c| c['code'] == 111 && c['parameters'][0] == 2 }.map { |c| c['parameters'][1] }
  end
  free = LETTERS - used
  flags.each do |_, _, s|
    ch = free.shift or raise format('Map%03d/EV%03d: sin letras libres', mid, eid)
    ev['pages'].each do |pg|
      c = pg['condition']
      [1, 2].each do |n|
        next unless c["switch#{n}_valid"] && c["switch#{n}_id"] == s
        raise format('Map%03d/EV%03d: la página ya tiene condición de interruptor local', mid, eid) if c['self_switch_valid']
        c.merge!("switch#{n}_valid" => false, "switch#{n}_id" => 1, 'self_switch_valid' => true, 'self_switch_ch' => ch)
      end
      pg['list'].each do |x|
        p = x['parameters']
        if x['code'] == 121 && p[0] == s && p[1] == s
          x['code'] = 123
          x['parameters'] = [ch, p[2]]
        elsif x['code'] == 111 && p[0] == 0 && p[1] == s
          x['parameters'] = [2, ch, p[2]]
        end
      end
    end
    log << format('Map%03d/EV%03d: interruptor %d -> local %s', mid, eid, s, ch)
  end
end

# --- B. «Borrar evento» restantes ------------------------------------------------
all.each do |mid, m|
  m['events'].each do |eid, ev|
    pages = ev['pages'].select { |pg| pg['list'].any? { |c| c['code'] == 116 } }
    next if pages.empty?
    used = ev['pages'].flat_map { |pg| (pg['condition']['self_switch_valid'] ? [pg['condition']['self_switch_ch']] : []) + pg['list'].select { |c| c['code'] == 123 }.map { |c| c['parameters'][0] } }
    ch = (LETTERS - used).first or raise 'sin letras'
    pages.each { |pg| pg['list'].each { |c| (c['code'] = 123; c['parameters'] = [ch, 0]) if c['code'] == 116 } }
    ev['pages'] << blank_page(pages.first, self_switch: ch)
    log << format('Map%03d/EV%03d: «Borrar evento» -> local %s', mid, eid, ch)
  end
end

# --- C. Eventos comunes ----------------------------------------------------------
common = GameData.load('CommonEvents')
key = ->(list) { Marshal.dump(list.map { |c| [c['code'], c['indent'], c['parameters']] }) }
groups = Hash.new { |h, k| h[k] = [] }
all.each { |mid, m| m['events'].each { |eid, ev| ev['pages'].each { |pg| groups[key.(pg['list'])] << [mid, eid, pg] if pg['list'].size >= 4 } } }
NAMES = { 'Bebiste del agua sagrada.' => 'Agua sagrada', '¿Quieres guardar?' => 'Cristal de guardado',
          'Inserten 500 gil y les curaré.' => 'Curar por 500', '¿Quieres pasar un buen rato a' => 'Curar por 500 (playa)',
          '¡Hijo de puta, me has' => 'Monja dormida' }.freeze
groups.each_value do |g|
  first = g.first[2]['list'].find { |c| c['code'] == 101 }
  name = first && NAMES[first['parameters'][0].strip]
  next unless name && g.size >= 3
  id = common.size
  common << { '__class' => 'RPG::CommonEvent', 'name' => name, 'list' => deep(g.first[2]['list']), 'trigger' => 0, 'switch_id' => 1, 'id' => id }
  g.each { |_, _, pg| pg['list'] = [cmd(117, 0, id), cmd(0)] }
  log << "Evento común #{id} «#{name}»: #{g.size} eventos (#{g.map { |x| format('Map%03d', x[0]) }.uniq.join(', ')})"
end
GameData.save('CommonEvents', common)

all.each { |mid, m| GameData.save(GameData.map_name(mid), m) }
puts log
