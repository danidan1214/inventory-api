class CreateProduct
  attr_reader :product

  def initialize(attributes)
    @attributes = attributes
    @product = Product.new(attributes)
  end

  def call
    normalize_sku!
    product.save!
    product
  rescue ActiveRecord::RecordInvalid
    product
  end

  private

  def normalize_sku!
    product.sku = product.sku.to_s.strip.upcase.presence
  end
end
