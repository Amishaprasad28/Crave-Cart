<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    request.setAttribute("pageTitle", "Special Offers & Discounts - CraveCart");
    request.setAttribute("pageDescription", "Discover active food coupon codes, discount deals, and free delivery offers at CraveCart. Save on your next gourmet pizza or burger order.");
%>
<%@ include file="header.jsp" %>

<!-- 2. Offers Page Header -->
<section class="menu-header-section" style="padding-bottom: 20px;">
  <div class="container">
    <div class="breadcrumb" role="navigation" aria-label="Breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a>
      <span>/</span>
      <span aria-current="page">Offers</span>
    </div>
    <div class="menu-header-title">
      <h1>Special Offers</h1>
      <p>More cravings. More savings.</p>
    </div>
  </div>
</section>

<!-- 3. Offers Grid Area -->
<main class="container" style="padding-bottom: 80px;">
  <div class="offers-grid">
    <!-- 1. 20% OFF Coupon -->
    <article class="offer-card">
      <div class="offer-card-icon">
        <i class="fa-solid fa-percentage"></i>
      </div>
      <div class="offer-card-content">
        <h3>20% OFF</h3>
        <p>Get a flat 20% discount on your order subtotal. Applicable on all pizzas, curries, and sides.</p>
        <div class="coupon-display-box">
          <span class="coupon-code-text">CRAVE20</span>
          <button class="btn-copy-code" data-code="CRAVE20">Copy Code</button>
        </div>
      </div>
    </article>

    <!-- 2. Rs.50 OFF Coupon -->
    <article class="offer-card">
      <div class="offer-card-icon">
        <i class="fa-solid fa-tags"></i>
      </div>
      <div class="offer-card-content">
        <h3>&#8377;50 OFF</h3>
        <p>Perfect for your first craving. Get a flat &#8377;50 discount on your order. Minimum order value is &#8377;150.</p>
        <div class="coupon-display-box">
          <span class="coupon-code-text">WELCOME50</span>
          <button class="btn-copy-code" data-code="WELCOME50">Copy Code</button>
        </div>
      </div>
    </article>

    <!-- 3. Free Delivery Info - matches the real >=500 free-delivery logic used on cart/checkout -->
    <article class="offer-card">
      <div class="offer-card-icon">
        <i class="fa-solid fa-truck-fast"></i>
      </div>
      <div class="offer-card-content">
        <h3>FREE DELIVERY</h3>
        <p>Enjoy free home delivery on all orders above &#8377;500. No coupon code required, auto-applied at checkout.</p>
        <div style="margin-top: 14px;">
          <a href="${pageContext.request.contextPath}/menu.jsp" class="btn-primary" style="padding: 10px 20px; font-size: 14px;">
            Order Now <i class="fa-solid fa-utensils"></i>
          </a>
        </div>
      </div>
    </article>

    <!-- 4. Weekend Special Coupon -->
    <article class="offer-card">
      <div class="offer-card-icon">
        <i class="fa-solid fa-calendar-days"></i>
      </div>
      <div class="offer-card-content">
        <h3>WEEKEND SPECIAL</h3>
        <p>Treat yourself on Saturdays and Sundays. Get &#8377;100 off on select boxes. Minimum order value is &#8377;600.</p>
        <div class="coupon-display-box">
          <span class="coupon-code-text">WEEKEND100</span>
          <button class="btn-copy-code" data-code="WEEKEND100">Copy Code</button>
        </div>
      </div>
    </article>
  </div>
</main>

<%@ include file="footer.jsp" %>

<script src="${pageContext.request.contextPath}/js/offers.js"></script>