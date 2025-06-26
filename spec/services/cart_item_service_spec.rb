require 'rails_helper'

RSpec.describe CartItemService, :aggregate_failures do
  let(:cart) { create(:cart) }
  let(:item) { create(:item) }
  let(:service) { described_class.new(cart) }

  describe '#list_items' do
    it 'returns cart items with their associated items' do
      cart_item = create(:cart_item, cart: cart, item: item)
      result = service.list_items

      expect(result.length).to eq(1)
      expect(result.first['id']).to eq(cart_item.id)
      expect(result.first['item']['id']).to eq(item.id)
    end

    it 'returns empty when cart has no items' do
      result = service.list_items
      expect(result).to be_empty
    end
  end

  describe '#add_item' do
    let(:valid_params) { { item_id: item.id, quantity: 2 } }
    let(:invalid_params) { { item_id: item.id, quantity: nil } }

    it 'adds item to cart with valid params' do
      expect {
        result = service.add_item(valid_params)
        expect(result[:success]).to be true
        expect(result[:cart_item]).to be_persisted
        expect(result[:cart_item].quantity).to eq(2)
      }.to change(cart.cart_items, :count).by(1)
    end

    it 'returns errors with invalid params' do
      expect {
        result = service.add_item(invalid_params)
        expect(result[:success]).to be false
        expect(result[:errors]).to be_present
      }.not_to change(cart.cart_items, :count)
    end
  end

  describe '#remove_item' do
    it 'removes item from cart' do
      cart_item = create(:cart_item, cart: cart, item: item)

      expect {
        result = service.remove_item(cart_item.id)
        expect(result[:success]).to be true
      }.to change(cart.cart_items, :count).by(-1)
    end

    it 'returns error when cart item not found' do
      result = service.remove_item(999)
      expect(result[:success]).to be false
      expect(result[:errors]).to eq("Cart item not found")
    end
  end

  describe '#update_item' do
    let!(:cart_item) { create(:cart_item, cart: cart, item: item, quantity: 1) }
    let(:valid_params) { { quantity: 5 } }
    let(:invalid_params) { { quantity: nil } }

    context "with valid params" do
      it "updates the item quantity" do
        result = service.update_item(cart_item.id, valid_params)
        expect(result[:success]).to be true
        expect(result[:cart_item].quantity).to eq(5)
      end
    end

    context "with invalid params" do
      it "does not update the item" do
        result = service.update_item(cart_item.id, invalid_params)
        expect(result[:success]).to be false
        expect(result[:errors]).to be_present
      end
    end

    context "when cart item is not found" do
      it "returns an error" do
        result = service.update_item(999, valid_params)
        expect(result[:success]).to be false
        expect(result[:errors]).to eq("Cart item not found")
      end
    end
  end
end
