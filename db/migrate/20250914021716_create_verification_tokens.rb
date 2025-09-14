class CreateVerificationTokens < ActiveRecord::Migration[7.1]
  def change
    create_table :verification_tokens, id: false do |t|
      t.text     :identifier
      t.text     :token
      t.datetime :expires
    end

    add_index :verification_tokens, [ :identifier, :token ],
              unique: true,
              name: "index_verification_tokens_on_identifier_and_token"
  end
end
