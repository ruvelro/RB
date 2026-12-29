#==============================================================================
# ■ Game_Variables
#------------------------------------------------------------------------------
# 　Esta es la clase que maneja los Interruptores. Incluso utiliza "Array"s
# Esta clase se llama $game_variables.
#==============================================================================

class Game_Variables
  #--------------------------------------------------------------------------
  # - Inicio de Objetos...
  #--------------------------------------------------------------------------
  def initialize
    @data = []
  end
  #--------------------------------------------------------------------------
  # - Utilizacion de Variables
  #     variable_id : ID de la Variable
  #--------------------------------------------------------------------------
  def [](variable_id)
    if variable_id <= 5000 and @data[variable_id] != nil
      return @data[variable_id]
    else
      return 0
    end
  end
  #--------------------------------------------------------------------------
  # - Opciones de Variable
  #     variable_id : ID de la Variable
  #     value       : Valor de la Variable
  #--------------------------------------------------------------------------
  def []=(variable_id, value)
    if variable_id <= 5000
      @data[variable_id] = value
    end
  end
end
