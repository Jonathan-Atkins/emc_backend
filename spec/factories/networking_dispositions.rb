# spec/factories/networking_dispositions.rb
FactoryBot.define do
  factory :networking_disposition do
    id { SecureRandom.uuid }
    association :user
    connection_name { Faker::Name.name }
    job_title { Faker::Job.title }
    company { Faker::Company.name }
    status { %w[pending connected followup].sample }
    image_src { Faker::Avatar.image }
    profile_url { Faker::Internet.url }
    is_favorited { [ true, false ].sample }
    created_at { Time.current }
    updated_at { Time.current }
  end
end
