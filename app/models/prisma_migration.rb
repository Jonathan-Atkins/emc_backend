class PrismaMigration < ApplicationRecord
  self.table_name = '_prisma_migrations'
  self.primary_key = 'id'

  validates :migration_name, presence: true
end
