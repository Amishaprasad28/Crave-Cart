<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.CartItem" %>
<%@ page import="model.Food" %>
<%@ page import="dao.FoodDAO" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("pageTitle", "Your Cart - CraveBox");
    request.setAttribute("pageDescription", "Review your gourmet delicacies inside your CraveBox cart before completing your checkout.");
%>
<%@ include file="header.jsp" %>

<%
    List<CartItem> cart = (List<CartItem>) request.getAttribute("cart");
    Double cartTotalObj = (Double) request.getAttribute("cartTotal");
    double subtotal = (cartTotalObj != null) ? cartTotalObj : 0;
    double delivery = (subtotal >= 500 || subtotal == 0) ? 0 : 40;
    double total = subtotal + delivery;

    FoodDAO foodDAO = new FoodDAO();
%>

<!-- 2. Cart Header -->
<section class="menu-header-section" style="padding-bottom: 20px;">
  <div class="container">
    <div class="breadcrumb" role="navigation" aria-label="Breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a>
      <span>/</span>
      <span aria-current="page">Cart</span>
    </div>
    <div class="menu-header-title">
      <h1>Your Cart</h1>
      <p>Review your cravings before checkout.</p>
    </div>
  </div>
</section>

<!-- 3. Cart Grid Area -->
<main class="container" style="padding-bottom: 80px;">
  <% if (cart == null || cart.isEmpty()) { %>
    <!-- Empty State -->
    <div id="cart-empty-state" style="text-align: center; padding: 100px 20px;">
      <div style="font-size: 80px; color: var(--turmeric); margin-bottom: 24px;">
        <i class="fa-solid fa-basket-shopping"></i>
      </div>
      <h2>Your cart is empty</h2>
      <p style="color: var(--steel); margin: 12px 0 30px 0; font-size: 16px;">Looks like you haven't added anything to your Thali box yet.</p>
      <a href="${pageContext.request.contextPath}/menu.jsp" class="btn-primary" style="display: inline-flex; margin-top: 10px;">
        Explore Menu <i class="fa-solid fa-utensils"></i>
      </a>
    </div>
  <% } else { %>
    <!-- Active State Grid -->
    <div class="cart-grid" id="cart-main-grid">
      <!-- Left Column: Items List -->
      <section class="cart-items-container" id="cart-items" aria-label="Cart Items">
        <%
            for (CartItem item : cart) {
                Food food = foodDAO.getFoodById(item.getFoodId());
                String image = (food != null) ? food.getImage() : "";
                String description = (food != null) ? food.getDescription() : "";
                boolean isVeg = (food != null) && food.isVeg();
                String vegClass = isVeg ? "badge-veg" : "badge-nonveg";
                String vegText = isVeg ? "Veg" : "Non-Veg";
        %>
        <article class="cart-item-card">
          <img src="${pageContext.request.contextPath}/images/<%= image %>" alt="<%= item.getFoodName() %>" class="cart-item-img" loading="lazy">
          <div class="cart-item-info">
            <div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap;">
              <h3><%= item.getFoodName() %></h3>
              <span class="<%= vegClass %>" style="padding: 2px 6px; font-size: 9px;"><%= vegText %></span>
            </div>
            <p><%= description %></p>
            <a href="${pageContext.request.contextPath}/cart?action=remove&foodId=<%= item.getFoodId() %>" class="btn-remove-item" onclick="return confirm('Remove this item from your cart?');">
              <i class="fa-solid fa-trash-can"></i> Remove
            </a>
          </div>
          <div class="cart-item-controls">
            <div class="quantity-controller">
              <a href="${pageContext.request.contextPath}/cart?action=decrease&foodId=<%= item.getFoodId() %>" class="quantity-btn dec-btn" aria-label="Decrease quantity">&minus;</a>
              <span class="quantity-val"><%= item.getQuantity() %></span>
              <a href="${pageContext.request.contextPath}/cart?action=increase&foodId=<%= item.getFoodId() %>" class="quantity-btn inc-btn" aria-label="Increase quantity">+</a>
            </div>
            <div class="cart-item-price-info">
              <span class="cart-item-subtotal">&#8377;<%= item.getSubtotal() %></span>
              <span style="font-size: 12px; color: var(--steel);">&#8377;<%= item.getPrice() %> each</span>
            </div>
          </div>
        </article>
        <%
            }
        %>
      </section>

      <!-- Right Column: Order Summary Card -->
      <aside class="cart-summary-container" aria-label="Order Summary">
        <div class="summary-card">
          <h3>Order Summary</h3>

          <div class="summary-row">
            <span>Subtotal</span>
            <span id="summary-subtotal">&#8377;<%= subtotal %></span>
          </div>

          <div class="summary-row">
            <span>Delivery Fee</span>
            <span id="summary-delivery"><%= delivery == 0 ? "FREE" : "&#8377;" + delivery %></span>
          </div>

          <div class="summary-row discount-row" style="display: none;" id="summary-discount-container">
            <span>Discount Applied</span>
            <span id="summary-discount">-&#8377;0</span>
          </div>

          <div class="summary-row total-row">
            <span>Total</span>
            <span id="summary-total">&#8377;<%= total %></span>
          </div>

          <!-- Coupon Input: front-end preview only, see note below -->
          <div class="coupon-section">
            <label for="coupon-input" class="coupon-label">Have a Coupon?</label>
            <form class="coupon-form" id="coupon-form">
              <input type="text" id="coupon-input" class="coupon-input" placeholder="e.g. CRAVE20" aria-label="Enter coupon code">
              <button type="submit" class="btn-coupon-apply">Apply</button>
            </form>
            <span class="coupon-message" id="coupon-message"></span>
          </div>

          <a href="${pageContext.request.contextPath}/checkout.jsp" class="btn-primary" id="btn-checkout" style="width: 100%; justify-content: center; text-decoration: none;">
            Proceed to Checkout <i class="fa-solid fa-circle-arrow-right"></i>
          </a>

          <a href="${pageContext.request.contextPath}/menu.jsp" class="continue-shopping">
            <i class="fa-solid fa-arrow-left"></i> Continue Shopping
          </a>
        </div>
      </aside>
    </div>
  <% } %>
</main>

<%@ include file="footer.jsp" %>

<script>
  // Real values computed server-side from your actual cart - used by cart.js
  // to show a live discount/total preview when a coupon code is applied.
  const cartSubtotal = <%= subtotal %>;
  const cartDelivery = <%= delivery %>;
</script>
<script src="${pageContext.request.contextPath}/js/cart.js"></script>