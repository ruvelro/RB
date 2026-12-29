#==============================================================================
# ■ Arrow_Actor
#------------------------------------------------------------------------------
# 　Es el cursor de eleccion del Personaje. Heredada de Arrow_Base
#==============================================================================

class Arrow_Actor < Arrow_Base
  #--------------------------------------------------------------------------
  # - Uso del Personaje que el cursor ha señalado
  #--------------------------------------------------------------------------
  def actor
    return $game_party.actors[@index]
  end
  #--------------------------------------------------------------------------
  # - Renovacion del Frame
  #--------------------------------------------------------------------------
  def update
    super
    # Cursor derecho
    if Input.repeat?(Input::RIGHT)
      $game_system.se_play($data_system.cursor_se)
      @index += 1
      @index %= $game_party.actors.size
    end
    # Cursor izquierdo
    if Input.repeat?(Input::LEFT)
      $game_system.se_play($data_system.cursor_se)
      @index += $game_party.actors.size - 1
      @index %= $game_party.actors.size
    end
    # Opciones de coordenadas del sprite
    if self.actor != nil
      self.x = self.actor.screen_x
      self.y = self.actor.screen_y
    end
  end
  #--------------------------------------------------------------------------
  # - Fijar las coordenadas del sprite
  #--------------------------------------------------------------------------
  def update_help
    # Mostrar estado de personaje en la ventana Ayuda
    @help_window.set_actor(self.actor)
  end
end
