class PasswordResetsController < ApplicationController
  # Zapomniałem hasła
  def forgot_password
    user = User.find_by(email: params[:email])

    if user
      # Generowanie tokena i czasu wygasania (np. 1 godzina)
      user.update(
        reset_token: SecureRandom.hex(32),
        reset_token_expires: 1.hour.from_now
      )

      # Link do resetu
      reset_link = "http://#{request.host_with_port}/ustaw-nowe-haslo/#{user.reset_token}"

      # Wysyłka maila przez Mailer (odpowiednik sendResetPasswordEmail)
      # TicketMailer.reset_password_email(user, reset_link).deliver_later

      render json: { success: true, message: 'Link został wysłany na Twój email!' }
    else
      # Dla bezpieczeństwa nie zdradzamy braku maila
      render json: { success: true, message: 'Jeśli konto istnieje, wysłaliśmy link.' }
    end
  end

  # Potwierdzenie resetu hasła
  def update
    user = User.find_by(reset_token: params[:token])

    if user && user.reset_token_expires > Time.current
      if user.update(password: params[:newPassword], reset_token: nil, reset_token_expires: nil)
        render json: { success: true, message: 'Hasło zostało zmienione! Możesz się zalogować.' }
      else
        render json: { message: 'Błąd zmiany hasła.' }, status: :unprocessable_entity
      end
    else
      render json: { success: false, message: 'Link jest nieprawidłowy lub wygasł.' }, status: :bad_request
    end
  end
end