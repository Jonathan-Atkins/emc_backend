FactoryBot.define do
  factory :account do
    user_id { "MyText" }
    type { "MyText" }
    provider { "MyText" }
    provider_account_id { "MyText" }
    refresh_token { "MyText" }
    access_token { "MyText" }
    expires_at { 1 }
    token_type { "MyText" }
    scope { "MyText" }
    id_token { "MyText" }
    session_state { "MyText" }
  end
end
