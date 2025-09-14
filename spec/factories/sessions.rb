FactoryBot.define do
  factory :session do
    session_token { "MyText" }
    user_id { "MyText" }
    expires { "2025-09-13 19:17:13" }
  end
end
