#=================================
#Main
#------------------------------------------------------------------
#=================================

begin
# Fuente de las ventanas: DejaVu Sans Mono, que va en Fonts/ (libre y del mismo
# ancho que Lucida Console). mkxp-z la carga sola; el RPG Maker XP original no
# mira esa carpeta, así que se registra en Windows mientras dure el juego.
begin
  if RUBY_PLATFORM =~ /mswin|mingw/ && !Font.exist?("DejaVu Sans Mono")
    add_font = Win32API.new("gdi32", "AddFontResourceA", "p", "l")
    Dir["Fonts/*.ttf"].each { |f| add_font.call(f) }
  end
rescue Exception
end
# Si aun así no está, se queda la de 2007.
$defaultfonttype = $fontface = $fontname = Font.default_name =
  Font.exist?("DejaVu Sans Mono") ? "DejaVu Sans Mono" : "Lucida Console"

# Tamaño de la fuente
  $fontsize = 25
# シーンオブジェクト (タイトル画面) を作成
$scene = Scene_First.new
# $scene が有効な限り main メソッドを呼び出す
while $scene != nil
 $scene.main
end
Graphics.transition(20)
rescue Errno::ENOENT
# 例外 Errno::ENOENT を補足
# ファイルがオープンできなかった場合、メッセージを表示して終了する
filename = $!.message.sub("No such file or directory - ", "")
print("No se encontró el fichero #{filename}.")
end
