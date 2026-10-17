class ProductSerializer
  def initialize(product)
    @product = product
  end

  def as_json(*)
    {
      id: @product.id,
      sku: @product.sku,
      name: @product.name,
      description: @product.description,
      unit_price: @product.unit_price.to_f,
      low_stock_threshold: @product.low_stock_threshold,
      in_stock: @product.total_quantity,
      low_stock: @product.low_stock?,
      category: @product.category&.name,
      supplier: @product.supplier&.name
    }
  end
end
