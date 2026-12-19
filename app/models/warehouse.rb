class Warehouse < ApplicationRecord
  has_many :stock_items, dependent: :destroy
  has_many :products, through: :stock_items

  validates :name, presence: true
  validates :code, presence: true, uniqueness: { case_sensitive: false },
                   format: { with: /\A[A-Z]{2,4}-\d{2}\z/ }

  before_validation { self.code = code.to_s.strip.upcase }

  def stock_for(product)
    stock_items.find_by(product: product)&.quantity.to_i
  end
end
