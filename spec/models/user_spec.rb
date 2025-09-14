require 'rails_helper'

RSpec.describe User, type: :model do
  # primary key is text id
  it 'uses text id as primary key' do
    expect(described_class.primary_key).to eq('id')
  end

  # reverse associations
  it { is_expected.to have_many(:accounts).with_foreign_key('user_id') }
  it { is_expected.to have_many(:job_dispositions).with_foreign_key('user_id') }
  it { is_expected.to have_many(:networking_dispositions).with_foreign_key('user_id') }
  it { is_expected.to have_many(:resume_dispositions).with_foreign_key('user_id') }
  it { is_expected.to have_many(:resume_uploads).with_foreign_key('user_id') }
  it { is_expected.to have_many(:sessions).with_foreign_key('user_id') }

  # columns
  it { is_expected.to have_db_column(:id).of_type(:text) }
  it { is_expected.to have_db_column(:username).of_type(:text) }
  it { is_expected.to have_db_column(:email).of_type(:text) }
  it { is_expected.to have_db_column(:password).of_type(:text) }
  it { is_expected.to have_db_column(:has_completed_onboarding).of_type(:boolean) }
  it { is_expected.to have_db_column(:job_titles).of_type(:text) }
  it { is_expected.to have_db_column(:onboarding_data).of_type(:jsonb) }
  it { is_expected.to have_db_column(:onboarding_completed_at).of_type(:datetime) }
  it { is_expected.to have_db_column(:first_name).of_type(:text) }
  it { is_expected.to have_db_column(:last_name).of_type(:text) }
  it { is_expected.to have_db_column(:linkedin_url).of_type(:text) }
  it { is_expected.to have_db_column(:phone).of_type(:text) }
  it { is_expected.to have_db_column(:preferred_name).of_type(:text) }

  it { is_expected.to have_db_index(:email).unique(true) }
end
