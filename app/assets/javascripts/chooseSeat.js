    const initChooseSeat = () => {
    const seatMap = document.getElementById('seat-map');
    const countSpan = document.getElementById('count');
    const totalSpan = document.getElementById('total');
    const checkoutBtn = document.getElementById('checkout-btn');
    const selectedSeatsInput = document.getElementById('selected-seats-input');
    const selectedSeatsList = document.getElementById('selected-seats-list');

    const modal = document.getElementById('confirmation-modal');
    const modalSeatsSummary = document.getElementById('modal-seats-summary');
    const modalTotalPrice = document.getElementById('modal-total-price');
    const confirmBtn = document.getElementById('confirm-booking-btn');
    const cancelBtn = document.getElementById('cancel-booking-btn');

    if (!seatMap) return;

    const COLUMNS_COUNT = 15;
    const TYPE_EMPTY = 0;
    const TYPE_SEAT = 1;
    const TYPE_COUCH_L = 2;
    const TYPE_WHEEL = 3;

    // dane
    const data = window.screeningData || {};
    let rawLayout = data.layout || [];
    const bookedSeats = data.bookedSeats || [];

    const priceStandard = parseFloat(data.priceStandard || 25);
    const priceWheel = parseFloat(data.priceWheel || 15);
    const priceVip = parseFloat(data.priceVip || 40);

    let selectedSeats = [];
    const getCsrfToken = () => document.querySelector('meta[name="csrf-token"]')?.content;

    function normalizeLayout(layoutInput) {
        let layout = layoutInput;
        if (typeof layout === 'string') {
            try { layout = JSON.parse(layout); }
            catch (e) { console.error("Błąd JSON", e); return []; }
        }
        return layout;
    }

    const layout = normalizeLayout(rawLayout);

    // render mapki
    function renderSeatMap() {
        seatMap.innerHTML = '';
        selectedSeats = [];
        updateSummary();

        if (!layout || layout.length === 0) {
            seatMap.innerHTML = '<div style="color:white; grid-column: 1/-1;">Brak mapy sali.</div>';
            return;
        }

        const cols = layout[0].length || COLUMNS_COUNT;
        seatMap.style.gridTemplateColumns = `40px repeat(${cols}, 1fr)`;

        layout.forEach((rowCells, rIndex) => {
            const rowNumber = rIndex + 1;
            const rowLabel = document.createElement('div');
            rowLabel.classList.add('row-label');
            rowLabel.textContent = rowNumber;
            seatMap.appendChild(rowLabel);

            let seatCounter = 0;

            for (let cIndex = 0; cIndex < rowCells.length; cIndex++) {
                const cellType = parseInt(rowCells[cIndex]);

                if (cellType === TYPE_SEAT || cellType === TYPE_WHEEL || cellType === TYPE_COUCH_L) {
                    seatCounter++;
                }

                const seatId = `R${rowNumber}-S${seatCounter}`;
                const cell = document.createElement('div');
                cell.classList.add('seat-cell');

                if (cellType === TYPE_EMPTY) {
                    cell.classList.add('empty');
                    seatMap.appendChild(cell);
                }
                else if (cellType === TYPE_SEAT) {
                    configureSeat(cell, seatId, priceStandard, 'fa-couch', 'Miejsce normalne');
                    seatMap.appendChild(cell);
                }
                else if (cellType === TYPE_WHEEL) {
                    cell.classList.add('wheelchair');
                    configureSeat(cell, seatId, priceWheel, 'fa-wheelchair', 'Dla niepełnosprawnych');
                    seatMap.appendChild(cell);
                }
                else if (cellType === TYPE_COUCH_L) {
                    cell.classList.add('couch');
                    cell.style.gridColumn = "span 2";
                    configureSeat(cell, seatId, priceVip, 'fa-couch', 'Kanapa (2 os.)');
                    seatMap.appendChild(cell);
                    cIndex++;
                }
            }
        });
    }

    function configureSeat(element, id, price, iconClass, typeName) {
        element.classList.add('seat');
        element.dataset.id = id;
        element.dataset.price = price;
        element.innerHTML = `<i class="fas ${iconClass}"></i>`;

        const r = id.split('-')[0].replace('R','');
        const s = id.split('-')[1].replace('S','');
        element.title = `${typeName} (Rząd ${r}, M. ${s})`;

        if (bookedSeats.includes(id)) {
            element.classList.add('occupied');
            element.title += " (Zajęte)";
        } else {
            element.addEventListener('click', () => {
                if (element.classList.contains('selected')) {
                    element.classList.remove('selected');
                    selectedSeats = selectedSeats.filter(item => item.id !== id);
                } else {
                    element.classList.add('selected');
                    selectedSeats.push({ id, price, typeName, row: r, seat: s });
                }
                updateSummary();
            });
        }
    }

    function updateSummary() {
        const count = selectedSeats.length;
        const total = selectedSeats.reduce((sum, item) => sum + item.price, 0);

        if(countSpan) countSpan.innerText = count;
        if(totalSpan) totalSpan.innerText = total.toFixed(2);
        if(selectedSeatsInput) selectedSeatsInput.value = JSON.stringify(selectedSeats.map(s => s.id));
        if(checkoutBtn) checkoutBtn.disabled = (count === 0);

        if(selectedSeatsList) {
            selectedSeatsList.innerHTML = count === 0
                ? '<li class="empty-list-msg">Nie wybrano jeszcze miejsc</li>'
                : '';

            selectedSeats.slice().sort((a,b) => parseInt(a.row) - parseInt(b.row) || parseInt(a.seat) - parseInt(b.seat))
                .forEach(item => {
                    const li = document.createElement('li');
                    li.classList.add('seat-summary-item');
                    li.innerHTML = `
                        <span class="seat-info">
                            <strong>Rząd ${item.row}, Miejsce ${item.seat}</strong> 
                            <span class="seat-type">(${item.typeName})</span>
                        </span>
                        <span class="seat-price">${item.price.toFixed(2)} zł</span>
                    `;
                    selectedSeatsList.appendChild(li);
                });
        }
    }

    if (checkoutBtn) {
        checkoutBtn.addEventListener('click', (e) => {
            e.preventDefault();
            modalSeatsSummary.innerHTML = '';
            const ul = document.createElement('ul');
            selectedSeats.forEach(item => {
                const li = document.createElement('li');
                li.innerHTML = `<span>Rząd ${item.row}, M. ${item.seat}</span> <strong>${item.price.toFixed(2)} zł</strong>`;
                ul.appendChild(li);
            });
            modalSeatsSummary.appendChild(ul);
            if(modalTotalPrice) modalTotalPrice.innerText = selectedSeats.reduce((sum, i) => sum + i.price, 0).toFixed(2);
            modal.classList.remove('hidden');
            modal.style.display = 'flex';
        });
    }

    const closeModal = () => { modal.classList.add('hidden'); modal.style.display = 'none'; };
    if (cancelBtn) cancelBtn.addEventListener('click', closeModal);
    if (modal) modal.addEventListener('click', (e) => { if (e.target === modal) closeModal(); });

    // potwierdzenie
    if (confirmBtn) {
        confirmBtn.addEventListener('click', async () => {
            confirmBtn.disabled = true;
            const originalText = confirmBtn.innerText;
            confirmBtn.innerText = "Przetwarzanie...";

            const screeningId = document.getElementById('screening-id').value;

            try {
                const response = await fetch('/bookings', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'X-CSRF-Token': getCsrfToken()
                    },
                    body: JSON.stringify({
                        screening_id: screeningId,
                        selected_seats: selectedSeats.map(s => s.id)
                    })
                });

                const data = await response.json();

                if (data.success) {
                    alert("Sukces! " + data.message);
                    window.location.href = data.redirect_url || '/profil';
                } else {
                    alert("Błąd: " + data.message);
                    confirmBtn.disabled = false;
                    confirmBtn.innerText = originalText;
                }
            } catch (err) {
                alert("Wystąpił błąd połączenia.");
                confirmBtn.disabled = false;
                confirmBtn.innerText = originalText;
            }
        });
    }

    renderSeatMap();
};

document.addEventListener('turbo:load', initChooseSeat);
document.addEventListener('DOMContentLoaded', initChooseSeat);