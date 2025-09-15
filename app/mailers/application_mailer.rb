class ApplicationMailer < ActionMailer::Base
  default from: "hello@engineermycareer.com"
  layout "mailer"
  helper MailerHelper 
end
