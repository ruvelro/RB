# Banco de pruebas automático: se inserta en lugar de Main solo en la copia de pruebas.
module AT
  LOG = File.open("autotest.log", "a")
  class << self
    attr_accessor :tick, :frames, :budget, :k, :bk, :downs, :script, :mode, :scene_age, :last_scene, :idle, :stopped, :why, :trace
    def log(s) LOG.puts(s); LOG.flush end
    # Hay una elección en pantalla y la ventana ya acepta teclas (ha terminado de aparecer).
    def choice?
      return false unless $game_temp && $game_temp.choice_max.to_i > 0 && $game_temp.message_window_showing
      w = $scene.instance_variable_get(:@message_window)
      w.nil? || (w.index >= 0 && !w.instance_variable_get(:@fade_in))
    end
    def keys
      return [] unless tick % 4 == 0
      if script
        return [] if script.empty?
        key = script.shift
        return key ? [key] : []
      end
      sc = $scene
      if (mode == :event || mode == :ending) && sc.is_a?(Scene_Map) && !$game_system.map_interpreter.running?
        w = sc.instance_variable_get(:@message_window)
        return [] unless w && w.instance_variable_get(:@contents_showing)
      end
      return [] if $game_temp && $game_temp.choice_max.to_i > 0 && $game_temp.message_window_showing && !choice?
      if choice?
        if downs < k then self.downs += 1; return [Input::DOWN] end
        self.downs = 0
        return [Input::C]
      end
      if sc.is_a?(Scene_Battle)
        w = sc.instance_variable_get(:@actor_command_window)
        if w && w.active && bk > 0
          if downs < bk then self.downs += 1; return [Input::DOWN] end
          self.downs = 0
          return [Input::C]
        end
        # en submenús de batalla sin nada que elegir, salir con B de vez en cuando
        return [Input::B] if bk > 0 && tick % 44 == 0
        return [Input::C]
      end
      return [Input::B] if !sc.is_a?(Scene_Map) && scene_age > 200
      [Input::C]
    end
    def frame
      self.frames += 1
      if $scene != last_scene
        (self.trace ||= []) << $scene.class.to_s
        self.last_scene = $scene; self.scene_age = 0
      else
        self.scene_age += 1
      end
      return if stopped
      if frames > budget then stop("TIEMPO") ; return end
      case mode
      when :event, :intro
        if mode == :event && [Scene_Title, Scene_Gameover, FFVII_Credits].any? { |c| $scene.is_a?(c) }
          stop("fin:#{$scene.class}"); return
        end
        if $scene.is_a?(Scene_Map) && !$game_system.map_interpreter.running? && !$game_temp.message_window_showing &&
           !$game_temp.player_transferring && !$game_temp.battle_calling && !$game_temp.shop_calling && !$game_temp.name_calling && !$game_temp.menu_calling && !$game_temp.save_calling
          self.idle += 1
          stop("ok") if idle > 12
        else
          self.idle = 0
        end
      when :ending
        stop("fin:#{$scene.class}") if [Scene_Title, Scene_Gameover, FFVII_Credits].any? { |c| $scene.is_a?(c) }
      when :battle
        stop("victoria/fin") if $scene.is_a?(Scene_Map)
        stop("derrota") if $scene.is_a?(Scene_Gameover)
      when :scene
        stop("ok") if script && script.empty? && scene_age > 30 && frames > 60 && @after_script_wait.to_i <= (@w = @w.to_i + 1)
      end
    end
    def stop(why) self.stopped = true; self.why = why; $scene = nil end
    def begin_test(mode, budget, k = 0, bk = 0, script = nil, wait = 0)
      self.tick = 0; self.frames = 0; self.budget = budget; self.k = k; self.bk = bk; self.downs = 0
      self.script = script; self.mode = mode; self.scene_age = 0; self.last_scene = nil; self.idle = 0
      self.stopped = false; self.why = nil; self.trace = []; @after_script_wait = wait; @w = 0
      Graphics.frame_rate = 120 rescue nil
    end
    def run(name)
      t0 = Time.now
      begin
        $scene.main while $scene && !stopped
        res = why || "escena nil"
      rescue SystemExit
        raise
      rescue Exception => e
        res = "ERROR #{e.class}: #{e.message.to_s[0, 300]} @ #{(e.backtrace || [])[0, 6].join(' < ')}"
        begin; Graphics.transition(0); rescue Exception; end
      end
      tr = trace.uniq.join(">")
      log("#{name}\t#{res}\tframes=#{frames}\t#{tr}")
      res
    end
    def new_game(map_id = nil, x = nil, y = nil, god = true)
      Audio.bgm_stop; Audio.bgs_stop; Audio.me_stop
      Graphics.frame_count = 0
      $game_temp = Game_Temp.new
      $game_system = Game_System.new
      $game_switches = Game_Switches.new
      $game_variables = Game_Variables.new
      $game_self_switches = Game_SelfSwitches.new
      $game_screen = Game_Screen.new
      $game_actors = Game_Actors.new
      $game_party = Game_Party.new
      $game_troop = Game_Troop.new
      $game_map = Game_Map.new
      $game_player = Game_Player.new
      $game_party.setup_starting_members
      if god
        [1, 2, 3, 4].each do |id|
          $game_party.add_actor(id)
          a = $game_actors[id]
          a.level = 60
          $game_party.gain_weapon(33, 1)
          a.equip(0, 33)
          a.recover_all
        end
        $game_party.gain_gold(99999)
        (1..34).each { |i| $game_party.gain_item(i, 5) if $data_items[i] && $data_items[i].name != "" }
      end
      $game_map.setup(map_id || $data_system.start_map_id)
      if x.nil?
        x, y = AT.spot($game_map)
      end
      $game_player.moveto(x || $data_system.start_x, y || $data_system.start_y)
      $game_player.refresh
      $game_map.autoplay
      $game_map.update
    end
    def spot(map)
      @arrivals ||= begin
        h = {}
        Dir["Data/Map[0-9][0-9][0-9].rxdata"].each do |f|
          m = load_data(f)
          m.events.each_value { |ev| ev.pages.each { |pg| pg.list.each { |c| h[c.parameters[1]] ||= [c.parameters[2], c.parameters[3]] if c.code == 201 && c.parameters[0] == 0 } } }
        end
        h
      end
      return @arrivals[map.map_id] if @arrivals[map.map_id]
      (0...map.height).each { |yy| (0...map.width).each { |xx| return [xx, yy] if map.passable?(xx, yy, 0) } }
      [0, 0]
    end
  end
