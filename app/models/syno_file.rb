require "uri"
require_relative "../../lib/syno"

class SynoFile < ApplicationRecord
  def direct_link
    Syno.download_link(full_path)
  end

  def size_mb
    "#{(size_byte / 1_000_000.0).round(1)} MB"
  end
end
