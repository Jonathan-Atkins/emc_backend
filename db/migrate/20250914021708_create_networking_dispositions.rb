class CreateNetworkingDispositions < ActiveRecord::Migration[7.1]
  def change
    create_table :networking_dispositions, id: false do |t|
      t.text     :id, primary_key: true
      t.text     :user_id
      t.text     :connection_name
      t.text     :job_title
      t.text     :company
      t.text     :status
      t.datetime :created_at
      t.datetime :updated_at
      t.text     :image_src
      t.text     :profile_url
      t.boolean  :is_favorited
    end
  end
end
