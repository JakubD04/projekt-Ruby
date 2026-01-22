module Admin
  class UsersController < Admin::AdminController
    before_action :set_user, only: [:update, :destroy]

    # POST /admin/users
    def create
      @user = User.new(user_params)

      if @user.save
        redirect_to admin_path, notice: "Użytkownik został pomyślnie dodany."
      else
        redirect_to admin_path, alert: "Błąd dodawania użytkownika: #{@user.errors.full_messages.join(', ')}"
      end
    end

    # PATCH/PUT /admin/users/:id
    def update
      # Usuwamy hasło z parametrów, jeśli jest puste (żeby nie nadpisać go pustym stringiem)
      p = user_params
      p.delete(:password) if p[:password].blank?

      if @user.update(p)
        redirect_to admin_path, notice: "Użytkownik został zaktualizowany."
      else
        redirect_to admin_path, alert: "Błąd aktualizacji: #{@user.errors.full_messages.join(', ')}"
      end
    end

    # DELETE /admin/users/:id
    def destroy
      @user.destroy
      redirect_to admin_path, notice: "Użytkownik został usunięty."
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:name, :email, :password, :role)
    end
  end
end