class Api::V1::OrdersController < ApplicationController
  include CurrentUserConcern
  before_action :require_login

  # Expects { items: [{ menu_item_id: 1, quantity: 2 }] }. The user comes from
  # the session and the prices from the database, never from the request.
  def create
    order = @current_user.orders.new
    items = params.permit(items: [:menu_item_id, :quantity])[:items] || []

    items.each do |item|
      menu_item = MenuItem.find(item[:menu_item_id])
      order.order_items.build(
        menu_item: menu_item,
        name: menu_item.name,
        price: menu_item.price,
        quantity: item[:quantity]
      )
    end

    if order.save
      render json: { id: order.id, total: order.total }, status: :created
    else
      render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotFound
    render json: { errors: ["A product in your cart is no longer available"] }, status: :unprocessable_entity
  end
end
