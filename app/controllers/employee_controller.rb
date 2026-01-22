require 'ostruct'

class EmployeeController < ApplicationController
  before_action :require_employee

  def index
    @pricing_rules = PricingRule.all

    # staty
    todays_bookings = Booking.joins(screening: :hall)
                             .where(created_at: Time.zone.now.all_day)
                             .where(status: 'paid')

    calculated_revenue = 0.0
    todays_bookings.each do |booking|
      layout = booking.screening.hall.layout_data
      layout = JSON.parse(layout) if layout.is_a?(String)
      calculated_revenue += calculate_exact_price(booking, layout, @pricing_rules)
    end

    @stats = {
      tickets_today: todays_bookings.count,
      revenue_today: calculated_revenue
    }

    # 3. seanse najbl
    @screenings = Screening.includes(:movie, :hall)
                           .where("date > ? OR (date = ? AND time > ?)",
                                  Date.today, Date.today, Time.current.strftime("%H:%M:%S"))
                           .order(date: :asc, time: :asc)
                           .map do |s|

      sold_count = s.bookings.where(status: ['paid', 'booked']).count
      total_seats = s.hall.seats
      occupancy = total_seats > 0 ? ((sold_count.to_f / total_seats) * 100).round : 0
      OpenStruct.new(
        id: s.id,
        date: s.date,
        time: s.time,
        formatted_time: s.time.strftime("%H:%M"),
        movie: s.movie,
        hall: s.hall,
        bookings: s.bookings,
        occupancy_percentage: occupancy,
        cancelled: s.cancelled,
        movie_title: s.movie.title,
        hall_name: s.hall.name,
        image_url: s.movie.image_url
      )
    end

    # seanse
    @all_screenings = Screening.includes(:movie, :hall).order(date: :desc, time: :desc).map do |s|
      OpenStruct.new(
        id: s.id,
        date: s.date,
        time: s.time,
        formatted_time: s.time.strftime("%H:%M"),
        movie: s.movie,
        hall: s.hall,
        movie_id: s.movie_id,
        hall_id: s.hall_id,
        cancelled: s.cancelled
      )
    end

    # dane do form
    @active_movies = Movie.where("end_date >= ? OR end_date IS NULL", Date.today).order(title: :asc)
    @halls = Hall.all.order(name: :asc)

    render 'employee/index'
  end

  def movies_list
    movies = Movie.where("end_date >= ? OR end_date IS NULL", Date.today)
                  .select(:id, :title)
                  .order(:title)
    render json: { success: true, movies: movies }
  end

  # zarz. seansam
  def add_screening
    dt = params[:date_time].split('T')
    @screening = Screening.new(
      movie_id: params[:movie_id],
      hall_id: params[:hall_id],
      date: dt[0],
      time: dt[1]
    )

    if @screening.save
      redirect_to employee_path, notice: "Seans został dodany."
    else
      redirect_to employee_path, alert: "Błąd dodawania seansu."
    end
  end

  def edit_screening
    @screening = Screening.find(params[:id])
    dt = params[:date_time].split('T')
    update_params = {
      movie_id: params[:movie_id],
      hall_id: params[:hall_id],
      date: dt[0],
      time: dt[1],
      cancelled: params[:cancelled] == 'on'
    }

    if @screening.update(update_params)
      redirect_to employee_path, notice: "Seans został zaktualizowany."
    else
      redirect_to employee_path, alert: "Błąd edycji seansu."
    end
  end

  def delete_screening
    Screening.find(params[:id]).destroy
    redirect_to employee_path, notice: "Seans został usunięty."
  end

  # bilety (api)
  def tickets_api
    tickets = Booking.joins(:user, screening: :movie).select(
      'bookings.id, bookings.seat_number, bookings.status, bookings.created_at',
      'screenings.date, screenings.time',
      'movies.title as movie_title',
      'users.email as user_email, users.name as user_name'
    )

    tickets = tickets.where("users.email LIKE ?", "%#{params[:email]}%") if params[:email].present?
    tickets = tickets.where(movies: { id: params[:movieId] }) if params[:movieId].present?
    tickets = tickets.where(screenings: { date: params[:date] }) if params[:date].present?

    render json: { success: true, tickets: tickets.order(created_at: :desc).limit(50) }
  end

  def refund_ticket
    booking = Booking.find(params[:ticketId])
    if booking.update(status: 'cancelled')
      render json: { success: true }
    else
      render json: { success: false, message: "Błąd zwrotu." }, status: 500
    end
  end

  private

  def calculate_exact_price(booking, layout, pricing_rules)
    screening_date = booking.screening.date
    booking_date = booking.created_at.to_date
    diff_days = (screening_date - booking_date).to_i
    diff_days = [[diff_days, 0].max, 4].min

    rule = pricing_rules.find { |r| r.days_before == diff_days }
    base_price = rule ? rule.price_base.to_f : 25.00

    seat_type = 1
    begin
      if booking.seat_number.present? && layout.present?
        parts = booking.seat_number.gsub('R', '').split('-S')
        row_idx = parts[0].to_i - 1
        seat_num = parts[1].to_i
        grid = layout
        if layout.any? && !layout[0].is_a?(Array)
          grid = layout.each_slice(15).to_a
        end
        if grid[row_idx]
          current_count = 0
          grid[row_idx].each do |cell|
            val = cell.to_i
            if [1, 2, 3].include?(val)
              current_count += 1
              if current_count == seat_num
                seat_type = val
                break
              end
            end
          end
        end
      end
    rescue
    end
    return base_price + 15.00 if seat_type == 2
    return base_price - 10.00 if seat_type == 3
    base_price
  end

  def require_employee
    @current_user = User.find_by(id: session[:user_id])
    unless @current_user && ['employee', 'admin'].include?(@current_user.role)
      redirect_to logowanie_path, alert: "Dostęp tylko dla pracowników."
    end
  end
end