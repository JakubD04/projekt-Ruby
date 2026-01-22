function initPriceList() {
    const priceCards = document.querySelectorAll('.main-card');
    priceCards.forEach(card => {
        const badgesContainer = card.querySelector('.price-options');
        if (!badgesContainer) return;
        const badges = Array.from(badgesContainer.querySelectorAll('.price-badge'));
        const ticketSelect = card.querySelector('.ticket-type');
        const alertMain = card.querySelector('.price-alert-main');

        const discountMap = {
            normal: 0,
            student: 4,
            senior: 6,
            couple: 5,
            group: 5.5
        };

        const updatePrices = () => {
            const type = ticketSelect.value;
            if (!discountMap.hasOwnProperty(type)) return;

            badges.forEach(badge => {
                const base = parseFloat(badge.dataset.base);
                badge.textContent = (base - discountMap[type]).toFixed(2).replace('.', ',') + ' ZŁ';
            });
        };

        badges.forEach(badge => {
            badge.addEventListener('click', () => {
                const days = parseInt(badge.dataset.days, 10);
                alertMain.textContent = days === 0 ? 'Dzień seansu' : `${days} dni do seansu`;

                let accentClass = 'bg-indigo-500';
                if (card.querySelector('.price-alert').classList.contains('bg-rose-500')) {
                    accentClass = 'bg-rose-500';
                }

                badges.forEach(b => {
                    b.classList.remove(accentClass, 'text-white');
                    b.classList.add('bg-gray-200', 'text-slate-700');
                });

                badge.classList.add(accentClass, 'text-white');
                badge.classList.remove('bg-gray-200', 'text-slate-700');
            });

            if (badge.dataset.days === '4') {
                badge.click();
            }
        });

        ticketSelect.addEventListener('change', updatePrices);
        updatePrices();
    });
}

document.addEventListener('turbo:load', initPriceList);
document.addEventListener('DOMContentLoaded', initPriceList);