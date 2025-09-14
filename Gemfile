source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/\#{repo}.git" }

ruby "3.2.2"

gem "rails", "~> 7.2.0"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "jbuilder"
gem "faraday"
gem "fast_jsonapi"
gem "jsonapi-serializer"
gem "openai" # This is the official Ruby SDK for OpenAI's API
gem "rack-cors"
gem "bootsnap", require: false

# Email Gems:
gem "redis"
gem "sidekiq"

group :development, :test do
  gem "brakeman", "~> 6.1"
  gem "capybara"
  gem "factory_bot_rails"
  gem "faker"
  gem "launchy"
  gem "letter_opener" # Email gems
  gem "orderly"
  gem "pry"
  gem "rspec-rails"
  gem "rubocop-rails"
  gem "rubocop-rails-omakase"
  gem "shoulda-matchers"
  gem "simplecov"
  gem "webmock"
  gem "vcr"
end

group :development do
  gem "web-console", require: false
end
