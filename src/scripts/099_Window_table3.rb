class Window_Table3 < Window_Selectable

def initialize
  super(0, 64, 512, 416)
  self.contents = Bitmap.new(width - 32, height - 24)
  self.contents.font.name = $defaultfonttype
  self.contents.font.size = 25
  @item_max = 48
  @column_max = 3
  refresh
  self.index = 0    
end
#--------------------------------------------------------------------------
def refresh

  s1 = "1-18"
  s2 = "19-36"
  s3 = ""
  s4 = "Pares"
  s5 = "Impares"
  s6 = ""
  s7 = "1.ª docena"
  s8 = "2.ª docena"
  s9 = "3.ª docena"
  s10 = "Columna 1"
  s11 = "Columna 2"
  s12 = "Columna 3"
  
  @commands = [s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,s11,s12]      

  self.contents.clear
  
  for i in 0...@item_max
    if i < 12
      draw_item1(i)
    else
      j = i-11
      draw_item2(i,j)
    end
  end

end

def draw_item1(index)
  x = 4 + index % 3 * (160+12)
  y = index / 3 * 24
  rect = Rect.new(x, y, self.width / @column_max - 32, 24)
  self.contents.fill_rect(rect, Color.new(0, 0, 0, 0))
  self.contents.draw_text(rect, @commands[index])
end

def draw_item2(index,ctr)
  x = 4 + index % 3 * (160+12)
  y = index / 3 * 24
  rect = Rect.new(x, y, self.width / @column_max - 32, 24)
  self.contents.fill_rect(rect, Color.new(0, 0, 0, 0))
  self.contents.draw_text(rect, ctr.to_s)
end

def update_cursor_rect
  x = 4 + index % 3 * (160+12)
  y = index / 3 * 24
  self.cursor_rect.set(x, y, self.width / @column_max - 32, 24)
end

end
