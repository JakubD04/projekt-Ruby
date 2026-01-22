class SessionsController < ApplicationController
  def new
    if session[:user_id]
      redirect_to root_path
    end
  end

  def create
    user = User.find_by(email: params[:email])
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: "Zalogowano pomyślnie!"
    else
      redirect_to logowanie_path, alert: "Nieprawidłowy email lub hasło."
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "Wylogowano pomyślnie."
  end
end