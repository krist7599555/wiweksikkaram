# syno.rb
require "httparty"
require "json"
require "uri"
require "yaml"

# Devtool at
# https://gofile-3552516854.sg4.quickconnect.to/sharing/LfWerntKv
module Syno
  COOKIE = "type=tunnel; sharing_sid=4ywG91Z69x-hgDPgJ4gnwrdXHBICQeIT"
  # SYNO.webfm.utils.bin2hex
  def self.bin2hex(str)
    str
      .gsub("\r\n", "\n")
      .encode("UTF-8")
      .bytes
      .map { |b| "%02x" % b }
      .join
  end

  # SYNO.webfm.utils.replaceDLNameSpecChars
  def self.replace_dl_name_spec_chars(str, windows: false)
    pattern =
      if windows
        /[\/\\:?><*"|]/
      else
        /[\/\\:]/
      end

    str.gsub(pattern, "-")
  end

  # SYNO.FolderSharing.List
  def self.list_folder_link(path)
    [
      "https://gofile-3552516854.sg4.quickconnect.to/sharing/webapi/entry.cgi",
      "?api=SYNO.FolderSharing.List",
      "&method=list",
      "&version=2",
      "&offset=0&limit=1000",
      "&sort_by=%22name%22&sort_direction=%22ASC%22&action=%22enum%22&additional=%5B%22size%22%2C%22owner%22%2C%22time%22%2C%22perm%22%2C%22type%22%2C%22mount_point_type%22%5D&filetype=%22all%22",
      "&folder_path=",
      "\"#{path}\""
        # .then { Syno.replace_dl_name_spec_chars it }
        .then { URI.encode_www_form_component it },
      "&_sharing_id=%22LfWerntKv%22"
    ].join("")
  end

  # SYNO.FolderSharing.Download
  # direct download link
  def self.download_link(path)
    [
      "https://gofile-3552516854.sg4.quickconnect.to/fsdownload/webapi/file_download.cgi/",
      path
        .then { File.basename it }
        .then { Syno.replace_dl_name_spec_chars it }
        .then { URI.encode_www_form_component it },
      "?_sharing_id=LfWerntKv",
      "&api=SYNO.FolderSharing.Download",
      "&mode=open",
      "&version=2",
      "&dlink=",
      Syno.bin2hex(path)
    ].join("")
  end
end
