require "test_helper"

class PayFastControllerTest < ActionDispatch::IntegrationTest
  test "should get payment" do
    get pay_fast_payment_url
    assert_response :success
  end

  test "should get notify" do
    get pay_fast_notify_url
    assert_response :success
  end
end
