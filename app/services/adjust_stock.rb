class AdjustStock
  def initialize(product:, warehouse:, user:, quantity:, movement_type:, reference: nil, notes: nil)
    @product = product
    @warehouse = warehouse
    @user = user
    @quantity = quantity.to_i
    @movement_type = movement_type
    @reference = reference
    @notes = notes
  end

  def call
    movement = StockMovement.new(attributes)
    movement.save!
    ActivityLogger.log(
      action: "stock.#{movement.movement_type}",
      user: @user,
      record: movement,
      metadata: { product_id: @product.id, quantity: @quantity }
    )
    movement
  rescue ActiveRecord::RecordInvalid => e
    Rails.logger.warn("Stock adjustment failed: #{e.message}")
    raise
  end

  private

  def attributes
    {
      product: @product,
      warehouse: @warehouse,
      user: @user,
      quantity: @quantity,
      movement_type: @movement_type,
      reference: @reference,
      notes: @notes
    }
  end
end
