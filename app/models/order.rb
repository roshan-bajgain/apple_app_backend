class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  validates :order_items, presence: true

  def total
    order_items.sum { |item| item.price * item.quantity }
  end
end
