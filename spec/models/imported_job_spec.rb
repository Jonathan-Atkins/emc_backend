require 'rails_helper'

RSpec.describe ImportedJob, type: :model do
  it { is_expected.to have_db_column(:id).of_type(:integer) }
  it { is_expected.to have_db_column(:job_id).of_type(:integer) }
  it { is_expected.to have_db_column(:created_at).of_type(:datetime) }
  it { is_expected.to have_db_column(:connection_name).of_type(:text) }
  it { is_expected.to have_db_column(:job_title).of_type(:text) }
end
