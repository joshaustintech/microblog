require "openssl"

class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  PASSWORD_RESET_TOKEN_TTL = 30.minutes

  def generate_password_reset_token!
    token = SecureRandom.urlsafe_base64(32)
    update!(
      password_reset_token_digest: self.class.digest(token),
      password_reset_sent_at: Time.current
    )
    token
  end

  def clear_password_reset_token!
    update!(
      password_reset_token_digest: nil,
      password_reset_sent_at: nil
    )
  end

  def password_reset_token_valid?(token)
    return false if password_reset_token_digest.blank?
    return false if password_reset_sent_at.blank? || password_reset_sent_at < PASSWORD_RESET_TOKEN_TTL.ago

    ActiveSupport::SecurityUtils.secure_compare(
      password_reset_token_digest,
      self.class.digest(token)
    )
  end

  def reset_password!(password, password_confirmation)
    return false unless update(password:, password_confirmation:)

    clear_password_reset_token!
    sessions.destroy_all
    true
  end

  def self.digest(token)
    OpenSSL::Digest::SHA256.hexdigest(token)
  end
end
