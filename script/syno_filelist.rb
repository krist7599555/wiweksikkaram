require "faraday"
require "uri"
require "json"
require "csv"
require_relative "../lib/syno"

module SynoScript
  CONN = Faraday.new(url: "https://gofile-3552516854.sg4.quickconnect.to") do |f|
    f.request :url_encoded
    f.headers["Cookie"] = Syno::COOKIE
  end
end
puts SynoScript::CONN

class SynoFile
  attr_reader :path, :name, :metadata

  def initialize(path:, metadata: {})
    @path = path
    @name = File.basename(path)
    @metadata = metadata
    @metadata[:size_human] = "#{(metadata[:size] / 1_000_000.0).round(1)} MB"
  end

  def to_url
    SynoScript::CONN
      .build_request(:get) { |req|
        req.url Syno.download_link(path)
        req.options.on_data = proc { |chunk, size, env| puts "Received #{size} bytes" }
      }
      .to_env(SynoScript::CONN).url
  end

  def to_s
    raise "File not found #{@path} #{to_url}" unless exist?
    "File(\"#{@path}\", #{@metadata.slice(:size_human, :size, :type)})"
  end

  def exist?
    puts "check file: #{@path}"
    response = SynoScript::CONN.head(to_url("download"))
    response.success?
  end

  def self.to_csv(files)
    headers = ["folder", "name", "path", "size_human", "size", "type", "link", "exist"]
    CSV.generate(write_headers: true, headers: headers) do |csv|
      files.each do |file|
        raise "File not found" unless file.exist?
        csv << [
          File.basename(File.dirname(file.path)),
          file.name,
          file.path,
          file.metadata[:size_human],
          file.metadata[:size],
          file.metadata[:type],
          file.to_url("open"),
          true
        ]
      end
    end
  end
end

class SynoFolder
  attr_reader :path, :entires
  def initialize(path:)
    @path = path
    @entires = []
  end

  def load
    puts "load folder: #{@path}"
    response = SynoScript::CONN.get(Syno.list_folder_link(@path))
    raise "HTTP Error: #{response.status}" unless response.success?
    arr = response
      .body
      .then { JSON.parse(it) }
      .dig("data", "files")
      .map {
      it
        .except("additional")
        .merge(
          size: it["additional"]["size"],
          type: it["additional"]["type"]
        )
    }

    @entires = arr
      .slice(0, 3)
      .map do |f|
        if f["isdir"]
          SynoFolder.new(path: f["path"]).load
        else
          SynoFile.new(path: f["path"], metadata: f)
        end
      end
    self
  end

  def to_s
    require "active_support/core_ext/string/indent"
    "Folder(\"#{@path}\", [\n" + @entires.map(&:to_s).join(",\n").indent(2) + "\n])"
  end

  def [](key) = @entires[key]

  def flat
    result = []
    @entires.each do |entry|
      if entry.is_a?(SynoFolder)
        result.concat(entry.flat)
      else
        result << entry
      end
    end
    result
  end
end

puts SynoFolder
  .new(path: "/พระธรรมเทศนา_พระวิชัย_กัมมสุทโธ")
  .load

# SynoFolder
#   .new(path: "/พระธรรมเทศนา_พระวิชัย_กัมมสุทโธ")
#   .load.flat
#   .then { |files| SynoFile.to_csv(files) }
#   .then { |csv| File.write("syno_filelist.csv", csv) }
