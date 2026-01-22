const initAdminPanel = () => {
    const formatInputDate = (dateString) => {
        if (!dateString) return '';
        if (dateString.length === 10) return dateString;
        return dateString.split('T')[0];
    };

    // okienka
    const setupManager = (triggerId, overlayId, closeBtnId) => {
        const trigger = document.getElementById(triggerId);
        const overlay = document.getElementById(overlayId);
        const closeBtn = document.getElementById(closeBtnId);

        if (trigger && overlay) {
            trigger.addEventListener('click', () => {
                overlay.classList.add('active');
            });
        }
        if (closeBtn && overlay) {
            closeBtn.addEventListener('click', () => {
                overlay.classList.remove('active');
            });
        }
    };

    setupManager('openMoviesManager', 'moviesManagerOverlay', 'closeManagerBtn');
    setupManager('openUsersManager', 'usersManagerOverlay', 'closeUserManagerBtn');
    setupManager('openScreeningsManager', 'screeningsManagerOverlay', 'closeScreeningsManagerBtn');
    setupManager('openBookingsManager', 'bookingsManagerOverlay', 'closeBookingsManagerBtn');

//filmy
    const moviesTitle = document.getElementById('managerTitle');
    if (moviesTitle && !moviesTitle.dataset.originalTitle) moviesTitle.dataset.originalTitle = moviesTitle.innerText;

    const showMovieForm = (mode, data = {}) => {
        const listContent = document.getElementById('moviesListContent');
        const formContent = document.getElementById('movieFormContent');
        const form = document.getElementById('movieForm');
        const addBtn = document.getElementById('addMovieBtn');

        if (!listContent || !formContent) return;

        listContent.classList.add('hidden');
        formContent.classList.add('active');
        if (addBtn) addBtn.style.display = 'none';
        if (moviesTitle) moviesTitle.innerText = mode === 'edit' ? 'Edytuj Film' : 'Dodaj Film';

        if (mode === 'edit') {
            form.action = `/admin/movies/${data.id}`;
            let m = form.querySelector('input[name="_method"]');
            if (!m) { m = document.createElement('input'); m.type = 'hidden'; m.name = '_method'; form.appendChild(m); }
            m.value = 'patch';

            const setVal = (id, val) => { const el = document.getElementById(id); if(el) el.value = val || ''; };
            setVal('movieId', data.id);
            setVal('inputTitle', data.title);
            setVal('inputDescription', data.description);
            setVal('inputDuration', data.duration);
            setVal('inputImageUrl', data.imageUrl);
            setVal('inputYoutube', data.youtubeLink);
            setVal('inputReleaseDate', formatInputDate(data.releaseDate));
            setVal('inputEndDate', formatInputDate(data.endDate));
        } else {
            form.reset();
            form.action = '/admin/movies';
            let m = form.querySelector('input[name="_method"]');
            if (m) m.value = 'post';
        }
    };

    const cancelMovieBtn = document.getElementById('cancelMovieFormBtn');
    if (cancelMovieBtn) {
        const newBtn = cancelMovieBtn.cloneNode(true);
        cancelMovieBtn.parentNode.replaceChild(newBtn, cancelMovieBtn);
        newBtn.addEventListener('click', () => {
            document.getElementById('moviesListContent').classList.remove('hidden');
            document.getElementById('movieFormContent').classList.remove('active');
            const addBtn = document.getElementById('addMovieBtn');
            if(addBtn) addBtn.style.display = '';
            if(moviesTitle) moviesTitle.innerText = moviesTitle.dataset.originalTitle;
        });
    }

    const addMovieBtn = document.getElementById('addMovieBtn');
    if (addMovieBtn) {
        const newAdd = addMovieBtn.cloneNode(true);
        addMovieBtn.parentNode.replaceChild(newAdd, addMovieBtn);
        newAdd.addEventListener('click', () => showMovieForm('add'));
    }

    const moviesTable = document.querySelector('.movies-table-container');
    if (moviesTable) {
        moviesTable.addEventListener('click', (e) => {
            const btn = e.target.closest('.edit-movie-btn');
            if(btn) showMovieForm('edit', btn.dataset);
        });
    }

//seanse
    const screeningsTitle = document.getElementById('screenings-managerTitle');
    if (screeningsTitle && !screeningsTitle.dataset.originalTitle) screeningsTitle.dataset.originalTitle = screeningsTitle.innerText;

    const showScreeningForm = (mode, data = {}) => {
        const listContent = document.getElementById('screeningsListContent');
        const formContent = document.getElementById('screeningFormContent');
        const form = document.getElementById('screeningForm');
        const addBtn = document.getElementById('addScreeningBtn');

        if (!listContent || !formContent) return;

        listContent.classList.add('hidden');
        formContent.classList.add('active');
        if (addBtn) addBtn.style.display = 'none';
        if (screeningsTitle) screeningsTitle.innerText = mode === 'edit' ? 'Edytuj Seans' : 'Dodaj Seans';

        if (mode === 'edit') {
            form.action = `/admin/screenings/${data.id}`;
            let m = form.querySelector('input[name="_method"]');
            if (!m) { m = document.createElement('input'); m.type = 'hidden'; m.name = '_method'; form.appendChild(m); }
            m.value = 'patch';

            const setVal = (id, val) => { const el = document.getElementById(id); if(el) el.value = val || ''; };
            setVal('screeningId', data.id);
            setVal('inputScreeningMovie', data.movieId);
            setVal('inputScreeningHall', data.hallId);
            setVal('inputScreeningDate', formatInputDate(data.date));
            setVal('inputScreeningTime', data.time);
        } else {
            form.reset();
            form.action = '/admin/screenings';
            let m = form.querySelector('input[name="_method"]');
            if (m) m.value = 'post';
        }
    };

    const cancelScreeningBtn = document.getElementById('cancelScreeningFormBtn');
    if (cancelScreeningBtn) {
        const newBtn = cancelScreeningBtn.cloneNode(true);
        cancelScreeningBtn.parentNode.replaceChild(newBtn, cancelScreeningBtn);
        newBtn.addEventListener('click', () => {
            document.getElementById('screeningsListContent').classList.remove('hidden');
            document.getElementById('screeningFormContent').classList.remove('active');
            const addBtn = document.getElementById('addScreeningBtn');
            if(addBtn) addBtn.style.display = '';
            if(screeningsTitle) screeningsTitle.innerText = screeningsTitle.dataset.originalTitle;
        });
    }

    const addScreeningBtn = document.getElementById('addScreeningBtn');
    if (addScreeningBtn) {
        const newAdd = addScreeningBtn.cloneNode(true);
        addScreeningBtn.parentNode.replaceChild(newAdd, addScreeningBtn);
        newAdd.addEventListener('click', () => showScreeningForm('add'));
    }

    const screeningsListContent = document.getElementById('screeningsListContent');
    if (screeningsListContent) {
        screeningsListContent.addEventListener('click', (e) => {
            const btn = e.target.closest('.edit-screening-btn');
            if (btn) showScreeningForm('edit', btn.dataset);
        });
    }

//bilety
    const bookingsTitle = document.getElementById('bookings-managerTitle');
    if (bookingsTitle && !bookingsTitle.dataset.originalTitle) bookingsTitle.dataset.originalTitle = bookingsTitle.innerText;

    const showBookingForm = (mode, data = {}) => {
        const listContent = document.getElementById('bookingsListContent');
        const formContent = document.getElementById('bookingFormContent');
        const form = document.getElementById('bookingForm');
        const addBtn = document.getElementById('addBookingBtn');

        if (!listContent || !formContent) return;

        listContent.classList.add('hidden');
        formContent.classList.add('active');
        if (addBtn) addBtn.style.display = 'none';
        if (bookingsTitle) bookingsTitle.innerText = mode === 'edit' ? 'Edytuj Bilet' : 'Dodaj Bilet';

        if (mode === 'edit') {
            form.action = `/admin/bookings/${data.id}`;
            let m = form.querySelector('input[name="_method"]');
            if (!m) { m = document.createElement('input'); m.type = 'hidden'; m.name = '_method'; form.appendChild(m); }
            m.value = 'patch';

            const setVal = (id, val) => { const el = document.getElementById(id); if(el) el.value = val || ''; };
            setVal('bookingId', data.id);
            setVal('inputBookingUser', data.userId);
            setVal('inputBookingScreening', data.screeningId);
            setVal('inputBookingSeat', data.seatNumber);
            setVal('inputBookingStatus', data.status);
        } else {
            form.reset();
            form.action = '/admin/bookings';
            let m = form.querySelector('input[name="_method"]');
            if (m) m.value = 'post';
        }
    };

    const cancelBookingBtn = document.getElementById('cancelBookingFormBtn');
    if (cancelBookingBtn) {
        const newBtn = cancelBookingBtn.cloneNode(true);
        cancelBookingBtn.parentNode.replaceChild(newBtn, cancelBookingBtn);
        newBtn.addEventListener('click', () => {
            document.getElementById('bookingsListContent').classList.remove('hidden');
            document.getElementById('bookingFormContent').classList.remove('active');
            const addBtn = document.getElementById('addBookingBtn');
            if(addBtn) addBtn.style.display = '';
            if(bookingsTitle) bookingsTitle.innerText = bookingsTitle.dataset.originalTitle;
        });
    }

    const addBookingBtn = document.getElementById('addBookingBtn');
    if (addBookingBtn) {
        const newAdd = addBookingBtn.cloneNode(true);
        addBookingBtn.parentNode.replaceChild(newAdd, addBookingBtn);
        newAdd.addEventListener('click', () => showBookingForm('add'));
    }

    const bookingsListContent = document.getElementById('bookingsListContent');
    if (bookingsListContent) {
        bookingsListContent.addEventListener('click', (e) => {
            const btn = e.target.closest('.edit-booking-btn');
            if (btn) showBookingForm('edit', btn.dataset);
        });
    }

//uzytkownicy
    const usersTitle = document.getElementById('user-managerTitle');
    if (usersTitle && !usersTitle.dataset.originalTitle) usersTitle.dataset.originalTitle = usersTitle.innerText;

    const showUserForm = (mode, data = {}) => {
        const listContent = document.getElementById('usersListContent');
        const formContent = document.getElementById('userFormContent');
        const form = document.getElementById('userForm');
        const addBtn = document.getElementById('addUserBtn');

        if (!listContent || !formContent) return;

        listContent.classList.add('hidden');
        formContent.classList.add('active');
        if (addBtn) addBtn.style.display = 'none';
        if (usersTitle) usersTitle.innerText = mode === 'edit' ? 'Edytuj Użytkownika' : 'Dodaj Użytkownika';

        if (mode === 'edit') {
            form.action = `/admin/users/${data.id}`;
            let m = form.querySelector('input[name="_method"]');
            if (!m) { m = document.createElement('input'); m.type = 'hidden'; m.name = '_method'; form.appendChild(m); }
            m.value = 'patch';

            const setVal = (id, val) => { const el = document.getElementById(id); if(el) el.value = val || ''; };
            setVal('userId', data.id);
            setVal('inputUserName', data.name);
            setVal('inputUserEmail', data.email);
            setVal('inputUserRole', data.role);
            document.getElementById('inputUserPassword').value = '';
        } else {
            form.reset();
            form.action = '/admin/users';
            let m = form.querySelector('input[name="_method"]');
            if (m) m.value = 'post';
        }
    };

    const cancelUserBtn = document.getElementById('cancelUserFormBtn');
    if (cancelUserBtn) {
        const newBtn = cancelUserBtn.cloneNode(true);
        cancelUserBtn.parentNode.replaceChild(newBtn, cancelUserBtn);
        newBtn.addEventListener('click', () => {
            document.getElementById('usersListContent').classList.remove('hidden');
            document.getElementById('userFormContent').classList.remove('active');
            const addBtn = document.getElementById('addUserBtn');
            if(addBtn) addBtn.style.display = '';
            if(usersTitle) usersTitle.innerText = usersTitle.dataset.originalTitle;
        });
    }

    const addUserBtn = document.getElementById('addUserBtn');
    if (addUserBtn) {
        const newAdd = addUserBtn.cloneNode(true);
        addUserBtn.parentNode.replaceChild(newAdd, addUserBtn);
        newAdd.addEventListener('click', () => showUserForm('add'));
    }

    const usersListContent = document.getElementById('usersListContent');
    if (usersListContent) {
        usersListContent.addEventListener('click', (e) => {
            const btn = e.target.closest('.edit-user-btn');
            if (btn) showUserForm('edit', btn.dataset);
        });
    }

    // Filtrowanie
    const filterUserRole = document.getElementById('filterUserRole');
    const resetUserFiltersBtn = document.getElementById('resetUserFiltersBtn');
    if (filterUserRole) {
        const filterUsers = () => {
            const role = filterUserRole.value;
            document.querySelectorAll('.user-row').forEach(row => {
                row.style.display = (role === 'all' || row.dataset.role === role) ? '' : 'none';
            });
        };
        filterUserRole.addEventListener('change', filterUsers);
        if (resetUserFiltersBtn) {
            resetUserFiltersBtn.addEventListener('click', () => {
                filterUserRole.value = 'all';
                filterUsers();
            });
        }
    }
};

