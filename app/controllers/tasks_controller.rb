class TasksController < ApplicationController
  before_action :set_task, only: %i[ show update destroy ]
  before_action :authorize_request load_and_authorize_resource except: :assigned
  
  def assigned
    tasks = @current_user.tasks
    render json: tasks, status: :ok
  end

  def create
    task = @current_user.tasks.new(task_params)

    if task.save
      render json: task, status: :created, location: @task
    else
      render json: task.errors, status: :unprocessable_entity
    end
  end

  def assign
    task = Task.find(params[:id])

    return render json: { errors: "Unauthorized"}, status: :unauthorized unless @current_user.admin?
    
    assignment = TaskAssignment.create(user_id: params[:user_id, task: task, assigned_by: @current_user])
    
    render json: assignment, status: :ok
  end

  def complete
    task = Task.find(params[:id])
    if task.users.include?(@current_user)
      task.update(completed: true)
      render json: task, status: :ok
    else
      render json: { errors: "Unauthorized"}, status: :unauthorized
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_task
      @task = Task.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def task_params
      params.expect(task: [ :title, :description, :completed, :user_id ])
    end
end
