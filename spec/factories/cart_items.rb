FactoryBot.define do
  factory :cart_item do
    association :item
    association :cart
    quantity { 1 }
  end
end
