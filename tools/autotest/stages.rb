C, B, R, D = Input::C, Input::B, Input::RIGHT, Input::DOWN
def stage?(n) STAGE == "all" || STAGE.split(",").include?(n) end
INFOS = load_data("Data/MapInfos.rxdata")
MAPS = INFOS.keys.sort
t0 = Time.now
%w[actors classes skills items weapons armors enemies troops states animations tilesets common_events system].each do |n|
  eval("$data_#{n} = load_data('Data/#{n.split('_').map { |w| w.capitalize }.join}.rxdata')")
end

if stage?("boot")
  AT.begin_test(:intro, 6000)
  $scene = Scene_First.new
  AT.run("arranque")
  AT.log("  mapa=#{$game_map.map_id} pos=#{$game_player.x},#{$game_player.y} grupo=#{$game_party.actors.map { |a| a.name }.join(',')} fps~#{(AT.frames / (Time.now - t0)).round}")
end

if stage?("maps")
  MAPS.each do |id|
    AT.new_game(id)
    AT.begin_test(:event, 2500)
    $scene = Scene_Map.new
    AT.run("mapa #{id} #{INFOS[id].name}")
    AT.log("  -> acaba en mapa #{$game_map.map_id}") if $game_map.map_id != id
  end
end

if stage?("events")
  EVDONE = {}
  (File.readlines("events.log") rescue []).each { |l| EVDONE[l.split("	")[0]] = true }
  MAPS.each do |id|
    map = load_data(sprintf("Data/Map%03d.rxdata", id))
    map.events.keys.sort.each do |eid|
      ev = map.events[eid]
      ev.pages.each_with_index do |pg, pi|
        next if pg.list.size <= 1
        next if pg.trigger >= 3 # autorun y paralelos ya se prueban al cargar el mapa
        kmax = pg.list.select { |c| c.code == 102 }.map { |c| c.parameters[0].size }.max || 1
        next if STAGE.split(',').include?('choices') && kmax < 2 # «events,choices»: solo las páginas con elecciones
        (0...[kmax, 4].min).each do |k|
          tname = "ev #{id}/#{eid}/p#{pi + 1} k#{k}"
          next if EVDONE[tname]
          File.open("events.log", "a") { |f| f.puts "#{tname}	EMPEZADO" }
          AT.new_game(id, ev.x, ev.y)
          # deja terminar los autorun del mapa antes de lanzar el evento
          AT.begin_test(:event, 1500)
          $scene = Scene_Map.new
          $scene.main while $scene && !AT.stopped rescue nil
          next AT.log("ev #{id}/#{eid}/p#{pi + 1} k#{k}\tno se pudo preparar (#{AT.why}, mapa #{$game_map.map_id})") if $game_map.map_id != id || AT.why != "ok"
          # el jugador se coloca al lado del evento, mirándolo (o encima si es de contacto y atravesable)
          spot = [[0, 1, 8], [-1, 0, 6], [1, 0, 4], [0, -1, 2]].find { |dx, dy, _| $game_map.valid?(ev.x + dx, ev.y + dy) && $game_map.passable?(ev.x + dx, ev.y + dy, 0) && !$game_map.events.values.any? { |e| e.x == ev.x + dx && e.y == ev.y + dy && !e.through && e.character_name != "" } }
          if spot && pg.trigger == 0
            $game_player.moveto(ev.x + spot[0], ev.y + spot[1])
            $game_player.instance_variable_set(:@direction, spot[2])
          else
            $game_player.moveto(ev.x, ev.y)
          end
          $game_system.map_interpreter.setup(pg.list, eid)
          AT.begin_test(:event, 3500, k)
          $scene = Scene_Map.new
          r = AT.run(tname)
          File.open("events.log", "a") { |f| f.puts "#{tname}	#{r}	frames=#{AT.frames}	#{AT.trace.uniq.join('>')}	mapa_final=#{$game_map.map_id}" }
        end
      end
    end
  end
  (1...$data_common_events.size).each do |cid|
    ce = $data_common_events[cid]
    next if ce.list.size <= 1
    kmax = ce.list.select { |c| c.code == 102 }.map { |c| c.parameters[0].size }.max || 1
    (0...kmax).each do |k|
      AT.new_game(3)
      $game_system.map_interpreter.setup(ce.list, 0)
      AT.begin_test(:event, 4000, k)
      $scene = Scene_Map.new
      AT.run("comun #{cid} #{ce.name} k#{k}")
    end
  end
