require "rails_helper"

RSpec.describe Product, type: :model do
  subject(:product) { build(:product) }

  it { is_expected.to be_valid }

  it "upcases the SKU" do
    product.sku = "abc-123"
    product.valid?
    expect(product.sku).to eq("ABC-123")
  end

  it "rejects negative prices" do
    product.unit_price = -1
    expect(product).not_to be_valid
  end

  it "rejects duplicate SKUs" do
    create(:product, sku: "DUP-001")
    product.sku = "dup-001"
    expect(product).not_to be_valid
  end

  describe "#low_stock?" do
    it "is true when quantity is below threshold" do
      product.low_stock_threshold = 10
      allow(product).to receive(:total_quantity).and_return(5)
      expect(product).to be_low_stock
    end

    it "is false when quantity matches threshold" do
      product.low_stock_threshold = 10
      allow(product).to receive(:total_quantity).and_return(10)
      expect(product).not_to be_low_stock
    end
  end
end
