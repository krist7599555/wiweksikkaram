require "test_helper"

class SynoFilesControllerStreamTest < ActionDispatch::IntegrationTest
  setup do
    @syno_file = syno_files(:syno_file_1445)
    @syno_files = [
      syno_files(:syno_file_1445),
      syno_files(:syno_file_1805)
    ]
  end

  test "should get index" do
    get syno_files_url
    assert_response :success
  end

  test "should get new" do
    get new_syno_file_url
    assert_response :success
  end

  # test "should create syno_file" do
  #   assert_difference("SynoFile.count") do
  #     post syno_files_url, params: {syno_file: {date: @syno_file.date, deprecated_id: @syno_file.deprecated_id, detail: @syno_file.detail, full_path: @syno_file.full_path, location: @syno_file.location, schedule_time: @syno_file.schedule_time, size_byte: @syno_file.size_byte, syno_id: @syno_file.syno_id, title: @syno_file.title}}
  #   end

  #   assert_redirected_to syno_file_url(SynoFile.last)
  # end

  test "should show syno_file" do
    get syno_file_url(@syno_file)
    assert_response :success
  end

  test "should get stream" do
    [
      # "https://dropbox.deploys-files.app/1uyhB0r5RbaZWi6_3SwoSc9ur-6ntoR8ABK4rSr3RFnL0Py3_34jP4SyaFzxu38VmIYtb292xtRnyICqJ-x7XPA",
      @syno_files[0],
      @syno_files[1]
    ].each do |syno|
      get stream_syno_file_url(syno), headers: {Range: "bytes=0-1023"}
      assert_equal 206, response.status
      assert_equal "1024", response.headers["content-length"]
      assert_match "bytes 0-1023/", response.headers["content-range"]
      assert_equal 1024, response.body.size
    end
  end

  test "should get stream 2" do
    get stream_syno_file_url(@syno_file), headers: {Range: "bytes=1000-3000"}
    assert_equal 206, response.status
    assert_equal "2001", response.headers["content-length"]
    assert_equal "bytes 1000-3000/97779461", response.headers["content-range"]
    assert_equal 2001, response.body.size
  end
end
