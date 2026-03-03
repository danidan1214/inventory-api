FactoryBot.define do
  factory :product do
    sequence(:sku) { |n| "SKU-\#{1000 + n}" }
    name { Faker::Commerce.product_name }
    description { Faker::Lorem.sentence }
    unit_price { Faker::Commerce.price(range: 5.0..500.0) }
    low_stock_threshold { 10 }
    association :category
    association :supplier
  end
end
