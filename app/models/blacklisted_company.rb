# app/models/blacklisted_company.rb
class BlacklistedCompany < ApplicationRecord
  validates :name, presence: true, uniqueness: { case_sensitive: false }
end
