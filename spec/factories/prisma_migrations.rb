# spec/factories/prisma_migrations.rb
FactoryBot.define do
  factory :prisma_migration do
    id { SecureRandom.uuid }
    checksum { SecureRandom.hex(8) }
    finished_at { nil }
    migration_name { "migration_#{Faker::Number.number(digits: 4)}" }
    logs { nil }
    rolled_back_at { nil }
    started_at { Time.current }
    applied_steps_count { rand(1..5) }
  end
end
