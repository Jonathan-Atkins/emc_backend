require 'faker'
require 'securerandom'

puts "🌱 Seeding users..."

10.times do
  User.create!(
    id: SecureRandom.uuid,
    username: Faker::Internet.unique.username,
    email: Faker::Internet.unique.email,
    password: Faker::Internet.password(min_length: 8),
    has_completed_onboarding: [ true, false ].sample,
    job_titles: [ Faker::Job.title, Faker::Job.title ],
    onboarding_data: { step: rand(1..3), completed: [ true, false ].sample },
    onboarding_completed_at: [ nil, Faker::Time.backward(days: 30) ].sample,
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    linkedin_url: Faker::Internet.url(host: "linkedin.com"),
    phone: Faker::PhoneNumber.cell_phone_in_e164,
    preferred_name: Faker::Name.first_name
  )
end

puts "✅ Done seeding users!"
