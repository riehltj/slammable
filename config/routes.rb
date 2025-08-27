Rails.application.routes.draw do
  get 'home/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get 'up' => 'rails/health#show', as: :rails_health_check

  # Defines the root path route ("/")
  root 'items#index'

  resources :items
  resources :compositions do
    resources :composition_items, only: %i[create update destroy]
  end

  resources :home, only: [:index] do
    collection do
      post :add_component
      delete :clear_components
    end
  end
end
