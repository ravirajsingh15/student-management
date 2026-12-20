Rails.application.routes.draw do
  root "students#index"

  get "signup", to: "users#new"
  post "signup", to: "users#create"

  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resources :students

  get "up" => "rails/health#show", as: :rails_health_check
end
