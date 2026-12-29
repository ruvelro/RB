#=================================
#Main
#------------------------------------------------------------------
#=================================

begin
$showm = Win32API.new 'user32', 'keybd_event', %w(l l l l), ''
unless $DEBUG
 $showm.call(18,0,0,0)
 $showm.call(13,0,0,0)
 $showm.call(13,0,2,0)
 $showm.call(18,0,2,0) 
end
# Font used in windows 
$defaultfonttype = $fontface = $fontname = Font.default_name = "Lucida Console"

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
print("File #{filename} was not found.")
end
