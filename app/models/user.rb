class User < ApplicationRecord
  self.primary_key = 'id'

  has_many :accounts, primary_key: 'id', foreign_key: 'user_id', dependent: :nullify
  has_many :job_dispositions, primary_key: 'id', foreign_key: 'user_id'
  has_many :networking_dispositions, primary_key: 'id', foreign_key: 'user_id'
  has_many :resume_dispositions, primary_key: 'id', foreign_key: 'user_id'
  has_many :resume_uploads, primary_key: 'id', foreign_key: 'user_id'
  has_many :sessions, primary_key: 'id', foreign_key: 'user_id'

  validates :email, presence: true, uniqueness: true
  validates :username, presence: true
end
