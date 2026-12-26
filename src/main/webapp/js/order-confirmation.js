document.addEventListener('DOMContentLoaded', () => {
  // DOM Elements
  const cartCounter = document.querySelector('.cart-count');
  const header = document.querySelector('.header');
  const menuToggle = document.querySelector('.menu-toggle');
  const navLinks = document.querySelector('.nav-links');

  // Sticky header scroll helper
  window.addEventListener('scroll', () => {
    if (window.scrollY > 50) {
      header.classList.add('scrolled');
    } else {
      header.classList.remove('scrolled');
    }
  });

  // Mobile menu toggle
  if (menuToggle && navLinks) {
    menuToggle.addEventListener('click', () => {
      menuToggle.classList.toggle('active');
      navLinks.classList.toggle('active');
    });

    const links = navLinks.querySelectorAll('a');
    links.forEach(link => {
      link.addEventListener('click', () => {
        menuToggle.classList.remove('active');
        navLinks.classList.remove('active');
      });
    });
  }

  // 1. Sync navbar cart badge count (should be 0)
  const cart = JSON.parse(localStorage.getItem('cravebox_cart')) || [];
  if (cartCounter) {
    cartCounter.textContent = cart.length;
  }

  // Sync Logged-In User Profile Button in Navbar
  const loginBtn = document.getElementById('nav-login-btn');
  if (loginBtn) {
    const isLoggedIn = localStorage.getItem('cravebox_user_logged_in') === 'true';
    if (isLoggedIn) {
      const profilePath = window.location.pathname.includes('/pages/') ? 'profile.html' : 'pages/profile.html';
      const profileLink = document.createElement('a');
      profileLink.href = profilePath;
      profileLink.className = 'btn-icon';
      profileLink.id = 'nav-profile-btn';
      profileLink.setAttribute('aria-label', 'My Account');
      profileLink.innerHTML = '<i class="fa-solid fa-circle-user" style="font-size: 24px; color: var(--maroon);"></i>';
      loginBtn.parentNode.replaceChild(profileLink, loginBtn);
    }
  }

  // 2. Read Last Order Details
  const orderIdEl = document.getElementById('confirm-order-id');
  const orderDateEl = document.getElementById('confirm-order-date');
  const orderTotalEl = document.getElementById('confirm-order-total');
  const orderPaymentEl = document.getElementById('confirm-order-payment');
  const orderAddressEl = document.getElementById('confirm-order-address');

  const lastOrder = JSON.parse(localStorage.getItem('cravebox_last_order'));
  
  if (!lastOrder) {
    // If no order placed, redirect back to menu
    alert("No active order details found. Redirecting to menu.");
    window.location.href = "menu.html";
    return;
  }

  // Render last order receipt details
  if (orderIdEl) orderIdEl.textContent = lastOrder.id;
  if (orderDateEl) orderDateEl.textContent = lastOrder.date;
  if (orderTotalEl) orderTotalEl.textContent = `₹${lastOrder.total}`;
  if (orderPaymentEl) orderPaymentEl.textContent = lastOrder.paymentMethod;
  
  if (orderAddressEl) {
    const addr = lastOrder.address;
    const landmarkPart = addr.landmark ? `, Near ${addr.landmark}` : "";
    orderAddressEl.textContent = `${addr.street}${landmarkPart}, ${addr.city}, ${addr.state} - ${addr.pin}`;
  }

  // 3. Confirm Timeline Progress
  const progressLine = document.getElementById('confirm-timeline-progress');
  if (progressLine) {
    const isMobile = window.innerWidth <= 768;
    if (isMobile) {
      progressLine.style.width = '4px';
      progressLine.style.height = '0%';
    } else {
      progressLine.style.height = '4px';
      progressLine.style.width = '0%';
    }
  }
});
