class CreateResumeDispositions < ActiveRecord::Migration[7.1]
  def change
    create_table :resume_dispositions, id: false do |t|
      t.text     :id, primary_key: true
      t.text     :user_id
      t.text     :title
      t.text     :status
      t.datetime :created_at
      t.datetime :updated_at
    end
  end
end
