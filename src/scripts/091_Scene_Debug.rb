#==============================================================================
# ■ Scene_Debug
#------------------------------------------------------------------------------
# 　Es la clase que procesa la Depuracion en la Pantalla
#==============================================================================

class Scene_Debug
  #--------------------------------------------------------------------------
  # - Proceso Principal
  #--------------------------------------------------------------------------
  def main
    # Creacion de la ventana
    @left_window = Window_DebugLeft.new
    @right_window = Window_DebugRight.new
    @help_window = Window_Base.new(192, 352, 448, 128)
    @help_window.contents = Bitmap.new(406, 96)
    # El ultimo objeto es devuelto
    @left_window.top_row = $game_temp.debug_top_row
    @left_window.index = $game_temp.debug_index
    @right_window.mode = @left_window.mode
    @right_window.top_id = @left_window.top_id
    # Ejecucion de transicion
    Graphics.transition
    # Loop Principal
    loop do
      # Actualizar pantalla de juego
      Graphics.update
      # Actualizar Introducido
      Input.update
      # Renovacion del Frame
      update
      # Loop interrumpida por cambios de Pantalla
      if $scene != self
        break
      end
    end
    # Refrescar Mapa
    $game_map.refresh
    # Preparacion de Trasicion
    Graphics.freeze
    # Lanzar Pantalla
    @left_window.dispose
    @right_window.dispose
    @help_window.dispose
  end
  #--------------------------------------------------------------------------
  # - Renovacion del Frame
  #--------------------------------------------------------------------------
  def update
    # Actualizacion de Ventana
    @right_window.mode = @left_window.mode
    @right_window.top_id = @left_window.top_id
    @left_window.update
    @right_window.update
    # Memorizar objeto seleccionado
    $game_temp.debug_top_row = @left_window.top_row
    $game_temp.debug_index = @left_window.index
    # Cuando se activa la ventana izquierda llamar update_left
    if @left_window.active
      update_left
      return
    end
    # Cuando se activa la ventana derecha llamar update_right
    if @right_window.active
      update_right
      return
    end
  end
  #--------------------------------------------------------------------------
  # - Renovacion del Frame (Si la ventana de la izquierda se activa)
  #--------------------------------------------------------------------------
  def update_left
    # Al pulsar B
    if Input.trigger?(Input::B)
      # Realizar SE de cancelacion
      $game_system.se_play($data_system.cancel_se)
      # Cambiar a pantalla del mapa
      $scene = Scene_Map.new
      return
    end
    # Al pulsar C
    if Input.trigger?(Input::C)
      # Realizar SE de determinacion
      $game_system.se_play($data_system.decision_se)
      # Mostrar ayuda
      if @left_window.mode == 0
        text1 = "C (Intro) : Activar / Desactivar"
        @help_window.contents.draw_text(4, 0, 406, 32, text1)
      else
        text1 = "← : -1   → : +1"
        text2 = "L (Re.Pág) : -10"
        text3 = "R (Av.Pág) : +10"
        @help_window.contents.draw_text(4, 0, 406, 32, text1)
        @help_window.contents.draw_text(4, 32, 406, 32, text2)
        @help_window.contents.draw_text(4, 64, 406, 32, text3)
      end
      # Activacion sobre la ventana ligera
      @left_window.active = false
      @right_window.active = true
      @right_window.index = 0
      return
    end
  end
  #--------------------------------------------------------------------------
  # - Renovacion del Frame (Cuando la ventana ligera esta activa)
  #--------------------------------------------------------------------------
  def update_right
    # Al pulsar B
    if Input.trigger?(Input::B)
      # Realizar SE de cancelacion
      $game_system.se_play($data_system.cancel_se)
      # Activacion sobre la ventana izquierda
      @left_window.active = true
      @right_window.active = false
      @right_window.index = -1
      # Mostrar ayuda
      @help_window.contents.clear
      return
    end
    # Eleccion de Interruptor / ID de Variable
    current_id = @right_window.top_id + @right_window.index
    # Si es un Interruptor
    if @right_window.mode == 0
      # Al pulsar C
      if Input.trigger?(Input::C)
        # Realizar SE de determinacion
        $game_system.se_play($data_system.decision_se)
        # Invertir ON / OFF
        $game_switches[current_id] = (not $game_switches[current_id])
        @right_window.refresh
        return
      end
    end
    # Si es Variable
    if @right_window.mode == 1
      # Al pulsar boton derecho
      if Input.repeat?(Input::RIGHT)
        # Realizar SE de cursor
        $game_system.se_play($data_system.cursor_se)
        # Aumentar en 1
        $game_variables[current_id] += 1
        # El Maximo
        if $game_variables[current_id] > 99999999
          $game_variables[current_id] = 99999999
        end
        @right_window.refresh
        return
      end
      # Al pulsar boton izquierdo
      if Input.repeat?(Input::LEFT)
        # Realizar SE de cursor
        $game_system.se_play($data_system.cursor_se)
        # Reducir en 1
        $game_variables[current_id] -= 1
        # El Minimo
        if $game_variables[current_id] < -99999999
          $game_variables[current_id] = -99999999
        end
        @right_window.refresh
        return
      end
      # Al pulsar R
      if Input.repeat?(Input::R)
        # Realizar SE de cursor
        $game_system.se_play($data_system.cursor_se)
        # Aumentar en 10
        $game_variables[current_id] += 10
        # El Maximo
        if $game_variables[current_id] > 99999999
          $game_variables[current_id] = 99999999
        end
        @right_window.refresh
        return
      end
      # Al pulsar L
      if Input.repeat?(Input::L)
        # Realizar SE de cursor
        $game_system.se_play($data_system.cursor_se)
        # Disminuir 10
        $game_variables[current_id] -= 10
        # El Minimo
        if $game_variables[current_id] < -99999999
          $game_variables[current_id] = -99999999
        end
        @right_window.refresh
        return
      end
    end
  end
end
