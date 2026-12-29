class TransferStock
  def initialize(product:, from:, to:, user:, quantity:)
    @product = product
    @from = from
    @to = to
    @user = user
    @quantity = quantity.to_i
  end

  def call
    ActiveRecord::Base.transaction do
      AdjustStock.new(
        product: @product, warehouse: @from, user: @user,
        movement: { quantity: @quantity, movement_type: "outbound", reference: "TRANSFER" }
      ).call
      AdjustStock.new(
        product: @product, warehouse: @to, user: @user,
        movement: { quantity: @quantity, movement_type: "inbound", reference: "TRANSFER" }
      ).call
    end
  end
end
