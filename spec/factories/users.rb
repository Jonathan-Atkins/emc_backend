# spec/factories/users.rb
FactoryBot.define do
  factory :user do
    id { SecureRandom.uuid }
    username { Faker::Internet.username }
    email { Faker::Internet.unique.email }
    password { Faker::Internet.password(min_length: 8) }
    has_completed_onboarding { [true, false].sample }
    job_titles { [Faker::Job.title, Faker::Job.title] }
    onboarding_data { { step: 1, completed: false } }
    onboarding_completed_at { nil }
    first_name { Faker::Name.first_name }
    last_name  { Faker::Name.last_name }
    linkedin_url { Faker::Internet.url(host: 'linkedin.com') }
    phone { Faker::PhoneNumber.phone_number }
    preferred_name { Faker::Name.first_name }
  end
end