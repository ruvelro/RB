#==============================================================================
#  Window_ShopBuy
#------------------------------------------------------------------------------
# Es la lista que muesta la lista de las mercancias que puede ser comprado en una tienda
#==============================================================================

class Window_ShopBuy < Window_Selectable
  #--------------------------------------------------------------------------
  # - Inicializar Objeto
  #     shop_goods : Mercancias
  #--------------------------------------------------------------------------
  def initialize(shop_goods)
    super(0, 128, 368, 352)
    @shop_goods = shop_goods
    refresh
    self.index = 0
  end
  #--------------------------------------------------------------------------
  #- Adquisiciún del Objeto
  #--------------------------------------------------------------------------
  def item
    return @data[self.index]
  end
  #--------------------------------------------------------------------------
  # - Refrescar
  #--------------------------------------------------------------------------
  def refresh
    if self.contents != nil
      self.contents.dispose
      self.contents = nil
    end
    @data = []
    for goods_item in @shop_goods
      case goods_item[0]
      when 0
        @data.push($data_items[goods_item[1]])
      when 1
        @data.push($data_weapons[goods_item[1]])
      when 2
        @data.push($data_armors[goods_item[1]])
      end
    end
    # Número de Objetos. Si no es cero se creara un mapa de bits y se dibujaran los objetos.
    @item_max = @data.size
    if @item_max > 0
      self.contents = Bitmap.new(width - 32, row_max * 32)
          self.contents.font.name = $fontface
    self.contents.font.size = $fontsize
      for i in 0...@item_max
        draw_item(i)
      end
    end
  end
  #--------------------------------------------------------------------------
  # - Dibujado de un Objeto
  #     index : Número del Objeto
  #--------------------------------------------------------------------------
  def draw_item(index)
    item = @data[index]
    # La cantidad de objetos adquiridos poseidos
    case item
    when RPG::Item
      number = $game_party.item_number(item.id)
    when RPG::Weapon
      number = $game_party.weapon_number(item.id)
    when RPG::Armor
      number = $game_party.armor_number(item.id)
    end
    # El número de objetos poseidos debajo del dinero en mano.Si no tienes 99 aparecera en color normal (el precio)
    # En otro caso, se pondra un color de caracter inv?lido
    if item.price <= $game_party.gold and number < 99
      self.contents.font.color = normal_color
    else
      self.contents.font.color = disabled_color
    end
    x = 4
    y = index * 32
    rect = Rect.new(x, y, self.width - 32, 32)
    self.contents.fill_rect(rect, Color.new(0, 0, 0, 0))
    bitmap = RPG::Cache.icon(item.icon_name)
    opacity = self.contents.font.color == normal_color ? 255 : 128
    self.contents.blt(x, y + 4, bitmap, Rect.new(0, 0, 24, 24), opacity)
    self.contents.draw_text(x + 28, y, 212, 32, item.name, 0)
    self.contents.draw_text(x + 240, y, 88, 32, item.price.to_s, 2)
  end
  #--------------------------------------------------------------------------
  # - Renovar Texto de ayuda
  #--------------------------------------------------------------------------
  def update_help
    @help_window.set_text(self.item == nil ? "" : self.item.description)
  end
end

