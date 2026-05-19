/* ================================================================
   MOTORBIKE RENTAL — main.js
   ================================================================ */

/* ---- Modal helpers ---- */
function openModal(id) {
    document.getElementById(id)?.classList.add('open');
    document.body.style.overflow = 'hidden';
}
function closeModal(id) {
    document.getElementById(id)?.classList.remove('open');
    document.body.style.overflow = '';
}
// Close on overlay click
document.addEventListener('click', e => {
    if (e.target.classList.contains('modal-overlay')) {
        e.target.classList.remove('open');
        document.body.style.overflow = '';
    }
});

/* ---- Confirm before delete / cancel ---- */
function confirmAction(msg, formId) {
    if (confirm(msg || 'Bạn có chắc không?')) {
        document.getElementById(formId)?.submit();
    }
}

/* ---- Booking: calculate price dynamically ---- */
function initBookingCalc() {
    const start = document.getElementById('startDate');
    const end   = document.getElementById('endDate');
    const total = document.getElementById('totalPrice');
    const days  = document.getElementById('rentalDays');
    const ppd   = parseFloat(document.getElementById('pricePerDay')?.value || '0');
    if (!start || !end || !total) return;

    function calc() {
        if (!start.value || !end.value) return;
        const s = new Date(start.value);
        const e = new Date(end.value);
        let d = Math.round((e - s) / 86400000);
        if (d < 1) { end.setCustomValidity('Ngày trả phải sau ngày nhận'); return; }
        end.setCustomValidity('');
        if (days)  days.textContent  = d + ' ngày';
        if (total) total.textContent = (d * ppd).toLocaleString('vi-VN') + ' ₫';
    }
    start.addEventListener('change', calc);
    end.addEventListener('change', calc);
    // Set min date = today
    const today = new Date().toISOString().split('T')[0];
    start.min = today;
    start.addEventListener('change', () => { end.min = start.value; });
}

/* ---- Auto-dismiss alerts ---- */
function initAlerts() {
    document.querySelectorAll('.alert[data-auto-dismiss]').forEach(el => {
        setTimeout(() => el.style.display = 'none', 4000);
    });
}

/* ---- Sidebar active highlight ---- */
function initSidebarActive() {
    const path = window.location.pathname;
    document.querySelectorAll('.sidebar-menu .nav-link').forEach(link => {
        if (link.getAttribute('href') && path.startsWith(link.getAttribute('href'))) {
            link.classList.add('active');
        }
    });
}

/* ---- Format currency display ---- */
function formatVND(n) {
    return Number(n).toLocaleString('vi-VN') + ' ₫';
}

/* ---- Mobile sidebar toggle ---- */
function toggleMobileSidebar() {
    document.querySelector('.sidebar')?.classList.toggle('mobile-open');
}

/* ---- DOMContentLoaded ---- */
document.addEventListener('DOMContentLoaded', () => {
    initAlerts();
    initSidebarActive();
    initBookingCalc();
});