end

module Graphics
  class << self
    alias at_update update
    def update
      at_update
      AT.frame
    end
  end
end
module Input
  class << self
    alias at_update update
    def update
      at_update
      AT.tick = AT.tick.to_i + 1
      @at_keys = AT.keys
    end
    def trigger?(k) (@at_keys || []).include?(k) end
    def repeat?(k) (@at_keys || []).include?(k) end
    def press?(k) false end
    def dir4() ks = @at_keys || []; ks.include?(Input::DOWN) ? 2 : ks.include?(Input::LEFT) ? 4 : ks.include?(Input::RIGHT) ? 6 : ks.include?(Input::UP) ? 8 : 0 end
    def dir8() dir4 end
  end
end
module Kernel
  def print(*a) AT.log("  [print] " + a.join.to_s[0, 300]) end
  def p(*a) AT.log("  [p] " + a.map { |x| x.inspect }.join(", ")[0, 300]) end
  def msgbox(*a) AT.log("  [msgbox] " + a.join.to_s[0, 300]) end
end

# Lo mismo que hace Main, que aquí no se ejecuta.
$defaultfonttype = $fontface = $fontname = Font.default_name =
  Font.exist?("DejaVu Sans Mono") ? "DejaVu Sans Mono" : "Lucida Console"
AT.log("  fuente: #{$fontface}")
$fontsize = 25
AT.begin_test(:boot, 1)
STAGE = (File.read("stage.txt").strip rescue "all")
AT.log("=== #{Time.now} etapa #{STAGE}")
begin
  eval(File.read("stages.rb"), TOPLEVEL_BINDING, "stages.rb")
rescue SystemExit
  raise
rescue Exception => e
  AT.log("FATAL #{e.class}: #{e.message} @ #{(e.backtrace || [])[0, 8].join(' < ')}")
end
AT.log("=== fin")
exit
