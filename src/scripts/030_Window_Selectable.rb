#==============================================================================
#  Window_Selectable
#------------------------------------------------------------------------------
# Es una clase de ventan con el movimiento del cursor, o función de scrolling
#==============================================================================

class Window_Selectable < Window_Base
  #--------------------------------------------------------------------------
  # - Abrir Variable de Instancia
  #--------------------------------------------------------------------------
  attr_reader   :index                    # Posición del Cursor
  attr_reader   :help_window              # Ventana de Ayuda
  #--------------------------------------------------------------------------
  # - Inicializar Objeto
  #     x      : Coordenadas X de la ventana
  #     y      : Coordenadas Y de la ventana
  #     width  : Anchura de la Ventana
  #     height : Altura de la Ventana
  #--------------------------------------------------------------------------
  def initialize(x, y, width, height)
    super(x, y, width, height)
    @item_max = 1
    @column_max = 1
    @index = -1
  end
  #--------------------------------------------------------------------------
  # - Elegir posición del Cursor
  #     index : Nueva posición del cursor
  #--------------------------------------------------------------------------
  def index=(index)
    @index = index
    # Texto de ayuda actualizado (update_help se define por el lugar de sucesión)
    if self.active and @help_window != nil
      update_help
    end
    # Actualizar el rectangulo del cursor
    update_cursor_rect
  end
  #--------------------------------------------------------------------------
  # - Adquisición del número de líneas
  #--------------------------------------------------------------------------
  def row_max
    # El número de líneas es computado del nímero de objetos y el nímero de secuencias-
    return (@item_max + @column_max - 1) / @column_max
  end
  #--------------------------------------------------------------------------
  # - Adquisiciín de una línea superior
  #--------------------------------------------------------------------------
  def top_row
    # Transmisiín origen de los contenidos de la ventana. Sobre las coordenadas Y, es la altura de una l?nea. Se divide por 32
    return self.oy / 32
  end
  #--------------------------------------------------------------------------
  # - Elecci?n de una línea superior
  #     row : Línea mostrada en la cabeza
  #--------------------------------------------------------------------------
  def top_row=(row)
    # row Cuando esta bajo de 0 se correcciona a 0
    if row < 0
      row = 0
    end
    # row  Row_max - 1 E n caso de que row_max - 1 correciín de row
    if row > row_max - 1
      row = row_max - 1
    end
    # Para row, la altuna de una l?nea es 32 y es la transmisi?n de origen de contenidos de la ventana.. Se considera como laas coordenadas Y
    self.oy = row * 32
  end
  #--------------------------------------------------------------------------
  # - Adquisiciín del nímero de líneas que se pueden mostrar en una pígina.
  #--------------------------------------------------------------------------
  def page_row_max
    # LA altura de la altura de una ventana a un frame es 32, es substractada  y es la altura de una l?nea. Se divide por 32.
    return (self.height - 32) / 32
  end
  #--------------------------------------------------------------------------
  # - Adquisición del nómero de objetos que pueden mostrarse en una página.
  #--------------------------------------------------------------------------
  def page_item_max
    # El número de lineas a  page_row_max El número de secuencias a @column_max es colgado
    return page_row_max * @column_max
  end
  #--------------------------------------------------------------------------
  # - Opciones de la ventana de ayuda
 #---------------------------------------------------------------------------
  def help_window=(help_window)
    @help_window = help_window
    if self.active and @help_window != nil
      update_help
    end
  end
  #--------------------------------------------------------------------------
  def update_cursor_rect
    if @index < 0
      self.cursor_rect.empty
      return
    end
    row = @index / @column_max
    if row < self.top_row
      self.top_row = row
    end
    if row > self.top_row + (self.page_row_max - 1)
      self.top_row = row - (self.page_row_max - 1)
    end
    cursor_width = self.width / @column_max - 32
    x = @index % @column_max * (cursor_width + 32)
    y = @index / @column_max * 32 - self.oy
    self.cursor_rect.set(x, y, cursor_width, 32)
  end
  #--------------------------------------------------------------------------
  def update
    super
    if self.active and @item_max > 0 and @index >= 0
      if Input.repeat?(Input::DOWN)
        if (@column_max == 1 and Input.trigger?(Input::DOWN)) or
           @index < @item_max - @column_max
          $game_system.se_play($data_system.cursor_se)
          @index = (@index + @column_max) % @item_max
        end
      end
      if Input.repeat?(Input::UP)
        if (@column_max == 1 and Input.trigger?(Input::UP)) or
           @index >= @column_max
          $game_system.se_play($data_system.cursor_se)
          @index = (@index - @column_max + @item_max) % @item_max
        end
      end
      if Input.repeat?(Input::RIGHT)
        if @column_max >= 2 and @index < @item_max - 1
          $game_system.se_play($data_system.cursor_se)
          @index += 1
        end
      end
      if Input.repeat?(Input::LEFT)
        if @column_max >= 2 and @index > 0
          $game_system.se_play($data_system.cursor_se)
          @index -= 1
        end
      end
      if Input.repeat?(Input::R)
        if self.top_row + (self.page_row_max - 1) < (self.row_max - 1)
          $game_system.se_play($data_system.cursor_se)
          @index = [@index + self.page_item_max, @item_max - 1].min
          self.top_row += self.page_row_max
        end
      end
      if Input.repeat?(Input::L)
        if self.top_row > 0
          $game_system.se_play($data_system.cursor_se)
          @index = [@index - self.page_item_max, 0].max
          self.top_row -= self.page_row_max
        end
      end
    end
    if self.active and @help_window != nil
      update_help
    end
    update_cursor_rect
  end
end
