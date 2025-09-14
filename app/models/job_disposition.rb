class JobDisposition < ApplicationRecord
  self.primary_key = 'id'

  belongs_to :user, primary_key: 'id', foreign_key: 'user_id', optional: true

  validates :job_title, :company, :status, presence: true
end
