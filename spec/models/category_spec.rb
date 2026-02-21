require "rails_helper"

RSpec.describe Category, type: :model do
  subject(:category) { build(:category) }

  it { is_expected.to be_valid }

  it "rejects duplicate names" do
    create(:category, name: "Tools")
    category.name = "tools"
    expect(category).not_to be_valid
  end

  it "titleizes the name" do
    category.name = "  hand tools "
    category.valid?
    expect(category.name).to eq("Hand Tools")
  end
end
