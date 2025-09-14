class CreateBlogs < ActiveRecord::Migration[7.1]
  def change
    create_table :blogs, id: :integer do |t|
      t.text     :title
      t.text     :meta_title
      t.text     :meta_description
      t.text     :url_key
      t.text     :content
      t.datetime :date_posted
    end
  end
end
