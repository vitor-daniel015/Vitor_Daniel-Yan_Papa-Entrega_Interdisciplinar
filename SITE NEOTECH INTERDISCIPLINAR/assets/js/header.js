var menuToggle = document.querySelector(".navbar-toggler");
var icon = document.querySelector(".navbar-toggler-icon");
let menuOpen = false;

menuToggle.addEventListener("click", () => {
    menuOpen = !menuOpen;
    icon.innerHTML = menuOpen ? '<i data-lucide="x" class="text-white"></i>' : '<i data-lucide="menu" class="text-white"></i>';
    lucide.createIcons();
});
