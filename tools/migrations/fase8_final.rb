#!/usr/bin/env ruby
# Fase 8: el juego acababa en la pantalla de Game Over tras el «Continuará».
# Ahora pasa a los créditos (la escena que ya existía en el menú de título).
# De paso, la Casa de Dios tiene música propia en vez de heredar la de la torre.
require_relative '../migrations_lib'
include Mig

maps(59) do |_, m|
  list = page(m, 3, 1)['list']
  i = list.rindex { |c| c['code'] == 353 } or raise 'Map059/EV003 ya no acaba en Game Over'
  raise 'el Game Over no es la última orden' unless list[i + 1..].all? { |c| c['code'] == 0 }
  list[i] = cmd(355, list[i]['indent'], '$scene = FFVII_Credits.new')
end

maps(60) do |_, m|
  raise 'Map060 ya tiene música' if m['autoplay_bgm']
  m['autoplay_bgm'] = true
  m['bgm'].merge!('name' => '034-Heaven01', 'volume' => 100, 'pitch' => 100)
end
maps(43) do |_, m|
  list = page(m, 2, 1)['list']
  raise 'Map043/EV002 no es la puerta a la Casa de Dios' unless list[0]['code'] == 201 && list[0]['parameters'][1] == 60
  list.unshift(cmd(246, 0, 1)) # apaga el sonido ambiente de la torre; vuelve solo al regresar
end
