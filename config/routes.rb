Rails.application.routes.draw do
  devise_for :users

  # Authenticated user SPA
  get "user", to: "user#show", as: :user_root
  get "user/*path", to: "user#show"

  # API namespace
  namespace :api, defaults: { format: :json } do
    resource :my_data, only: [:show]
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # SPA catch-all route (must be last)
  root "spa#index"
  get "*path", to: "spa#index", constraints: ->(req) { !req.path.start_with?("/api/", "/rails/", "/user") }
end
