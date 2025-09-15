module MailerHelper
  def email_styles
    @email_styles ||= begin
      scss = Rails.root.join("app/assets/stylesheets/mailer.scss")
      css  = Rails.root.join("app/assets/stylesheets/mailer.css")

      content =
        if scss.exist?
          require "sassc"
          SassC::Engine.new(scss.read, syntax: :scss).render
        elsif css.exist?
          css.read
        else
          ""
        end

      "<style>#{content}</style>".html_safe
    end
  end
end
