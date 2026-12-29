#!/usr/bin/env ruby
# Fase 7: ficheros con espacios o caracteres no ASCII en el nombre -> nombres portables.
# Renombra en disco (git mv) y actualiza las referencias en src/data.
require_relative '../migrations_lib'
include Mig

RENAME = {
  'Graphics/Gameovers'   => { 'Game over' => 'game_over' },
  'Graphics/Windowskins' => { 'windowskin verde 1' => 'windowskin_verde' },
  'Graphics/Characters'  => { 'Bicha de burns' => 'bicha_de_burns', 'disparos posición y salto' => 'disparos_posicion_y_salto',
                              'mascota xD' => 'mascota_xd', 'payaso fornikadorrr' => 'payaso_fornikadorrr' },
  'Graphics/Battlers'    => { 'BICHA DE BURNS 02' => 'bicha_de_burns_02', 'neng RPG maker' => 'neng_rpg_maker', 'super ZP' => 'super_zp' }
}.freeze
KEYS = { 'character_name' => 'Graphics/Characters', 'battler_name' => 'Graphics/Battlers',
         'gameover_name' => 'Graphics/Gameovers', 'windowskin_name' => 'Graphics/Windowskins' }.freeze

RENAME.each do |folder, names|
  names.each do |old, new|
    dir = File.join(GameData::ROOT, folder)
    next if Dir.children(dir, encoding: 'UTF-8').any? { |f| File.basename(f, '.*') == new } # ya renombrado
    file = Dir.children(dir, encoding: 'UTF-8').find { |f| File.basename(f, '.*').unicode_normalize(:nfc) == old } or raise "no existe #{folder}/#{old}"
    system('git', '-C', GameData::ROOT, 'mv', File.join(folder, file), File.join(folder, new + File.extname(file)), exception: true)
  end
end

count = Hash.new(0)
walk = lambda do |o|
  case o
  when Hash
    KEYS.each do |k, folder|
      v = o[k]
      (o[k] = RENAME[folder][v]; count[v] += 1) if v.is_a?(String) && RENAME[folder].key?(v)
    end
    if o['__class'] == 'RPG::MoveCommand' && o['code'] == 41 && RENAME['Graphics/Characters'].key?(o['parameters'][0])
      count[o['parameters'][0]] += 1
      o['parameters'][0] = RENAME['Graphics/Characters'][o['parameters'][0]]
    end
    if o['__class'] == 'RPG::EventCommand' && o['code'] == 322
      p = o['parameters']
      (count[p[1]] += 1; p[1] = RENAME['Graphics/Characters'][p[1]]) if RENAME['Graphics/Characters'].key?(p[1])
      (count[p[3]] += 1; p[3] = RENAME['Graphics/Battlers'][p[3]]) if RENAME['Graphics/Battlers'].key?(p[3])
    end
    if o['__class'] == 'RPG::EventCommand' && o['code'] == 131 && RENAME['Graphics/Windowskins'].key?(o['parameters'][0])
      o['parameters'][0] = RENAME['Graphics/Windowskins'][o['parameters'][0]]
    end
    o.each_value { |v| walk.(v) }
  when Array then o.each { |v| walk.(v) }
  end
end
Dir[File.join(GameData::SRC, 'data', '*.yaml')].sort.each do |f|
  name = File.basename(f, '.yaml')
  data = GameData.load(name)
  before = Marshal.dump(data)
  walk.(data)
  GameData.save(name, data) unless Marshal.dump(data) == before
end
RENAME.values.flat_map(&:keys).each { |old| puts "#{old}: #{count[old]} referencias" }
