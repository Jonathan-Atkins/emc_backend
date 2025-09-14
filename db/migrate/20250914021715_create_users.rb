class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users, id: false do |t|
      t.text     :id, primary_key: true
      t.text     :username
      t.text     :email
      t.text     :password
      t.boolean  :has_completed_onboarding
      t.text     :job_titles, array: true, default: []
      t.jsonb    :onboarding_data
      t.datetime :onboarding_completed_at
      t.text     :first_name
      t.text     :last_name
      t.text     :linkedin_url
      t.text     :phone
      t.text     :preferred_name
    end

    add_index :users, :email, unique: true
  end
end
