class MoviesController < ApplicationController
  helper_method :format_date, :get_youtube_id
  def index

    @movies = Movie.where.not(youtube_link: nil)
                   .where("release_date <= ?", Date.today)
                   .where("end_date >= ? OR end_date IS NULL", Date.today)
                   .order(created_at: :desc)

    @movies = @movies.select { |m| get_youtube_id(m.youtube_link).present? }
  end

  # zapow
  def premieres
    @movies = Movie.where("release_date > ?", Date.today)
                   .order(release_date: :asc)
  end

  def repertory
  end

  def repertory_api
    selected_date = params[:date] || Date.today.to_s

    screenings = Screening.includes(:movie, :hall)
                          .where(date: selected_date, cancelled: false)
                          .order("movies.title ASC, screenings.time ASC")

    movies_map = {}

    screenings.each do |s|
      movie = s.movie
      movies_map[movie.id] ||= {
        id: movie.id,
        title: movie.title,
        duration: movie.duration,
        description: movie.description,
        image_url: movie.image_url,
        genre: "Film",
        showtimes: []
      }
      formatted_time = s.time.respond_to?(:strftime) ? s.time.strftime("%H:%M") : s.time.to_s[0..4]

      movies_map[movie.id][:showtimes] << {
        id: s.id,
        time: s.time.strftime("%H:%M"),
        hall: s.hall.name
      }
    end

    render json: { movies: movies_map.values }
  rescue => e
    render json: { error: e.message }, status: 500
  end

  private

  def format_date(date)
    return "Wkrótce" if date.nil?
    I18n.l(date, format: :long)
  end

  def get_youtube_id(url)
    return nil if url.blank?

    regex = /(?:youtube\.com\/(?:[^\/]+\/.+\/|(?:v|e(?:mbed)?)\/|.*[?&]v=)|youtu\.be\/)([^"&?\/\s]{11})/
    match = url.match(regex)
    match ? match[1] : nil
  rescue
    nil
  end
end