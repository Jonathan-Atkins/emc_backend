require 'rails_helper'

RSpec.describe ResumeUpload, type: :model do
  it { is_expected.to belong_to(:user).with_primary_key('id').with_foreign_key('user_id').optional }

  it 'uses text id as primary key' do
    expect(described_class.primary_key).to eq('id')
  end

  it { is_expected.to have_db_column(:id).of_type(:text) }
  it { is_expected.to have_db_column(:user_id).of_type(:text) }
  it { is_expected.to have_db_column(:url).of_type(:text) }
  it { is_expected.to have_db_column(:uploaded_at).of_type(:datetime) }
end
