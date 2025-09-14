class CreateSessions < ActiveRecord::Migration[7.1]
  def change
    create_table :sessions, id: false do |t|
      t.text     :id, primary_key: true
      t.text     :session_token
      t.text     :user_id
      t.datetime :expires
    end

    add_index :sessions, :session_token, unique: true
  end
end
