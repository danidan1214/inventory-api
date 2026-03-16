FactoryBot.define do
  factory :stock_item do
    association :product
    association :warehouse
    quantity { 50 }
  end
end
