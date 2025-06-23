class Todo < ApplicationRecord
  validates :title, presence: true

  enum :status, { created: 0, in_progress: 1, completed: 2 }, prefix: true, default: :created

  belongs_to :user
end
