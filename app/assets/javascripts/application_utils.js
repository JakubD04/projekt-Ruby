const initTrailerCarousel = () => {
    // === 1. DEKLARACJA ZMIENNYCH I ELEMENTÓW DOM ===
    const trailerCarousel = document.getElementById('trailerCarousel');
    if (!trailerCarousel) return;

    const track = document.getElementById('carouselTrack');
    const nextButton = document.getElementById('nextBtn');
    const prevButton = document.getElementById('prevBtn');
    const dotsContainer = document.getElementById('dotsContainer');

    if (!track || !dotsContainer) return;

    const slides = Array.from(track.children);
    if (slides.length === 0) return;

    let currentSlideIndex = 0;

    const stopAllVideos = () => {
        const iframes = trailerCarousel.querySelectorAll('iframe');
        iframes.forEach(iframe => {
            // Wymaga parametru enablejsapi=1 w URL iframe YouTube
            iframe.contentWindow.postMessage('{"event":"command","func":"pauseVideo","args":""}', '*');
        });
    };

    const updateDots = (index) => {
        const dots = Array.from(dotsContainer.children);
        dots.forEach(dot => dot.classList.remove('active'));
        if (dots[index]) dots[index].classList.add('active');
    };

    // zmienia slajd
    const moveToSlide = (targetIndex) => {
        stopAllVideos();

        if (targetIndex < 0) {
            targetIndex = slides.length - 1;
        } else if (targetIndex >= slides.length) {
            targetIndex = 0;
        }

        track.style.transform = `translateX(-${targetIndex * 100}%)`;
        updateDots(targetIndex);
        currentSlideIndex = targetIndex;
    };


    dotsContainer.innerHTML = '';

    slides.forEach((_, index) => {
        const dot = document.createElement('button');
        dot.classList.add('carousel-dot');
        if (index === 0) dot.classList.add('active');

        dot.addEventListener('click', () => {
            moveToSlide(index);
        });

        dotsContainer.appendChild(dot);
    });

    if (nextButton) {
        nextButton.addEventListener('click', () => {
            moveToSlide(currentSlideIndex + 1);
        });
    }

    if (prevButton) {
        prevButton.addEventListener('click', () => {
            moveToSlide(currentSlideIndex - 1);
        });
    }
};

document.addEventListener('turbo:load', initTrailerCarousel);