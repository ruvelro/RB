#==============================================================================
# ■ Game_System
#------------------------------------------------------------------------------
# 　Esta clase trata de los datos del sistema. Cosas como BGM, SE etc...
# Esta clase se llama $game_system.
#==============================================================================

class Game_System
  #--------------------------------------------------------------------------
  # - Creamps las Variables...
  #--------------------------------------------------------------------------
  attr_reader   :map_interpreter          # Interprete de eventos del mapa
  attr_reader   :battle_interpreter       # Interprete de eventos de batalla
  attr_accessor :timer                    # Temporizador
  attr_accessor :timer_working            # Flag en el proceso del Temporizador
  attr_accessor :save_disabled            # Prohibicion de Guardar
  attr_accessor :menu_disabled            # Prohibicion de Menu
  attr_accessor :encounter_disabled       # Prohibicion de Encuentros
  attr_accessor :message_position         # Posicion donde mostrar el mensaje
  attr_accessor :message_frame            # Opciones de texto del marco
  attr_accessor :save_count               # Nº de Veces Guardadas
  attr_accessor :magic_number             # Nº de Magia
  #--------------------------------------------------------------------------
  # - Inicio de Objetos...
  #--------------------------------------------------------------------------
  def initialize
    @map_interpreter = Interpreter.new(0, true)
    @battle_interpreter = Interpreter.new(0, false)
    @timer = 0
    @timer_working = false
    @save_disabled = false
    @menu_disabled = false
    @encounter_disabled = false
    @message_position = 2
    @message_frame = 0
    @save_count = 0
    @magic_number = 0
  end
  #--------------------------------------------------------------------------
  # - Uso del BGM
  #     bgm : Reproducir BGM
  #--------------------------------------------------------------------------
  def bgm_play(bgm)
    @playing_bgm = bgm
    if bgm != nil and bgm.name != ""
      Audio.bgm_play("Audio/BGM/" + bgm.name, bgm.volume, bgm.pitch)
    else
      Audio.bgm_stop
    end
    Graphics.frame_reset
  end
  #--------------------------------------------------------------------------
  # - Parar el BGM
  #--------------------------------------------------------------------------
  def bgm_stop
    Audio.bgm_stop
  end
  #--------------------------------------------------------------------------
  # - Fundir BGM
  #     time : Tiempo de fundido
  #--------------------------------------------------------------------------
  def bgm_fade(time)
    @playing_bgm = nil
    Audio.bgm_fade(time * 1000)
  end
  #--------------------------------------------------------------------------
  # - Memorizar BGM
  #--------------------------------------------------------------------------
  def bgm_memorize
    @memorized_bgm = @playing_bgm
  end
  #--------------------------------------------------------------------------
  # - Reproducir BGM Memorizado
  #--------------------------------------------------------------------------
  def bgm_restore
    bgm_play(@memorized_bgm)
  end
  #--------------------------------------------------------------------------
  # - Uso del BGS
  #     bgs : Repoducir BGS
  #--------------------------------------------------------------------------
  def bgs_play(bgs)
    @playing_bgs = bgs
    if bgs != nil and bgs.name != ""
      Audio.bgs_play("Audio/BGS/" + bgs.name, bgs.volume, bgs.pitch)
    else
      Audio.bgs_stop
    end
    Graphics.frame_reset
  end
  #--------------------------------------------------------------------------
  # - Fundir BGS
  #     time : Tiempo de fundido
  #--------------------------------------------------------------------------
  def bgs_fade(time)
    @playing_bgs = nil
    Audio.bgs_fade(time * 1000)
  end
  #--------------------------------------------------------------------------
  # - Memorizar BGS
  #--------------------------------------------------------------------------
  def bgs_memorize
    @memorized_bgs = @playing_bgs
  end
  #--------------------------------------------------------------------------
  # - Reproducir BGS Memorizado
  #--------------------------------------------------------------------------
  def bgs_restore
    bgs_play(@memorized_bgs)
  end
  #--------------------------------------------------------------------------
  # - Uso de ME
  #     me : Reproducir ME
  #--------------------------------------------------------------------------
  def me_play(me)
    if me != nil and me.name != ""
      Audio.me_play("Audio/ME/" + me.name, me.volume, me.pitch)
    else
      Audio.me_stop
    end
    Graphics.frame_reset
  end
  #--------------------------------------------------------------------------
  # - Uso de SE
  #     se : Reproducir SE
  #--------------------------------------------------------------------------
  def se_play(se)
    if se != nil and se.name != ""
      Audio.se_play("Audio/SE/" + se.name, se.volume, se.pitch)
    end
  end
  #--------------------------------------------------------------------------
  # - Parar SE
  #--------------------------------------------------------------------------
  def se_stop
    Audio.se_stop
  end
  #--------------------------------------------------------------------------
  # - BGM en Reproduccion
  #--------------------------------------------------------------------------
  def playing_bgm
    return @playing_bgm
  end
  #--------------------------------------------------------------------------
  # - BGS en Reproduccion
  #--------------------------------------------------------------------------
  def playing_bgs
    return @playing_bgs
  end
  #--------------------------------------------------------------------------
  # - Nombre del Windowskin
  #--------------------------------------------------------------------------
  def windowskin_name
    if @windowskin_name == nil
      return $data_system.windowskin_name
    else
      return @windowskin_name
    end
  end
  #--------------------------------------------------------------------------
  # - Opciones de nombre de archivo Windowskin
  #     windowskin_name : Nuevo nombre de Windowskin
  #--------------------------------------------------------------------------
  def windowskin_name=(windowskin_name)
    @windowskin_name = windowskin_name
  end
  #--------------------------------------------------------------------------
  # - BGM de batalla
  #--------------------------------------------------------------------------
  def battle_bgm
    if @battle_bgm == nil
      return $data_system.battle_bgm
    else
      return @battle_bgm
    end
  end
  #--------------------------------------------------------------------------
  # - Opciones de BGM de batalla
  #     battle_bgm : Nuevo BGM de batalla
  #--------------------------------------------------------------------------
  def battle_bgm=(battle_bgm)
    @battle_bgm = battle_bgm
  end
  #--------------------------------------------------------------------------
  # - BGM de final de batalla
  #--------------------------------------------------------------------------
  def battle_end_me
    if @battle_end_me == nil
      return $data_system.battle_end_me
    else
      return @battle_end_me
    end
  end
  #--------------------------------------------------------------------------
  # - Opciones de BGM de final de batalla
  #     battle_end_me : Nuevo BGM de final de batalla
  #--------------------------------------------------------------------------
  def battle_end_me=(battle_end_me)
    @battle_end_me = battle_end_me
  end
  #--------------------------------------------------------------------------
  # - Renovacion de frame
  #--------------------------------------------------------------------------
  def update
    # Reduce el temporizador en 1
    if @timer_working and @timer > 0
      @timer -= 1
    end
  end
end
