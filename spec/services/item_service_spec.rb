require 'rails_helper'

RSpec.describe ItemService, :aggregate_failures do
  let(:service) { described_class.new }

  describe '#list_items' do
    it 'returns all items' do
      create(:item)
      result = service.list_items
      expect(result.length).to eq(1)
    end
  end

  describe '#create_item' do
    let(:valid_params) { { name: 'New Item', price: 10.0 } }
    let(:invalid_params) { { name: nil, price: 10.0 } }

    it 'creates an item with valid params' do
      result = service.create_item(valid_params)
      expect(result[:success]).to be true
      expect(result[:item]).to be_persisted
    end

    it 'returns errors with invalid params' do
      result = service.create_item(invalid_params)
      expect(result[:success]).to be false
      expect(result[:errors]).to be_present
    end
  end
end
