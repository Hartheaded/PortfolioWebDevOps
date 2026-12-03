// Mobile menu toggle
(function () {
    var toggle = document.getElementById("menuToggle");
    var sidebar = document.getElementById("sidebar");
    if (!toggle || !sidebar) return;

    function setOpen(open) {
        sidebar.classList.toggle("open", open);
        toggle.setAttribute("aria-expanded", String(open));
        toggle.firstElementChild.className = open ? "fa fa-times" : "fa fa-bars";
    }

    toggle.addEventListener("click", function () {
        setOpen(!sidebar.classList.contains("open"));
    });

    // Close the menu after picking a destination
    sidebar.querySelectorAll(".nav a").forEach(function (a) {
        a.addEventListener("click", function () { setOpen(false); });
    });

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") setOpen(false);
    });
})();
