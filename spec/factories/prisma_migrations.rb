FactoryBot.define do
  factory :prisma_migration do
    checksum { "MyString" }
    finished_at { "2025-09-13 19:17:18" }
    migration_name { "MyString" }
    logs { "MyText" }
    rolled_back_at { "2025-09-13 19:17:18" }
    started_at { "2025-09-13 19:17:18" }
    applied_steps_count { 1 }
  end
end
