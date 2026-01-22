// widoki
window.switchView = function(target) {
    const loginSection = document.getElementById('login-section');
    const registerSection = document.getElementById('register-section');
    const forgotSection = document.getElementById('forgot-section');

    const loginForm = document.getElementById('loginForm');
    const registerForm = document.getElementById('registerForm');
    const forgotForm = document.getElementById('forgotForm');

    if (!loginSection || !registerSection || !forgotSection) return;

    [loginSection, registerSection, forgotSection].forEach(s => {
        s.classList.remove('view-active', 'view-hidden-left', 'view-hidden-right');
    });

    // animka
    if (target === 'register') {
        loginSection.classList.add('view-hidden-left');
        registerSection.classList.add('view-active');
        forgotSection.classList.add('view-hidden-left');
        if (loginForm) setTimeout(() => loginForm.reset(), 500);
    } else if (target === 'forgot') {
        loginSection.classList.add('view-hidden-right');
        forgotSection.classList.add('view-active');
        registerSection.classList.add('view-hidden-right');
        if (loginForm) setTimeout(() => loginForm.reset(), 500);
    } else {
        loginSection.classList.add('view-active');
        registerSection.classList.add('view-hidden-right');
        forgotSection.classList.add('view-hidden-left');

        setTimeout(() => {
            if(registerForm) registerForm.reset();
            if(forgotForm) forgotForm.reset();
        }, 500);
    }
}

// oko na haslo
window.togglePassword = function(inputId, btn) {
    const input = document.getElementById(inputId);
    const icon = btn.querySelector('i');
    if (!input || !icon) return;

    const accentColor = inputId.includes('login') ? 'text-indigo-500' : 'text-rose-500';

    if (input.type === "password") {
        input.type = "text";
        icon.classList.replace("fa-eye", "fa-eye-slash");
        btn.classList.replace("text-slate-400", accentColor);
    } else {
        input.type = "password";
        icon.classList.replace("fa-eye-slash", "fa-eye");
        btn.classList.replace(accentColor, "text-slate-400");
    }
}

const initLoginUI = () => {
    const loginSection = document.getElementById('login-section');
    const registerSection = document.getElementById('register-section');
    const forgotSection = document.getElementById('forgot-section');

    if (loginSection && registerSection && forgotSection) {
        if (!registerSection.classList.contains('view-active') && !forgotSection.classList.contains('view-active')) {
            loginSection.classList.add('view-active');
            registerSection.classList.add('view-hidden-right');
            forgotSection.classList.add('view-hidden-left');
        }
    }
};

document.addEventListener('turbo:load', initLoginUI);
document.addEventListener('DOMContentLoaded', initLoginUI);