require "rails_helper"

RSpec.describe LowStockAlertJob, type: :job do
  let(:product) { create(:product, low_stock_threshold: 10) }

  before { create(:stock_item, product: product, quantity: 2) }

  it "creates alerts for low stock products" do
    expect { described_class.perform_now }.to change(Alert, :count).by(1)
  end
end
