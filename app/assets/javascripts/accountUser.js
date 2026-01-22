const initAccountUser = () => {
    const cards = document.querySelectorAll('.user-card');
    const sections = document.querySelectorAll('.content-section');

    if (cards.length === 0) return;

    const hash = window.location.hash;
    if (hash) {
        const targetId = hash.replace('#', '');
        const targetCard = document.querySelector(`.user-card[data-target="${targetId}"]`);
        if (targetCard) {
            activateTab(targetCard);
        }
    }

    cards.forEach(card => {
        card.addEventListener('click', () => {
            activateTab(card);
        });
    });

    function activateTab(activeCard) {
        cards.forEach(c => c.classList.remove('active'));
        sections.forEach(s => s.classList.remove('active'));

        activeCard.classList.add('active');
        const targetId = activeCard.dataset.target;
        const targetSection = document.getElementById(targetId);
        if (targetSection) {
            targetSection.classList.add('active');
        }
    }

    // Automatyczne ukrywanie powiadomień po 5 sekundach
    const messages = document.querySelectorAll('.user-msg');
    if(messages.length > 0) {
        setTimeout(() => {
            messages.forEach(msg => msg.style.display = 'none');
        }, 5000);
    }
};

document.addEventListener('turbo:load', initAccountUser);
document.addEventListener('DOMContentLoaded', initAccountUser);