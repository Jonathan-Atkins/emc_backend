require "rails_helper"
  # 
  # Preview these emails at:
  # http://localhost:3000/rails/mailers/user_mailer/welcome_email
  # 
# UserMailer.welcome_email(User.first).deliver_now
RSpec.describe UserMailer, type: :mailer do
  pending "add some examples to (or delete) #{__FILE__}"
end

# # rails console

# # Generate random users
# 5.times { puts FactoryBot.build(:user).inspect }

# # Test specific traits
# user = FactoryBot.build(:user, :onboarded)
# user = FactoryBot.build(:user, :with_tech_roles)
# user = FactoryBot.build(:user, :minimal)

# # Override with specific values when needed
# user = FactoryBot.build(:user, 
#   email: 'specific@example.com',
#   first_name: 'John'
# )

# # Test mailer
# UserMailer.welcome_email(FactoryBot.build(:user)).deliver_now