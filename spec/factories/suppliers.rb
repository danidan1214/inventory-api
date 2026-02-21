FactoryBot.define do
  factory :supplier do
    name { Faker::Company.unique.name }
    contact_email { Faker::Internet.unique.email }
    phone { Faker::PhoneNumber.phone_number }
    country { Faker::Address.country }
  end
end
