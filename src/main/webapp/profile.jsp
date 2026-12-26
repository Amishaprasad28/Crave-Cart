<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
    request.setAttribute("pageTitle", "My Account - CraveCart");
    request.setAttribute("pageDescription", "Manage your CraveCart account profile details.");

    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%@ include file="header.jsp" %>

<%
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");

    String[] nameParts = loggedInUser.getName().trim().split("\\s+");
    String initials = nameParts.length > 0 && !nameParts[0].isEmpty() ? nameParts[0].substring(0, 1) : "?";
    if (nameParts.length > 1 && !nameParts[1].isEmpty()) {
        initials += nameParts[1].substring(0, 1);
    }
    initials = initials.toUpperCase();
%>

<!-- 2. Profile Header Area -->
<section class="menu-header-section" style="padding-bottom: 20px;">
  <div class="container">
    <div class="breadcrumb" role="navigation" aria-label="Breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a>
      <span>/</span>
      <span aria-current="page">My Account</span>
    </div>
    <div class="menu-header-title">
      <h1>My Account</h1>
      <p>Manage your CraveCart account and orders.</p>
    </div>
  </div>
</section>

<!-- 3. Dashboard Container -->
<main class="container" style="padding-bottom: 80px;">
  <div class="dashboard-grid">
    <!-- Left Sidebar Column -->
    <aside class="dashboard-sidebar">
      <nav aria-label="Account Sidebar Navigation">
        <ul class="sidebar-menu">
          <li>
            <a href="${pageContext.request.contextPath}/profile.jsp" class="sidebar-link active">
              <i class="fa-solid fa-user"></i> Profile
            </a>
          </li>
          <li>
            <a href="${pageContext.request.contextPath}/order" class="sidebar-link">
              <i class="fa-solid fa-box"></i> My Orders
            </a>
          </li>
          <li>
            <a href="${pageContext.request.contextPath}/logout" class="sidebar-link">
              <i class="fa-solid fa-door-open"></i> Logout
            </a>
          </li>
        </ul>
      </nav>
    </aside>

    <!-- Right Dashboard Content Column -->
    <div class="dashboard-content">
      <% if (successMessage != null) { %>
        <div class="alert-banner alert-success" style="margin-bottom: 20px; padding: 12px 16px; border-radius: 8px; background: #e6f4ea; color: #1e7e34; font-size: 14px;"><%= successMessage %></div>
      <% } %>
      <% if (errorMessage != null) { %>
        <div class="alert-banner alert-error" style="margin-bottom: 20px; padding: 12px 16px; border-radius: 8px; background: #fdecea; color: #c0392b; font-size: 14px;"><%= errorMessage %></div>
      <% } %>

      <!-- Profile Info Card -->
      <section class="profile-card">
        <div class="profile-header">
          <h3>&#128100; Profile Information</h3>
          <button class="btn-secondary" id="edit-profile-btn" style="padding: 8px 16px; font-size: 14px;">
            <i class="fa-solid fa-pen-to-square"></i> Edit Profile
          </button>
        </div>

        <div class="profile-details-grid">
          <!-- Initials Avatar -->
          <div class="profile-avatar-container" style="display: flex; align-items: center; justify-content: center; background-color: var(--turmeric); color: var(--white); font-family: 'Fraunces', serif; font-size: 40px; font-weight: 800; text-transform: uppercase;">
            <span id="profile-initials"><%= initials %></span>
          </div>

          <!-- Profile Info Display Mode -->
          <div class="profile-fields-list" id="profile-display-fields">
            <div class="profile-field-item">
              <label>Full Name</label>
              <span id="display-name"><%= loggedInUser.getName() %></span>
            </div>
            <div class="profile-field-item">
              <label>Email Address</label>
              <span id="display-email"><%= loggedInUser.getEmail() %></span>
            </div>
            <div class="profile-field-item">
              <label>Phone Number</label>
              <span id="display-phone"><%= loggedInUser.getPhone() %></span>
            </div>
            <div class="profile-field-item">
              <label>Delivery Address</label>
              <span id="display-address"><%= loggedInUser.getAddress() %></span>
            </div>
          </div>

          <!-- Profile Info Edit Mode Form (hidden by default, real POST to /profile) -->
          <form class="profile-edit-form" id="profile-edit-form" action="${pageContext.request.contextPath}/profile" method="post">
            <div class="form-group">
              <label for="edit-name">Full Name</label>
              <div class="input-wrapper">
                <input type="text" id="edit-name" name="name" value="<%= loggedInUser.getName() %>" required>
              </div>
            </div>
            <div class="form-group">
              <label for="edit-email">Email Address</label>
              <div class="input-wrapper">
                <input type="email" id="edit-email" value="<%= loggedInUser.getEmail() %>" disabled title="Email cannot be changed since it's your login ID.">
              </div>
            </div>
            <div class="form-group">
              <label for="edit-phone">Phone Number</label>
              <div class="input-wrapper">
                <input type="tel" id="edit-phone" name="phone" value="<%= loggedInUser.getPhone() %>" required>
              </div>
            </div>
            <div class="form-group" style="grid-column: span 2;">
              <label for="edit-address">Delivery Address</label>
              <div class="input-wrapper">
                <textarea id="edit-address" name="address" rows="3" required style="width: 100%; resize: vertical;"><%= loggedInUser.getAddress() %></textarea>
              </div>
            </div>

            <div style="grid-column: span 2; display: flex; gap: 12px; margin-top: 10px;">
              <button type="submit" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">
                Save Changes <i class="fa-solid fa-check"></i>
              </button>
              <button type="button" class="btn-secondary" id="cancel-edit-btn" style="padding: 10px 20px; font-size: 14px;">
                Cancel
              </button>
            </div>
          </form>
        </div>
      </section>
    </div>
  </div>
</main>

<%@ include file="footer.jsp" %>

<script src="${pageContext.request.contextPath}/js/profile.js"></script>
