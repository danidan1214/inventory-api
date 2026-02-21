require "rails_helper"

RSpec.describe Supplier, type: :model do
  subject(:supplier) { build(:supplier) }

  it { is_expected.to be_valid }

  it "accepts a blank contact email" do
    supplier.contact_email = ""
    expect(supplier).to be_valid
  end

  it "rejects a malformed contact email" do
    supplier.contact_email = "not-an-email"
    expect(supplier).not_to be_valid
  end
end
