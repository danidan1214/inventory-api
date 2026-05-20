class StockMovement < ApplicationRecord
  belongs_to :product
  belongs_to :warehouse
  belongs_to :user

  enum :movement_type, { inbound: "inbound", outbound: "outbound", adjustment: "adjustment", transfer: "transfer" }

  validates :quantity, numericality: { only_integer: true, other_than: 0 }
  validates :movement_type, presence: true
  validate :outbound_has_available_stock, if: :outbound?

  scope :recent, -> { order(created_at: :desc) }
  scope :for_product, ->(product) { where(product: product) }

  after_create :apply_to_stock

  private

  def outbound_has_available_stock
    available = StockItem.find_by(product: product, warehouse: warehouse)&.quantity.to_i
    return if available >= quantity.abs

    errors.add(:quantity, "exceeds available stock (#{available})")
  end

  def apply_to_stock
    item = StockItem.find_or_create_by!(product: product, warehouse: warehouse) do |record|
      record.quantity = 0
    end
    delta = outbound? ? -quantity.abs : quantity
    new_quantity = item.quantity + delta
    if new_quantity.negative?
      errors.add(:quantity, "would make stock negative")
      raise ActiveRecord::RecordInvalid, self
    end
    item.update!(quantity: new_quantity)
  end
end
