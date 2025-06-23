Rails.application.routes.draw do
  devise_for :users

  root "dashboard#index"

  scope path: "/todos", controller: "todos", as: :todos do
    get "new", to: "new", as: :new
    post "/", to: "create", as: :create
    get ":id/edit", to: "edit", as: :edit
    patch ":id/edit", to: "update", as: :update
    patch ":id/complete", to: "complete", as: :mark_as_complete
    patch ":id/in_progress", to: "in_progress", as: :mark_as_in_progress
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
