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

RSpec.describe "LowStockDetection query efficiency" do
  let(:warehouse) { create(:warehouse) }
  let!(:low_product) { create(:product, low_stock_threshold: 10) }
  let!(:ok_product) { create(:product, low_stock_threshold: 5) }

  before do
    create(:stock_item, product: low_product, warehouse: warehouse, quantity: 2)
    create(:stock_item, product: ok_product, warehouse: warehouse, quantity: 50)
  end

  it "avoids per-product stock queries when associations are preloaded" do
    loaded = Product.includes(:stock_items).find(low_product.id)
    queries = []
    callback = lambda do |_name, _start, _finish, _id, payload|
      queries << payload[:sql] unless payload[:name] == "SCHEMA" || payload[:cached]
    end

    ActiveSupport::Notifications.subscribed(callback, "sql.active_record") do
      expect(loaded.total_quantity).to eq(2)
    end

    expect(queries).to be_empty
  end
end
