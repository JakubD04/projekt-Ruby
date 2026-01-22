class PasswordResetsController < ApplicationController
  # wysyla mail do zmiany
  def create
    user = User.find_by(email: params[:email])

    if user
      user.generate_password_reset_token!
      TicketMailer.reset_password_email(user).deliver_now
      redirect_to logowanie_path, notice: "Link do resetu hasła został wysłany na Twój email."
    else
      redirect_to logowanie_path, notice: "Link do resetu hasła został wysłany na Twój email."
    end
  end

  # form haslo
  def edit
    @user = User.find_by(reset_token: params[:token])

    if !@user || @user.password_reset_expired?
      redirect_to logowanie_path, alert: "Link do resetu hasła jest nieprawidłowy lub wygasł."
    end
  end

  # nowe haslo
  def update
    @user = User.find_by(reset_token: params[:token])

    if !@user || @user.password_reset_expired?
      redirect_to logowanie_path, alert: "Link wygasł. Spróbuj ponownie."
      return
    end

    if @user.update(user_params)
      @user.clear_password_reset_token!
      redirect_to logowanie_path, notice: "Hasło zostało zmienione. Możesz się zalogować."
    else
      # blad hasel
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:password, :password_confirmation)
  end
end