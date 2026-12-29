#!/usr/bin/env ruby
# Fase 4: aplica a los diálogos las tablas «Dice / Debe decir» de docs/CORRECCIONES_TEXTOS.md (sección 2).
# Las filas con ❓ y las que no son una sustitución literal no se tocan: se listan al final.
require_relative '../migrations_lib'
include Mig

WIDTH = 30 # caracteres por línea del cuadro de mensaje (los originales llegan a 30)
doc = File.read(File.join(GameData::ROOT, 'docs', 'CORRECCIONES_TEXTOS.md'), encoding: 'UTF-8').lines
a = doc.index { |l| l.start_with?('## 2.') }
b = doc.index { |l| l.start_with?('## 3.') }

def map_ids_in(s)
  ids = s.scan(/Map(\d{3})/).flatten.map(&:to_i)
  s.scan(/Map(\d{3})\s*[–-]\s*Map(\d{3})/) { |x, y| ids.concat((x.to_i..y.to_i).to_a) }
  ids.uniq
end

def squeeze(s) = s.gsub(/\s+/, ' ').strip

rows = []
manual = []
section = []
doc[a...b].each do |line|
  if line.start_with?('### ')
    section = map_ids_in(line)
  elsif line.start_with?('| ') && line !~ /^\| (Evento|---)/ && line !~ /^\|---/
    cells = line.strip.sub(/\A\|/, '').sub(/\|\z/, '').split(' | ').map(&:strip)
    next if cells.size < 3
    where, dice, debe = cells[0], cells[1], cells[2..].join(' | ')
    maps = map_ids_in(where)
    maps = section if maps.empty?
    d = dice.scan(/`([^`]*)`/).flatten
    n = debe.scan(/`([^`]*)`/).flatten
    if debe.include?('❓') || debe =~ /se mantiene/
      manual << "#{where}: #{dice} -> #{debe}"
    elsif n.empty? && debe =~ /\Aañadir punto/
      d.each { |x| rows << [maps, where, x, "#{x}."] }
    elsif !d.empty? && d.size == n.size
      d.zip(n).each { |x, y| rows << [maps, where, x, y] }
    else
      manual << "#{where}: #{dice} -> #{debe}"
    end
  end
end

def layout(old_lines, flat)
  words = flat.split(' ')
  counts = old_lines.map { |l| l.split(' ').size }
  if counts.sum == words.size
    i = 0
    lines = counts.map { |c| words[i, c].join(' ').tap { i += c } }
    return [lines] if lines.all? { |l| l.size <= WIDTH + 1 }
  end
  lines = ['']
  words.each do |w|
    if lines.last.empty? then lines.last << w
    elsif lines.last.size + 1 + w.size <= WIDTH then lines.last << ' ' << w
    else lines << w.dup
    end
  end
  lines.each_slice(4).to_a
end

applied = Hash.new(0)
all = GameData.maps
changed = {}

rows.each_with_index do |(maps, where, dice, debe), ri|
  dice_s = squeeze(dice)
  debe_s = squeeze(debe)
  if dice_s.start_with?('…') && debe_s.start_with?('…') then dice_s = dice_s[1..].lstrip; debe_s = debe_s[1..].lstrip end
  if dice_s.end_with?('…') && debe_s.end_with?('…') && !dice_s.end_with?('……') then dice_s = dice_s[0..-2]; debe_s = debe_s[0..-2] end
  next if dice_s == debe_s
  evs = where.scan(/EV(\d{3})/).flatten.map(&:to_i)
  maps.each do |mid|
    m = all[mid] or next
    m['events'].each do |eid, ev|
      next if dice_s.size < 12 && !evs.empty? && !evs.include?(eid) && where !~ %r{[/(-]}
      ev['pages'].each do |pg|
        list = pg['list']
        i = 0
        while i < list.size
          c = list[i]
          if c['code'] == 101
            j = i
            j += 1 while list[j + 1] && list[j + 1]['code'] == 401
            old = list[i..j].map { |x| x['parameters'][0] }
            flat = squeeze(old.join(' '))
            if flat.include?(dice_s)
              msgs = layout(old, flat.sub(dice_s, debe_s))
              list[i..j] = msgs.flat_map { |ls| text(c['indent'], *ls) }
              applied[ri] += 1
              changed[mid] = true
              j = i + msgs.sum(&:size) - 1
            end
            i = j
          elsif c['code'] == 102 && dice_s.include?(' / ') && squeeze(c['parameters'][0].join(' / ')) == dice_s
            new = debe_s.split(' / ')
            if new.size == c['parameters'][0].size
              c['parameters'][0] = new
              list[(i + 1)..].each do |x|
                break if x['code'] == 404 && x['indent'] == c['indent']
                x['parameters'][1] = new[x['parameters'][0]] if x['code'] == 402 && x['indent'] == c['indent']
              end
              applied[ri] += 1
              changed[mid] = true
            end
          end
          i += 1
        end
      end
    end
  end
end

changed.each_key { |mid| GameData.save(GameData.map_name(mid), all[mid]) }
missed = rows.each_index.reject { |i| applied[i] > 0 || squeeze(rows[i][2]) == squeeze(rows[i][3]) }
puts "#{rows.size} sustituciones en la tabla, #{rows.size - missed.size} aplicadas (#{applied.values.sum} cuadros)"
puts "\nNO ENCONTRADAS (#{missed.size}):"
missed.each { |i| puts "  #{rows[i][1]} [#{rows[i][0].first(3).join(',')}]: #{rows[i][2]}" }
puts "\nA MANO (#{manual.size}):"
manual.each { |x| puts "  #{x}" }
