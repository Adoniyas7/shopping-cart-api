require 'rails_helper'

RSpec.describe CartItem, type: :model, aggregate_failures: true do
  it "is valid with valid attributes" do
    cart_item = build(:cart_item)
    expect(cart_item).to be_valid
  end

  it "is not valid without a cart" do
    cart_item = build(:cart_item, cart: nil)
    expect(cart_item).not_to be_valid
  end

  it "is not valid without an item" do
    cart_item = build(:cart_item, item: nil)
    expect(cart_item).not_to be_valid
  end

  it "is not valid without a quantity" do
    cart_item = build(:cart_item, quantity: nil)
    expect(cart_item).not_to be_valid
  end

  it "belongs to a cart" do
    assoc = described_class.reflect_on_association(:cart)
    expect(assoc.macro).to eq :belongs_to
  end

  it "belongs to an item" do
    assoc = described_class.reflect_on_association(:item)
    expect(assoc.macro).to eq :belongs_to
  end
end
