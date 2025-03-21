class Task < ApplicationRecord
  belongs_to :user

  has_many :task_assignments,
  has_many :users, through: :task_assignments
end
