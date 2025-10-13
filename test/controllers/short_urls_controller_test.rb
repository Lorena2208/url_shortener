require "test_helper"

class ShortUrlsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get short_urls_index_url
    assert_response :success
  end

  test "should get new" do
    get short_urls_new_url
    assert_response :success
  end

  test "should get create" do
    get short_urls_create_url
    assert_response :success
  end

  test "should get edit" do
    get short_urls_edit_url
    assert_response :success
  end

  test "should get update" do
    get short_urls_update_url
    assert_response :success
  end

  test "should get destroy" do
    get short_urls_destroy_url
    assert_response :success
  end
end
