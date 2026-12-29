#=================================
#Window_LevelUp
# Written by: David Schooley
#=================================

class Window_LevelUp < Window_Base

  #----------------------------------------------------------------
  def initialize(actor, pos)
    @actor = actor
    y = (pos * 120)
    super(280, y, 360, 120)
    self.contents = Bitmap.new(width - 32, height - 32)
    self.contents.font.name = $fontface
    self.contents.font.size = $fontsize
    self.back_opacity = 255
    if $d_dum == false
      refresh
    end
  end

  #----------------------------------------------------------------
  def dispose
    super
  end

  #----------------------------------------------------------------
  def refresh
    self.contents.clear
    draw_actor_graphic(@actor, 260, 75)
    draw_actor_name(@actor, 0, 0)
    draw_actor_level(@actor, 75, 0)
    self.contents.font.color = system_color
    self.contents.draw_text(0, 30, 80, 32, "Exp")
    self.contents.draw_text(0, 60, 80, 32, "Sig.")
    self.contents.font.color = normal_color
    self.contents.draw_text(84, 30, 84, 32, @actor.exp_s, 2)
    self.contents.draw_text(84, 60, 84, 32, @actor.next_rest_exp_s, 2)
  end

  
  #----------------------------------------------------------------
  def level_up
    self.contents.font.color = system_color
    self.contents.draw_text(230, 55, 80, 32, "¡Sube nivel!")
  end

  
  
  #----------------------------------------------------------------
  def learn_skill(skill)
    self.contents.font.color = normal_color
    self.contents.draw_text(160, 0, 80, 32, "Aprende:")
    self.contents.font.color = system_color
    self.contents.draw_text(235, 0, 90, 32, skill)
  end

  
  #----------------------------------------------------------------
  def draw_shadow
    # Draw Shadow
  end

  
  #----------------------------------------------------------------
  def update
    super
  end
  
end # of Window_LevelUp