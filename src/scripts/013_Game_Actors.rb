#==============================================================================
# ■ Game_Actors
#------------------------------------------------------------------------------
# 　Esta clase trata de las opciones de los Personajes
# Esta clase se llama $game_actors.
#==============================================================================

class Game_Actors
  #--------------------------------------------------------------------------
  # - Inicio de Objetos...
  #--------------------------------------------------------------------------
  def initialize
    @data = []
  end
  #--------------------------------------------------------------------------
  # - Uso de personajes
  #     actor_id : ID del personaje
  #--------------------------------------------------------------------------
  def [](actor_id)
    if actor_id > 999 or $data_actors[actor_id] == nil
      return nil
    end
    if @data[actor_id] == nil
      @data[actor_id] = Game_Actor.new(actor_id)
    end
    return @data[actor_id]
  end
end
