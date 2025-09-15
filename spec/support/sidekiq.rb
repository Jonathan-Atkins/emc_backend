# Load Sidekiq test helpers only when running RSpec in test env
return unless ENV["RAILS_ENV"] == "test" && defined?(RSpec) && $PROGRAM_NAME.match?(/rspec/)

begin
  require "rspec-sidekiq"
rescue LoadError
  warn "rspec-sidekiq not available; Sidekiq matchers skipped"
end

require "sidekiq/testing"
require "csv"
require "tmpdir"
require "ostruct"
require "active_support/core_ext/numeric/time"

Sidekiq::Testing.fake!

RSpec.configure do |config|
  config.before(:each) { Sidekiq::Worker.clear_all }
  # Tag a spec with :sidekiq_inline to run jobs inline
  config.around(:each, :sidekiq_inline) { |ex| Sidekiq::Testing.inline! { ex.run } }
end
