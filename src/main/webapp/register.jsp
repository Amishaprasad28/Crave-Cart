<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Create Account - CraveCart</title>
  <meta name="description" content="Register for a CraveCart account to order delicious pizzas, burgers, biryanis, and desserts. Your cravings, one box away.">

  <!-- FontAwesome Icon CDN -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <!-- Stylesheets -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
</head>
<body>

  <!-- 1. Minimal Authentication Header -->
  <header class="auth-header">
    <div class="container auth-header-container">
      <a href="${pageContext.request.contextPath}/" class="logo" aria-label="CraveCart Home">
        <i class="fa-solid fa-box-archive"></i> Crave<span>Box</span>
      </a>
      <a href="${pageContext.request.contextPath}/" class="btn-secondary" style="padding: 8px 18px; font-size: 14px; display: inline-flex; align-items: center; gap: 8px;">
        <i class="fa-solid fa-house"></i> Home
      </a>
    </div>
  </header>

  <!-- 2. Main Register Split Grid -->
  <main class="auth-split">
    <!-- Left Visual Column (Hidden on Mobile) -->
    <section class="auth-visual-side">
      <div class="auth-visual-content">
        <span class="tagline-badge" style="background-color: rgba(232, 163, 61, 0.2); color: var(--cream);">Your cravings. One box away.</span>
        <h2>Start Your <span>CraveCart</span> Feast.</h2>
        <p>Create an account to join the CraveCart food family. Get immediate access to member-only coupon discounts, save your delivery address, and fill your Thali box daily.</p>
        <img src="${pageContext.request.contextPath}/images/pizza.jpg" alt="Tasty Sourdough Sliced Pizza" class="auth-visual-img">
      </div>
    </section>

    <!-- Right Form Column -->
    <section class="auth-form-side">
      <div class="auth-card" style="margin-top: 20px; margin-bottom: 20px;">
        <h2>Create Account</h2>
        <p class="auth-card-subtitle">Sign up to start saving and ordering delicious meals.</p>

        <% if (request.getAttribute("errorMessage") != null) { %>
          <div class="alert-banner alert-error" style="margin-bottom: 16px; padding: 12px 16px; border-radius: 8px; background: #fdecea; color: #c0392b; font-size: 14px;">
            <%= request.getAttribute("errorMessage") %>
          </div>
        <% } %>

        <form class="auth-form" id="register-form" action="${pageContext.request.contextPath}/register" method="post" novalidate>
          <!-- Full Name -->
          <div class="form-group">
            <label for="reg-name">Full Name</label>
            <div class="input-wrapper">
              <input type="text" id="reg-name" name="name" placeholder="e.g. Monika Sharma"
                     value="<%= request.getParameter("name") != null ? request.getParameter("name") : "" %>" required>
            </div>
            <span class="error-msg" id="error-reg-name"></span>
          </div>

          <!-- Email Address -->
          <div class="form-group">
            <label for="reg-email">Email Address</label>
            <div class="input-wrapper">
              <input type="email" id="reg-email" name="email" placeholder="e.g. monika@example.com"
                     value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>" required>
            </div>
            <span class="error-msg" id="error-reg-email"></span>
          </div>

          <!-- Phone Number -->
          <div class="form-group">
            <label for="reg-phone">Phone Number</label>
            <div class="input-wrapper">
              <input type="tel" id="reg-phone" name="phone" placeholder="e.g. 9876543210"
                     value="<%= request.getParameter("phone") != null ? request.getParameter("phone") : "" %>" required>
            </div>
            <span class="error-msg" id="error-reg-phone"></span>
          </div>

          <!-- Delivery Address -->
          <div class="form-group">
            <label for="reg-address">Delivery Address</label>
            <div class="input-wrapper">
              <textarea id="reg-address" name="address" placeholder="House no., street, area, city, PIN" rows="3" required style="width: 100%; resize: vertical;"><%= request.getParameter("address") != null ? request.getParameter("address") : "" %></textarea>
            </div>
            <span class="error-msg" id="error-reg-address"></span>
          </div>

          <!-- Password -->
          <div class="form-group">
            <label for="reg-password">Password</label>
            <div class="input-wrapper">
              <input type="password" id="reg-password" name="password" placeholder="At least 6 characters" required>
              <button type="button" class="btn-password-toggle" aria-label="Toggle password visibility">
                <i class="fa-solid fa-eye"></i>
              </button>
            </div>
            <span class="error-msg" id="error-reg-password"></span>
          </div>

          <!-- Confirm Password -->
          <div class="form-group">
            <label for="reg-confirm-password">Confirm Password</label>
            <div class="input-wrapper">
              <input type="password" id="reg-confirm-password" placeholder="Re-enter password" required>
              <button type="button" class="btn-password-toggle" aria-label="Toggle password visibility">
                <i class="fa-solid fa-eye"></i>
              </button>
            </div>
            <span class="error-msg" id="error-reg-confirm-password"></span>
          </div>

          <!-- Submit Button -->
          <button type="submit" class="btn-primary auth-submit-btn">
            Create Account <i class="fa-solid fa-user-plus"></i>
          </button>
        </form>

        <p class="auth-footer-text">
          Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
        </p>
      </div>
    </section>
  </main>

  <!-- Scripts -->
  <script src="${pageContext.request.contextPath}/js/auth.js"></script>
</body>
</html>
