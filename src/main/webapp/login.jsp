<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.Cookie" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login - CraveCart</title>
  <meta name="description" content="Sign in to your CraveCart account to order delicious pizzas, burgers, biryanis, and desserts. Your cravings, one click away.">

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

  <!-- 2. Main Login Split Grid -->
  <main class="auth-split">
    <!-- Left Visual Column (Hidden on Mobile) -->
    <section class="auth-visual-side">
      <div class="auth-visual-content">
        <span class="tagline-badge" style="background-color: rgba(232, 163, 61, 0.2); color: var(--cream);">Your cravings. One box away.</span>
        <h2>Bring Home The <span>CraveCart</span> Magic.</h2>
        <p>Log in to access your customized dashboard, track your Thali boxes in real-time, view secret coupon codes, and reorder your favorites in a single click.</p>
        <img src="${pageContext.request.contextPath}/images/burger.jpg" alt="Delightful Gourmet Burger" class="auth-visual-img">
      </div>
    </section>

    <!-- Right Form Column -->
    <section class="auth-form-side">
      <div class="auth-card">
        <h2>Welcome Back!</h2>
        <p class="auth-card-subtitle">Sign in to continue your CraveCart journey.</p>

        <% if ("true".equals(request.getParameter("registered"))) { %>
          <div class="alert-banner alert-success" style="margin-bottom: 16px; padding: 12px 16px; border-radius: 8px; background: #e6f4ea; color: #1e7e34; font-size: 14px;">
            Registration successful! Please login.
          </div>
        <% } %>

        <% if (request.getAttribute("errorMessage") != null) { %>
          <div class="alert-banner alert-error" style="margin-bottom: 16px; padding: 12px 16px; border-radius: 8px; background: #fdecea; color: #c0392b; font-size: 14px;">
            <%= request.getAttribute("errorMessage") %>
          </div>
        <% } %>

        <%
          String savedEmail = "";
          Cookie[] cookies = request.getCookies();
          if (cookies != null) {
            for (Cookie c : cookies) {
              if (c.getName().equals("rememberedEmail")) {
                savedEmail = c.getValue();
              }
            }
          }
        %>

        <form class="auth-form" id="login-form" action="${pageContext.request.contextPath}/login" method="post" novalidate>
          <!-- Email Input Group -->
          <div class="form-group">
            <label for="login-email">Email Address</label>
            <div class="input-wrapper">
              <input type="email" id="login-email" name="email" placeholder="e.g. monika@cravebox.com" value="<%= savedEmail %>" required>
            </div>
            <span class="error-msg" id="error-login-email"></span>
          </div>

          <!-- Password Input Group -->
          <div class="form-group">
            <label for="login-password">Password</label>
            <div class="input-wrapper">
              <input type="password" id="login-password" name="password" placeholder="Enter your password" required>
              <button type="button" class="btn-password-toggle" aria-label="Toggle password visibility">
                <i class="fa-solid fa-eye"></i>
              </button>
            </div>
            <span class="error-msg" id="error-login-password"></span>
          </div>

          <!-- Options Row (Remember Me / Forgot Password) -->
          <div class="auth-options">
            <label class="remember-me-label">
              <input type="checkbox" id="login-remember" name="rememberMe" <%= !savedEmail.isEmpty() ? "checked" : "" %>> Remember me
            </label>
            <a href="#" class="forgot-password-link" id="forgot-password-trigger">Forgot Password?</a>
          </div>

          <!-- Submit Button -->
          <button type="submit" class="btn-primary auth-submit-btn">
            Login <i class="fa-solid fa-arrow-right-to-bracket"></i>
          </button>
        </form>

        <p class="auth-footer-text">
          Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp">Create Account</a>
        </p>
      </div>
    </section>
  </main>

  <!-- 3. Forgot Password Modal Backdrop -->
  <div class="auth-modal" id="forgot-password-modal" role="dialog" aria-modal="true" aria-labelledby="modal-title">
    <div class="auth-modal-card">
      <button class="auth-modal-close" id="forgot-modal-close" aria-label="Close modal">&times;</button>
      <h3 id="modal-title">Reset your password</h3>
      <p>Enter the email address associated with your CraveCart account, and we'll simulate sending you a password reset link.</p>

      <form id="forgot-password-form" novalidate>
        <div class="form-group" style="margin-bottom: 20px;">
          <label for="forgot-email">Email Address</label>
          <div class="input-wrapper">
            <input type="email" id="forgot-email" placeholder="e.g. customer@cravebox.com" required>
          </div>
          <span class="error-msg" id="error-forgot-email"></span>
        </div>

        <button type="submit" class="btn-primary" style="width: 100%; justify-content: center; padding: 14px;">
          Send Reset Link <i class="fa-solid fa-paper-plane"></i>
        </button>
      </form>
    </div>
  </div>

  <!-- Scripts -->
  <script src="${pageContext.request.contextPath}/js/auth.js"></script>
</body>
</html>
