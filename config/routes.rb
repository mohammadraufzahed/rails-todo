Rails.application.routes.draw do
  devise_for :users

  scope path: "/" do
    root "dashboard#index"

    scope path: "/todos", controller: "todos", as: :todos do
      patch ":id/complete", to: "complete", as: :mark_as_complete
      patch ":id/in_progress", to: "in_progress", as: :mark_as_in_progress
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
