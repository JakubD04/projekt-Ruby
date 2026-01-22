module Admin
  class AdminController < ApplicationController
  # Odpowiednik requireAdmin
  before_action :require_admin
  def halls
    @halls = Hall.all.order(name: :asc)
    render 'admin/halls' # Wskazuje na plik app/views/admin/halls.html.erb
  end
  def index
    # Pobieranie danych do tabel
    @movies = Movie.all.order(created_at: :desc)
    @users = User.select(:id, :name, :email, :role, :created_at).order(created_at: :desc)
    @halls = Hall.all.order(name: :asc)
    @active_movies = Movie.where("end_date >= ? OR end_date IS NULL", Date.today).order(title: :asc)

    # Seansy z dołączonymi filmami i salami (Eager loading)
    @screenings = Screening.includes(:movie, :hall).order(date: :desc, time: :desc)

    # Rezerwacje z logiką statusu 'finished'
    @bookings = Booking.includes(:user, screening: [:movie, :hall]).order(created_at: :desc).map do |booking|
      # Logika displayStatus z Express.js
      screening_datetime = Time.zone.parse("#{booking.screening.date} #{booking.screening.time}")
      display_status = booking.status

      if screening_datetime < Time.current && booking.status == 'paid'
        display_status = 'finished'
      end

      # Dodajemy wirtualny atrybut do obiektu
      booking.define_singleton_method(:display_status) { display_status }
      booking
    end

    render 'admin/index'
  end

  def stats
    @stats = {
      users: User.where(role: 'user').count,
      employees: User.where(role: 'employee').count,
      movies: Movie.count,
      tickets: Booking.where(status: 'paid').count,
      revenue: Booking.where(status: 'paid').count * 25
    }

    @top_movies = Movie.joins(screenings: :bookings)
                       .where(bookings: { status: 'paid' })
                       .group('movies.id')
                       .select('movies.title, COUNT(bookings.id) as tickets_sold')
                       .order('tickets_sold DESC')
                       .limit(5)

    @recent_bookings = Booking.includes(:user, screening: :movie)
                              .order(created_at: :desc)
                              .limit(10)

    render 'admin/stats'
  end

  # API dla wykresów
  def chart_data
    type = params[:type] || 'today'
    data_type = params[:data_type] || 'tickets'
    multiplier = (data_type == 'revenue' ? 25 : 1)

    labels = []
    values = []

    case type
    when 'today'
      labels = (0..23).map { |h| "#{h}:00" }
      values = Array.new(24, 0)
      counts = Booking.where(status: 'paid', created_at: Time.zone.now.all_day)
                      .group("strftime('%H', created_at)") # Dla SQLite
                      .count
      counts.each { |hour, count| values[hour.to_i] = count * multiplier }

    when 'month'
      days_in_month = Date.today.end_of_month.day
      labels = (1..days_in_month).map(&:to_s)
      values = Array.new(days_in_month, 0)
      counts = Booking.where(status: 'paid', created_at: Time.zone.now.all_month)
                      .group("strftime('%d', created_at)")
                      .count
      counts.each { |day, count| values[day.to_i - 1] = count * multiplier }

    when 'year'
      labels = ["Sty", "Lut", "Mar", "Kwi", "Maj", "Cze", "Lip", "Sie", "Wrz", "Paź", "Lis", "Gru"]
      values = Array.new(12, 0)
      counts = Booking.where(status: 'paid', created_at: Time.zone.now.all_year)
                      .group("strftime('%m', created_at)")
                      .count
      counts.each { |month, count| values[month.to_i - 1] = count * multiplier }
    end

    render json: { labels: labels, data: values }
  end

  private

  def require_admin
    unless session[:user_id] && User.find_by(id: session[:user_id])&.role == 'admin'
      redirect_to logowanie_path, alert: "Brak uprawnień administratora."
    end
  end
end
end