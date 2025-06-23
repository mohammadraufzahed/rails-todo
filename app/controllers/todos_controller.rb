class TodosController < ApplicationController
  before_action :set_todo, only: [ :in_progress, :complete ]

  def in_progress
    @todo.update(status: :in_progress)

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end


  def complete
    @todo.update(status: :completed)

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  private
    def set_todo
      @todo = Todo.find(params[:id])
    end
end
