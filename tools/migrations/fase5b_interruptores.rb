#!/usr/bin/env ruby
# Fase 5 (segunda parte): interruptores de historia.
#  - Cada uso sin relación de un mismo interruptor pasa a tener el suyo.
#  - Nombres que dicen lo que controlan.
#  - Fuera los nueve borrados en bloque, que existían para poder reutilizarlos.
require_relative '../migrations_lib'
include Mig

all = GameData.maps
sys = GameData.load('System')
log = []

# Interruptores nuevos: [id, nombre, mapas donde sustituye, interruptor antiguo]
SPLIT = [
  [51, 'Cobos: Tomoko reducida',        [3],          2],
  [52, 'Torre PB: speed en el aire',    [40],         2],
  [53, 'Benito Camela quemado',         [3, 8],       9],
  [54, 'Princesa devuelta al rey',      [16, 18],     10],
  [55, 'Bicha de Fuego derrotada',      [10, 27],     24]
].freeze

NAMES = {
  1 => 'Benito Camela en llamas', 2 => 'Río: intro vista', 4 => 'Torre P1: botón pulsado',
  5 => 'Final: escena 1', 40 => 'Final: escena 2', 9 => 'Reunión terminada', 10 => 'Chimenea lista',
  13 => 'Torre P2: manguera (soporte)', 16 => 'Torre P2: manguera (puerta)', 17 => 'Torre P2: transformado en bicha',
  15 => 'Yuffie se queda en palacio', 20 => 'Torre P4: corneja liberada',
  21 => 'Decisión: fin del mundo', 22 => 'Decisión: salvar el mundo', 23 => 'Princesa rescatada',
  24 => 'Bicha de Tierra derrotada', 50 => 'Correr'
}.freeze

def remap(ev, old, new)
  n = 0
  ev['pages'].each do |pg|
    c = pg['condition']
    [1, 2].each { |k| (c["switch#{k}_id"] = new; n += 1) if c["switch#{k}_valid"] && c["switch#{k}_id"] == old }
    pg['list'].each do |x|
      p = x['parameters']
      if x['code'] == 121 && p[0] == old && p[1] == old then p[0] = p[1] = new; n += 1
      elsif x['code'] == 111 && p[0] == 0 && p[1] == old then p[1] = new; n += 1
      end
    end
  end
  n
end

SPLIT.each do |id, name, maps, old|
  n = maps.sum { |mid| all[mid]['events'].values.sum { |ev| remap(ev, old, id) } }
  raise "interruptor #{id}: nada que cambiar" if n.zero?
  log << "#{old} -> #{id} «#{name}» en #{maps.map { |m| GameData.map_name(m) }.join(', ')} (#{n} usos)"
end

# Escrituras que nadie lee (restos de copiar y pegar).
DEAD = { 40 => { 5 => [3] }, 46 => { 8 => [20] }, 59 => { 3 => [6, 7, 8, 9, 10, 11, 12] } }.freeze
DEAD.each do |mid, evs|
  evs.each do |eid, ids|
    event(all[mid], eid)['pages'].each do |pg|
      before = pg['list'].size
      pg['list'].reject! { |x| x['code'] == 121 && x['parameters'][0] == x['parameters'][1] && ids.include?(x['parameters'][0]) }
      log << format('Map%03d/EV%03d: %d escrituras sin lector eliminadas', mid, eid, before - pg['list'].size) if before != pg['list'].size
    end
  end
end

# La princesa tenía una página que dependía del interruptor de un cofre de otra zona.
ev = event(all[18], 6)
raise 'Map018/EV006 no es lo esperado' unless ev['pages'].size == 2 && ev['pages'][1]['condition']['switch1_id'] == 16 && ev['pages'][1]['list'].size == 1
ev['pages'].pop
log << 'Map018/EV006: página huérfana eliminada'

# Borrados en bloque.
bulk = 0
all.each do |mid, m|
  m['events'].each do |eid, e|
    e['pages'].each do |pg|
      pg['list'].reject! do |x|
        next false unless x['code'] == 121 && x['parameters'][0] != x['parameters'][1]
        raise 'borrado en bloque que enciende' unless x['parameters'][2] == 1
        log << format('Map%03d/EV%03d: fuera el borrado %d..%d', mid, eid, x['parameters'][0], x['parameters'][1])
        bulk += 1
      end
    end
  end
end
raise "esperaba 9 borrados en bloque, hay #{bulk}" unless bulk == 9

# Nombres.
sw = sys['switches']
sw << '' while sw.size <= 55
(1..55).each { |i| sw[i] = '' }
NAMES.each { |i, n| sw[i] = n }
SPLIT.each { |id, name, _, _| sw[id] = name }

# Comprobación: todo interruptor que se usa tiene nombre, y todo el que se lee se activa en algún sitio.
used = Hash.new { |h, k| h[k] = { set: 0, rd: 0 } }
all.each_value do |m|
  m['events'].each_value do |e|
    e['pages'].each do |pg|
      c = pg['condition']
      [1, 2].each { |k| used[c["switch#{k}_id"]][:rd] += 1 if c["switch#{k}_valid"] }
      pg['list'].each do |x|
        p = x['parameters']
        used[p[1]][:rd] += 1 if x['code'] == 111 && p[0] == 0
        used[p[0]][:set] += 1 if x['code'] == 121
      end
    end
  end
end
used.sort.each do |i, u|
  raise "interruptor #{i} sin nombre" if sw[i].to_s.empty?
  raise "interruptor #{i} «#{sw[i]}» se lee y no se activa" if u[:set].zero?
  log << format('  %2d «%s»: %d escrituras, %d lecturas', i, sw[i], u[:set], u[:rd])
end

all.each { |mid, m| GameData.save(GameData.map_name(mid), m) }
GameData.save('System', sys)
puts log
