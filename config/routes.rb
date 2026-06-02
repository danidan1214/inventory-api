Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post "auth/login", to: "sessions#create"
      delete "auth/logout", to: "sessions#destroy"
      resources :users, only: %i[create show]
      resources :categories, only: %i[index create destroy]
      resources :suppliers, only: %i[index create update]
      resources :products
      resources :warehouses, only: %i[index create show]
      resources :stock_movements, only: %i[index create]
      resources :alerts, only: %i[index] do
        post :resolve, on: :member
      end
      get "reports/valuation", to: "reports#valuation"
      get "reports/low_stock", to: "reports#low_stock"
      get "health", to: "health#show"
    end
  end
end
