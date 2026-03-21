Rails.application.routes.draw do
  root "posts#index"

  resources :posts, only: [ :index, :show, :new, :create, :edit, :update, :destroy ]

  resource :session
  resources :passwords, param: :token

  # RSS feed
  get "/feed.rss", to: "posts#feed", as: :feed, defaults: { format: :rss }

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
