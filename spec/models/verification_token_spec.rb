require 'rails_helper'

RSpec.describe VerificationToken, type: :model do
  it { is_expected.to have_db_column(:identifier).of_type(:text) }
  it { is_expected.to have_db_column(:token).of_type(:text) }
  it { is_expected.to have_db_column(:expires).of_type(:datetime) }

  it { is_expected.to have_db_index(%i[identifier token]).unique(true) }
end
