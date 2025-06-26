require 'rails_helper'

RSpec.describe "Api::CartItems", type: :request do
  let(:item) { create(:item) }
  let(:cart) { create(:cart) }

  let(:valid_attributes) do
    {
      item_id: item.id,
      quantity: 2
    }
  end

  let(:invalid_attributes) do
    {
      item_id: item.id,
      quantity: nil
    }
  end

  describe "GET /api/carts/:cart_id/cart_items" do
    it "returns cart items with their associated items" do
      cart_item = create(:cart_item, item: item, cart: cart)
      get "/api/carts/#{cart.id}/cart_items"

      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response.length).to eq(1)
      expect(json_response.first["id"]).to eq(cart_item.id)
      expect(json_response.first["item"]["id"]).to eq(item.id)
    end

    it "returns empty array when cart has no items" do
      get "/api/carts/#{cart.id}/cart_items"

      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response).to be_empty
    end
  end

  describe "POST /api/carts/:cart_id/cart_items" do
    context "with valid parameters" do
      it "creates a new cart item" do
        expect {
          post "/api/carts/#{cart.id}/cart_items", params: { cart_item: valid_attributes }
        }.to change(CartItem, :count).by(1)
      end

      it "renders a JSON response with the new cart item" do
        post "/api/carts/#{cart.id}/cart_items", params: { cart_item: valid_attributes }
        expect(response).to have_http_status(:created)
        expect(response.content_type).to match(a_string_including("application/json"))
      end
    end

    context "with invalid parameters" do
      it "does not create a new cart item" do
        expect {
          post "/api/carts/#{cart.id}/cart_items", params: { cart_item: invalid_attributes }
        }.to change(CartItem, :count).by(0)
      end

      it "renders a JSON response with errors" do
        post "/api/carts/#{cart.id}/cart_items", params: { cart_item: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(response.content_type).to match(a_string_including("application/json"))
      end
    end
  end

  describe "DELETE /api/carts/:cart_id/cart_items/:id" do
    it "destroys the requested cart item" do
      cart_item = create(:cart_item, item: item, cart: cart)
      expect {
        delete "/api/carts/#{cart.id}/cart_items/#{cart_item.id}"
      }.to change(CartItem, :count).by(-1)
    end

    it "returns no content status" do
      cart_item = create(:cart_item, item: item, cart: cart)
      delete "/api/carts/#{cart.id}/cart_items/#{cart_item.id}"
      expect(response).to have_http_status(:no_content)
    end

    it "returns not found when cart item doesn't exist" do
      delete "/api/carts/#{cart.id}/cart_items/999"
      expect(response).to have_http_status(:not_found)
    end
  end
end
