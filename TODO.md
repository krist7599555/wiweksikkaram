- [] made
  `curl -v -H "Range: bytes=0-1023" https://wiweksikkaram.thekrist.com/syno_files/497/stream -o /dev/null` 
  
  output accept byte range like 
  
  `curl -v -H "Range: bytes=0-1023" -H "Cookie: type=tunnel; sharing_sid=4ywG91Z69x-hgDPgJ4gnwrdXHBICQeIT" "https://gofile-3552516854.sg4.quickconnect.to/fsdownload/webapi/file_down
load.cgi/60-3-1-+%E0%B8%81%E0%B8%B2%E0%B8%A3%E0%B8%A7%E0%B8%B2%E0%B8%87%E0%B9%83%E0%B8%88%E0%B9%80%E0%B8%9B%E0%B9%87%E0%B8%99%E0%B8%81%E0%B8%A5%E0%B8%B2%E0%B8%87%E0%B9%83%E0%B8%99%E0%B8%81%E0%B8%B2%E0%B8%A3
%E0%B8%95%E0%B8%B1%E0%B8%94%E0%B8%AA%E0%B8%B4%E0%B8%99%E0%B8%84%E0%B8%94%E0%B8%B5-1%E0%B8%A1%E0%B8%B5.%E0%B8%84.60%28%E0%B8%AA%E0%B8%96%E0%B8%B2%E0%B8%9A%E0%B8%B1%E0%B8%99%E0%B8%9E%E0%B8%B1%E0%B8%92%E0%B8%9
9%E0%B8%B2%E0%B8%AF%E0%B8%95%E0%B8%B8%E0%B8%A5%E0%B8%B2%E0%B8%81%E0%B8%B2%E0%B8%A3%29.mp3?_sharing_id=LfWerntKv&api=SYNO.FolderSharing.Download&mode=open&version=2&dlink=2fe0b89ee0b8a3e0b8b0e0b898e0b8a3e0b8
a3e0b8a1e0b980e0b897e0b8a8e0b899e0b8b25fe0b89ee0b8a3e0b8b0e0b8a7e0b8b4e0b88ae0b8b1e0b8a25fe0b881e0b8b1e0b8a1e0b8a1e0b8aae0b8b8e0b897e0b982e0b8982f323536302f36302d332d312d20e0b881e0b8b2e0b8a3e0b8a7e0b8b2e0b8
87e0b983e0b888e0b980e0b89be0b987e0b899e0b881e0b8a5e0b8b2e0b887e0b983e0b899e0b881e0b8b2e0b8a3e0b895e0b8b1e0b894e0b8aae0b8b4e0b899e0b884e0b894e0b8b52d31e0b8a1e0b8b52ee0b8842e363028e0b8aae0b896e0b8b2e0b89ae0b8
b1e0b899e0b89ee0b8b1e0b892e0b899e0b8b2e0b8afe0b895e0b8b8e0b8a5e0b8b2e0b881e0b8b2e0b8a3292e6d7033" -o /dev/null`

  ```
  * Request completely sent off
  < HTTP/2 206 
  < accept-ranges: bytes
  < content-length: 1024
  < content-range: bytes 0-1023/97779461
  < content-type: audio/mpeg
  < date: Mon, 15 Dec 2025 06:57:13 GMT
  < etag: "6157c91c-5d3ff05"
  < last-modified: Sat, 02 Oct 2021 02:51:08 GMT
  < server: nginx
  < 
  { [1024 bytes data]
  100  1024  100  1024    0     0   3833      0 --:--:-- --:--:-- --:--:--  3835
  ```

  should output 1024 byte