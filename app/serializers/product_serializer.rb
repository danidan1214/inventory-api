class ProductSerializer
  def initialize(product)
    @product = product
  end

  def as_json(*)
    {
      id: @product.id,
      sku: @product.sku,
      name: @product.name,
      unit_price: @product.unit_price.to_f,
      low_stock_threshold: @product.low_stock_threshold,
      category: @product.category&.name,
      supplier: @product.supplier&.name
    }
  end
end
