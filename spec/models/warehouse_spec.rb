require "rails_helper"

RSpec.describe Warehouse, type: :model do
  subject(:warehouse) { build(:warehouse, code: "wh-01") }

  it "normalizes the code" do
    warehouse.valid?
    expect(warehouse.code).to eq("WH-01")
  end

  it "rejects invalid codes" do
    warehouse.code = "warehouse"
    expect(warehouse).not_to be_valid
  end
end
