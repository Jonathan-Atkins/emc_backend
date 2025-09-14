require 'rails_helper'

RSpec.describe PrismaMigration, type: :model do
  it 'uses string id as primary key' do
    expect(described_class.primary_key).to eq('id')
  end

  it { expect(described_class.table_name).to eq('_prisma_migrations') }
  it { is_expected.to have_db_column(:id).of_type(:string) }
  it { is_expected.to have_db_column(:checksum).of_type(:string) }
  it { is_expected.to have_db_column(:finished_at).of_type(:datetime) }
  it { is_expected.to have_db_column(:migration_name).of_type(:string) }
  it { is_expected.to have_db_column(:logs).of_type(:text) }
  it { is_expected.to have_db_column(:rolled_back_at).of_type(:datetime) }
  it { is_expected.to have_db_column(:started_at).of_type(:datetime) }
  it { is_expected.to have_db_column(:applied_steps_count).of_type(:integer) }
end
