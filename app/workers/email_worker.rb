class EmailWorker
  include Sidekiq::Worker
  sidekiq_options queue: 'mailers', retry: 3
  
  def perform(email_type, user_id, options = {})
    user = User.find(user_id)
    
    case email_type
    when 'welcome'
      UserMailer.welcome_email(user).deliver_now
    when 'password_reset'
      token = options['token']
      UserMailer.password_reset(user, token).deliver_now
    when 'weekly_digest'
      UserMailer.weekly_digest(user).deliver_now
    end
  rescue ActiveRecord::RecordNotFound => e
    # User was deleted, don't retry
    Rails.logger.error "User #{user_id} not found"
  end
end

# # Usage
# EmailWorker.perform_async('welcome', user.id)
# EmailWorker.perform_async('password_reset', user.id, { 'token' => 'abc123' })