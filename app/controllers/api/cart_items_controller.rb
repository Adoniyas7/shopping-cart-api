module Api
  class CartItemsController < ApplicationController
    before_action :set_cart

    def index
      result = cart_item_service.list_items
      render json: result
    end

    def create
      result = cart_item_service.add_item(cart_item_params)

      if result[:success]
        render json: result[:cart_item], status: :created
      else
        render json: result[:errors], status: :unprocessable_entity
      end
    end

    def destroy
      result = cart_item_service.remove_item(params[:id])

      if result[:success]
        head :no_content
      else
        render json: { error: result[:errors] }, status: :not_found
      end
    end

    def update
      result = cart_item_service.update_item(params[:id], cart_item_params)

      if result[:success]
        render json: result[:cart_item]
      else
        render json: { error: result[:errors] }, status: :unprocessable_entity
      end
    end

    private

    def cart_item_service
      @cart_item_service ||= CartItemService.new(@cart)
    end

    def set_cart
      @cart = Cart.find_or_create_by(id: params[:cart_id])
    end

    def cart_item_params
      params.require(:cart_item).permit(:item_id, :quantity)
    end
  end
end
