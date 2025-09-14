# spec/factories/resume_dispositions.rb
FactoryBot.define do
  factory :resume_disposition do
    id { SecureRandom.uuid }
    association :user
    title { "Resume - #{Faker::Job.field}" }
    status { %w[draft submitted reviewed].sample }
    created_at { Time.current }
    updated_at { Time.current }
  end
end
