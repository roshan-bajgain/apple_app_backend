require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @customer = users(:one)
    @admin = users(:two)
    @item = menu_items(:one)
  end

  def log_in(user)
    post sessions_url, params: { user: { email: user.email, password: "password" } }, as: :json
    assert response.parsed_body["logged_in"]
  end

  def place_order(items, extra = {})
    post api_v1_orders_url, params: { items: items }.merge(extra), as: :json
  end

  test "an admin sees which user placed each order" do
    log_in @customer
    place_order [{ menu_item_id: @item.id, quantity: 2 }, { menu_item_id: menu_items(:two).id, quantity: 1 }]
    assert_response :created
    delete logout_url

    log_in @admin
    get api_v1_admin_orders_url
    assert_response :success

    order = response.parsed_body.sole
    assert_equal({ "id" => @customer.id, "full_name" => @customer.full_name, "email" => @customer.email }, order["user"])
    assert_equal 271000, order["total"].to_d
    assert_equal [["Iphone_11", 2], ["Iphone_12", 1]], order["items"].map { |i| i.values_at("name", "quantity") }.sort
  end

  test "the user and price cannot be set by the request" do
    log_in @customer
    place_order [{ menu_item_id: @item.id, quantity: 1, price: 1 }], user_id: @admin.id
    assert_response :created
    assert_equal @customer, Order.last.user
    assert_equal 88000, Order.last.total
  end

  test "ordering needs a login" do
    assert_no_difference("Order.count") { place_order [{ menu_item_id: @item.id, quantity: 1 }] }
    assert_response :unauthorized
  end

  test "bad orders are rejected" do
    log_in @customer
    assert_no_difference("Order.count") do
      place_order []
      assert_response :unprocessable_entity
      place_order [{ menu_item_id: @item.id, quantity: 0 }]
      assert_response :unprocessable_entity
      place_order [{ menu_item_id: 0, quantity: 1 }]
      assert_response :unprocessable_entity
    end
  end

  test "only admins can list orders" do
    get api_v1_admin_orders_url
    assert_response :unauthorized
    log_in @customer
    get api_v1_admin_orders_url
    assert_response :forbidden
  end

  test "an order keeps its items when the product is deleted" do
    log_in @customer
    place_order [{ menu_item_id: @item.id, quantity: 1 }]
    @item.destroy!
    assert_equal "Iphone_11", Order.last.order_items.sole.name
  end
end
