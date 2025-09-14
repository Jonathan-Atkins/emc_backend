# spec/factories/sessions.rb
FactoryBot.define do
  factory :session do
    id { SecureRandom.uuid }
    association :user
    session_token { SecureRandom.hex(16) }
    expires { 2.hours.from_now }
  end
end
