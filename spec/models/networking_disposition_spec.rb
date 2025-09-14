require 'rails_helper'

RSpec.describe NetworkingDisposition, type: :model do
  it { is_expected.to belong_to(:user).with_primary_key('id').with_foreign_key('user_id').optional }

  it 'uses text id as primary key' do
    expect(described_class.primary_key).to eq('id')
  end

  it { is_expected.to have_db_column(:id).of_type(:text) }
  it { is_expected.to have_db_column(:user_id).of_type(:text) }
  it { is_expected.to have_db_column(:connection_name).of_type(:text) }
  it { is_expected.to have_db_column(:job_title).of_type(:text) }
  it { is_expected.to have_db_column(:company).of_type(:text) }
  it { is_expected.to have_db_column(:status).of_type(:text) }
  it { is_expected.to have_db_column(:created_at).of_type(:datetime) }
  it { is_expected.to have_db_column(:updated_at).of_type(:datetime) }
  it { is_expected.to have_db_column(:image_src).of_type(:text) }
  it { is_expected.to have_db_column(:profile_url).of_type(:text) }
  it { is_expected.to have_db_column(:is_favorited).of_type(:boolean) }
end
