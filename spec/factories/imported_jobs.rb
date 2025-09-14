# spec/factories/imported_jobs.rb
FactoryBot.define do
  factory :imported_job do
    job_id { rand(1000..9999) }
    connection_name { Faker::Company.name }
    job_title { Faker::Job.title }
    created_at { Time.current }
  end
end
