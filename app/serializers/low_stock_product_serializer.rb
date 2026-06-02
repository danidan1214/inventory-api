class LowStockProductSerializer
  def initialize(product)
    @product = product
  end

  def as_json(*)
    {
      sku: @product.sku,
      name: @product.name,
      quantity: @product.total_quantity,
      threshold: @product.low_stock_threshold
    }
  end
end
