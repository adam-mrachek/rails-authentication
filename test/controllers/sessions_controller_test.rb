require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end

  test "without valid email" do
    post sessions_path, params: { email: "unknown" }

    assert_response :unprocessable_entity
  end

  test "with valid email and password" do
    post sessions_path, params: { email: "test@test.com", password: "password" }

    assert_response :success
  end
end
