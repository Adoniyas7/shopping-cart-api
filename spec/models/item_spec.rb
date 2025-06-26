require 'rails_helper'

RSpec.describe Item, type: :model, aggregate_failures: true do
  it "is valid with valid attributes" do
    item = Item.new(name: "Book", price: 10.0)
    expect(item).to be_valid
  end

  it "is not valid without a name" do
    item = Item.new(name: nil, price: 10.0)
    expect(item).not_to be_valid
  end

  it "is not valid without a price" do
    item = Item.new(name: "Book", price: nil)
    expect(item).not_to be_valid
  end
end
