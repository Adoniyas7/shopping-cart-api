require 'rails_helper'

RSpec.describe Cart, type: :model, aggregate_failures: true do
  it "is valid with valid attributes" do
    expect(build(:cart)).to be_valid
  end

  it "has many cart_items" do
    assoc = described_class.reflect_on_association(:cart_items)
    expect(assoc.macro).to eq :has_many
  end

  it "has many items through cart_items" do
    assoc = described_class.reflect_on_association(:items)
    expect(assoc.macro).to eq :has_many
  end
end
