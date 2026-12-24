require "test_helper"

class ProductAccessTest < ActionDispatch::IntegrationTest
  PATHS = %w[/api/v1/menu_items /api/v1/admin/menu_items]

  def log_in(user)
    post sessions_url, params: { user: { email: user.email, password: "password" } }, as: :json
  end

  def try_to_change_products(path)
    item = menu_items(:one)
    post path, params: { menu_item: { name: "New", price: 1 } }, as: :json
    yield
    patch "#{path}/#{item.id}", params: { menu_item: { price: 1 } }, as: :json
    yield
    delete "#{path}/#{item.id}", as: :json
    yield
  end

  test "visitors and customers can see products but not change them" do
    PATHS.each do |path|
      get path
      assert_response :success
      assert_no_difference("MenuItem.count") { try_to_change_products(path) { assert_response :unauthorized } }
    end

    log_in users(:one)
    PATHS.each do |path|
      assert_no_difference("MenuItem.count") { try_to_change_products(path) { assert_response :forbidden } }
    end
    assert_equal 88000, menu_items(:one).reload.price
  end

  test "an admin can add, edit and delete products" do
    log_in users(:two)
    path = "/api/v1/admin/menu_items"
    post path, params: { menu_item: { name: "Iphone_16", price: 200000 } }, as: :json
    assert_response :created
    id = response.parsed_body["id"]
    patch "#{path}/#{id}", params: { menu_item: { price: 190000 } }, as: :json
    assert_response :success
    assert_equal 190000, MenuItem.find(id).price
    delete "#{path}/#{id}", as: :json
    assert_response :no_content
  end

  test "the password hash is never sent to the browser" do
    log_in users(:one)
    assert response.parsed_body["logged_in"]
    assert_not_includes response.body, "password_digest"
    get logged_in_url
    assert_not_includes response.body, "password_digest"
    post registrations_url, params: { user: { email: "new@example.com", password: "password", password_confirmation: "password" } }, as: :json
    assert_equal "created", response.parsed_body["status"]
    assert_not_includes response.body, "password_digest"
    post "/api/v1/users", params: { user: { email: "new2@example.com", password: "password", admin: true } }, as: :json
    assert_response :created
    assert_not_includes response.body, "password_digest"
    assert_not User.find_by!(email: "new2@example.com").admin?
  end
end
