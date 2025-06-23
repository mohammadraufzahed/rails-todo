class TodosController < ApplicationController
  before_action :set_todo, only: [ :in_progress, :complete, :edit, :update ]

  def new
    @todo = Todo.new
  end

  def create
    @todo = Todo.new(todo_params)
    @todo.user = current_user

    if @todo.save
      redirect_to root_path
    else
      Rails.logger.error @todo.errors
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @todo.update(todo_params)
      redirect_to root_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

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
    def todo_params
      params.expect(todo: [ :title, :description ])
    end

    def set_todo
      @todo = Todo.find(params[:id])
    end
end
