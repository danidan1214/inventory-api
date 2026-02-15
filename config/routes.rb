Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post "auth/login", to: "sessions#create"
      delete "auth/logout", to: "sessions#destroy"
      resources :users, only: %i[create show]
      get "health", to: "health#show"
    end
  end
end
