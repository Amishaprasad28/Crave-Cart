document.addEventListener('DOMContentLoaded', () => {
  // 1. Password Visibility Toggle
  const togglePasswordBtns = document.querySelectorAll('.btn-password-toggle');
  togglePasswordBtns.forEach(btn => {
    btn.addEventListener('click', (e) => {
      e.preventDefault();
      const input = btn.parentElement.querySelector('input');
      const icon = btn.querySelector('i');
      
      if (input.type === 'password') {
        input.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
      } else {
        input.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
      }
    });
  });

  // 2. Forgot Password Modal Handling
  const forgotLink = document.getElementById('forgot-password-trigger');
  const modal = document.getElementById('forgot-password-modal');
  const modalClose = document.getElementById('forgot-modal-close');
  const forgotForm = document.getElementById('forgot-password-form');
  const forgotEmailInput = document.getElementById('forgot-email');
  const forgotEmailError = document.getElementById('error-forgot-email');

  if (forgotLink && modal && modalClose) {
    // Open Modal
    forgotLink.addEventListener('click', (e) => {
      e.preventDefault();
      modal.classList.add('open');
      document.body.style.overflow = 'hidden'; // Disable page scroll
      if (forgotEmailInput) forgotEmailInput.focus();
    });

    // Close Modal
    const closeModalFunc = () => {
      modal.classList.remove('open');
      document.body.style.overflow = 'auto'; // Enable scroll
      if (forgotForm) forgotForm.reset();
      clearError(forgotEmailInput, forgotEmailError);
    };

    modalClose.addEventListener('click', closeModalFunc);
    
    // Close on click outside card
    modal.addEventListener('click', (e) => {
      if (e.target === modal) {
        closeModalFunc();
      }
    });
  }

  // Forgot Password Validation
  if (forgotForm) {
    forgotForm.addEventListener('submit', (e) => {
      e.preventDefault();
      const email = forgotEmailInput.value.trim();
      
      if (!email) {
        showError(forgotEmailInput, forgotEmailError, "Email address is required.");
      } else if (!validateEmail(email)) {
        showError(forgotEmailInput, forgotEmailError, "Please enter a valid email address.");
      } else {
        clearError(forgotEmailInput, forgotEmailError);
        alert(`Reset link successfully generated and simulated to: ${email}.\nThis will be hooked to your Java/MySQL backend later!`);
        modal.classList.remove('open');
        document.body.style.overflow = 'auto';
        forgotForm.reset();
      }
    });
  }

  // 3. Login Validation
  const loginForm = document.getElementById('login-form');
  const loginEmail = document.getElementById('login-email');
  const loginPassword = document.getElementById('login-password');
  
  const errorLoginEmail = document.getElementById('error-login-email');
  const errorLoginPassword = document.getElementById('error-login-password');

  if (loginForm) {
    loginForm.addEventListener('submit', (e) => {
      let isValid = true;

      // Email Validation
      const email = loginEmail.value.trim();
      if (!email) {
        showError(loginEmail, errorLoginEmail, "Email address is required.");
        isValid = false;
      } else if (!validateEmail(email)) {
        showError(loginEmail, errorLoginEmail, "Please enter a valid email address.");
        isValid = false;
      } else {
        clearError(loginEmail, errorLoginEmail);
      }

      // Password Validation
      const password = loginPassword.value;
      if (!password) {
        showError(loginPassword, errorLoginPassword, "Password is required.");
        isValid = false;
      } else if (password.length < 6) {
        showError(loginPassword, errorLoginPassword, "Password must be at least 6 characters.");
        isValid = false;
      } else {
        clearError(loginPassword, errorLoginPassword);
      }

      // If validation fails, stop the form from submitting to the server.
      // If it passes, let the browser submit normally (POST to /login servlet).
      if (!isValid) {
        e.preventDefault();
      }
    });

    // Real-time input clearing validation
    loginEmail.addEventListener('input', () => {
      if (loginEmail.value.trim() && validateEmail(loginEmail.value.trim())) {
        clearError(loginEmail, errorLoginEmail);
      }
    });
    loginPassword.addEventListener('input', () => {
      if (loginPassword.value.length >= 6) {
        clearError(loginPassword, errorLoginPassword);
      }
    });
  }

  // 4. Registration Validation
  const registerForm = document.getElementById('register-form');
  const regName = document.getElementById('reg-name');
  const regEmail = document.getElementById('reg-email');
  const regPhone = document.getElementById('reg-phone');
  const regAddress = document.getElementById('reg-address');
  const regPassword = document.getElementById('reg-password');
  const regConfirmPassword = document.getElementById('reg-confirm-password');

  const errorRegName = document.getElementById('error-reg-name');
  const errorRegEmail = document.getElementById('error-reg-email');
  const errorRegPhone = document.getElementById('error-reg-phone');
  const errorRegAddress = document.getElementById('error-reg-address');
  const errorRegPassword = document.getElementById('error-reg-password');
  const errorRegConfirmPassword = document.getElementById('error-reg-confirm-password');

  if (registerForm) {
    registerForm.addEventListener('submit', (e) => {
      let isValid = true;

      // Full Name
      const name = regName.value.trim();
      if (!name) {
        showError(regName, errorRegName, "Full name is required.");
        isValid = false;
      } else {
        clearError(regName, errorRegName);
      }

      // Email
      const email = regEmail.value.trim();
      if (!email) {
        showError(regEmail, errorRegEmail, "Email address is required.");
        isValid = false;
      } else if (!validateEmail(email)) {
        showError(regEmail, errorRegEmail, "Please enter a valid email address.");
        isValid = false;
      } else {
        clearError(regEmail, errorRegEmail);
      }

      // Phone
      const phone = regPhone.value.trim();
      if (!phone) {
        showError(regPhone, errorRegPhone, "Phone number is required.");
        isValid = false;
      } else if (!validatePhone(phone)) {
        showError(regPhone, errorRegPhone, "Please enter a valid 10-digit phone number.");
        isValid = false;
      } else {
        clearError(regPhone, errorRegPhone);
      }

      // Address
      if (regAddress) {
        const address = regAddress.value.trim();
        if (!address) {
          showError(regAddress, errorRegAddress, "Delivery address is required.");
          isValid = false;
        } else {
          clearError(regAddress, errorRegAddress);
        }
      }

      // Password
      const password = regPassword.value;
      if (!password) {
        showError(regPassword, errorRegPassword, "Password is required.");
        isValid = false;
      } else if (password.length < 6) {
        showError(regPassword, errorRegPassword, "Password must be at least 6 characters.");
        isValid = false;
      } else {
        clearError(regPassword, errorRegPassword);
      }

      // Confirm Password
      const confirmPassword = regConfirmPassword.value;
      if (!confirmPassword) {
        showError(regConfirmPassword, errorRegConfirmPassword, "Please confirm your password.");
        isValid = false;
      } else if (password !== confirmPassword) {
        showError(regConfirmPassword, errorRegConfirmPassword, "Passwords do not match.");
        isValid = false;
      } else {
        clearError(regConfirmPassword, errorRegConfirmPassword);
      }

      // If validation fails, stop the form from submitting to the server.
      // If it passes, let the browser submit normally (POST to /register servlet).
      // Note: confirmPassword is intentionally not sent — it has no `name`
      // attribute, so it's just a client-side check and never reaches the servlet.
      if (!isValid) {
        e.preventDefault();
      }
    });

    // Real-time input clearing validation
    regName.addEventListener('input', () => {
      if (regName.value.trim()) clearError(regName, errorRegName);
    });
    regEmail.addEventListener('input', () => {
      if (regEmail.value.trim() && validateEmail(regEmail.value.trim())) {
        clearError(regEmail, errorRegEmail);
      }
    });
    regPhone.addEventListener('input', () => {
      if (regPhone.value.trim() && validatePhone(regPhone.value.trim())) {
        clearError(regPhone, errorRegPhone);
      }
    });
    regPassword.addEventListener('input', () => {
      if (regPassword.value.length >= 6) {
        clearError(regPassword, errorRegPassword);
      }
    });
    regConfirmPassword.addEventListener('input', () => {
      if (regConfirmPassword.value === regPassword.value) {
        clearError(regConfirmPassword, errorRegConfirmPassword);
      }
    });
  }

  // 5. Validation helper functions
  function validateEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
  }

  function validatePhone(phone) {
    // 10 digits filter check
    const re = /^[6-9]\d{9}$/;
    return re.test(phone);
  }

  function showError(inputEl, errorEl, message) {
    inputEl.classList.add('error');
    errorEl.textContent = message;
    errorEl.style.display = 'block';
  }

  function clearError(inputEl, errorEl) {
    if (inputEl) inputEl.classList.remove('error');
    if (errorEl) {
      errorEl.textContent = '';
      errorEl.style.display = 'none';
    }
  }

  // 6. Sync Logged-In User Profile Button in Navbar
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
});