# spec/workers/email_worker_spec.rb
require "rails_helper"

RSpec.describe EmailWorker, type: :worker do
  before do
    Sidekiq::Worker.clear_all
    # If your User model enqueues on create, stub that out
    if User.method_defined?(:enqueue_welcome_email)
      allow_any_instance_of(User).to receive(:enqueue_welcome_email)
    end
  end

  let!(:user) { create(:user) }

  it "uses the mailers queue" do
    expect(described_class.get_sidekiq_options["queue"]).to eq("mailers")
  end

  it "retries 3 times" do
    expect(described_class.get_sidekiq_options["retry"]).to eq(3)
  end

  describe ".perform_async" do
    it "enqueues a job with args" do
      described_class.jobs.clear
      expect {
        described_class.perform_async("welcome", user.id)
      }.to change(described_class.jobs, :size).by(1)
    end
  end

  describe "#perform" do
    it "delivers welcome email" do
      msg = double(deliver_now: true)
      expect(UserMailer).to receive(:welcome_email).with(user).and_return(msg)

      Sidekiq::Testing.inline! do
        described_class.perform_async("welcome", user.id)
      end
    end

    it "delivers password reset with token" do
      token = "abc123"
      msg = double(deliver_now: true)
      expect(UserMailer).to receive(:password_reset).with(user, token).and_return(msg)

      Sidekiq::Testing.inline! do
        described_class.perform_async("password_reset", user.id, { "token" => token })
      end
    end

    context "weekly_digest" do
      it "delivers weekly digest if implemented" do
        skip "UserMailer.weekly_digest not implemented" \
          unless UserMailer.respond_to?(:weekly_digest)

        msg = double(deliver_now: true)
        expect(UserMailer).to receive(:weekly_digest).with(user).and_return(msg)

        Sidekiq::Testing.inline! do
          described_class.perform_async("weekly_digest", user.id)
        end
      end
    end

    it "logs and does not raise when user is missing" do
      missing_id = SecureRandom.uuid.to_s
      allow(User).to receive(:find).with(missing_id).and_raise(ActiveRecord::RecordNotFound)
      allow(Rails.logger).to receive(:error)

      Sidekiq::Testing.inline! do
        expect {
          described_class.perform_async("welcome", missing_id)
        }.not_to raise_error
      end

      expect(Rails.logger).to have_received(:error).with("User #{missing_id} not found")
    end

    it "does not call mailers when user is missing" do
      missing_id = SecureRandom.uuid.to_s
      allow(User).to receive(:find).with(missing_id).and_raise(ActiveRecord::RecordNotFound)
      allow(Rails.logger).to receive(:error)
      allow(UserMailer).to receive(:welcome_email)
      allow(UserMailer).to receive(:password_reset)
      allow(UserMailer).to receive(:weekly_digest) if UserMailer.respond_to?(:weekly_digest)

      Sidekiq::Testing.inline! do
        described_class.perform_async("weekly_digest", missing_id)
      end

      expect(UserMailer).not_to have_received(:welcome_email)
      expect(UserMailer).not_to have_received(:password_reset)
      if UserMailer.respond_to?(:weekly_digest)
        expect(UserMailer).not_to have_received(:weekly_digest)
      end
    end
  end
end
