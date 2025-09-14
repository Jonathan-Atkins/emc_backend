class CreatePrismaMigrations < ActiveRecord::Migration[7.1]
  def change
    create_table :_prisma_migrations, id: false do |t|
      t.string   :id, primary_key: true
      t.string   :checksum
      t.datetime :finished_at
      t.string   :migration_name
      t.text     :logs
      t.datetime :rolled_back_at
      t.datetime :started_at
      t.integer  :applied_steps_count
    end
  end
end
