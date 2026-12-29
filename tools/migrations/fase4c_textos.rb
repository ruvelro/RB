#!/usr/bin/env ruby
# Fase 4 (tercera pasada): vocabulario partido entre dos líneas y copias de un
# mismo diálogo que solo se habían corregido en una de ellas.
require_relative '../migrations_lib'
include Mig

SUBS = [
  [/\b[Bb]icha de[l]? [Ss]peed\b/, 'Bicha del Speed'],
  [/\b[Tt]orre de[l]? [Ss]peed\b/, 'Torre del Speed'],
  [/No hay nada raro la bicha esta con una chica intentando\.\.\./, 'No hay nada raro: la bicha está con una chica intentando…'],
  [/Pos eso seria irreal\./, 'Pos eso sería irreal.']
].freeze

n = 0
maps do |_id, m|
  m['events'].each_value do |ev|
    ev['pages'].each do |pg|
      list = pg['list']
      i = 0
      while i < list.size
        if list[i]['code'] == 101
          j = i
          j += 1 while list[j + 1] && list[j + 1]['code'] == 401
          lines = list[i..j].map { |x| x['parameters'][0] }
          flat = lines.join(' ').split(' ').join(' ')
          new = SUBS.inject(flat) { |s, (re, to)| s.gsub(re, to) }
          if new != flat
            words = new.split(' ')
            counts = lines.map { |l| l.split(' ').size }
            raise "cambia el número de palabras: #{flat}" unless counts.sum == words.size
            k = 0
            list[i..j].each_with_index { |c, li| c['parameters'][0] = words[k, counts[li]].join(' '); k += counts[li] }
            n += 1
          end
          i = j
        end
        i += 1
      end
    end
  end
end
puts "#{n} cuadros"
