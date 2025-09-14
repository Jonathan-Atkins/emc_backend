class CreateResumeUploads < ActiveRecord::Migration[7.1]
  def change
    create_table :resume_uploads, id: false do |t|
      t.text     :id, primary_key: true
      t.text     :user_id
      t.text     :url
      t.datetime :uploaded_at
    end
  end
end
