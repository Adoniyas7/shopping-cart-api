module Api
  class ItemsController < ApplicationController
    def index
      render json: item_service.list_items
    end

    def create
      result = item_service.create_item(item_params)
      if result[:success]
        render json: result[:item], status: :created
      else
        render json: result[:errors], status: :unprocessable_entity
      end
    end

    private

    def item_service
      @item_service ||= ItemService.new
    end

    def item_params
      params.require(:item).permit(:name, :price)
    end
  end
end
