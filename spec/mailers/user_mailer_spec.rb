# spec/mailers/user_mailer_spec.rb
require "rails_helper"

# Preview at: http://localhost:3000/rails/mailers/user_mailer

RSpec.describe UserMailer, type: :mailer do
  before { ActionMailer::Base.deliveries.clear }

  let(:user)  { build(:user) }
  let(:token) { "abc123" }

  shared_examples "a basic email" do
    it "renders without errors" do
      expect { email.body.encoded }.not_to raise_error
    end

    it "has a subject" do
      expect(email.subject).to be_present
    end

    it "is addressed to the user" do
      expect(email.to).to include(user.email)
    end

    it "has a from address" do
      expect(email.from).to be_present
    end

    it "delivers one message" do
      expect { email.deliver_now }.to change(ActionMailer::Base.deliveries, :size).by(1)
    end

    it "includes a List-Unsubscribe header when provided" do
      header = email.header["List-Unsubscribe"]
      if header
        value = header.value.to_s
        expect(value).to match(/mailto:|https?:\/\//)
      end
    end
  end

  describe "#welcome_email" do
    if UserMailer.instance_methods(false).include?(:welcome_email)
      let(:email) { described_class.welcome_email(user) }

      it_behaves_like "a basic email"

      it "mentions the user name or email somewhere" do
        body = email.body.encoded
        expect(body).to satisfy { |b| b.include?(user.email) || b.include?(user.first_name.to_s) }
      end
    else
      it { skip "UserMailer#welcome_email not implemented" }
    end
  end

  describe "#password_reset" do
    if UserMailer.instance_methods(false).include?(:password_reset)
      # Use a persisted user for reset flows, which often expect DB state
      let(:user) { create(:user) }

      # Determine if the method expects a token
      let(:arity) { UserMailer.instance_method(:password_reset).arity }
      let(:needs_token) { arity.abs >= 2 }

      let(:email) do
        needs_token ? described_class.password_reset(user, token) : described_class.password_reset(user)
      end

      it "renders without errors" do
        expect { email.body.encoded }.not_to raise_error
      end

      it "delivers one message" do
        expect { email.deliver_now }.to change(ActionMailer::Base.deliveries, :size).by(1)
      end

      it "has a subject" do
        expect(email.subject).to be_present
      end

      it "is addressed to the user" do
        expect(email.to).to include(user.email)
      end

      it "has a from address" do
        expect(email.from).to be_present
      end

      it "includes the reset token when the method takes a token" do
        if needs_token
          expect(email.body.encoded).to include(token)
        else
          skip "password_reset does not accept a token argument"
        end
      end

      it "includes a List-Unsubscribe header when provided" do
        header = email.header["List-Unsubscribe"]
        if header
          value = header.value.to_s
          expect(value).to match(/mailto:|https?:\/\//)
        end
      end
    else
      it { skip "UserMailer#password_reset not implemented" }
    end
  end

  describe "#weekly_digest" do
    if UserMailer.instance_methods(false).include?(:weekly_digest)
      let(:email) { described_class.weekly_digest(user) }
      it_behaves_like "a basic email"
    else
      it { skip "UserMailer#weekly_digest not implemented" }
    end
  end

  describe "#customer_updates" do
    if UserMailer.instance_methods(false).include?(:customer_updates)
      let(:email) { described_class.customer_updates(user) }
      it_behaves_like "a basic email"
    else
      it { skip "UserMailer#customer_updates not implemented" }
    end
  end
end
