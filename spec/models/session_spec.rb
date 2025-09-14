require 'rails_helper'

RSpec.describe Session, type: :model do
  it { is_expected.to belong_to(:user).with_primary_key('id').with_foreign_key('user_id').optional }

  it 'uses text id as primary key' do
    expect(described_class.primary_key).to eq('id')
  end

  it { is_expected.to have_db_column(:id).of_type(:text) }
  it { is_expected.to have_db_column(:session_token).of_type(:text) }
  it { is_expected.to have_db_column(:user_id).of_type(:text) }
  it { is_expected.to have_db_column(:expires).of_type(:datetime) }

  it { is_expected.to have_db_index(:session_token).unique(true) }
end
