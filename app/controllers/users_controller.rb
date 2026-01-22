class UsersController < ApplicationController
  before_action :require_login, except: [:create]

  # rejestr (domyslnie wrzuci jako user)
  def create
    @user = User.new(user_params)
    @user.role = 'user' if @user.respond_to?(:role=)

    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Konto zostało utworzone! Witaj, #{@user.name}."
    else
      redirect_to logowanie_path, alert: "Błąd rejestracji: #{@user.errors.full_messages.join(', ')}"
    end
  end

  def show
    @user = User.find(session[:user_id])
    now = Time.current
    pricing_rules = PricingRule.all
    bookings_raw = Booking.includes(screening: [:movie, :hall])
                          .where(user_id: @user.id)
                          .order(created_at: :desc)

    @active_tickets = []
    @history_tickets = []
    @cancelled_tickets = []
    @total_history_spent = 0.0

    bookings_raw.each do |booking|
      screening = booking.screening
      screening_datetime = DateTime.parse("#{screening.date} #{screening.time}")
      layout = screening.hall.layout_data
      layout = JSON.parse(layout) if layout.is_a?(String)
      price_val = calculate_price(booking, layout, pricing_rules)
      booking.define_singleton_method(:price) { price_val }
      status = booking.status.to_s.downcase
      is_cancelled = ['cancelled', 'anulowany', 'zwrócony'].include?(status) || screening.cancelled

      if is_cancelled
        @cancelled_tickets << booking
      elsif screening_datetime < now
        # historia (stare seanse)
        @history_tickets << booking
        if ['paid', 'booked'].include?(status)
          @total_history_spent += price_val
        end
      else
        @active_tickets << booking
      end
    end
  end

  def cancel_ticket
    booking = Booking.find_by(id: params[:booking_id], user_id: session[:user_id])

    if booking && booking.status != 'cancelled'
      booking.update(status: 'cancelled')
      redirect_to profil_path, notice: "Bilet został pomyślnie anulowany."
    else
      redirect_to profil_path, alert: "Nie można anulować tego biletu."
    end
  end

  def change_password
    @user = User.find(session[:user_id])

    # sprawdza stare haslo
    if @user.authenticate(params[:old_password])
      if params[:password] == params[:password_confirmation]
        if @user.update(password: params[:password])
          redirect_to profil_path, notice: "Hasło zostało zmienione."
        else
          redirect_to profil_path, alert: "Błąd zapisu hasła."
        end
      else
        redirect_to profil_path, alert: "Nowe hasła nie są identyczne."
      end
    else
      redirect_to profil_path, alert: "Stare hasło jest nieprawidłowe."
    end
  end

  def destroy
    @user = User.find(session[:user_id])

    if @user.authenticate(params[:password])
      @user.destroy
      reset_session
      redirect_to logowanie_path, notice: "Konto zostało usunięte."
    else
      redirect_to profil_path, alert: "Błędne hasło. Konto nie zostało usunięte."
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end

  def calculate_price(booking, layout, pricing_rules)
    return 25.0 unless booking.screening

    diff_days = (booking.screening.date - booking.created_at.to_date).to_i
    diff_days = [[diff_days, 0].max, 4].min

    rule = pricing_rules.find { |r| r.days_before == diff_days }
    base_price = rule ? rule.price_base.to_f : 25.0

    seat_type = 1
    begin
      if booking.seat_number.present? && layout.present?
        parts = booking.seat_number.gsub('R', '').split('-S')
        row_idx = parts[0].to_i - 1
        seat_num = parts[1].to_i

        grid = layout
        grid = layout.each_slice(15).to_a if layout.any? && !layout[0].is_a?(Array)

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

    return base_price + 15.0 if seat_type == 2
    return base_price - 10.0 if seat_type == 3
    base_price
  end

  def require_login
    unless session[:user_id]
      redirect_to logowanie_path, alert: "Musisz być zalogowany."
    end
  end
end