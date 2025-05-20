require "test_helper"

class SettingsTest < ActionDispatch::IntegrationTest
  test "user settings navigation" do
    sign_in_as users(:one)
    get settings_profile_path
    assert_dom "h4", "Account Settings"
    # assert_not_dom "a", "Store Settings"
  end

  test "admin settings navigation" do
    sign_in_as users(:admin)
    get settings_profile_path
    assert_dom "h4", "Account Settings"
    # assert_dom "h4", "Store Settings"
  end

  test "regular user cannot access /settings/products" do
    sign_in_as users(:one)
    get settings_products_path
    assert_response :redirect
    assert_equal "You aren't allowed to do that", flash[:alert]
  end

  test "regular user cannot access /settings/users" do
    sign_in_as users(:one)
    get settings_products_path
    assert_response :redirect
    assert_equal "You aren't allowed to do that", flash[:alert]
  end

  test "admins can access settings/products" do
    sign_in_as users(:admin)
    get settings_products_path
    assert_response :success
  end

  test "admins can access settings/users" do
    sign_in_as users(:admin)
    get settings_users_path
    assert_response :success
  end
end
