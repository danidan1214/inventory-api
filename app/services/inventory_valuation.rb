class InventoryValuation
  def initialize(warehouse: nil)
    @warehouse = warehouse
  end

  def call
    items = StockItem.includes(:product).all
    items = items.where(warehouse: @warehouse) if @warehouse
    total = items.sum { |item| item.quantity * item.product.unit_price }
    details = items.map do |item|
      {
        sku: item.product.sku,
        product: item.product.name,
        quantity: item.quantity,
        unit_price: item.product.unit_price.to_f,
        subtotal: (item.quantity * item.product.unit_price).to_f
      }
    end
    { total: total.to_f, currency: "USD", items: details }
  end
end
