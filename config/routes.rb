require "sidekiq/web"                                             # mountable dashboard

require "sidekiq/web"
require "action_dispatch/middleware/session/cookie_store"

# Provide a cookie session just for the web UI
Sidekiq::Web.use Rack::Session::Cookie,
  key: "_sidekiq.session",
  same_site: true,
  secure: Rails.env.production?,
  httponly: true,
  secret: Rails.application.secret_key_base

# Optional basic auth from credentials
Sidekiq::Web.use Rack::Auth::Basic do |user, pass|
  u = Rails.application.credentials.dig(:sidekiq, :web_user)
  p = Rails.application.credentials.dig(:sidekiq, :web_password)
  ActiveSupport::SecurityUtils.secure_compare(user.to_s, u.to_s) &
    ActiveSupport::SecurityUtils.secure_compare(pass.to_s, p.to_s)
end

Rails.application.routes.draw do
  mount Sidekiq::Web => "/sidekiq"                                 # dashboard at /sidekiq
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  Sidekiq::Web.use Rack::Auth::Basic do |user, pass|                # simple HTTP basic auth
    u = Rails.application.credentials.dig(:sidekiq, :web_user)         # username from creds
    p = Rails.application.credentials.dig(:sidekiq, :web_password)     # password from creds
    ActiveSupport::SecurityUtils.secure_compare(user.to_s, u.to_s) &&  # constant time compare for user
      ActiveSupport::SecurityUtils.secure_compare(pass.to_s, p.to_s)   # constant time compare for pass
  end

  namespace :api do
    namespace :v1 do
      # Users
      resources :users, only: [ :index, :show, :create, :update, :destroy ]
      # Accounts
      resources :accounts, only: [ :index, :show, :create, :update, :destroy ]
      # Blogs
      resources :blogs, only: [ :index, :show, :create, :update, :destroy ]
      # Imported Jobs
      resources :imported_jobs, only: [ :index, :show, :create ]
      # Job Dispositions
      resources :job_dispositions, only: [ :index, :show, :create, :update, :destroy ]
      # Networking Dispositions
      resources :networking_dispositions, only: [ :index, :show, :create, :update, :destroy ]
      # Resume Dispositions
      resources :resume_dispositions, only: [ :index, :show, :create, :update, :destroy ]
      # Resume Uploads
      resources :resume_uploads, only: [ :index, :show, :create, :destroy ]
      # Sessions
      resources :sessions, only: [ :create, :destroy ]
      # Verification Tokens
      resources :verification_tokens, only: [ :create ]
    end
  end
end
