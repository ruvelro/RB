#==============================================================================
# ■ Arrow_Base
#------------------------------------------------------------------------------
# 　Es el sprite para mostrar la Flecha del cursor usada en batalla
# Esta clase es una clase de Arrow_Enemy. Tambien es usada para Arrow_Actor
#==============================================================================

class Arrow_Base < Sprite
  #--------------------------------------------------------------------------
  # - Creamos las Variables...
  #--------------------------------------------------------------------------
  attr_reader   :index                    # Posicion del cursor
  attr_reader   :help_window              # Ventana de ayuda
  #--------------------------------------------------------------------------
  # - Inicio de Objetos...
  #     viewport : Vista de puerto
  #--------------------------------------------------------------------------
  def initialize(viewport)
    super(viewport)
    self.bitmap = RPG::Cache.windowskin($game_system.windowskin_name)
    self.ox = 16
    self.oy = 64
    self.z = 2500
    @blink_count = 0
    @index = 0
    @help_window = nil
    update
  end
  #--------------------------------------------------------------------------
  # - Opciones de posicion de cursor
  #     index : Nueva posicion de cursor
  #--------------------------------------------------------------------------
  def index=(index)
    @index = index
    update
  end
  #--------------------------------------------------------------------------
  # - Opciones de ventana de ayuda
  #     help_window : Ventana de Ayuda
  #--------------------------------------------------------------------------
  def help_window=(help_window)
    @help_window = help_window
    # Actualizar texto de ayuda. 
    # (update_help esta definido por el lugar de la sucesion)
    if @help_window != nil
      update_help
    end
  end
  #--------------------------------------------------------------------------
  # - Renovacion del Frame
  #--------------------------------------------------------------------------
  def update
    # Actualizar cuenta parpadeante
    @blink_count = (@blink_count + 1) % 8
    # Fijar rectangulo de transmision de agencia
    if @blink_count < 4
      self.src_rect.set(128, 96, 32, 32)
    else
      self.src_rect.set(160, 96, 32, 32)
    end
    # Actualizar texto de ayuda. 
    # (update_help esta definido por el lugar de la sucesion)
    if @help_window != nil
      update_help
    end
  end
end
