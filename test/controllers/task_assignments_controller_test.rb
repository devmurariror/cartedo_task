require "test_helper"

class TaskAssignmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @task_assignment = task_assignments(:one)
  end

  test "should get index" do
    get task_assignments_url, as: :json
    assert_response :success
  end

  test "should create task_assignment" do
    assert_difference("TaskAssignment.count") do
      post task_assignments_url, params: { task_assignment: { assigned_by: @task_assignment.assigned_by, task_id: @task_assignment.task_id, user_id: @task_assignment.user_id } }, as: :json
    end

    assert_response :created
  end

  test "should show task_assignment" do
    get task_assignment_url(@task_assignment), as: :json
    assert_response :success
  end

  test "should update task_assignment" do
    patch task_assignment_url(@task_assignment), params: { task_assignment: { assigned_by: @task_assignment.assigned_by, task_id: @task_assignment.task_id, user_id: @task_assignment.user_id } }, as: :json
    assert_response :success
  end

  test "should destroy task_assignment" do
    assert_difference("TaskAssignment.count", -1) do
      delete task_assignment_url(@task_assignment), as: :json
    end

    assert_response :no_content
  end
end
