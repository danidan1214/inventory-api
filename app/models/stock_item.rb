class StockItem < ApplicationRecord
  belongs_to :product
  belongs_to :warehouse

  validates :quantity, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :warehouse_id, uniqueness: { scope: :product_id }

  scope :in_stock, -> { where("quantity > 0") }
  scope :empty, -> { where(quantity: 0) }

  def add!(amount)
    update!(quantity: quantity + amount)
  end
end
