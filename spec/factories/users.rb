FactoryBot.define do
  factory :user do
    username { "MyText" }
    email { "MyText" }
    password { "MyText" }
    has_completed_onboarding { false }
    job_titles { "MyText" }
    onboarding_data { "" }
    onboarding_completed_at { "2025-09-13 19:17:15" }
    first_name { "MyText" }
    last_name { "MyText" }
    linkedin_url { "MyText" }
    phone { "MyText" }
    preferred_name { "MyText" }
  end
end
