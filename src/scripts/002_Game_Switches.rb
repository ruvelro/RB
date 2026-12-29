#==============================================================================
# ■ Game_Switches
#------------------------------------------------------------------------------
# 　Esta es la clase que maneja los Interruptores. Incluso utiliza "Array"s
# Esta clase se llama $game_switches.
#==============================================================================

class Game_Switches
  #--------------------------------------------------------------------------
  # - Inicio de Objetos...
  #--------------------------------------------------------------------------
  def initialize
    @data = []
  end
  #--------------------------------------------------------------------------
  # - Utilizacion de Interruptores
  #     switch_id : ID del interruptor
  #--------------------------------------------------------------------------
  def [](switch_id)
    if switch_id <= 5000 and @data[switch_id] != nil
      return @data[switch_id]
    else
      return false
    end
  end
  #--------------------------------------------------------------------------
  # - Opciones de Interruptor
  #     switch_id : ID del interruptor
  #     value     : ON (Enchufado/Verdadero) / OFF (Apagado/Falso)
  #--------------------------------------------------------------------------
  def []=(switch_id, value)
    if switch_id <= 5000
      @data[switch_id] = value
    end
  end
end
