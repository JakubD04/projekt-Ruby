const initRepertory = () => {
    const datesContainer = document.getElementById('datesContainer');
    const moviesContainer = document.getElementById('moviesContainer');

    if (!datesContainer || !moviesContainer) return;

    const templates = {
        dateCard: document.getElementById('date-card-template'),
        movieCard: document.getElementById('movie-card-template'),
        timeBtn: document.getElementById('time-btn-template'),
        noMovies: document.getElementById('no-movies-template')
    };

    let currentDate = new Date().toISOString().split('T')[0];

    // pasek dat
    function renderDates() {
        datesContainer.innerHTML = '';
        const today = new Date();
        const daysPl = ['Nd', 'Pn', 'Wt', 'Śr', 'Cz', 'Pt', 'Sb'];
        const monthsPl = ['.01', '.02', '.03', '.04', '.05', '.06', '.07', '.08', '.09', '.10', '.11', '.12'];

        for (let i = 0; i < 7; i++) {
            const d = new Date();
            d.setDate(today.getDate() + i);
            const dateStr = d.toISOString().split('T')[0];

            let label = daysPl[d.getDay()];
            if (i === 0) label = 'Dziś';
            if (i === 1) label = 'Jutro';

            const dayDate = `${d.getDate() < 10 ? '0'+d.getDate() : d.getDate()}${monthsPl[d.getMonth()]}`;

            if (!templates.dateCard) return;
            const clone = templates.dateCard.content.cloneNode(true);
            const btn = clone.querySelector('.date-card');

            clone.querySelector('.day-name').textContent = label;
            clone.querySelector('.day-date').textContent = dayDate;

            if (dateStr === currentDate) {
                btn.classList.add('active');
            }

            btn.addEventListener('click', () => {
                document.querySelectorAll('.date-card').forEach(b => b.classList.remove('active'));
                btn.classList.add('active');

                currentDate = dateStr;
                loadMovies(dateStr);
            });

            datesContainer.appendChild(clone);
        }
    }

    // filmy
    async function loadMovies(date) {
        moviesContainer.innerHTML = '<div class="loader-container" style="text-align:center; padding:40px;"><i class="fas fa-spinner fa-spin fa-3x"></i></div>';

        try {
            const response = await fetch(`/api/repertuar?date=${date}`);
            if (!response.ok) throw new Error('Błąd API');

            const data = await response.json();
            renderMovies(data.movies);
        } catch (error) {
            console.error(error);
            moviesContainer.innerHTML = `
                <div style="text-align: center; color: #ef4444; padding: 2rem;">
                    <p>Nie udało się pobrać repertuaru.</p>
                </div>`;
        }
    }

    // karty film
    function renderMovies(movies) {
        moviesContainer.innerHTML = '';
        if (!movies || movies.length === 0) {
            if (templates.noMovies) {
                moviesContainer.appendChild(templates.noMovies.content.cloneNode(true));
            }
            return;
        }

        movies.forEach(movie => {
            if (!templates.movieCard) return;
            const cardClone = templates.movieCard.content.cloneNode(true);
            const img = cardClone.querySelector('.poster-img');
            const noPoster = cardClone.querySelector('.no-poster');

            if (movie.image_url) {
                img.src = movie.image_url;
                img.alt = movie.title;
                img.onerror = () => { img.style.display = 'none'; noPoster.style.display = 'flex'; };
            } else {
                img.style.display = 'none';
                noPoster.style.display = 'flex';
            }

            // dane
            cardClone.querySelector('.movie-title').textContent = movie.title;
            cardClone.querySelector('.movie-duration').textContent = `${movie.duration} min`;
            cardClone.querySelector('.movie-genre').textContent = movie.genre || 'Kino';
            cardClone.querySelector('.movie-description').textContent = movie.description || '';

            const showtimesList = cardClone.querySelector('.showtimes-list');

            if (movie.showtimes) {
                movie.showtimes.forEach(show => {
                    if (!templates.timeBtn) return;
                    const btnClone = templates.timeBtn.content.cloneNode(true);
                    const link = btnClone.querySelector('.time-btn');

                    const timeString = show.time.length > 5 ? show.time.slice(0, 5) : show.time;

                    // ban na stare seanse
                    const now = new Date();
                    const screeningDate = new Date(`${currentDate}T${timeString}`);
                    const cutoffTime = new Date(screeningDate.getTime() + 5 * 60000);

                    if (now > cutoffTime) {
                        link.removeAttribute('href');
                        link.style.opacity = '0.5';
                        link.style.cursor = 'not-allowed';
                        link.style.background = '#475569';
                        link.style.pointerEvents = 'none';
                        link.title = "Sprzedaż zakończona";
                    } else {
                        link.href = `/rezerwacja/${show.id}`;
                    }

                    if (link.querySelector('.time')) {
                        link.querySelector('.time').textContent = timeString;
                    }

                    btnClone.querySelector('.hall').textContent = show.hall;
                    showtimesList.appendChild(btnClone);
                });
            }

            moviesContainer.appendChild(cardClone);
        });
    }

    renderDates();
    loadMovies(currentDate);
};

document.addEventListener('turbo:load', initRepertory);
document.addEventListener('DOMContentLoaded', initRepertory);
