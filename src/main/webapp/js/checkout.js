document.addEventListener('DOMContentLoaded', () => {
  // DOM Elements
  const cartCounter = document.querySelector('.cart-count');
  const header = document.querySelector('.header');
  const menuToggle = document.querySelector('.menu-toggle');
  const navLinks = document.querySelector('.nav-links');

  // Sticky header scroll helper
  window.addEventListener('scroll', () => {
    if (window.scrollY > 50) {
      header?.classList.add('scrolled');
    } else {
      header?.classList.remove('scrolled');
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

  // 1. Sync navbar cart badge count
  let cart = JSON.parse(localStorage.getItem('cravebox_cart')) || [];
  function updateCartBadge() {
    if (cartCounter) {
      cartCounter.textContent = cart.length;
    }
  }
  updateCartBadge();

  // 2. Sync Logged-In User Profile Button in Navbar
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

  // 3. Form Input elements
  const checkoutForm = document.getElementById('checkout-form');
  const valName = document.getElementById('checkout-name');
  const valEmail = document.getElementById('checkout-email');
  const valPhone = document.getElementById('checkout-phone');
  const valAddress = document.getElementById('checkout-address');
  const valLandmark = document.getElementById('checkout-landmark');
  const valCity = document.getElementById('checkout-city');
  const valState = document.getElementById('checkout-state');
  const valPin = document.getElementById('checkout-pin');
  const placeOrderBtn = document.getElementById('btn-place-order');

  const errorName = document.getElementById('error-checkout-name');
  const errorEmail = document.getElementById('error-checkout-email');
  const errorPhone = document.getElementById('error-checkout-phone');
  const errorAddress = document.getElementById('error-checkout-address');
  const errorCity = document.getElementById('error-checkout-city');
  const errorState = document.getElementById('error-checkout-state');
  const errorPin = document.getElementById('error-checkout-pin');

  // 4. Pre-fill customer profile details safely if elements exist
  const profile = JSON.parse(localStorage.getItem('cravebox_user_profile'));
  if (profile) {
    if (valName) valName.value = profile.name || "";
    if (valEmail) valEmail.value = profile.email || "";
    if (valPhone) valPhone.value = profile.phone || "";
  }

  // Pre-fill / Select saved addresses
  const savedAddresses = JSON.parse(localStorage.getItem('cravebox_user_addresses')) || [];
  const savedAddressesCard = document.getElementById('saved-addresses-card');
  const savedAddressesList = document.getElementById('saved-addresses-list');
  const useNewAddressRadio = document.getElementById('use-new-address-radio');

  if (savedAddresses.length > 0 && savedAddressesCard && savedAddressesList) {
    savedAddressesCard.style.display = 'block';
    savedAddressesList.innerHTML = '';

    savedAddresses.forEach((addr, idx) => {
      const option = document.createElement('div');
      option.className = 'saved-address-option';
      
      const optionId = `saved-addr-opt-${idx}`;
      option.innerHTML = `
        <input type="radio" id="${optionId}" name="address_selection" value="${idx}">
        <label for="${optionId}" style="cursor: pointer; width: 100%;">
          <strong>${addr.name}</strong> - +91 ${addr.phone}<br>
          ${addr.street}, ${addr.city}, ${addr.state} - ${addr.pin}
        </label>
      `;

      option.querySelector('input')?.addEventListener('change', () => {
        if (valName) valName.value = addr.name;
        if (valPhone) valPhone.value = addr.phone;
        if (valAddress) valAddress.value = addr.street;
        if (valCity) valCity.value = addr.city;
        if (valState) valState.value = addr.state;
        if (valPin) valPin.value = addr.pin;
        if (valLandmark) valLandmark.value = "";
        
        if (useNewAddressRadio) useNewAddressRadio.checked = false;
        clearAllFormErrors();
      });

      savedAddressesList.appendChild(option);
    });

    if (useNewAddressRadio) {
      useNewAddressRadio.addEventListener('change', () => {
        if (valName) valName.value = profile ? profile.name : "";
        if (valPhone) valPhone.value = profile ? profile.phone : "";
        if (valAddress) valAddress.value = "";
        if (valCity) valCity.value = "";
        if (valState) valState.value = "";
        if (valPin) valPin.value = "";
        if (valLandmark) valLandmark.value = "";
        
        const addrRadios = document.querySelectorAll('input[name="address_selection"]');
        addrRadios.forEach(r => r.checked = false);
        clearAllFormErrors();
      });
    }
  }

  // 5. Compute Receipt / Coupon Totals (Safely update if container elements exist)
  const sumSubtotal = document.getElementById('checkout-summary-subtotal');
  const sumDelivery = document.getElementById('checkout-summary-delivery');
  const sumDiscountContainer = document.getElementById('checkout-summary-discount-row');
  const sumDiscount = document.getElementById('checkout-summary-discount');
  const sumCouponLabel = document.getElementById('checkout-summary-coupon-label');
  const sumTotal = document.getElementById('checkout-summary-total');

  let subtotal = 0;
  cart.forEach(item => {
    subtotal += item.price || 0;
  });

  let delivery = subtotal >= 500 || subtotal === 0 ? 0 : 40;
  let discount = 0;
  const appliedCoupon = localStorage.getItem('craveboxAppliedCoupon') || "";
  
  if (appliedCoupon === "CRAVE20") {
    discount = Math.round(subtotal * 0.2);
  } else if (appliedCoupon === "WELCOME50") {
    discount = 50;
  } else if (appliedCoupon === "WEEKEND100") {
    discount = 100;
  }

  if (discount > subtotal) discount = subtotal;
  const finalTotal = subtotal + delivery - discount;

  if (sumSubtotal) sumSubtotal.textContent = `₹${subtotal}`;
  if (sumDelivery) sumDelivery.textContent = delivery === 0 ? "FREE" : `₹${delivery}`;
  
  if (discount > 0 && sumDiscountContainer) {
    sumDiscountContainer.style.display = 'flex';
    if (sumDiscount) sumDiscount.textContent = `-₹${discount}`;
    if (sumCouponLabel) sumCouponLabel.textContent = `Discount (${appliedCoupon})`;
  } else if (sumDiscountContainer) {
    sumDiscountContainer.style.display = 'none';
  }

  if (sumTotal) sumTotal.textContent = `₹${finalTotal}`;

  // 6. Payment Selection Toggle
  const optionCod = document.getElementById('option-cod');
  const optionOnline = document.getElementById('option-online');
  const radioCod = document.getElementById('pay-cod');
  const radioOnline = document.getElementById('pay-online');

  if (optionOnline) {
    optionOnline.addEventListener('click', () => {
      alert("Online payments are currently coming soon! Please check out using Cash on Delivery (COD).");
      if (radioCod && optionCod) {
        radioCod.checked = true;
        optionCod.classList.add('active');
        optionOnline.classList.remove('active');
      }
    });
  }

  if (optionCod && radioCod) {
    optionCod.addEventListener('click', () => {
      radioCod.checked = true;
      optionCod.classList.add('active');
      if (optionOnline) optionOnline.classList.remove('active');
    });
  }

  // 7. Form submission handler
  if (checkoutForm) {
    checkoutForm.addEventListener('submit', (e) => {
      let isValid = true;

      // Extract values safely without throwing errors on missing elements
      const name = valName?.value ? valName.value.trim() : "";
      const email = valEmail?.value ? valEmail.value.trim() : "";
      const phone = valPhone?.value ? valPhone.value.trim() : "";
      const address = valAddress?.value ? valAddress.value.trim() : "";
      const city = valCity?.value ? valCity.value.trim() : "";
      const state = valState?.value ? valState.value.trim() : "";
      const pin = valPin?.value ? valPin.value.trim() : "";

      // Validation
      if (valName) {
        if (!name) {
          showError(valName, errorName, "Recipient's name is required.");
          isValid = false;
        } else {
          clearError(valName, errorName);
        }
      }

      if (valEmail) {
        if (!email) {
          showError(valEmail, errorEmail, "Email address is required.");
          isValid = false;
        } else if (!validateEmail(email)) {
          showError(valEmail, errorEmail, "Please enter a valid email address.");
          isValid = false;
        } else {
          clearError(valEmail, errorEmail);
        }
      }

      if (valPhone) {
        if (!phone) {
          showError(valPhone, errorPhone, "Phone number is required.");
          isValid = false;
        } else if (!validatePhone(phone)) {
          showError(valPhone, errorPhone, "Please enter a valid 10-digit phone number.");
          isValid = false;
        } else {
          clearError(valPhone, errorPhone);
        }
      }

      if (valAddress) {
        if (!address) {
          showError(valAddress, errorAddress, "Delivery address is required.");
          isValid = false;
        } else {
          clearError(valAddress, errorAddress);
        }
      }

      if (valCity) {
        if (!city) {
          showError(valCity, errorCity, "City is required.");
          isValid = false;
        } else {
          clearError(valCity, errorCity);
        }
      }

      if (valState) {
        if (!state) {
          showError(valState, errorState, "State is required.");
          isValid = false;
        } else {
          clearError(valState, errorState);
        }
      }

      if (valPin) {
        if (!pin) {
          showError(valPin, errorPin, "PIN code is required.");
          isValid = false;
        } else if (!/^\d{6}$/.test(pin)) {
          showError(valPin, errorPin, "Please enter a valid 6-digit PIN code.");
          isValid = false;
        } else {
          clearError(valPin, errorPin);
        }
      }

      // Stop submission if validation fails
      if (!isValid) {
        e.preventDefault();
        return;
      }

      // Clear local storage items so cart count resets
      localStorage.removeItem('cart');
      localStorage.removeItem('cravebox_cart');
      localStorage.removeItem('craveboxAppliedCoupon');

      // Form submits natively to action="${pageContext.request.contextPath}/order"
    });
  }

  function clearAllFormErrors() {
    clearError(valName, errorName);
    clearError(valEmail, errorEmail);
    clearError(valPhone, errorPhone);
    clearError(valAddress, errorAddress);
    clearError(valCity, errorCity);
    clearError(valState, errorState);
    clearError(valPin, errorPin);
  }

  // Validation helpers
  function validateEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
  }

  function validatePhone(phone) {
    const re = /^[6-9]\d{9}$/;
    return re.test(phone);
  }

  function showError(inputEl, errorEl, message) {
    if (inputEl) inputEl.classList.add('error');
    if (errorEl) {
      errorEl.textContent = message;
      errorEl.style.display = 'block';
    } else {
      alert(message);
    }
  }

  function clearError(inputEl, errorEl) {
    if (inputEl) inputEl.classList.remove('error');
    if (errorEl) {
      errorEl.textContent = '';
      errorEl.style.display = 'none';
    }
  }
});