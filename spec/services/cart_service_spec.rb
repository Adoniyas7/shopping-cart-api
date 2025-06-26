require 'rails_helper'

RSpec.describe CartService, :aggregate_failures do
  let(:service) { described_class.new }

  describe '#list_carts' do
    it 'returns all carts' do
      create(:cart)
      result = service.list_carts
      expect(result.length).to eq(1)
    end
  end
end
