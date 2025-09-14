class NetworkingDisposition < ApplicationRecord
  self.primary_key = 'id'

  belongs_to :user, primary_key: 'id', foreign_key: 'user_id', optional: true

  validates :connection_name, :job_title, :company, :status, presence: true
end
