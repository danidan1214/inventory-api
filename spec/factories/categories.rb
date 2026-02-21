FactoryBot.define do
  factory :category do
    name { Faker::Commerce.unique.department }
    description { Faker::Company.catch_phrase }
  end
end
