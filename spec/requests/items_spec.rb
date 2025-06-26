require 'rails_helper'

RSpec.describe "Items API", type: :request, aggregate_failures: true do
  describe "GET /api/items" do
    it "returns items" do
      create(:item)
      get "/api/items"
      expect(response).to have_http_status(:success)
      expect(JSON.parse(response.body).length).to eq(1)
    end
  end

  describe "POST /api/items" do
    it "creates an item" do
      post "/api/items", params: { item: { name: "Book", price: 15.0 } }
      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["name"]).to eq("Book")
    end
  end
end
