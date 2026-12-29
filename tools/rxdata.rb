# Conversión sin pérdida entre los .rxdata de RPG Maker XP (Ruby Marshal) y YAML.
# Lo usan tools/unpack y tools/pack. Requiere Ruby >= 3.0; no depende de RGSS.
require 'zlib'
require 'yaml'
require 'base64'

module RXData
  BIN = Encoding::BINARY
  module_function

  # --- Clases de RGSS con volcado propio (_dump/_load) ----------------------
  class ::Table
    attr_accessor :dim, :xs, :ys, :zs, :data
    def self._load(s)
      t = allocate
      t.dim, t.xs, t.ys, t.zs, _n, *t.data = s.unpack('l<5 s<*')
      t
    end
    def _dump(_lvl) = [dim, xs, ys, zs, data.size, *data].pack('l<5 s<*')
  end
  [:Color, :Tone].each do |n|
    Object.const_set(n, Class.new do
      attr_accessor :v
      def self._load(s) = allocate.tap { |o| o.v = s.unpack('E4') }
      def _dump(_lvl) = v.pack('E4')
    end)
  end

  def klass(path)
    path.split('::').inject(Object) do |mod, name|
      mod.const_defined?(name, false) ? mod.const_get(name, false) : mod.const_set(name, Class.new)
    end
  end

  def load_file(path)
    data = File.binread(path)
    begin
      Marshal.load(data)
    rescue ArgumentError => e
      raise unless e.message =~ %r{undefined class/module (\S+)}
      klass($1.sub(/::$/, ''))
      retry
    end
  end

  # --- Marshal -> estructura plana ------------------------------------------
  def num(f) = f == f.to_i ? f.to_i : f

  # Los objetos que aparecen dos veces en el fichero (p. ej. cada paso de una ruta
  # de movimiento, que RMXP guarda en el comando 209 y en su 509) se conservan como
  # el mismo objeto: en el YAML salen como ancla (&1) y alias (*1).
  def to_plain(o, memo = {}.compare_by_identity)
    return o if o.nil? || o == true || o == false || o.is_a?(Numeric)
    memo.fetch(o) { memo[o] = plain(o, memo) }
  end

  def plain(o, memo)
    case o
    when String
      s = o.dup.force_encoding('UTF-8')
      s.valid_encoding? ? s : { '__bin' => Base64.strict_encode64(o) }
    when Array then o.map { |x| to_plain(x, memo) }
    when Hash then o.to_h { |k, v| [to_plain(k, memo), to_plain(v, memo)] }
    when Table
      rows = o.data.each_slice([o.xs, 1].max).map { |r| r.join(' ') }
      layers = o.dim >= 3 ? rows.each_slice([o.ys, 1].max).to_a : rows
      { '__table' => [o.dim, o.xs, o.ys, o.zs], 'data' => layers }
    when Color then { '__color' => o.v.map { |f| num(f) } }
    when Tone then { '__tone' => o.v.map { |f| num(f) } }
    when Symbol then { '__sym' => o.to_s }
    else
      h = { '__class' => o.class.name }
      o.instance_variables.each { |iv| h[iv.to_s.delete_prefix('@')] = to_plain(o.instance_variable_get(iv), memo) }
      h
    end
  end

  # --- estructura plana -> objetos para Marshal -----------------------------
  def from_plain(o, memo = {}.compare_by_identity)
    return o if o.nil? || o == true || o == false || o.is_a?(Numeric)
    memo.fetch(o) { memo[o] = unplain(o, memo) }
  end

  def unplain(o, memo)
    case o
    when String then o.dup.force_encoding(BIN)   # binario: Marshal no añade codificación (Ruby 1.8 la ignora)
    when Array then o.map { |x| from_plain(x, memo) }
    when Hash
      if o.key?('__bin') then Base64.strict_decode64(o['__bin']).force_encoding(BIN)
      elsif o.key?('__sym') then o['__sym'].to_sym
      elsif o.key?('__color') then Color.allocate.tap { |c| c.v = o['__color'].map(&:to_f) }
      elsif o.key?('__tone') then Tone.allocate.tap { |c| c.v = o['__tone'].map(&:to_f) }
      elsif o.key?('__table')
        t = Table.allocate
        t.dim, t.xs, t.ys, t.zs = o['__table']
        t.data = o['data'].flatten.flat_map { |row| row.to_s.split.map(&:to_i) }
        t
      elsif o.key?('__class')
        obj = klass(o['__class']).allocate
        o.each { |k, v| obj.instance_variable_set("@#{k}", from_plain(v, memo)) unless k == '__class' }
        obj
      else o.to_h { |k, v| [from_plain(k, memo), from_plain(v, memo)] }
      end
    else o
    end
  end

  def to_yaml(obj) = YAML.dump(to_plain(obj), line_width: -1)
  def from_yaml(text) = from_plain(YAML.safe_load(text, aliases: true))

  # --- Scripts.rxdata <-> carpeta de .rb ------------------------------------
  def script_filename(index, title)
    safe = title.gsub(/[^\p{Alnum}_\-]+/u, '_').gsub(/\A_+|_+\z/, '')
    format('%03d_%s.rb', index, safe.empty? ? 'sin_titulo' : safe)
  end

  def unpack_scripts(rxdata, dir)
    FileUtils.mkdir_p(dir)
    index_path = File.join(dir, '_scripts.yaml')
    # Un script que ya tiene fichero lo conserva (se le reconoce por su id), para
    # que borrar o insertar uno no cambie el nombre de todos los que van detrás.
    known = File.exist?(index_path) ? YAML.safe_load(File.read(index_path, encoding: 'UTF-8')).to_h { |e| [e['id'], e['file']] } : {}
    taken = known.values
    index = load_file(rxdata).each_with_index.map do |(id, title, code), i|
      title = title.dup.force_encoding('UTF-8')
      file = known[id]
      unless file
        file = script_filename(i, title)
        file = file.sub(/\.rb\z/, "_#{id}.rb") if taken.include?(file)
        taken << file
      end
      File.binwrite(File.join(dir, file), Zlib::Inflate.inflate(code))
      { 'id' => id, 'title' => title, 'file' => file }
    end
    (Dir[File.join(dir, '*.rb')].map { |f| File.basename(f) } - index.map { |e| e['file'] }).each { |f| File.delete(File.join(dir, f)) }
    File.write(index_path, YAML.dump(index))
    index.size
  end

  def pack_scripts(dir, rxdata)
    index = YAML.safe_load(File.read(File.join(dir, '_scripts.yaml')))
    data = index.map do |e|
      [e['id'], e['title'].dup.force_encoding(BIN), Zlib::Deflate.deflate(File.binread(File.join(dir, e['file'])))]
    end
    File.binwrite(rxdata, Marshal.dump(data))
    index.size
  end
end
