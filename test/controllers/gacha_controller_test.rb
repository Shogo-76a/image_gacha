require "test_helper"

class GachaControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get gacha_index_url
    assert_response :success
  end
end
