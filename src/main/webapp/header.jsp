<%@ page import="model.User" %>
<%@ page import="model.CartItem" %>
<%@ page import="java.util.List" %>
<%
    String pageTitle = (request.getAttribute("pageTitle") != null) ? (String) request.getAttribute("pageTitle") : "CraveCart - Your cravings, one box away.";
    String pageDescription = (request.getAttribute("pageDescription") != null) ? (String) request.getAttribute("pageDescription") : "Order pizzas, burgers, biryanis, and desserts from CraveCart.";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><%= pageTitle %></title>
  <meta name="description" content="<%= pageDescription %>">
  <!-- FontAwesome Icon CDN -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <!-- Stylesheets -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
</head>
<body>

<%
    User navUser = (User) session.getAttribute("loggedInUser");

    @SuppressWarnings("unchecked")
    List<CartItem> navCart = (List<CartItem>) session.getAttribute("cart");
    int navCartCount = 0;
    if (navCart != null) {
        for (CartItem item : navCart) {
            navCartCount += item.getQuantity();
        }
    }

    String navCurrentPage = request.getServletPath();
%>

<!-- 1. Navigation Bar -->
<header class="header">
  <div class="container nav-container">
    <a href="${pageContext.request.contextPath}/" class="logo" aria-label="CraveCart Home">
      <i class="fa-solid fa-box-archive"></i> Crave<span>Cart</span>
    </a>

    <nav aria-label="Primary Navigation">
      <ul class="nav-links">
        <li><a href="${pageContext.request.contextPath}/" <%= "/index.jsp".equals(navCurrentPage) ? "class=\"active\"" : "" %>>Home</a></li>
        <li><a href="${pageContext.request.contextPath}/menu.jsp" <%= "/menu.jsp".equals(navCurrentPage) ? "class=\"active\"" : "" %>>Menu</a></li>
        <li><a href="${pageContext.request.contextPath}/offers.jsp" <%= "/offers.jsp".equals(navCurrentPage) ? "class=\"active\"" : "" %>>Offers</a></li>
        <li><a href="${pageContext.request.contextPath}/#why-choose">About</a></li>
        <li><a href="${pageContext.request.contextPath}/#footer">Contact</a></li>
      </ul>
    </nav>

    <div class="header-actions">
      <a href="${pageContext.request.contextPath}/cart" class="btn-icon" aria-label="Shopping Cart">
        <i class="fa-solid fa-bag-shopping"></i>
        <span class="cart-count"><%= navCartCount %></span>
      </a>

      <% if (navUser != null) { %>
        <a href="${pageContext.request.contextPath}/profile.jsp" class="btn-icon" id="nav-profile-btn" aria-label="My Account">
          <i class="fa-solid fa-circle-user" style="font-size: 24px; color: var(--maroon);"></i>
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="btn-secondary" style="padding: 8px 18px; font-size: 14px;">Logout</a>
      <% } else { %>
        <a href="${pageContext.request.contextPath}/login.jsp" class="btn-primary" id="nav-login-btn">
          <i class="fa-solid fa-arrow-right-to-bracket"></i> Login
        </a>
      <% } %>

      <button class="menu-toggle" aria-label="Toggle Navigation Menu">
        <span></span>
        <span></span>
        <span></span>
      </button>
    </div>
  </div>
</header>