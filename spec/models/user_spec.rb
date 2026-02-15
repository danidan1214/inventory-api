require "rails_helper"

RSpec.describe User, type: :model do
  subject(:user) { build(:user) }

  it { is_expected.to be_valid }

  it "requires a unique email" do
    create(:user, email: "ops@example.com")
    user.email = "OPS@example.com"
    expect(user).not_to be_valid
  end

  it "normalizes the email" do
    user.email = "  Manager@Example.com "
    user.valid?
    expect(user.email).to eq("manager@example.com")
  end
end
