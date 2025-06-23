class DashboardController < ApplicationController
  def index
    @todos = Todo.where(user: current_user)
  end
end
