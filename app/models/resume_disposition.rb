class ResumeDisposition < ApplicationRecord
  self.primary_key = "id"

  belongs_to :user, primary_key: "id", foreign_key: "user_id", optional: true

  validates :title, :status, presence: true
end
