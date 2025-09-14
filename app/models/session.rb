class Session < ApplicationRecord
  self.primary_key = 'id'

  belongs_to :user, primary_key: 'id', foreign_key: 'user_id', optional: true

  validates :session_token, presence: true, uniqueness: true
end
