class Window_Money < Window_Base
# ------------------------------------
def initialize
  super(512, 288, 128, 96)
  self.contents = Bitmap.new(width - 32, height - 32)
  self.contents.font.name = $defaultfonttype
  self.contents.font.size = 25 
  @bet = 0
  refresh(@bet)
end
# ------------------------------------
def refresh(bet)
  @bet = bet
  self.contents.clear
  self.contents.font.color = normal_color
  self.contents.draw_text(0, 0, 96, 32, $game_party.gold.to_s,2)
  self.contents.draw_text(0, 32, 96, 32, @bet.to_s, 2)
end
end