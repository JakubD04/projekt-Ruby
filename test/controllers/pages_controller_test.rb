require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get price_list" do
    get pages_price_list_url
    assert_response :success
  end

  test "should get contact" do
    get pages_contact_url
    assert_response :success
  end
end
