FactoryBot.define do
  factory :verification_token do
    identifier { "MyText" }
    token { "MyText" }
    expires { "2025-09-13 19:17:16" }
  end
end
