#==============================================================================
# ■ Game_BattleAction
#------------------------------------------------------------------------------
# 　Trata sobre las acciones realizadas en batalla. Esta clase 
#  Se usa dentro de las clases Game_Battler
#==============================================================================

class Game_BattleAction
  #--------------------------------------------------------------------------
  # - Creamos las Variables...
  #--------------------------------------------------------------------------
  attr_accessor :speed                    # Velocidad
  attr_accessor :kind                     # Clasificacion (Basico/Magia/Objeto)
  attr_accessor :basic                    # Basico (Atacar/Defender/Escapar)
  attr_accessor :skill_id                 # ID de Habilidad
  attr_accessor :item_id                  # ID de Objeto
  attr_accessor :target_index             # Indice de objetivo
  attr_accessor :forcing                  # Flag compulsiva
  #--------------------------------------------------------------------------
  # - Inicio de Objetos...
  #--------------------------------------------------------------------------
  def initialize
    clear
  end
  #--------------------------------------------------------------------------
  # - Vaciar...
  #--------------------------------------------------------------------------
  def clear
    @speed = 0
    @kind = 0
    @basic = 3
    @skill_id = 0
    @item_id = 0
    @target_index = -1
    @forcing = false
  end
  #--------------------------------------------------------------------------
  # - Juicio de efectivo
  #--------------------------------------------------------------------------
  def valid?
    return (not (@kind == 0 and @basic == 3))
  end
  #--------------------------------------------------------------------------
  # - Juicio de Aliado
  #--------------------------------------------------------------------------
  def for_one_friend?
    # Para clasificar, la habilidad, el rango es un aliado (Incluido PV 0)
    if @kind == 1 and [3, 5].include?($data_skills[@skill_id].scope)
      return true
    end
    # Para clasificar, el objeto, el rango es un aliado (Incluido PV 0)
    if @kind == 2 and [3, 5].include?($data_items[@item_id].scope)
      return true
    end
    return false
  end
  #--------------------------------------------------------------------------
  # - Juicio para Aliados
  #--------------------------------------------------------------------------
  def for_one_friend_hp0?
    # Juicio para aliados (PV 0)
    if @kind == 1 and [5].include?($data_skills[@skill_id].scope)
      return true
    end
    # Para clasificar, el objeto, el rango es un aliado (Incluido PV 0)
    if @kind == 2 and [5].include?($data_items[@item_id].scope)
      return true
    end
    return false
  end
  #--------------------------------------------------------------------------
  # - Objetivo aleatorio (Para Personaje)
  #--------------------------------------------------------------------------
  def decide_random_target_for_actor
    # Ramas en el rango de efecto
    if for_one_friend_hp0?
      battler = $game_party.random_target_actor_hp0
    elsif for_one_friend?
      battler = $game_party.random_target_actor
    else
      battler = $game_troop.random_target_enemy
    end
    # Uso de un indice si existe un objeto
    # Vaciar evento, cuando no existe objeto
    if battler != nil
      @target_index = battler.index
    else
      clear
    end
  end
  #--------------------------------------------------------------------------
  # - Objetivo aleatorio (Para enemigos)
  #--------------------------------------------------------------------------
  def decide_random_target_for_enemy
    # Ramas en el rango de efecto
    if for_one_friend_hp0?
      battler = $game_troop.random_target_enemy_hp0
    elsif for_one_friend?
      battler = $game_troop.random_target_enemy
    else
      battler = $game_party.random_target_actor
    end
    # Uso de un indice si existe un objeto
    # Vaciar evento, cuando no existe objeto
    if battler != nil
      @target_index = battler.index
    else
      clear
    end
  end
  #--------------------------------------------------------------------------
  # - Ultimo objetivo (Para Personajes)
  #--------------------------------------------------------------------------
  def decide_last_target_for_actor
    # Enemigo si el rango de efecto es un aliado y el Personaje lo exceptua
    if @target_index == -1
      battler = nil
    elsif for_one_friend?
      battler = $game_party.actors[@target_index]
    else
      battler = $game_troop.enemies[@target_index]
    end
    # Vaciar evento, cuando no existe objeto
    if battler == nil or not battler.exist?
      clear
    end
  end
  #--------------------------------------------------------------------------
  # - Ultimo objetivo (Para Enemigos)
  #--------------------------------------------------------------------------
  def decide_last_target_for_enemy
    # Personaje si el rango de efecto es un aliado y el Enemigo lo exceptua
    if @target_index == -1
      battler = nil
    elsif for_one_friend?
      battler = $game_troop.enemies[@target_index]
    else
      battler = $game_party.actors[@target_index]
    end
    # Vaciar evento, cuando no existe objeto
    if battler == nil or not battler.exist?
      clear
    end
  end
end
