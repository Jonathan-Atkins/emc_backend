# spec/factories/verification_tokens.rb
FactoryBot.define do
  factory :verification_token do
    identifier { Faker::Internet.email }
    token { SecureRandom.hex(16) }
    expires { 1.day.from_now }
  end
end
