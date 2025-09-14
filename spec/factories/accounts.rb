# spec/factories/accounts.rb
FactoryBot.define do
  factory :account do
    id { SecureRandom.uuid }
    association :user
    type { "basic" }
    provider { "google" }
    provider_account_id { Faker::Alphanumeric.alpha(number: 10) }
    refresh_token { SecureRandom.hex(16) }
    access_token { SecureRandom.hex(16) }
    expires_at { Time.now.to_i + 3600 }
    token_type { "Bearer" }
    scope { "read write" }
    id_token { SecureRandom.hex(16) }
    session_state { "active" }
  end
end
