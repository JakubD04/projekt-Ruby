const initNewPassword = () => {
    const newPasswordForm = document.getElementById('newPasswordForm');

    // szuk token
    if (window.history.replaceState && window.location.pathname.includes('/ustaw-nowe-haslo/')) {
        const cleanUrl = window.location.pathname.replace(/\/ustaw-nowe-haslo\/.*/, '/ustaw-nowe-haslo');
        window.history.replaceState({}, document.title, cleanUrl);
    }

    if (!newPasswordForm) return;

    const getCsrfToken = () => document.querySelector('meta[name="csrf-token"]')?.content;

    // form
    newPasswordForm.addEventListener('submit', async (e) => {
        e.preventDefault();

        const newPass = document.getElementById('newPass').value;
        const confirmPass = document.getElementById('confirmPass').value;
        const token = document.getElementById('token').value;

        if (newPass !== confirmPass) {
            alert('Hasła nie są identyczne!');
            return;
        }

        const btn = newPasswordForm.querySelector('button');
        const originalText = btn.innerText;
        btn.innerText = "Zmienianie...";
        btn.disabled = true;

        try {
            const res = await fetch('/password_resets/update', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'X-CSRF-Token': getCsrfToken() // Kluczowe dla Rails
                },
                body: JSON.stringify({
                    token: token,
                    password: newPass,
                    password_confirmation: confirmPass
                })
            });

            const data = await res.json();

            if (res.ok) {
                alert('Hasło zmienione! Zaloguj się nowym hasłem.');
                window.location.href = '/logowanie';
            } else {
                alert(data.message || 'Błąd zmiany hasła. Link mógł wygasnąć.');
                btn.innerText = originalText;
                btn.disabled = false;
            }
        } catch (err) {
            console.error(err);
            alert('Wystąpił błąd połączenia z serwerem.');
            btn.innerText = originalText;
            btn.disabled = false;
        }
    });
};

document.addEventListener('turbo:load', initNewPassword);