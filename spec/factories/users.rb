FactoryBot.define do
  factory :user do
    id { SecureRandom.uuid }
    username { Faker::Internet.unique.username(specifier: 3..15, separators: ['_']) }
    email { Faker::Internet.unique.email }
    password { Faker::Internet.password(min_length: 8, max_length: 20) }
    first_name { Faker::Name.first_name }
    last_name { Faker::Name.last_name }
    preferred_name { [Faker::Name.first_name, nil].sample } # Sometimes has preferred name
    phone { Faker::PhoneNumber.cell_phone }
    linkedin_url { "http://linkedin.com/in/#{Faker::Internet.username}" }
    has_completed_onboarding { [true, false].sample }
    job_titles { 
      Faker::Job.unique.clear # Clear unique tracker
      Array.new(rand(1..3)) { Faker::Job.title }
    }
    onboarding_data { 
      step = rand(1..5)
      { 
        step: step, 
        completed: step == 5,
        last_updated: Faker::Time.backward(days: 14)
      }
    }
    onboarding_completed_at { has_completed_onboarding ? Faker::Time.backward(days: 7) : nil }
    
    # Ensure logical consistency
    after(:build) do |user|
      if user.has_completed_onboarding
        user.onboarding_data = { step: 5, completed: true }
        user.onboarding_completed_at ||= Faker::Time.backward(days: 7)
      else
        user.onboarding_completed_at = nil
      end
    end
    
    # Traits for specific scenarios
    trait :onboarded do
      has_completed_onboarding { true }
      onboarding_completed_at { Faker::Time.backward(days: rand(1..30)) }
      onboarding_data { 
        { 
          step: 5, 
          completed: true,
          completed_at: onboarding_completed_at
        }
      }
    end
    
    trait :not_onboarded do
      has_completed_onboarding { false }
      onboarding_completed_at { nil }
      onboarding_data { 
        { 
          step: rand(1..4), 
          completed: false,
          last_updated: Faker::Time.backward(days: rand(1..7))
        }
      }
    end
    
    trait :with_tech_roles do
      job_titles { 
        [
          Faker::Job.position + " Engineer",
          "Senior " + Faker::Job.position,
          Faker::Company.industry + " Specialist"
        ].sample(rand(1..3))
      }
    end
    
    trait :minimal do
      preferred_name { nil }
      phone { nil }
      linkedin_url { nil }
      job_titles { [] }
      onboarding_data { { step: 1, completed: false } }
    end
    
    trait :complete_profile do
      preferred_name { Faker::Name.first_name }
      phone { Faker::PhoneNumber.cell_phone_with_country_code }
      linkedin_url { Faker::Internet.url(host: 'linkedin.com') }
      job_titles { Array.new(rand(2..4)) { Faker::Job.title } }
      has_completed_onboarding { true }
    end
    
    # For password reset scenarios
    trait :with_reset_token do
      transient do
        password_reset_token { SecureRandom.urlsafe_base64 }
        password_reset_sent_at { Time.current }
      end
      
      after(:build) do |user, evaluator|
        user.define_singleton_method(:password_reset_token) { evaluator.password_reset_token }
        user.define_singleton_method(:password_reset_sent_at) { evaluator.password_reset_sent_at }
      end
    end
    
    # For email verification
    trait :with_verification_token do
      transient do
        verification_token { SecureRandom.urlsafe_base64 }
      end
      
      after(:build) do |user, evaluator|
        user.define_singleton_method(:verification_token) { evaluator.verification_token }
      end
    end
  end
end