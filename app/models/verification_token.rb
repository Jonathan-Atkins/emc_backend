class VerificationToken < ApplicationRecord
  validates :identifier, :token, :expires, presence: true

  # composite index on identifier + token exists at DB level
end
