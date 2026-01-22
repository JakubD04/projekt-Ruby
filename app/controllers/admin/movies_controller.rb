module Admin
  class MoviesController < Admin::AdminController
    # Dziedziczymy po AdminController, więc :require_admin jest już zapewnione
    before_action :set_movie, only: [:update, :destroy]

    # POST /admin/movies
    def create
      @movie = Movie.new(movie_params)

      if @movie.save
        redirect_to admin_path, notice: "Film został pomyślnie dodany."
      else
        # W razie błędu wracamy do panelu z komunikatem
        redirect_to admin_path, alert: "Błąd dodawania filmu: #{@movie.errors.full_messages.join(', ')}"
      end
    end

    # PATCH/PUT /admin/movies/:id
    def update
      if @movie.update(movie_params)
        redirect_to admin_path, notice: "Film został pomyślnie zaktualizowany."
      else
        redirect_to admin_path, alert: "Błąd aktualizacji: #{@movie.errors.full_messages.join(', ')}"
      end
    end

    # DELETE /admin/movies/:id
    def destroy
      @movie.destroy
      redirect_to admin_path, notice: "Film został usunięty."
    end

    private

    def set_movie
      @movie = Movie.find(params[:id])
    end

    def movie_params
      # Lista dozwolonych parametrów z formularza
      params.require(:movie).permit(
        :title,
        :description,
        :duration,
        :release_date,
        :end_date,
        :image_url,
        :youtube_link
      )
    end
  end
end