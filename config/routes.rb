Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :clients, only: [:index, :show, :create, :update, :destroy]
    end
  end
  
  # For the simple HTML page with CSS
  root 'home#index'
  get 'clients_page', to: 'home#clients'
end