require "test_helper"

class SynoFilesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @syno_file = syno_files(:one)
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

  # test "should get edit" do
  #   get edit_syno_file_url(@syno_file)
  #   assert_response :success
  # end

  # test "should update syno_file" do
  #   patch syno_file_url(@syno_file), params: {syno_file: {date: @syno_file.date, deprecated_id: @syno_file.deprecated_id, detail: @syno_file.detail, full_path: @syno_file.full_path, location: @syno_file.location, schedule_time: @syno_file.schedule_time, size_byte: @syno_file.size_byte, syno_id: @syno_file.syno_id, title: @syno_file.title}}
  #   assert_redirected_to syno_file_url(@syno_file)
  # end

  # test "should destroy syno_file" do
  #   assert_difference("SynoFile.count", -1) do
  #     delete syno_file_url(@syno_file)
  #   end

  #   assert_redirected_to syno_files_url
  # end
end
