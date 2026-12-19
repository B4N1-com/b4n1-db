# frozen_string_literal: true

# b4n1-db Ruby SDK — thin wrapper over the `b4n1-db` binary.
# All storage, SQL, graph, vector and audit logic lives in the binary; this
# library only invokes it.
require "json"
require "fileutils"
require "open3"
require_relative "resolver"

require_relative "b4n1db/engines"

module B4n1Db
  VERSION = "0.2.1"

  class Error < StandardError; end
  class BinaryNotFound < Error; end

  # Platform → file name inside the gem's bin/ dir. Must match the names
  # scripts/bundle-sdk-binaries.sh writes (one list, four readers).
  BUNDLED = {
    ["x86_64-linux", "x86_64-linux-gnu", "x86_64-linux-musl"] => "b4n1-db-linux-amd64",
    ["aarch64-linux", "aarch64-linux-gnu", "aarch64-linux-musl"] => "b4n1-db-linux-arm64",
    ["x86_64-darwin", "x86_64-darwin20"] => "b4n1-db-macos-x64",
    ["arm64-darwin", "arm64-darwin23"] => "b4n1-db-macos-arm64",
    ["x64-mingw-ucrt", "x64-mingw32"] => "b4n1-db-windows-amd64.exe"
  }.each_with_object({}) { |(plats, name), acc| plats.each { |p| acc[p] = name } }

  # Resolves the binary: B4N1_DB_BIN, then the copy bundled in this gem, then
  # PATH. The bundled copy is what lets `gem install b4n1-db` work with no
  # extra download.
  # Ruta del motor: B4N1_DB_BIN o el asset del release, verificado y cacheado.
  # Sin bin/ empotrado ni adivinar por PATH.
  def self.binary
    B4n1DbResolver.binary_path
  end

  # Prepara la ruta del store para el motor nuevo.
  #
  # - Un DIRECTORIO es un store sled antiguo: se migra UNA vez con el sidecar
  #   `b4n1-db migrate`, dejando ANTES un backup intacto. Si tras migrar sigue
  #   siendo un directorio se falla loud: nunca se abre el motor nuevo sobre
  #   datos viejos.
  # - Un store nuevo (sin extension) nace con la extension default `.BDB`.
  def self.prepare_store(path)
    if File.directory?(path)
      return path if File.file?(File.join(path, "store.bdb")) # redb store

      if File.file?(File.join(path, "conf")) && File.file?(File.join(path, "db"))
        raise Error, "legacy sled store #{path}: migrate it with the b4n1-db-migrate sidecar before opening"
      end
      return path # fresh directory: the binary creates store.bdb inside
    end
    path += ".BDB" if File.extname(path).empty? # extension default de stores nuevos
    path
  end

  # Handle to a database directory.
  class DB
    attr_reader :path, :kv, :sql, :graph, :doc, :queue, :vector, :audit, :migration, :transfer

    def initialize(path = "./data")
      @path = B4n1Db.prepare_store(path)
      @kv = Kv.new(self)
      @sql = Sql.new(self)
      @graph = Graph.new(self)
      @doc = Doc.new(self)
      @queue = Queue.new(self)
      @vector = Vector.new(self)
      @audit = Audit.new(self)
      @migration = Migration.new(self)
      @transfer = Transfer.new(self)
    end

    def stats
      JSON.parse(invoke("stats"))
    end

    # Alias of `db.kv.put(...)`, kept from 0.1.
    def put(key, value)
      @kv.put(key, value)
      true
    end

    # Alias of `db.kv.get(...)`, kept from 0.1.
    def get(key)
      @kv.get(key)
    end

    def demo
      run(false, "demo")
    end

    # Run a verb and return its `--json` answer as text (engines parse it).
    def invoke(*args)
      run(true, *args)
    end

    private

    def run(json_out, *args)
      cmd = [B4n1Db.binary, "--db", @path]
      cmd << "--json" if json_out
      cmd.concat(args)
      out, err, status = Open3.capture3(*cmd)
      raise Error, (err.strip.empty? ? out.strip : err.strip) unless status.success?

      out
    end
  end
end
