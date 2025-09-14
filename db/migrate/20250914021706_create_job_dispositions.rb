class CreateJobDispositions < ActiveRecord::Migration[7.1]
  def change
    create_table :job_dispositions, id: false do |t|
      t.text     :id, primary_key: true
      t.text     :user_id
      t.text     :job_title
      t.text     :company
      t.text     :status
      t.datetime :updated_at
      t.datetime :created_at
      t.text     :job_id
      t.boolean  :is_favorited
    end
  end
end
