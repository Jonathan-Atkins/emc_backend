class CreateImportedJobs < ActiveRecord::Migration[7.1]
  def change
    create_table :imported_jobs, id: :integer do |t|
      t.bigint   :job_id
      t.datetime :created_at
      t.text     :connection_name
      t.text     :job_title
    end
  end
end
