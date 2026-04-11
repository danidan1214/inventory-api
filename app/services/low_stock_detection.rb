class LowStockDetection
  def initialize(warehouse: nil)
    @warehouse = warehouse
  end

  def call
    products = scope
    products.select(&:low_stock?).each do |product|
      create_alert(product)
    end
  end

  private

  def scope
    relation = Product.includes(:stock_items)
    @warehouse ? relation.where(stock_items: { warehouse_id: @warehouse.id }) : relation
  end

  def create_alert(product)
    Alert.create!(
      title: "Low stock: #{product.name}",
      message: "Current stock #{product.total_quantity} is below threshold #{product.low_stock_threshold}",
      severity: product.total_quantity.zero? ? "critical" : "warning",
      product: product
    )
  end
end
