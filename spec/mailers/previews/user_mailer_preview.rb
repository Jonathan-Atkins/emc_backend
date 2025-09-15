# test/mailers/previews/user_mailer_preview.rb
class UserMailerPreview < ActionMailer::Preview
  def welcome_email
    user = FactoryBot.build(:user)
    UserMailer.welcome_email(user)
  end

  def password_reset
    user = FactoryBot.build(:user, :with_reset_token)
    UserMailer.password_reset(user)
  end

  def weekly_digest
    user = FactoryBot.build(:user)
    UserMailer.weekly_digest(user)
  end
  
  # def order_confirmation
  #   user = FactoryBot.build(:user)
  #   order = OpenStruct.new(
  #     id: 1001,
  #     user: user,
  #     total: 170.64,
  #     created_at: Time.current,
  #     status: 'confirmed'
  #   )
  #   UserMailer.order_confirmation(order)
  # end
  
  def customer_updates
    user = FactoryBot.build(:user)
    UserMailer.customer_updates(user)
  end

  # def account_verification
  #   user = FactoryBot.build(:user, :with_verification_token, :not_onboarded)
  #   UserMailer.account_verification(user)
  # end

  # def onboarding_reminder
  #   user = FactoryBot.build(:user, :not_onboarded)
  #   UserMailer.onboarding_reminder(user)
  # end

  # # Preview with specific user type
  # def welcome_tech_professional
  #   user = FactoryBot.build(:user, :with_tech_roles, :complete_profile)
  #   UserMailer.welcome_email(user)
  # end

  # # Preview with minimal profile
  # def welcome_minimal_profile
  #   user = FactoryBot.build(:user, :minimal)
  #   UserMailer.welcome_email(user)
  # end

  # # Multiple previews to see variety
  # def welcome_random_users
  #   # This will show different data each time you refresh
  #   users = Array.new(3) { FactoryBot.build(:user) }
  #   UserMailer.welcome_email(users.sample)
  # end
end
