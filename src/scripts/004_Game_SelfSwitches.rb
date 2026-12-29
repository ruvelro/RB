#==============================================================================
# ■ Game_SelfSwitches
#------------------------------------------------------------------------------
# 　Esta clase maneja los interruptores locales. Incluso utiliza "Hash"es
# Esta clase se llama $game_selfswitches.
#==============================================================================

class Game_SelfSwitches
  #--------------------------------------------------------------------------
  # - Inicio de Objetos...
  #--------------------------------------------------------------------------
  def initialize
    @data = {}
  end
  #--------------------------------------------------------------------------
  # - Utilizacion de interruptores locales
  #     key : clave
  #--------------------------------------------------------------------------
  def [](key)
    return @data[key] == true ? true : false
  end
  #--------------------------------------------------------------------------
  # - Opciones de interruptor local
  #     key   : clave
  #     value : ON (Enchufado/Verdadero) / OFF (Apagado/Falso)
  #--------------------------------------------------------------------------
  def []=(key, value)
    @data[key] = value
  end
end
