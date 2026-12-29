#-----------------------------------------------------------------
class Scene_First
#-----------------------------------------------------------------
 def main
   b1 = Sprite.new
   b1.bitmap = RPG::Cache.picture("First_back")
   time = 45
   Graphics.transition(4)
   
   while $scene == self
     Graphics.update
     if time > 0 then time-=1
       redo end
     if b1.opacity > 0 then b1.opacity -= 3
       redo end
     $scene = Scene_Title.new
   end
   Graphics.freeze
   b1.dispose
 end
#-----------------------------------------------------------------
end
#-----------------------------------------------------------------