#!/usr/bin/env ruby
# Fase 6: base de datos (docs/AUDITORIA.md, sección 5).
# Solo lo que era claramente un error o un resto de depuración. Los cambios de
# equilibrio están sin probar en partida: ver docs/CAMBIOS.md.
require_relative '../migrations_lib'
include Mig

def db(name)
  data = GameData.load(name)
  yield data
  GameData.save(name, data)
end
def expect(obj, field, old)
  raise "#{obj['name']}.#{field}: esperaba #{old.inspect}, hay #{obj[field].inspect}" unless obj[field] == old
end

# --- Equipo de depuración: armaduras 33-35 «Speed» (999 en todo, no se consiguen) ----
db('Armors') do |d|
  [33, 34, 35].each do |id|
    a = d[id]
    expect(a, 'name', 'Speed')
    a.merge!('name' => '', 'description' => '', 'icon_name' => '', 'price' => 0, 'pdef' => 0, 'mdef' => 0, 'eva' => 0,
             'str_plus' => 0, 'dex_plus' => 0, 'agi_plus' => 0, 'int_plus' => 0)
  end
  # Los escudos: el de bronce (53/47, copiado del Yelmo Bronce) era mejor que el Caos (42/39),
  # así que comprar uno mejor bajaba la defensa. Se deja el de bronce, que es el que llevan
  # puesto los personajes al empezar, y los otros tres siguen la escala de los yelmos.
  expect(d[1], 'pdef', 53)
  { 2 => [66, 58], 3 => [82, 73], 4 => [103, 91] }.each do |id, (pdef, mdef)|
    raise "escudo #{id}" unless d[id]['kind'] == 0
    d[id]['pdef'] = pdef
    d[id]['mdef'] = mdef
  end
end
db('Classes') { |d| d.compact.each { |c| c['armor_set'] -= [33, 34, 35] } }

db('Weapons') do |d|
  expect(d[33], 'description', 'Espada para probar el juego')
  d[33]['name'] = 'Espada Speed' # así la llama el cofre que la da
  d[33]['description'] = 'Con ella el juego deja de ser un reto'
end

# --- Descripciones que no decían lo que hace el objeto --------------------------------
db('Items') do |d|
  expect(d[7], 'recover_hp', 1000)
  d[7]['description'] = 'Recupera 1000 PV y 1000 PM'
  expect(d[10], 'recover_hp', 500)
  d[10]['description'] = 'Revive a un aliado caído con 500 PV'
  expect(d[9], 'recover_hp', 200)
  d[9]['description'] = 'Revive a un aliado caído con 200 PV'
end
db('Skills') do |d|
  expect(d[3], 'power', -300)
  d[3]['description'] = 'Recupera PV a todo el grupo'
end

# --- Enemigos --------------------------------------------------------------------------
db('Enemies') do |d|
  # Los enemigos comunes de la Cueva de Fuego daban lo mismo que un jefe (1000 / 2000 cada uno).
  # Quedan en proporción a los de la Cueva de Tierra según su vida.
  { 36 => [250, 350], 37 => [250, 350], 38 => [500, 700] }.each do |id, (exp, gold)|
    expect(d[id], 'exp', 1000)
    d[id]['exp'] = exp
    d[id]['gold'] = gold
  end
  # Las tres bichas especiales solo sabían atacar.
  action = lambda do |skill, rating|
    { '__class' => 'RPG::Enemy::Action', 'basic' => 0, 'condition_hp' => 100, 'rating' => rating, 'condition_turn_b' => 1,
      'kind' => 1, 'condition_switch_id' => 0, 'condition_turn_a' => 0, 'skill_id' => skill, 'condition_level' => 1 }
  end
  { 27 => [[29, 4], [30, 3]],        # Sombra: Oscuridad +, Oscuridad ++
    28 => [[46, 4], [48, 3]],        # Burns: Debilidad ++, Maldición ++
    29 => [[39, 3], [58, 4]] }.each do |id, skills| # Neng: Confusión, Patada en el culo
    raise "#{d[id]['name']} ya tiene habilidades" unless d[id]['actions'].size == 1
    skills.each { |s, r| d[id]['actions'] << action.(s, r) }
  end
end
