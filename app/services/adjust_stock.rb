class AdjustStock
  def initialize(product:, warehouse:, user:, movement: {})
    @product = product
    @warehouse = warehouse
    @user = user
    @movement = movement.with_indifferent_access
  end

  def call
    record = build_movement
    record.save!
    ActivityLogger.log(
      action: "stock.#{record.movement_type}",
      user: @user,
      record: record,
      metadata: { product_id: @product.id, quantity: @movement[:quantity].to_i }
    )
    record
  rescue ActiveRecord::RecordInvalid => e
    Rails.logger.warn("Stock adjustment failed: #{e.message}")
    raise
  end

  private

  def build_movement
    StockMovement.new(
      product: @product,
      warehouse: @warehouse,
      user: @user,
      quantity: @movement[:quantity].to_i,
      movement_type: @movement[:movement_type],
      reference: @movement[:reference],
      notes: @movement[:notes]
    )
  end
end
