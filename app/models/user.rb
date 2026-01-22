class User < ApplicationRecord
  has_secure_password
  has_many :bookings
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true

  # reset haslo

  #token
  def generate_password_reset_token!
    update(
      reset_token: SecureRandom.urlsafe_base64,
      reset_token_expires: 2.hours.from_now
    )
  end

  # sprawdza waznosc tokenu
  def password_reset_expired?
    reset_token_expires < Time.current
  end

  # wywala token po zmianie
  def clear_password_reset_token!
    update(reset_token: nil, reset_token_expires: nil)
  end
  def admin?
    role == 'admin'
  end

  def employee?
    role == 'employee' || role == 'admin'
  end
end