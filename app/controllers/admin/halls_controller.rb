module Admin
  class HallsController < Admin::AdminController
    before_action :set_hall, only: [:update, :destroy]

    # GET /admin/halls
    def index
      @halls = Hall.all.order(name: :asc)
      @title = "Zarządzanie Salami"
    end

    # POST /admin/halls
    def create
      @hall = Hall.new(hall_params)

      if @hall.save
        redirect_to admin_halls_path, notice: "Sala została utworzona."
      else
        redirect_to admin_halls_path, alert: "Błąd: #{@hall.errors.full_messages.join(', ')}"
      end
    end

    # PATCH/PUT /admin/halls/:id
    def update
      if @hall.update(hall_params)
        redirect_to admin_halls_path, notice: "Sala została zaktualizowana."
      else
        redirect_to admin_halls_path, alert: "Błąd aktualizacji: #{@hall.errors.full_messages.join(', ')}"
      end
    end

    # DELETE /admin/halls/:id
    def destroy
      if @hall.screenings.any?
        redirect_to admin_halls_path, alert: "Nie można usunąć sali, która ma przypisane seanse."
      else
        @hall.destroy
        redirect_to admin_halls_path, notice: "Sala została usunięta."
      end
    end

    private

    def set_hall
      @hall = Hall.find(params[:id])
    end

    def hall_params
      # layout_data to JSON przekazywany jako string
      params.require(:hall).permit(:name, :seats, :layout_data)
    end
  end
end