Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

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
