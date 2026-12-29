#==============================================================================
# ■ Scene_Gameover
#------------------------------------------------------------------------------
# 　Esta clase muestra la pantalla de Fin del Juego 
#==============================================================================

class Scene_Gameover
  #--------------------------------------------------------------------------
  # - Proceso principal
  #--------------------------------------------------------------------------
  def main
    # Creacion de graficos de Fin del Juego
    @sprite = Sprite.new
    @sprite.bitmap = RPG::Cache.gameover($data_system.gameover_name)
    # Parar el BGM y el BGS
    $game_system.bgm_play(nil)
    $game_system.bgs_play(nil)
    # Reproducir ME de Fin del Juego
    $game_system.me_play($data_system.gameover_me)
    # Ejecutar Translacion
    Graphics.transition(120)
    # Loop principal
    loop do
      # Actualizar la pantalla de juego
      Graphics.update
      # Actualizar lo introducido
      Input.update
      # Renovacion del Frame
      update
      # Interrumpir loop si cambios de pantalla
      if $scene != self
        break
      end
    end
    # Preparar teanslacion
    Graphics.freeze
    # Lanzar graficos de Fin del Juego
    @sprite.bitmap.dispose
    @sprite.dispose
    # Ejecutar Translacion
    Graphics.transition(40)
    # Preparar Translacion
    Graphics.freeze
    # Si pruebas batalla
    if $BTEST
      $scene = nil
    end
  end
  #--------------------------------------------------------------------------
  # - Renovacion del Frame
  #--------------------------------------------------------------------------
  def update
    # Cuando pulsas el boton C
    if Input.trigger?(Input::C)
      # Cambiar a pantalla de titulo
      $scene = Scene_Title.new
    end
  end
end
