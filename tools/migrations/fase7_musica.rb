#!/usr/bin/env ruby
# Fase 7: la música de Golden Sun y Final Fantasy sale del juego.
# Sustitución PROVISIONAL por pistas del RTP que ya estaban en el proyecto, elegidas
# por ambiente. Para cambiar una, basta con editar el mapa o esta tabla y repetirla.
require_relative '../migrations_lib'
include Mig

SWAP = {
  'DR_GS2_TropicalParadise'    => '019-Field02',    # Río, Hacia la playa
  'GS2-SuperLuckyDice'         => '046-Positive04', # Casino
  'GoldenSun2_AquaRock'        => '037-Dungeon03',  # Cueva de Agua
  'GoldenSun2_Caves'           => '035-Dungeon01',  # Cueva de Tierra
  'GoldenSun2_MarsLighthouse'  => '040-Dungeon06',  # Cueva de Fuego
  'GoldenSun_TroubleEncounter' => '054-Negative03', # Choza, tormenta, Ciudad, Zona Misteriosa, bichas especiales
  'Golden_Sun_McCoys_Palace_2' => '031-Castle01',   # Fuerte interior, habitación del rey
  'golden_sun_overworld'       => '020-Field03',    # Viaje a Xon, Ciénaga, Fuerte exterior
  'gs_Tolbi'                   => '024-Town02',     # Cobos, Alberca, Casa playera
  'FF III - Victory'           => '001-Victory01'   # jingle de victoria
}.freeze

n = Hash.new(0)
swap = lambda do |audio|
  next unless audio.is_a?(Hash) && SWAP.key?(audio['name'])
  n[audio['name']] += 1
  audio['name'] = SWAP[audio['name']]
end
maps do |_, m|
  swap.(m['bgm'])
  m['events'].each_value { |ev| ev['pages'].each { |pg| pg['list'].each { |c| c['parameters'].each { |p| swap.(p) if p.is_a?(Hash) && p['__class'] == 'RPG::AudioFile' } } } }
end
sys = GameData.load('System')
sys.each_value { |v| swap.(v) if v.is_a?(Hash) && v['__class'] == 'RPG::AudioFile' }
GameData.save('System', sys)
n.sort.each { |k, v| puts "#{k} -> #{SWAP[k]} (#{v})" }
(SWAP.keys - n.keys).each { |k| puts "sin uso: #{k}" }
