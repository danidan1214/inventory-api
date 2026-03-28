require "rails_helper"

RSpec.describe StockMovement, type: :model do
  let(:product) { create(:product) }
  let(:warehouse) { create(:warehouse) }
  let(:user) { create(:user) }
  let!(:stock) { create(:stock_item, product: product, warehouse: warehouse, quantity: 20) }

  it "increases stock on inbound movement" do
    create(:stock_movement, product: product, warehouse: warehouse, user: user, quantity: 5, movement_type: "inbound")
    expect(stock.reload.quantity).to eq(25)
  end

  it "decreases stock on outbound movement" do
    create(:stock_movement, product: product, warehouse: warehouse, user: user, quantity: 5, movement_type: "outbound")
    expect(stock.reload.quantity).to eq(15)
  end

  it "rejects outbound larger than stock" do
    movement = build(:stock_movement, product: product, warehouse: warehouse, user: user, quantity: 50, movement_type: "outbound")
    expect(movement).not_to be_valid
  end
end
