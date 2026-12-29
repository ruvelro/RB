#!/usr/bin/env ruby
# Fase 5 (remate): la intro del río usaba el interruptor 2 y lo apagaba al salir
# para que lo reutilizase otro mapa. Pasa a interruptor local y el 2 queda libre.
require_relative '../migrations_lib'
include Mig

maps(1) do |_, m|
  ev = event(m, 1)
  raise 'Map001/EV001 no es lo esperado' unless ev['pages'][1]['condition']['switch1_id'] == 2
  ev['pages'][0]['list'].each { |c| (c['code'] = 123; c['parameters'] = ['A', 0]) if c['code'] == 121 && c['parameters'][0, 2] == [2, 2] }
  ev['pages'][1]['condition'].merge!('switch1_valid' => false, 'switch1_id' => 1, 'self_switch_valid' => true, 'self_switch_ch' => 'A')
  n = page(m, 2, 1)['list'].size
  page(m, 2, 1)['list'].reject! { |c| c['code'] == 121 && c['parameters'] == [2, 2, 1] }
  raise 'Map001/EV002 no apagaba el interruptor 2' unless page(m, 2, 1)['list'].size == n - 1
end
sys = GameData.load('System')
sys['switches'][2] = ''
GameData.save('System', sys)
