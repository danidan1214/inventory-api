FactoryBot.define do
  factory :stock_movement do
    association :product
    association :warehouse
    association :user
    quantity { 10 }
    movement_type { "inbound" }
    reference { "PO-\#{rand(1000..9999)}" }
  end
end
