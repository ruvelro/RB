#==============================================================================
# ■ Game_Battler (2)
#------------------------------------------------------------------------------
# 　Esta clase trata de los jugadores de batalla. Esta clase clasifica los
#  los Aliados o personajes (Game_Actor) y los Enemigos (Game_Enemy)
#==============================================================================

class Game_Battler
  #--------------------------------------------------------------------------
  # - Inspeccion de estado
  #     state_id : ID de Estado
  #--------------------------------------------------------------------------
  def state?(state_id)
    # Si el estado correspondiente se agrega, volver ON (Verdadero/Encendido)
    return @states.include?(state_id)
  end
  #--------------------------------------------------------------------------
  # - Si los jueces estan llenos [El Estado]
  #     state_id : ID de estado
  #--------------------------------------------------------------------------
  def state_full?(state_id)
    # Si el estado correspondiente se agrega, volver OFF (Falso/Apagado)
    unless self.state?(state_id)
      return false
    end
    # Si devuelves ON en el primer caso
    if @states_turn[state_id] == -1
      return true
    end
    # Si el Nº de giros auto-suficientes es igual que el Nº de giros minimo.
    # Volver ON
    return @states_turn[state_id] == $data_states[state_id].hold_turn
  end
  #--------------------------------------------------------------------------
  # - Uso del estado
  #     state_id : ID del estado
  #     force    : Flag de uso de suma compulsiva
  #--------------------------------------------------------------------------
  def add_state(state_id, force = false)
    # Si es un estado invalido
    if $data_states[state_id] == nil
      # Finalizar metodo
      return
    end
    # Cuando no es una suma compulsiva
    unless force
      # Loop de Estado existente
      for i in @states
        # Cambio de estado con el nuevo estado existente
        # Cambio de estado con el nuevo estado existente (Si no contenido)
        # (ej : Cuando una batalla imposible y se va a agregar veneno)
        if $data_states[i].minus_state_set.include?(state_id) and
           not $data_states[state_id].minus_state_set.include?(i)
          # Fin del metodo
          return
        end
      end
    end
    # Cuando no se añade estado
    unless state?(state_id)
      # ID de estado que se agrega al arreglo de estados 
      @states.push(state_id)
      # Opcion si es efecivo [Se considera como estado de PV 0]
      if $data_states[state_id].zero_hp
        # Cambiar el PV a 0
        @hp = 0
      end
      # Loop de todos los estados
      for i in 1...$data_states.size
        # Cambiar estado (+) Procesando
        if $data_states[state_id].plus_state_set.include?(i)
          add_state(i)
        end
        # Cambiar estado (-) Procesando
        if $data_states[state_id].minus_state_set.include?(i)
          remove_state(i)
        end
      end
      # Orden grande proporcionado (Orden con las restric. fuertes cuando igual)
      @states.sort! do |a, b|
        state_a = $data_states[a]
        state_b = $data_states[b]
        if state_a.rating > state_b.rating
          -1
        elsif state_a.rating < state_b.rating
          +1
        elsif state_a.restriction > state_b.restriction
          -1
        elsif state_a.restriction < state_b.restriction
          +1
        else
          a <=> b
        end
      end
    end
    # Si suma compulsiva
    if force
      # Numero de turnos minimos de descarga natural (-1 Invalido)
      @states_turn[state_id] = -1
    end
    # Si no es suma compulsiva
    unless  @states_turn[state_id] == -1
      # Numero de turnos minimos de descarga natural elegido
      @states_turn[state_id] = $data_states[state_id].hold_turn
    end
    # Cuando una accion es imposible
    unless movable?
      # Vaciar la accion
      @current_action.clear
    end
    # Localiza el PV y PM maximo
    @hp = [@hp, self.maxhp].min
    @sp = [@sp, self.maxsp].min
  end
  #--------------------------------------------------------------------------
  # - Descargo de estado
  #     state_id : ID de estado
  #     force    : Flag de uso de suma compulsiva
  #--------------------------------------------------------------------------
  def remove_state(state_id, force = false)
    # Cuando este estado es añadido
    if state?(state_id)
      # Cuando es el estado por que la suma fuerte fue realizada
      if @states_turn[state_id] == -1 and not force
        # Final del metodo
        return
      end
      # Se considera como estado de PV 0. Caso [Es efectivo]
      if @hp == 0 and $data_states[state_id].zero_hp
        # A otros [Considerado como estado de PV 0]. Judga si hay estado o no
        zero_hp = false
        for i in @states
          if i != state_id and $data_states[i].zero_hp
            zero_hp = true
          end
        end
        # Sera PV si la no habilidad de batalla es cacelada. Cambia a 1
        if zero_hp == false
          @hp = 1
        end
      end
      # El ID de Estado y el Estado del turno son borrados
      @states.delete(state_id)
      @states_turn.delete(state_id)
    end
    # Localiza el PV y PM maximo
    @hp = [@hp, self.maxhp].min
    @sp = [@sp, self.maxsp].min
  end
  #--------------------------------------------------------------------------
  # - Uso de la animacion de ID de Estado
  #--------------------------------------------------------------------------
  def state_animation_id
    # Cuando un estado no se añade
    if @states.size == 0
      return 0
    end
    # La Animacion del ID de Estado de la valoracion del ID maximo es devuelto
    return $data_states[@states[0]].animation_id
  end
  #--------------------------------------------------------------------------
  # - Uso de reestrincciones
  #--------------------------------------------------------------------------
  def restriction
    restriction_max = 0
    # Estado añadido ahora a la reestriccion maxima
    for i in @states
      if $data_states[i].restriction >= restriction_max
        restriction_max = $data_states[i].restriction
      end
    end
    return restriction_max
  end
  #--------------------------------------------------------------------------
  # - Estado [No ganas EXP]. Juicio
  #--------------------------------------------------------------------------
  def cant_get_exp?
    for i in @states
      if $data_states[i].cant_get_exp
        return true
      end
    end
    return false
  end
  #--------------------------------------------------------------------------
  # - Estado [Ataque inevitable]. Juicio
  #--------------------------------------------------------------------------
  def cant_evade?
    for i in @states
      if $data_states[i].cant_evade
        return true
      end
    end
    return false
  end
  #--------------------------------------------------------------------------
  # - Estado [Ataque fallido]. Juicio
  #--------------------------------------------------------------------------
  def slip_damage?
    for i in @states
      if $data_states[i].slip_damage
        return true
      end
    end
    return false
  end
  #--------------------------------------------------------------------------
  # - Descargo del estado para las batallas [Llamar al finalizar batalla]
  #--------------------------------------------------------------------------
  def remove_states_battle
    for i in @states.clone
      if $data_states[i].battle_only
        remove_state(i)
      end
    end
  end
  #--------------------------------------------------------------------------
  # - Estado de descargo natural (Llamar todos los turnos)
  #--------------------------------------------------------------------------
  def remove_states_auto
    for i in @states_turn.keys.clone
      if @states_turn[i] > 0
        @states_turn[i] -= 1
      elsif rand(100) < $data_states[i].auto_release_prob
        remove_state(i)
      end
    end
  end
  #--------------------------------------------------------------------------
  # - Descargo del estado Shock (Llamar cada daño psiquico)
  #--------------------------------------------------------------------------
  def remove_states_shock
    for i in @states.clone
      if rand(100) < $data_states[i].shock_release_prob
        remove_state(i)
      end
    end
  end
  #--------------------------------------------------------------------------
  # - Aplicar cambio de estado (+)
  #     plus_state_set  : Cambiar estado (+)
  #--------------------------------------------------------------------------
  def states_plus(plus_state_set)
    # Vaciar Flag efectivo
    effective = false
    # Loop (Estado a añadir)
    for i in plus_state_set
      # Cuando este estado no es defendido
      unless self.state_guard?(i)
        # Un Flag efectiva se pondra si el estado no esta lleno
        effective |= self.state_full?(i) == false
        # Estado [No se resiste]
        if $data_states[i].nonresistance
          # Poner Flag de cambio de estado
          @state_changed = true
          # Añadir estado
          add_state(i)
        # Cuando este estado no esta lleno
        elsif self.state_full?(i) == false
          # El grado de estado eficaz cambia la probabilidad, y compara al azar
          if rand(100) < [0,100,80,60,40,20,0][self.state_ranks[i]]
            # Poner Flag de cambio de estado
            @state_changed = true
            # Añadir estado
            add_state(i)
          end
        end
      end
    end
    # Fin del metodo
    return effective
  end
  #--------------------------------------------------------------------------
  # - Aplicar cambio de estado (-)
  #     minus_state_set  : Cambiar estado (-)
  #--------------------------------------------------------------------------
  def states_minus(minus_state_set)
    # Vaciar Flag efectiva
    effective = false
    # Loop (Estado a cancelar)
    for i in minus_state_set
      # Una Flag sera eficaz si se agrega estado
      effective |= self.state?(i)
      # Poner Flag de cambio de estado
      @state_changed = true
      # Borrar estado
      remove_state(i)
    end
    # Fin del metodo
    return effective
  end
end
