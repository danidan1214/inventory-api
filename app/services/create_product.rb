class CreateProduct
  attr_reader :product

  def initialize(attributes)
    @attributes = attributes
    @product = Product.new(attributes)
  end

  def call
    product.save!
    product
  rescue ActiveRecord::RecordInvalid
    product
  end
end
