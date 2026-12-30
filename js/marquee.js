const marquee = document.querySelector(".marquee");
const track = document.querySelector(".marquee-track");
const gap = parseFloat(getComputedStyle(track).gap) || 0;
const original = track.querySelector("p");
const textWidth = original.getBoundingClientRect().width;
const distance = textWidth + gap;
const speed = 60;
let position = -marquee.clientWidth;
let previousTime = 0;

function prepareCopies(){
    track.querySelectorAll("p:not(:first-child)").forEach(p => p.remove());

    while (track.scrollWidth < marquee.clientWidth + textWidth + gap){
        const copy = original.cloneNode(true);
        copy.setAttribute("aria-hidden","true");
        track.appendChild(copy);
    }
}

prepareCopies();

function animate(currentTime){
    if(previousTime === 0){
        previousTime = currentTime;
    }

    const deltaTime = (currentTime - previousTime) / 1000;
    previousTime = currentTime;

    position += speed * deltaTime;

    if (position >= 0) {
        position %= distance;
    }

    track.style.transform = `translateX(${-position}px)`;

    requestAnimationFrame(animate);
}

requestAnimationFrame(animate);