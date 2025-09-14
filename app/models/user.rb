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

  # Helper methods for display names
  def name
    preferred_name.presence || first_name.presence || username
  end
  
  def full_name
    "#{first_name} #{last_name}".strip.presence || username
  end
  
  def display_name
    preferred_name.presence || full_name.presence || username
  end
  
  def formal_name
    "#{first_name} #{last_name}".strip
  end
  
  # For password reset functionality (if needed)
  attr_accessor :password_reset_token, :password_reset_sent_at
  attr_accessor :verification_token
end
