class Blog < ApplicationRecord
  validates :title, :url_key, presence: true
end
