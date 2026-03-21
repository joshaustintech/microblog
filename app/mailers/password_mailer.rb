class PasswordMailer < ApplicationMailer
  def reset
    @user = params[:user]
    @token = params[:token]
    @reset_url = edit_password_url(@token, host: default_url_host, protocol: default_url_protocol)

    mail to: @user.email_address, subject: "Reset your Microblog password"
  end

  private
    def default_url_host
      Rails.application.routes.default_url_options[:host] || ENV.fetch("APP_HOST", "localhost")
    end

    def default_url_protocol
      Rails.application.routes.default_url_options[:protocol] || ENV.fetch("APP_PROTOCOL", "https")
    end
end
