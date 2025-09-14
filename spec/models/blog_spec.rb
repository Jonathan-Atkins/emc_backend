require 'rails_helper'

RSpec.describe Blog, type: :model do
  # integer id created by migration
  it { is_expected.to have_db_column(:id).of_type(:integer) }

  it { is_expected.to have_db_column(:title).of_type(:text) }
  it { is_expected.to have_db_column(:meta_title).of_type(:text) }
  it { is_expected.to have_db_column(:meta_description).of_type(:text) }
  it { is_expected.to have_db_column(:url_key).of_type(:text) }
  it { is_expected.to have_db_column(:content).of_type(:text) }
  it { is_expected.to have_db_column(:date_posted).of_type(:datetime) }
end
