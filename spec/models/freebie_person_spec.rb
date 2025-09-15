require "rails_helper"

RSpec.describe FreebiePerson, type: :model do
  subject { described_class.new(email: "unique@example.com") }

  describe "validations" do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email).case_insensitive }
    it { is_expected.to allow_value("user@example.com").for(:email) }
    it { is_expected.not_to allow_value("invalid", "foo@", "@bar.com").for(:email) }
  end

  describe "optional attributes" do
    it "is valid without first_name, last_name, or phone_number" do
      expect(described_class.new(email: "ok@example.com")).to be_valid
    end
  end
end
