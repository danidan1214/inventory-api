require "rails_helper"

RSpec.describe AdjustStock do
  let(:product) { create(:product) }
  let(:warehouse) { create(:warehouse) }
  let(:user) { create(:user) }

  before { create(:stock_item, product: product, warehouse: warehouse, quantity: 15) }

  it "updates stock quantity" do
    described_class.new(
      product: product, warehouse: warehouse, user: user,
      movement: { quantity: 5, movement_type: "outbound" }
    ).call
    expect(product.total_quantity).to eq(10)
  end

  it "raises when stock is insufficient" do
    expect do
      described_class.new(
        product: product, warehouse: warehouse, user: user,
        movement: { quantity: 100, movement_type: "outbound" }
      ).call
    end.to raise_error(ActiveRecord::RecordInvalid)
  end
end
