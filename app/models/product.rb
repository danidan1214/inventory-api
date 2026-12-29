class Product < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :supplier, optional: true
  has_many :stock_items, dependent: :destroy
  has_many :stock_movements, dependent: :destroy

  validates :sku, presence: true, uniqueness: { case_sensitive: false },
                  format: { with: /\A[A-Z0-9-]{4,20}\z/ }
  validates :name, presence: true, length: { maximum: 120 }
  validates :unit_price, numericality: { greater_than_or_equal_to: 0 }
  validates :low_stock_threshold, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :search, ->(term) { where("sku ILIKE :q OR name ILIKE :q", q: "%#{term}%") }
  scope :by_category, ->(category_id) { where(category_id: category_id) }

  before_validation :normalize_sku

  def total_quantity
    return stock_items.sum(&:quantity) if stock_items.loaded?

    stock_items.sum(:quantity)
  end

  def low_stock?
    total_quantity < low_stock_threshold
  end

  def self.low_stock
    joins(:stock_items)
      .group(:id)
      .having("SUM(stock_items.quantity) < products.low_stock_threshold")
  end

  private

  def normalize_sku
    self.sku = sku.to_s.strip.upcase
  end
end
