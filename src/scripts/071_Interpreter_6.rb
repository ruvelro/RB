#==============================================================================
# ■ Interpreter (6)
#------------------------------------------------------------------------------

class Interpreter
 # ------------------------------------ 
  def command_301
    $game_temp.battle_abort = true
    $game_temp.battle_calling = true
    $game_temp.battle_troop_id = @parameters[0]
    $game_temp.battle_can_escape = @parameters[1]
    $game_temp.battle_can_lose = @parameters[2]
    current_indent = @list[@index].indent
    $game_temp.battle_proc = Proc.new { |n| @branch[current_indent] = n }
    @index += 1
    return false
  end
# ------------------------------------  
  def command_601
    if @branch[@list[@index].indent] == 0
      @branch.delete(@list[@index].indent)
      return true
    end
    return command_skip
  end
# ------------------------------------  
  def command_602
    if @branch[@list[@index].indent] == 1
      @branch.delete(@list[@index].indent)
      return true
    end
    return command_skip
  end
# ------------------------------------  
  def command_603
    if @branch[@list[@index].indent] == 1
      @branch.delete(@list[@index].indent)
      return true
    end
    return command_skip
  end
# ------------------------------------  
  def command_302
    $game_temp.battle_abort = true
    $game_temp.shop_calling = true
    $game_temp.shop_goods = [@parameters]
    loop do
      @index += 1
      if @list[@index].code == 605
        $game_temp.shop_goods.push(@list[@index].parameters)
      else
        return false
      end
    end
  end
# ------------------------------------  
  def command_303
    $game_temp.battle_abort = true
    $game_temp.name_calling = true
    $game_temp.name_actor_id = @parameters[0]
    $game_temp.name_max_char = @parameters[1]
    @index += 1
    return false
  end
# ------------------------------------  
  def command_311
    value = operate_value(@parameters[1], @parameters[2], @parameters[3])
    iterate_actor(@parameters[0]) do |actor|
      if actor.hp > 0
        actor.hp += value
        if @parameters[4] == false and actor.hp == 0
          actor.hp = 1
        end
      end
    end
    $game_temp.gameover = $game_party.all_dead?
    return true
  end
# ------------------------------------  
  def command_312
    value = operate_value(@parameters[1], @parameters[2], @parameters[3])
    iterate_actor(@parameters[0]) do |actor|
      actor.sp += value
    end
    return true
  end
# ------------------------------------  
  def command_313
    iterate_actor(@parameters[0]) do |actor|
      if @parameters[1] == 0
        actor.add_state(@parameters[2])
      else
        actor.remove_state(@parameters[2])
      end
    end
    return true
  end
# ------------------------------------  
  def command_314
    iterate_actor(@parameters[0]) do |actor|
      actor.recover_all
    end
    return true
  end
# ------------------------------------  
  def command_315
    value = operate_value(@parameters[1], @parameters[2], @parameters[3])
    iterate_actor(@parameters[0]) do |actor|
      actor.exp += value
    end
    return true
  end
# ------------------------------------  
  def command_316
    value = operate_value(@parameters[1], @parameters[2], @parameters[3])
    iterate_actor(@parameters[0]) do |actor|
      actor.level += value
    end
    return true
  end
# ------------------------------------  
  def command_317
    value = operate_value(@parameters[2], @parameters[3], @parameters[4])
    actor = $game_actors[@parameters[0]]
    case @parameters[1]
    when 0
      actor.maxhp += value
    when 1
      actor.maxsp += value
    when 2
      actor.str += value
    when 3
      actor.dex += value
    when 4
      actor.agi += value
    when 5
      actor.int += value
    end
    return true
  end
# ------------------------------------  
  def command_318
    actor = $game_actors[@parameters[0]]
    if @parameters[1] == 0
      actor.learn_skill(@parameters[2])
    else
      actor.forget_skill(@parameters[2])
    end
    return true
  end
# ------------------------------------  
  def command_319
    $game_actors[@parameters[0]].equip(@parameters[1], @parameters[2])
    return true
  end
# ------------------------------------  
  def command_320
    $game_actors[@parameters[0]].name = @parameters[1]
    return true
  end
# ------------------------------------  
  def command_321
    $game_actors[@parameters[0]].class_id = @parameters[1]
    return true
  end
# ------------------------------------  
  def command_322
    $game_actors[@parameters[0]].set_graphic(@parameters[1],
      @parameters[2], @parameters[3], @parameters[4])
    $game_player.refresh
    return true
  end
end