//sale
const gridContainer = document.getElementById('halls-cinema-grid');

if (gridContainer) {
    const GRID_SIZE = 15;
    let currentLayout = [];
    let currentTool = 0;

    const layoutDataInput = document.getElementById('halls-layoutDataInput');
    const seatsCountInput = document.getElementById('halls-seatsCountInput');
    const seatsCountDisplay = document.getElementById('halls-seats-count');
    const hallsListContent = document.getElementById('hallsListContent');
    const hallFormContent = document.getElementById('hallFormContent');
    const hallForm = document.getElementById('hallForm');
    const hallsTitle = document.getElementById('halls-managerTitle');
    const addHallBtn = document.getElementById('addHallBtn');
    const backToHallsListBtn = document.getElementById('backToHallsListBtn');

    // Funkcja renderująca siatkę
    const renderGrid = () => {
        gridContainer.innerHTML = '';
        let seatCounter = 0;

        currentLayout.forEach((row, r) => {

            for (let c = 0; c < row.length; c++) {
                const cellType = row[c];
                const cell = document.createElement('div');

                cell.dataset.row = r;
                cell.dataset.col = c;

                cell.className = `grid-cell cell-type-${cellType}`;

                if (cellType === 1) {
                    cell.innerHTML = '<i class="fas fa-couch"></i>';
                    seatCounter++;
                }
                else if (cellType === 3) {
                    cell.innerHTML = '<i class="fas fa-wheelchair"></i>';
                    seatCounter++;
                }
                else if (cellType === 2) {

                    cell.classList.add('cell-couch-wide');
                    cell.innerHTML = '<i class="fas fa-couch" style="font-size: 1.2em;"></i> <span style="font-size: 0.8em; margin-left:5px;">Kanapa</span>';
                    seatCounter += 2;

                    if (c + 1 < row.length && row[c+1] === 5) {
                        c++;
                    }
                }
                else if (cellType === 5) {

                    cell.innerHTML = '?';
                }

                gridContainer.appendChild(cell);
            }
        });

        if (seatsCountDisplay) seatsCountDisplay.textContent = seatCounter;
        if (seatsCountInput) seatsCountInput.value = seatCounter;
        if (layoutDataInput) layoutDataInput.value = JSON.stringify(currentLayout);
    };

    gridContainer.addEventListener('click', (e) => {
        const cell = e.target.closest('.grid-cell');
        if (!cell) return;

        const r = parseInt(cell.dataset.row);
        const c = parseInt(cell.dataset.col);

        if (currentTool === 2) {
            if (c + 1 < 15) {
                currentLayout[r][c] = 2;
                currentLayout[r][c+1] = 5;
            }
        } else if (currentTool === 0) {

            if (currentLayout[r][c] === 2 && c+1 < 15 && currentLayout[r][c+1] === 5) {
                currentLayout[r][c+1] = 0;
            }
            currentLayout[r][c] = 0;
        } else {

            if (currentLayout[r][c] === 2) { currentLayout[r][c+1] = 0; }
            currentLayout[r][c] = currentTool;
        }
        renderGrid();
    });

    document.querySelectorAll('.tool-item').forEach(tool => {
        tool.addEventListener('click', () => {
            document.querySelectorAll('.tool-item').forEach(t => t.classList.remove('active'));
            tool.classList.add('active');
            currentTool = parseInt(tool.dataset.type);
        });
    });

    if (addHallBtn) {
        addHallBtn.addEventListener('click', () => {
            hallsListContent.classList.add('hidden');
            hallFormContent.classList.add('active');
            addHallBtn.classList.add('hidden');
            backToHallsListBtn.classList.remove('hidden');
            hallsTitle.innerText = "Nowa Sala";
            hallForm.reset();
            hallForm.action = '/admin/halls';
            currentLayout = Array(15).fill().map(() => Array(15).fill(0));
            renderGrid();
            let m = hallForm.querySelector('input[name="_method"]');
            if (m) m.value = 'post';
        });
    }

    if (backToHallsListBtn) {
        backToHallsListBtn.addEventListener('click', () => {
            hallsListContent.classList.remove('hidden');
            hallFormContent.classList.remove('active');
            addHallBtn.classList.remove('hidden');
            backToHallsListBtn.classList.add('hidden');
            hallsTitle.innerText = "Lista Sal";
        });
    }

    document.querySelectorAll('.edit-hall-btn').forEach(btn => {
        btn.addEventListener('click', () => {
            hallsListContent.classList.add('hidden');
            hallFormContent.classList.add('active');
            addHallBtn.classList.add('hidden');
            backToHallsListBtn.classList.remove('hidden');
            hallsTitle.innerText = "Edytuj Salę";
            const data = btn.dataset;
            hallForm.action = `/admin/halls/${data.id}`;
            let m = hallForm.querySelector('input[name="_method"]');
            if (!m) { m = document.createElement('input'); m.type = 'hidden'; m.name = '_method'; hallForm.appendChild(m); }
            m.value = 'patch';
            document.getElementById('inputHallName').value = data.name;
            document.getElementById('hallId').value = data.id;
            try {
                currentLayout = JSON.parse(data.layoutData);
                if (!Array.isArray(currentLayout) || currentLayout.length === 0) {
                    currentLayout = Array(15).fill().map(() => Array(15).fill(0));
                }
            } catch (e) {
                currentLayout = Array(15).fill().map(() => Array(15).fill(0));
            }
            renderGrid();
        });
    });
}

document.addEventListener('turbo:load', initAdminPanel);
document.addEventListener('DOMContentLoaded', initAdminPanel);