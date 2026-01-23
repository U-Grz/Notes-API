Rails.application.routes.draw do
  resources :notes

  get "/health", to: proc { [200, {}, ["OK"]] }
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # get "up" => "rails/health#show", as: :rails_health_check
end
