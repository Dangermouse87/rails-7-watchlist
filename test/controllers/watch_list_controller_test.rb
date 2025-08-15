require "test_helper"

class WatchListControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get watch_list_index_url
    assert_response :success
  end

  test "should get show" do
    get watch_list_show_url
    assert_response :success
  end

  test "should get new" do
    get watch_list_new_url
    assert_response :success
  end

  test "should get create" do
    get watch_list_create_url
    assert_response :success
  end
end