end

if stage?("battles")
  (1...$data_troops.size).each do |tid|
    [[true, 0], [false, 1], [false, 3]].each do |god, bk|
      next if !god && tid % 4 != 1 && tid < 22 # variantes sin ventaja: una de cada cuatro y todos los jefes
      next if bk == 3 && tid != 1
      AT.new_game(3, nil, nil, god)
      unless god
        [1, 2, 3, 4].each { |i| $game_party.add_actor(i); $game_actors[i].level = 35; $game_actors[i].recover_all }
        (1..12).each { |i| $game_party.gain_item(i, 9) }
      end
      $game_temp.battle_troop_id = tid
      $game_temp.battle_can_escape = true
      $game_temp.battle_can_lose = true
      $game_temp.battleback_name = $game_map.battleback_name
      AT.begin_test(:battle, god ? 12000 : 30000, 0, bk)
      $scene = Scene_Battle.new
      r = AT.run("batalla #{tid} #{$data_troops[tid].name} #{god ? 'con ventaja' : 'nivel 35'} orden=#{bk}")
      AT.log("  vivos=#{$game_party.actors.map { |a| a.hp }.inspect} turnos=#{$game_temp.battle_turn} nivel=#{$game_actors[1].level} oro=#{$game_party.gold}")
    end
  end
  # huida
  AT.new_game(3); $game_temp.battle_troop_id = 1; $game_temp.battle_can_escape = true
  AT.begin_test(:battle, 6000, 0, 0, [nil] * 30 + [D, D, D, D, C] * 40)
  $scene = Scene_Battle.new
  AT.run("batalla 1 intentando huir")
end

if stage?("scenes")
  timed = lambda do |name, frames, script = nil, &setup|
    AT.new_game(3)
    setup.call
    AT.begin_test(:boot, frames, 0, 0, script)
    r = AT.run(name)
  end
  (0..7).each do |i|
    timed.call("menu anillo opcion #{i}", 420, [nil] * 12 + [B] + [nil] * 25 + [R, nil, nil, nil] * i + [nil] * 10 + [C] + [nil] * 20 + [C] + [nil] * 12 + [C] + [nil] * 12 + [B, nil, nil] * 6) { $scene = Scene_Map.new }
  end
  timed.call("objetos", 300) { $scene = Scene_Item.new }
  timed.call("habilidades", 300) { $scene = Scene_Skill.new(0) }
  timed.call("equipo", 300) { $scene = Scene_Equip.new(0) }
  timed.call("estado", 300) { $scene = Scene_Status.new(0) }
  timed.call("fin de partida", 200, [nil] * 10 + [D, nil, D, nil, C]) { $scene = Scene_End.new }
  timed.call("guardar", 200, [nil] * 10 + [C] + [nil] * 30) { $scene = Scene_Save.new }
  AT.log("  Save1.rxdata #{File.exist?('Save1.rxdata') ? File.size('Save1.rxdata') : 'NO EXISTE'}")
  timed.call("cargar", 300, [nil] * 10 + [C] + [nil] * 60) { $scene = Scene_Load.new }
  AT.log("  tras cargar: mapa=#{$game_map.map_id} grupo=#{$game_party.actors.size}")
  timed.call("titulo > continuar", 400, [nil] * 20 + [D, nil, C] + [nil] * 20 + [C] + [nil] * 40) { $scene = Scene_Title.new }
  timed.call("tienda", 700) { $game_temp.shop_goods = [[0, 1], [1, 1], [2, 1], [0, 9]]; $scene = Scene_Shop.new }
  timed.call("nombre", 500) { $game_temp.name_actor_id = 1; $game_temp.name_max_char = 8; $scene = Scene_Name.new }
  timed.call("blackjack", 1500) { $scene = Scene_Blackjack.new }
  timed.call("ruleta", 1500) { $scene = Scene_Roulette.new(500, "musica") }
  timed.call("creditos", 3000, [nil] * 2400 + [C]) { $scene = FFVII_Credits.new }
  timed.call("game over", 600) { $scene = Scene_Gameover.new }
  timed.call("depuracion", 200, [nil] * 10 + [B]) { $scene = Scene_Debug.new }
