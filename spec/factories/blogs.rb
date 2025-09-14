# spec/factories/blogs.rb
FactoryBot.define do
  factory :blog do
    title { Faker::Book.title }
    meta_title { Faker::Lorem.sentence }
    meta_description { Faker::Lorem.paragraph }
    url_key { Faker::Internet.slug }
    content { Faker::Lorem.paragraphs(number: 3).join("\n") }
    date_posted { Faker::Date.backward(days: 30) }
  end
end
