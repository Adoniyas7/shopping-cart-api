require 'rails_helper'

RSpec.describe "Carts API", type: :request, aggregate_failures: true do
  describe "GET /api/carts" do
    it "returns carts" do
      create(:cart)
      get "/api/carts"
      expect(response).to have_http_status(:success)
      expect(JSON.parse(response.body).length).to be >= 1
    end
  end
end
