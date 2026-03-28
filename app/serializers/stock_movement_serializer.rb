class StockMovementSerializer
  def initialize(movement)
    @movement = movement
  end

  def as_json(*)
    {
      id: @movement.id,
      product: @movement.product.name,
      warehouse: @movement.warehouse.code,
      movement_type: @movement.movement_type,
      quantity: @movement.quantity,
      created_at: @movement.created_at.iso8601
    }
  end
end
