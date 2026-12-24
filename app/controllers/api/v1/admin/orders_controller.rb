class Api::V1::Admin::OrdersController < ApplicationController
  include CurrentUserConcern
  before_action :require_login
  before_action :require_admin

  def index
    orders = Order.includes(:user, :order_items).order(created_at: :desc)

    render json: orders.map { |order|
      {
        id: order.id,
        created_at: order.created_at,
        total: order.total,
        user: order.user.as_json(only: [:id, :full_name, :email]),
        items: order.order_items.as_json(only: [:id, :name, :price, :quantity])
      }
    }
  end
end
