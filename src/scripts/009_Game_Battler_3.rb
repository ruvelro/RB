#==============================================================================
# ■ Game_Battler (3)
#------------------------------------------------------------------------------
# 　Esta clase trata de los jugadores de batalla. Esta clase clasifica los
#  los Aliados o personajes (Game_Actor) y los Enemigos (Game_Enemy)
#==============================================================================

class Game_Battler
  #--------------------------------------------------------------------------
  # - Uso del juicio de la Habilidad
  #     skill_id : ID de la habilidad
  #--------------------------------------------------------------------------
  def skill_can_use?(skill_id)
    # Su uso es imposible si no dispones de suficiente PM
    if $data_skills[skill_id].sp_cost > self.sp
      return false
    end
    # Su uso es imposible si estas muerto
    if dead?
      return false
    end
    # En caso de edtado "Silencio", el uso de Habilidades es imposible
    if $data_skills[skill_id].atk_f == 0 and self.restriction == 1
      return false
    end
    # Uso del Tiempo de uso
    occasion = $data_skills[skill_id].occasion
    # Si estas en batalla
    if $game_temp.in_battle
      # Siempre o solo en batalla
      return (occasion == 0 or occasion == 1)
    # Cuando no esta en batalla
    else
      # Siempre o solo en menu
      return (occasion == 0 or occasion == 2)
    end
  end
  #--------------------------------------------------------------------------
  # - Aplicar el efecto de ataque normal
  #     attacker : Atacante (Jugador de batalla)
  #--------------------------------------------------------------------------
  def attack_effect(attacker)
    # Vaciar en Flag de ataque critico
    self.critical = false
    # Juicio del primer golpe
    hit_result = (rand(100) < attacker.hit)
    # Caso de Hit
    if hit_result == true
      # Calculo de daños basicos
      atk = [attacker.atk - self.pdef / 2, 0].max
      self.damage = atk * (20 + attacker.str) / 20
      # Correccion de atributo
      self.damage *= elements_correct(attacker.element_set)
      self.damage /= 100
      # Cuando el marco del daño es positivo
      if self.damage > 0
        # Correccion de ataque critico
        if rand(100) < 4 * attacker.dex / self.agi
          self.damage *= 2
          self.critical = true
        end
        # Correccion de Defensa
        if self.guarding?
          self.damage /= 2
        end
      end
      # Distribucion
      if self.damage.abs > 0
        amp = [self.damage.abs * 15 / 100, 1].max
        self.damage += rand(amp+1) + rand(amp+1) - amp
      end
      # Juicio del segundo Hit
      eva = 8 * self.agi / attacker.dex + self.eva
      hit = self.damage < 0 ? 100 : 100 - eva
      hit = self.cant_evade? ? 100 : hit
      hit_result = (rand(100) < hit)
    end
    # Caso de Hit
    if hit_result == true
      # Lanzamiento de estado se shock
      remove_states_shock
      # Daños sustraidos del PV
      self.hp -= self.damage
      # Cambios de estado
      @state_changed = false
      states_plus(attacker.plus_state_set)
      states_minus(attacker.minus_state_set)
    # Al haber un error
    else
      # Al intentar dañar, opciones de ataque fallido
      self.damage = "¡Fallo!"
      # Vaciar Flag de ataque critico
      self.critical = false
    end
    # Fin del metodo
    return true
  end
  #--------------------------------------------------------------------------
  # - Aplicar efecto de habilidad
  #     user  : Jugador de batalla que usa la habilidad
  #     skill : La habilidad
  #--------------------------------------------------------------------------
  def skill_effect(user, skill)
    # Vaciar Flag de ataque critico
    self.critical = false
    # Efecto de rango de la habilidad (Por un aliado de PV 1). HP 0
    # O el efecto de la habilidad (Por un aliado de PV 0).
    # Cuando tiene mas de PV 1
    if ((skill.scope == 3 or skill.scope == 4) and self.hp == 0) or
       ((skill.scope == 5 or skill.scope == 6) and self.hp >= 1)
      # Fin del Metodo
      return false
    end
    # Vaciar Flag efectiva
    effective = false
    # Flag efectiva cuando ID de Evento Comun es efectiva
    effective |= skill.common_event_id > 0
    # Juicio del primer golpe
    hit = skill.hit
    if skill.atk_f > 0
      hit *= user.hit / 100
    end
    hit_result = (rand(100) < hit)
    # Si habilidad incorrecta, fijar Flag eficaz
    effective |= hit < 100
    # Si Golpeas
    if hit_result == true
      # Calculos de Fuerza
      power = skill.power + user.atk * skill.atk_f / 100
      if power > 0
        power -= self.pdef * skill.pdef_f / 200
        power -= self.mdef * skill.mdef_f / 200
        power = [power, 0].max
      end
      # Calculos de amplificacion
      rate = 20
      rate += (user.str * skill.str_f / 100)
      rate += (user.dex * skill.dex_f / 100)
      rate += (user.agi * skill.agi_f / 100)
      rate += (user.int * skill.int_f / 100)
      # Calculos de daño basico
      self.damage = power * rate / 20
      # Correccion de Atributo
      self.damage *= elements_correct(skill.element_set)
      self.damage /= 100
      # Cuando el marco de un daño es positivo
      if self.damage > 0
        # Correccion de Defensa
        if self.guarding?
          self.damage /= 2
        end
      end
      # Distribucion
      if skill.variance > 0 and self.damage.abs > 0
        amp = [self.damage.abs * skill.variance / 100, 1].max
        self.damage += rand(amp+1) + rand(amp+1) - amp
      end
      # Juicio del segundo Hit
      eva = 8 * self.agi / user.dex + self.eva
      hit = self.damage < 0 ? 100 : 100 - eva * skill.eva_f / 100
      hit = self.cant_evade? ? 100 : hit
      hit_result = (rand(100) < hit)
      # Si habilidad incorrecta, fijar Flag eficaz
      effective |= hit < 100
    end
    # Si golpeas
    if hit_result == true
      # Fuerza
      if skill.power != 0 and skill.atk_f > 0
        # Lanzamiento de estado de Shock
        remove_states_shock
        # Poner Flag efectiva
        effective = true
      end
      # Daño sustraido del PV
      last_hp = self.hp
      self.hp -= self.damage
      effective |= self.hp != last_hp
      # Cambio de estado
      @state_changed = false
      effective |= states_plus(skill.plus_state_set)
      effective |= states_minus(skill.minus_state_set)
      # Fuerza. Cuando es 0
      if skill.power == 0
        # Una secuencia de caracteres vacia es puesta como daño
        self.damage = ""
        # Cuando no se cambia de estado
        unless @state_changed
          # Al dañar, Poner "¡Fallo!"
          self.damage = "¡Fallo!"
        end
      end
    # En caso de error
    else
      # Al dañar, Poner "¡Fallo!"
      self.damage = "¡Fallo!"
    end
    # Cuando no esta en batalla
    unless $game_temp.in_battle
      # Al dañar, poner nil
      self.damage = nil
    end
    # Fin del metodo
    return effective
  end
  #--------------------------------------------------------------------------
  # - Aplicacion del efecto de un objeto
  #     item : Objeto
  #--------------------------------------------------------------------------
  def item_effect(item)
    # Vaciar una Flag de ataque critico
    self.critical = false
    # Efecto de rango de la habilidad (Por un aliado de PV 1). HP 0
    # O el efecto de la habilidad (Por un aliado de PV 0).
    # Cuando tiene mas de PV 1
    if ((item.scope == 3 or item.scope == 4) and self.hp == 0) or
       ((item.scope == 5 or item.scope == 6) and self.hp >= 1)
      # Fin del metodo
      return false
    end
    # Vaciar una Flag evectiva
    effective = false
    # Flag efectiva cuando ID de Evento Comun es efectiva
    effective |= item.common_event_id > 0
    # Juicio del Hit
    hit_result = (rand(100) < item.hit)
    # Si habilidad incorrecta, fijar Flag eficaz
    effective |= item.hit < 100
    # Si golpeas
    if hit_result == true
      # Calculo de cantidad a recuperar
      recover_hp = maxhp * item.recover_hp_rate / 100 + item.recover_hp
      recover_sp = maxsp * item.recover_sp_rate / 100 + item.recover_sp
      if recover_hp < 0
        recover_hp += self.pdef * item.pdef_f / 20
        recover_hp += self.mdef * item.mdef_f / 20
        recover_hp = [recover_hp, 0].min
      end
      # Correccion de atributo
      recover_hp *= elements_correct(item.element_set)
      recover_hp /= 100
      recover_sp *= elements_correct(item.element_set)
      recover_sp /= 100
      # Distribucion
      if item.variance > 0 and recover_hp.abs > 0
        amp = [recover_hp.abs * item.variance / 100, 1].max
        recover_hp += rand(amp+1) + rand(amp+1) - amp
      end
      if item.variance > 0 and recover_sp.abs > 0
        amp = [recover_sp.abs * item.variance / 100, 1].max
        recover_sp += rand(amp+1) + rand(amp+1) - amp
      end
      # Cuando el marco de cantidad a recuperar es negativo
      if recover_hp < 0
        # Correccion de defensa
        if self.guarding?
          recover_hp /= 2
        end
      end
      # Marco de cantidad de recuperacion de PV se invierte y es fijo como
      # el valor del daño
      self.damage = -recover_hp
      # Localizar PV. Recuperar PM
      last_hp = self.hp
      last_sp = self.sp
      self.hp += recover_hp
      self.sp += recover_sp
      effective |= self.hp != last_hp
      effective |= self.sp != last_sp
      # Cambio de estado
      @state_changed = false
      effective |= states_plus(item.plus_state_set)
      effective |= states_minus(item.minus_state_set)
      # Cuando un levantamiento de parametro es eficaz
      if item.parameter_type > 0 and item.parameter_points != 0
        # Rama con parametros
        case item.parameter_type
        when 1  # MaxPV
          @maxhp_plus += item.parameter_points
        when 2  # MaxPM
          @maxsp_plus += item.parameter_points
        when 3  # Fuerza Fisica
          @str_plus += item.parameter_points
        when 4  # Destreza
          @dex_plus += item.parameter_points
        when 5  # Agilidad
          @agi_plus += item.parameter_points
        when 6  # Magia
          @int_plus += item.parameter_points
        end
        # Poner Flag efectiva
        effective = true
      end
      # La proporcion de recuperacion de PV y cantidad cuando tiene 0
      if item.recover_hp_rate == 0 and item.recover_hp == 0
        # Una secuencia de caracteres vacia es puesta como daño
        self.damage = ""
        # La proporcion de recuperacion de PM y cantidad cuando tiene 0 y
        # un parametro es invalido
        if item.recover_sp_rate == 0 and item.recover_sp == 0 and
           (item.parameter_type == 0 or item.parameter_points == 0)
          # Cuando no cambias de estado
          unless @state_changed
            # Al dañar, ataque fallido
            self.damage = "¡Fallo!"
          end
        end
      end
    # Si falla
    else
      # Al dañar, ataque fallido
      self.damage = "¡Fallo!"
    end
    # Cuando no esta en batalla
    unless $game_temp.in_battle
      # Al dañar, poner nil
      self.damage = nil
    end
    # Fin del metodo
    return effective
  end
  #--------------------------------------------------------------------------
  # - Aplicacion de efecto de un daño por resbalon
  #--------------------------------------------------------------------------
  def slip_damage_effect
    # Poner daño
    self.damage = self.maxhp / 10
    # Distribucion
    if self.damage.abs > 0
      amp = [self.damage.abs * 15 / 100, 1].max
      self.damage += rand(amp+1) + rand(amp+1) - amp
    end
    # Daño sustraido del PV
    self.hp -= self.damage
    # Fin del metodo
    return true
  end
  #--------------------------------------------------------------------------
  # - Calculos de correccion de Atributo
  #     element_set : atributo
  #--------------------------------------------------------------------------
  def elements_correct(element_set)
    # Si no es atributo
    if element_set == []
      # Devolver 100
      return 100
    end
    # Retorno de lo mas debil en el Atributo 
    # * El metodo element_rate es heredado la clase Game_Actor
    #   Localizar. Define la clase Game_Enemy
    weakest = -100
    for i in element_set
      weakest = [weakest, self.element_rate(i)].max
    end
    return weakest
  end
end
