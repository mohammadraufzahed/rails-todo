Rails.application.routes.draw do
  devise_for :users

  scope path: "/" do
    root "dashboard#index"
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
