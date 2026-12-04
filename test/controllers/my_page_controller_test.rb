require "test_helper"

class MyPageControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get my_page_show_url
    assert_response :success
  end

  test "should get edit" do
    get my_page_edit_url
    assert_response :success
  end

  test "should get update" do
    get my_page_update_url
    assert_response :success
  end
end
