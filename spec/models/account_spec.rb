require 'rails_helper'

RSpec.describe Account, type: :model do
  # associations (assumes Account belongs_to :user via text PK)
  it { is_expected.to belong_to(:user).with_primary_key('id').with_foreign_key('user_id').optional }

  # primary key defined on text column
  it 'uses text id as primary key' do
    expect(described_class.primary_key).to eq('id')
  end

  # columns
  it { is_expected.to have_db_column(:id).of_type(:text) }
  it { is_expected.to have_db_column(:user_id).of_type(:text) }
  it { is_expected.to have_db_column(:type).of_type(:text) }
  it { is_expected.to have_db_column(:provider).of_type(:text) }
  it { is_expected.to have_db_column(:provider_account_id).of_type(:text) }
  it { is_expected.to have_db_column(:refresh_token).of_type(:text) }
  it { is_expected.to have_db_column(:access_token).of_type(:text) }
  it { is_expected.to have_db_column(:expires_at).of_type(:integer) }
  it { is_expected.to have_db_column(:token_type).of_type(:text) }
  it { is_expected.to have_db_column(:scope).of_type(:text) }
  it { is_expected.to have_db_column(:id_token).of_type(:text) }
  it { is_expected.to have_db_column(:session_state).of_type(:text) }
  it { is_expected.to have_db_column(:created_at).of_type(:datetime) }
  it { is_expected.to have_db_column(:updated_at).of_type(:datetime) }

  # indexes
  it { is_expected.to have_db_index(%i[provider provider_account_id]) }
end
