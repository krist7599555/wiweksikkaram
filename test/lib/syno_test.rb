require "test_helper"

class SynoTest < ActiveSupport::TestCase
  test "folder list" do
    # puts Syno.list_folder_link("/พระธรรมเทศนา_พระวิชัย_กัมมสุทโธ/พระวิชัย๒/030 ให้ศึกษาเหตุศึกษาผล - 02 เม.ย. 52 เย็น.mp3")
    from_web = "https://gofile-3552516854.sg4.quickconnect.to/sharing/webapi/entry.cgi?" + "api=SYNO.FolderSharing.List&method=list&version=2&offset=0&limit=1000&sort_by=%22name%22&sort_direction=%22ASC%22&action=%22enum%22&additional=%5B%22size%22%2C%22owner%22%2C%22time%22%2C%22perm%22%2C%22type%22%2C%22mount_point_type%22%5D&filetype=%22all%22&folder_path=%22%2F%E0%B8%9E%E0%B8%A3%E0%B8%B0%E0%B8%98%E0%B8%A3%E0%B8%A3%E0%B8%A1%E0%B9%80%E0%B8%97%E0%B8%A8%E0%B8%99%E0%B8%B2_%E0%B8%9E%E0%B8%A3%E0%B8%B0%E0%B8%A7%E0%B8%B4%E0%B8%8A%E0%B8%B1%E0%B8%A2_%E0%B8%81%E0%B8%B1%E0%B8%A1%E0%B8%A1%E0%B8%AA%E0%B8%B8%E0%B8%97%E0%B9%82%E0%B8%98%2F%E0%B8%9E%E0%B8%A3%E0%B8%B0%E0%B8%A7%E0%B8%B4%E0%B8%8A%E0%B8%B1%E0%B8%A2%E0%B9%99%22&_sharing_id=%22LfWerntKv%22"
    from_lib = Syno.list_folder_link("/พระธรรมเทศนา_พระวิชัย_กัมมสุทโธ/พระวิชัย๙")
    assert_equal from_web, from_lib
    res = HTTParty.get(from_lib, headers: {
      "Cookie" => "type=tunnel; sharing_sid=8gAeRiRemiK3pH9_QoaozmxprXbMzq1B"
    })
    assert res.success?
    assert_includes 'application/json; charset="UTF-8"', res.headers["content-type"]
    data = res.parsed_response
    assert_equal true, data["success"]
    assert_instance_of Array, data["data"]["files"]
  end

  test "file download" do
    # puts Syno.list_folder_link("/พระธรรมเทศนา_พระวิชัย_กัมมสุทโธ/พระวิชัย๒/030 ให้ศึกษาเหตุศึกษาผล - 02 เม.ย. 52 เย็น.mp3")
    from_web = "https://gofile-3552516854.sg4.quickconnect.to/fsdownload/webapi/file_download.cgi/030+%E0%B9%83%E0%B8%AB%E0%B9%89%E0%B8%A8%E0%B8%B6%E0%B8%81%E0%B8%A9%E0%B8%B2%E0%B9%80%E0%B8%AB%E0%B8%95%E0%B8%B8%E0%B8%A8%E0%B8%B6%E0%B8%81%E0%B8%A9%E0%B8%B2%E0%B8%9C%E0%B8%A5+-+02+%E0%B9%80%E0%B8%A1.%E0%B8%A2.+52+%E0%B9%80%E0%B8%A2%E0%B9%87%E0%B8%99.mp3?_sharing_id=LfWerntKv&api=SYNO.FolderSharing.Download&mode=open&version=2&dlink=2fe0b89ee0b8a3e0b8b0e0b898e0b8a3e0b8a3e0b8a1e0b980e0b897e0b8a8e0b899e0b8b25fe0b89ee0b8a3e0b8b0e0b8a7e0b8b4e0b88ae0b8b1e0b8a25fe0b881e0b8b1e0b8a1e0b8a1e0b8aae0b8b8e0b897e0b982e0b8982fe0b89ee0b8a3e0b8b0e0b8a7e0b8b4e0b88ae0b8b1e0b8a2e0b9922f30333020e0b983e0b8abe0b989e0b8a8e0b8b6e0b881e0b8a9e0b8b2e0b980e0b8abe0b895e0b8b8e0b8a8e0b8b6e0b881e0b8a9e0b8b2e0b89ce0b8a5202d20303220e0b980e0b8a12ee0b8a22e20353220e0b980e0b8a2e0b987e0b8992e6d7033"
    from_lib = Syno.download_link("/พระธรรมเทศนา_พระวิชัย_กัมมสุทโธ/พระวิชัย๒/030 ให้ศึกษาเหตุศึกษาผล - 02 เม.ย. 52 เย็น.mp3")
    assert_equal from_web, from_lib
    res = HTTParty.head(from_lib, headers: {
      "Cookie" => "type=tunnel; sharing_sid=8gAeRiRemiK3pH9_QoaozmxprXbMzq1B"
    })
    assert res.success?
    assert_includes "bytes", res.headers["accept-ranges"]
    assert_includes "audio/mpeg", res.headers["content-type"]
  end
end
