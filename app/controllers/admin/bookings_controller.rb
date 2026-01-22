module Admin
  class BookingsController < Admin::AdminController
    before_action :set_booking, only: [:update, :destroy]

    # POST /admin/bookings
    def create
      @booking = Booking.new(booking_params)

      if @booking.save
        redirect_to admin_path, notice: "Bilet został pomyślnie dodany."
      else
        redirect_to admin_path, alert: "Błąd dodawania biletu: #{@booking.errors.full_messages.join(', ')}"
      end
    end

    # PATCH/PUT /admin/bookings/:id
    def update
      if @booking.update(booking_params)
        redirect_to admin_path, notice: "Bilet został zaktualizowany."
      else
        redirect_to admin_path, alert: "Błąd aktualizacji: #{@booking.errors.full_messages.join(', ')}"
      end
    end

    # DELETE /admin/bookings/:id
    def destroy
      @booking.destroy
      redirect_to admin_path, notice: "Bilet został usunięty."
    end

    private

    def set_booking
      @booking = Booking.find(params[:id])
    end

    def booking_params
      params.require(:booking).permit(:user_id, :screening_id, :seat_number, :status)
    end
  end
end