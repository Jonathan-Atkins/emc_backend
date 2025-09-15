# --- Coverage (must be first) ---
require "simplecov"
SimpleCov.start do
  add_filter "spec/rails_helper.rb"
end

# --- Test env ---
ENV["RAILS_ENV"] ||= "test"

# --- External test helpers ---
require "webmock/rspec"
require "vcr"

# --- Rails boot ---
require_relative "../config/environment"
abort("The Rails environment is running in production mode!") if Rails.env.production?

# --- RSpec + Rails ---
require "rspec/rails"

# --- DB schema sync ---
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

# --- Support files ---
Dir[Rails.root.join("spec/support/**/*.rb")].sort.each { |f| require f }

# --- RSpec config ---
RSpec.configure do |config|
  config.fixture_paths = [ Rails.root.join("spec/fixtures") ]
  config.use_transactional_fixtures = true
  config.filter_rails_from_backtrace!
  config.include FactoryBot::Syntax::Methods

  # Uncomment to run jobs inline in specs:
  # Sidekiq::Testing.inline! if Rails.env.test?
end

# --- Shoulda Matchers ---
Shoulda::Matchers.configure do |config|
  config.integrate do |with|
    with.test_framework :rspec
    with.library :rails
  end
end

# --- VCR ---
VCR.configure do |config|
  config.cassette_library_dir = "spec/fixtures/vcr_cassettes"
  config.hook_into :webmock
  config.configure_rspec_metadata!
end

# --- Shared helpers ---
def check_hash_structure(object, key, data_type)
  expect(object).to have_key(key)
  expect(object[key]).to be_a(data_type)
end
