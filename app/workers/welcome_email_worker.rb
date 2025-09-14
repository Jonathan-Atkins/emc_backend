# app/workers/welcome_email_worker.rb
class WelcomeEmailWorker
  # makes this class a Sidekiq worker
  include Sidekiq::Worker                                             
  # pick queue and retry count
  sidekiq_options queue: :default, retry: 5                           

  # receives simple JSON types
  def perform(user_id)                                                
    # guard against missing records
    user = User.find_by(id: user_id)                                  
    # skip if user vanished or lacks email
    return unless user && user.email.present?                         
    # send the email
    UserMailer.welcome_email(user).deliver_now                        
    # record send time if column exists
    user.update_column(:welcome_emailed_at, Time.current) if user.respond_to?(:welcome_emailed_at)  
  end
end