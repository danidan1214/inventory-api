require "rails_helper"

RSpec.describe LowStockDetection do
  let(:product) { create(:product, low_stock_threshold: 10) }

  before do
    create(:stock_item, product: product, quantity: 3)
  end

  it "creates an alert for products below threshold" do
    expect { described_class.new.call }.to change(Alert, :count).by(1)
  end
end
