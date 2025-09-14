# spec/factories/resume_uploads.rb
FactoryBot.define do
  factory :resume_upload do
    id { SecureRandom.uuid }
    association :user
    url { Faker::Internet.url }
    uploaded_at { Time.current }
  end
end
