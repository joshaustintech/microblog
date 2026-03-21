class PasswordsController < ApplicationController
  allow_unauthenticated_access
  rate_limit to: 5, within: 10.minutes, only: :create,
    with: -> { redirect_to new_password_path, alert: "Try again later." }
  before_action :set_user_by_token, only: %i[ edit update ]

  def new
  end

  def create
    if (user = User.find_by(email_address: params[:email_address]))
      token = user.generate_password_reset_token!
      PasswordMailer.with(user:, token:).reset.deliver_later
      Rails.logger.info("[password_reset] instructions sent for #{user.email_address}")
    end

    redirect_to new_session_path, notice: "If that email exists, you'll receive reset instructions shortly."
  end

  def edit
  end

  def update
    return redirect_to new_password_path, alert: "Password reset link is invalid or has expired." unless @user.password_reset_token_valid?(params[:token])

    if @user.reset_password!(password_params[:password], password_params[:password_confirmation])
      redirect_to new_session_path, notice: "Password has been reset."
    else
      redirect_to edit_password_path(params[:token]), alert: "Passwords did not match."
    end
  end

  private
    def set_user_by_token
      return redirect_to(new_password_path, alert: "Password reset link is invalid or has expired.") if params[:token].blank?

      digest = User.digest(params[:token])
      @user = User.find_by(password_reset_token_digest: digest)
      redirect_to new_password_path, alert: "Password reset link is invalid or has expired." unless @user
    end

    def password_params
      params.permit(:password, :password_confirmation)
    end
end
