class ImportedJob < ApplicationRecord
  validates :job_id, :connection_name, :job_title, presence: true
end
