require "test_helper"

class UserPagesTest < ActionDispatch::IntegrationTest
  test "signup page has correct title and heading" do
    get signup_path
    assert_response :success

    assert_select "h1", "Sign up"

    assert_select "title", full_title("Sign up")
  end
end
