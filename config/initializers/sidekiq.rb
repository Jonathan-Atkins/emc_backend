# server settings used by sidekiq process
Sidekiq.configure_server do |config|                                
  config.redis = { url: Rails.application.credentials.dig(:redis, :url) }  # connect Sidekiq server to Redis from creds
end

# client settings used by Rails app when enqueuing
Sidekiq.configure_client do |config|                                
  config.redis = { url: Rails.application.credentials.dig(:redis, :url) }  # connect Sidekiq client to the same Redis
end