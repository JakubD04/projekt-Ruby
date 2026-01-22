module Admin
  class ScreeningsController < Admin::AdminController
    before_action :set_screening, only: [:update, :destroy]

    # POST /admin/screenings
    def create
      @screening = Screening.new(screening_params)

      if @screening.save
        redirect_to admin_path, notice: "Seans został pomyślnie dodany."
      else
        redirect_to admin_path, alert: "Błąd dodawania seansu: #{@screening.errors.full_messages.join(', ')}"
      end
    end

    # PATCH/PUT /admin/screenings/:id
    def update
      if @screening.update(screening_params)
        redirect_to admin_path, notice: "Seans został zaktualizowany."
      else
        redirect_to admin_path, alert: "Błąd aktualizacji: #{@screening.errors.full_messages.join(', ')}"
      end
    end

    # DELETE /admin/screenings/:id
    def destroy
      @screening.destroy
      redirect_to admin_path, notice: "Seans został usunięty."
    end

    private

    def set_screening
      @screening = Screening.find(params[:id])
    end

    def screening_params
      params.require(:screening).permit(:movie_id, :hall_id, :date, :time)
    end
  end
end