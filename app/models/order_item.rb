class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :menu_item, optional: true

  validates :name, :price, presence: true
  validates :quantity, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 1000 }
end
