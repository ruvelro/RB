# Acceso a src/data como estructuras planas (Hash/Array), para lint y migraciones.
require 'yaml'

# Que el resultado no dependa del idioma configurado en la máquina.
Encoding.default_external = Encoding::UTF_8

module GameData
  ROOT = File.expand_path('..', __dir__)
  SRC  = File.join(ROOT, 'src')
  module_function

  def path(name) = File.join(SRC, 'data', "#{name}.yaml")
  def load(name) = YAML.safe_load(File.read(path(name), encoding: 'UTF-8'), aliases: true)
  def save(name, obj) = File.write(path(name), YAML.dump(obj, line_width: -1))

  def map_ids = Dir[File.join(SRC, 'data', 'Map[0-9]*.yaml')].sort.map { |f| File.basename(f)[/\d+/].to_i }
  def map_name(id) = format('Map%03d', id)
  def maps = map_ids.to_h { |id| [id, load(map_name(id))] }

  # Recorre todas las listas de comandos: páginas de eventos de mapa, eventos comunes y páginas de tropa.
  # Cede (dónde, lista, contexto).
  def each_list(maps: self.maps, common: load('CommonEvents'), troops: load('Troops'))
    maps.each do |mid, m|
      m['events'].sort.each do |eid, ev|
        ev['pages'].each_with_index do |pg, i|
          yield format('Map%03d/EV%03d/p%d', mid, eid, i + 1), pg['list'], { map: mid, event: ev, page: pg }
        end
      end
    end
    common.compact.each { |c| yield "CE#{c['id']}", c['list'], { common: c } }
    troops.compact.each do |t|
      t['pages'].each_with_index { |pg, i| yield "Troop#{t['id']}/p#{i + 1}", pg['list'], { troop: t, page: pg } }
    end
  end

  def scripts_text
    Dir[File.join(SRC, 'scripts', '*.rb')].sort.map { |f| File.binread(f).force_encoding('UTF-8').scrub }.join("\n")
  end
end
