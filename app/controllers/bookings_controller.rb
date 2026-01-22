class BookingsController < ApplicationController
  def new
    @screening = Screening.find(params[:id])
    @booked_seats = @screening.bookings.where.not(status: ['cancelled', 'returned']).pluck(:seat_number)

    raw_layout = @screening.hall.respond_to?(:layout_data) ? @screening.hall.layout_data : @screening.hall.layout
    @layout_json = raw_layout.is_a?(String) ? JSON.parse(raw_layout) : raw_layout
  end

  def create
    unless session[:user_id]
      render json: { success: false, message: "Musisz być zalogowany." }, status: 401
      return
    end

    screening_id = params[:screening_id]
    selected_seats = params[:selected_seats]
    user = User.find(session[:user_id])
    screening = Screening.find(screening_id)

    if selected_seats.blank?
      render json: { success: false, message: "Nie wybrano miejsc." }
      return
    end

    layout_data = screening.hall.respond_to?(:layout_data) ? screening.hall.layout_data : screening.hall.layout
    layout_grid = layout_data.is_a?(String) ? JSON.parse(layout_data) : layout_data
    base_price = 25.00

    seats_details = []
    total_price = 0.0
    reservation_group_id = SecureRandom.hex(4).upcase

    begin
      ActiveRecord::Base.transaction do
        selected_seats.each do |seat_num|
          if screening.bookings.where(seat_number: seat_num).where.not(status: ['cancelled', 'returned']).exists?
            raise "Miejsce #{seat_num} jest już zajęte."
          end

          price = calculate_seat_price(seat_num, layout_grid, base_price)

          Booking.create!(
            user: user,
            screening: screening,
            seat_number: seat_num,
            status: 'paid'
          )

          seats_details << {
            label: seat_num,
            price: '%.2f' % price
          }
          total_price += price
        end
      end

      # rzeczy do pdfa
      ticket_data = {
        reservation_id: reservation_group_id,
        movie_title: screening.movie.title,
        date: screening.date.strftime("%d.%m.%Y"),
        time: screening.time.strftime("%H:%M"),
        hall_name: screening.hall.name,
        seats: seats_details,
        total_price: total_price
      }

      # mail
      email_error = nil
      begin
        TicketMailer.ticket_email(user, ticket_data).deliver_now
      rescue => e
        email_error = e.message
        Rails.logger.error "BŁĄD MAILA: #{e.message}"
        Rails.logger.error e.backtrace.join("\n")
      end

      if email_error
        # powiadomienie
        render json: {
          success: true,
          redirect_url: profil_path,
          message: "Bilet kupiony, ale wystąpił błąd wysyłki maila: #{email_error}"
        }
      else
        render json: {
          success: true,
          redirect_url: profil_path,
          message: "Rezerwacja udana! Bilet wysłany na maila."
        }
      end

    rescue => e
      render json: { success: false, message: e.message }
    end
  end

  private

  def calculate_seat_price(seat_num, layout, base)
    parts = seat_num.gsub('R', '').split('-S')
    row_idx = parts[0].to_i - 1
    seat_idx_human = parts[1].to_i

    return base unless layout && layout[row_idx]

    current_seat_count = 0
    seat_type = 1

    layout[row_idx].each do |cell_val|
      cell_type = cell_val.to_i
      if [1, 2, 3].include?(cell_type)
        current_seat_count += 1
        if current_seat_count == seat_idx_human
          seat_type = cell_type
          break
        end
      end
    end

    case seat_type
    when 2 then base + 15.00
    when 3 then base - 10.00
    else base
    end
  end
end