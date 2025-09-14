# spec/factories/job_dispositions.rb
FactoryBot.define do
  factory :job_disposition do
    id { SecureRandom.uuid }
    association :user
    job_title { Faker::Job.title }
    company { Faker::Company.name }
    status { %w[applied interviewing rejected hired].sample }
    job_id { SecureRandom.uuid }
    is_favorited { [ true, false ].sample }
    created_at { Time.current }
    updated_at { Time.current }
  end
end
