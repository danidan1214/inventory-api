FactoryBot.define do
  factory :warehouse do
    sequence(:code) { |n| "WH-\#{format('%02d', n)}" }
    name { "#{Faker::Address.city} Distribution Center" }
    city { Faker::Address.city }
    country { Faker::Address.country }
  end
end
