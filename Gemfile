source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/\#{repo}.git" }

ruby "3.3.4"

gem "rails", "~> 7.2.1"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "jbuilder"
gem "faraday"
gem "fast_jsonapi"
gem "jsonapi-serializer"
gem "openai"            # This is the official Ruby SDK for OpenAI's API
gem "rack-cors"
gem "bootsnap", require: false

# Email Gems:
gem "csv"
gem 'premailer-rails'
gem "sassc"   
gem "sidekiq"          # background job processor
gem "sidekiq-cron"     # cron-style scheduling on Redis
gem "redis", "~> 5.0"  # Redis client used by Sidekiq

group :test do
  gem "rspec-sidekiq"
end

group :development, :test do
  gem "brakeman", "~> 7.1"
  gem "capybara"
  gem "factory_bot_rails"
  gem "faker"
  gem "launchy"
  gem "letter_opener" # Email gem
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
