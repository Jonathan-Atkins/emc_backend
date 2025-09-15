class CreateFreebiePeople < ActiveRecord::Migration[7.2]
  def change
    create_table :freebie_people do |t|
      t.string :first_name
      t.string :last_name
      t.string :phone_number
      t.string :email, null: false

      t.timestamps
    end
  end
end
