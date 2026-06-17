AOS.init({
    duration: 900,
    once: true,
    easing: 'ease-out-cubic'
});

const slider = document.getElementById('compare-slider');
const afterImage = document.querySelector('.after-image');

if (slider && afterImage) {
    slider.addEventListener('input', () => {
        afterImage.style.width = `${slider.value}%`;
    });
}

const year = document.getElementById('year');
if (year) {
    year.textContent = new Date().getFullYear();
}
