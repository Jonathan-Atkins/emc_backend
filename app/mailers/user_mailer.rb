# app/mailers/user_mailer.rb
class UserMailer < ApplicationMailer
  def welcome_email(user)
    @user = user
    @url = 'https://engineermycareer.com/login'
    mail(
      to: @user.email,
      subject: 'Welcome to Our App!'
    )
  end

  def password_reset(user)
    @user = user
    @token = user.password_reset_token
    @url = "https://engineermycareer.com/password_reset/#{@token}"
    mail(
      to: @user.email,
      subject: 'Password Reset Instructions'
    )
  end

  def order_confirmation(order)
    @order = order
    @user = order.user
    mail(
      to: @user.email,
      subject: "Order Confirmation ##{order.id}"
    )
  end
end
