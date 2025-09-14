class CreateBlacklistedCompanies < ActiveRecord::Migration[7.1]
  def change
    create_table :blacklisted_companies do |t|
      t.string :name, null: false              # required
      t.string :note                           # optional, defaults to NULL
      t.timestamps
    end

    # Add case-insensitive unique index
    add_index :blacklisted_companies,
              "LOWER(name)",
              unique: true,
              name: "index_blacklisted_companies_on_lower_name"
  end
end
