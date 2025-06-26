Rails.application.routes.draw do
  namespace :api do
    resources :carts do
      resources :cart_items, only: [ :index, :create, :destroy, :update ]
    end
    resources :items, only: [ :index, :create ]
  end
end
