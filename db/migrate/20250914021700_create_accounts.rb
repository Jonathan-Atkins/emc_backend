class CreateAccounts < ActiveRecord::Migration[7.1]
  def change
    create_table :accounts, id: false do |t|
      t.text    :id, primary_key: true
      t.text    :user_id
      t.text    :type
      t.text    :provider
      t.text    :provider_account_id
      t.text    :refresh_token
      t.text    :access_token
      t.integer :expires_at
      t.text    :token_type
      t.text    :scope
      t.text    :id_token
      t.text    :session_state
      t.timestamps
    end

    add_index :accounts, [ :provider, :provider_account_id ], name: "index_accounts_on_provider_and_provider_account_id"
  end
end