end

if stage?("snap")
  shots = [[39, 12, 9, "casa"], [60, 9, 6, "dios"], [1, 11, 13, "rio"], [5, 13, 12, "ciudad"]]
  shots.each do |id, x, y, n|
    AT.new_game(id, x, y)
    AT.begin_test(:boot, 40, 0, 0, [])
    $scene = Scene_Map.new
    class << Graphics; alias at2 update; def update; at2; $snap = snap_to_bitmap if AT.frames == 30; end; end unless Graphics.respond_to?(:at2)
    AT.run("captura #{n}")
    $snap.to_file("shot_#{n}.png") if $snap
    AT.log("  transitables fila 5: " + (0...$game_map.width).map { |xx| $game_map.passable?(xx, 5, 0) ? "." : "#" }.join) if id == 39
  end
  [["titulo", lambda { $scene = Scene_Title.new }], ["batalla", lambda { $game_temp.battle_troop_id = 9; $game_temp.battleback_name = "001-Grassland01"; $scene = Scene_Battle.new }]].each do |n, f|
    AT.new_game(3)
    f.call
    AT.begin_test(:boot, 120, 0, 0, [])
    class << Graphics; def update; at2; $snap = snap_to_bitmap if AT.frames == 100; end; end
    AT.run("captura #{n}")
    $snap.to_file("shot_#{n}.png") if $snap
  end
end

# Cambio de compañeros en la Casa playera: se comprueba el estado, no solo que no falle.
if stage?("swap")
  house = load_data("Data/Map039.rxdata")
  state = lambda { "grupo=#{$game_party.actors.map { |a| a.name }.join(',')} niveles=#{$game_party.actors.map { |a| a.level }.inspect} en_casa=#{house.events.values.select { |e| e.id >= 8 && $game_map.events[e.id].character_name != '' }.map { |e| e.name }.join(',')}" }
  talk = lambda do |eid, k, label|
    ev = house.events[eid]
    pg = ev.pages.find { |q| q.list.size > 1 }
    $game_player.moveto(ev.x, ev.y + 1)
    $game_system.map_interpreter.setup(pg.list, eid)
    AT.begin_test(:event, 1500, k)
    $scene = Scene_Map.new
    AT.run(label)
    AT.log("  #{state.call}")
  end
  AT.new_game(39, 12, 10, false)
  [2, 3, 5].each { |i| $game_party.add_actor(i) }
  $game_party.actors.each { |a| a.level = 40 }
  $game_map.refresh
  AT.log("  inicio: #{state.call}")
  talk.call(8, 0, "Felix sustituye al primero que se ofrece (Nadia)")
  talk.call(9, 1, "Gema: se dice que no a todos")
  talk.call(11, 0, "Nadia vuelve sustituyendo al primero que se ofrece")
  $game_party.remove_actor(5)
  talk.call(10, 0, "Aeris se une con un hueco libre")
  File.open("Save2.rxdata", "wb") do |f|
    [[], 0, $game_system, $game_switches, $game_variables, $game_self_switches, $game_screen, $game_actors, $game_party, $game_troop, $game_map, $game_player].each { |o| Marshal.dump(o, f) }
  end
  AT.log("  partida con el grupo cambiado guardada (#{File.size('Save2.rxdata')} bytes)")
end
# El desenlace es un evento en paralelo del mapa 59: se deja correr hasta que cambie la escena.
if stage?("ending")
  AT.new_game(59)
  AT.begin_test(:ending, 12000)
  $scene = Scene_Map.new
  AT.run("desenlace (mapa 59)")
  if $scene.nil? && AT.why.to_s.include?("FFVII_Credits")
    AT.begin_test(:boot, 500, 0, 0, [])
    class << Graphics; alias at3 update; def update; at3; $snap = snap_to_bitmap if AT.frames == 450; end; end
    $scene = FFVII_Credits.new
    AT.run("creditos tras el desenlace")
    $snap.to_file("shot_creditos.png") if $snap
  end
end
AT.log("  total #{(Time.now - t0).round} s")
