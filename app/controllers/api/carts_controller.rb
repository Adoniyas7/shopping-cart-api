module Api
  class CartsController < ApplicationController
    def index
      render json: cart_service.list_carts
    end

    private

    def cart_service
      @cart_service ||= CartService.new
    end
  end
end
