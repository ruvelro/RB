Dir.chdir("@RUN@")
L = File.open("load.log", "w")
def lg(s) L.puts(s); L.flush end
module Kernel
  def print(*a) lg("[print] " + a.join.to_s[0, 300]) end
  def p(*a) lg("[p] " + a.map { |x| x.inspect }.join(", ")[0, 300]) end
  def msgbox(*a) lg("[msgbox] " + a.join.to_s[0, 300]) end
end
%w[ruby_classic_wrap mkxp_wrap win32_wrap].each { |f| begin; eval(File.read("scripts/preload/#{f}.rb"), TOPLEVEL_BINDING, f); rescue Exception => e; lg("preload #{f}: #{e.class} #{e.message}"); end }
require 'zlib'
def load_data(f) File.open(f, 'rb') { |io| Marshal.load(io) } end
def save_data(o, f) File.open(f, 'wb') { |io| Marshal.dump(o, io) } end
System.mount("@RUN@/empty/Fonts", "Fonts")
(["Data"] + Dir["Graphics/*"] + Dir["Audio/*"]).each { |d| System.mount("@RUN@/#{d}", d) if File.directory?(d) }
begin; b = Bitmap.new("Graphics/Titles/Principal"); lg("bitmap sin extension ok #{b.width}x#{b.height}"); rescue Exception => e; lg("bitmap: #{e.class} #{e.message}"); end
begin; b = RPG::Cache.character("001-Fighter01", 0) rescue nil; rescue Exception; end
scripts = load_data("Data/Scripts.rxdata")
lg("#{scripts.size} scripts")
scripts[0...-1].each_with_index do |(id, name, z), i|
  code = Zlib::Inflate.inflate(z)
  code.force_encoding("UTF-8")
  lg("#{i} #{name}: no es UTF-8 valido") unless code.valid_encoding?
  begin
    eval(code, TOPLEVEL_BINDING, name)
  rescue SystemExit
    raise
  rescue Exception => e
    lg("#{i} #{name}: #{e.class}: #{e.message.to_s[0, 400]}")
  end
end
lg("scripts cargados")
if File.exist?("harness.rb")
  begin
    eval(File.read("harness.rb"), TOPLEVEL_BINDING, "harness.rb")
  rescue SystemExit
    raise
  rescue Exception => e
    lg("harness: #{e.class}: #{e.message} @ #{(e.backtrace || []).first(8).join(' < ')}")
  end
end
exit
