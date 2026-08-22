require "rails_helper"

RSpec.describe InventoryValuation do
  let(:product) { create(:product, unit_price: 100) }
  let(:warehouse) { create(:warehouse) }

  before { create(:stock_item, product: product, warehouse: warehouse, quantity: 5) }

  it "computes total inventory value" do
    expect(described_class.new.call[:total]).to eq(500.0)
  end

  it "filters by warehouse" do
    other = create(:warehouse)
    expect(described_class.new(warehouse: other).call[:total]).to eq(0.0)
  end
end
