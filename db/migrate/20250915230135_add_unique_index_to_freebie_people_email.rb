class AddUniqueIndexToFreebiePeopleEmail < ActiveRecord::Migration[7.1]
  def change
    add_index :freebie_people, "LOWER(email)", unique: true, name: "index_freebie_people_on_lower_email"
  end
end
