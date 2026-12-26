<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="model.CartItem" %>
<%@ page import="model.Food" %>
<%@ page import="dao.FoodDAO" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("pageTitle", "Checkout - CraveBox");
    request.setAttribute("pageDescription", "Securely complete your CraveBox food order. Review your delicacies and confirm your delivery address.");

    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<CartItem> checkoutCart = (List<CartItem>) session.getAttribute("cart");
    if (checkoutCart == null || checkoutCart.isEmpty()) {
        response.sendRedirect("cart");
        return;
    }
%>
<%@ include file="header.jsp" %>

<%
    double subtotal = 0;
    for (CartItem item : checkoutCart) {
        subtotal += item.getSubtotal();
    }
    double delivery = (subtotal >= 500) ? 0 : 40;
    double total = subtotal + delivery;

    FoodDAO foodDAO = new FoodDAO();
    String checkoutErrorMessage = (String) request.getAttribute("errorMessage");
%>

<!-- 2. Checkout Header Area -->
<section class="menu-header-section" style="padding-bottom: 20px;">
  <div class="container">
    <div class="breadcrumb" role="navigation" aria-label="Breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a>
      <span>/</span>
      <a href="${pageContext.request.contextPath}/cart">Cart</a>
      <span>/</span>
      <span aria-current="page">Checkout</span>
    </div>
    <div class="menu-header-title">
      <h1>Secure Checkout</h1>
      <p>Confirm your delivery address to complete your order.</p>
    </div>
  </div>
</section>

<!-- 3. Checkout Grid Container -->
<main class="container" style="padding-bottom: 80px;">
  <% if (checkoutErrorMessage != null) { %>
    <div class="alert-banner alert-error" style="margin-bottom: 20px; padding: 12px 16px; border-radius: 8px; background: #fdecea; color: #c0392b; font-size: 14px;">
      <%= checkoutErrorMessage %>
    </div>
  <% } %>

  <form class="checkout-grid" id="checkout-form" action="${pageContext.request.contextPath}/order" method="post">
    <!-- Left Column: Delivery & Payment Details -->
    <div style="display: flex; flex-direction: column; gap: 30px;">

      <!-- Ordering As Card -->
      <div class="checkout-card">
        <h3>&#128100; Ordering As</h3>
        <p style="color: var(--steel); font-size: 14px; line-height: 1.6;">
          <strong><%= loggedInUser.getName() %></strong><br>
          <%= loggedInUser.getEmail() %> &middot; <%= loggedInUser.getPhone() %>
        </p>
      </div>

      <!-- Delivery Address Card -->
      <div class="checkout-card">
        <h3>&#128666; Delivery Address</h3>
        <div class="form-group">
          <label for="checkout-address">Full delivery address</label>
          <div class="input-wrapper">
            <textarea id="checkout-address" name="address" rows="4" placeholder="House no., street, area, city, PIN" required style="width: 100%; resize: vertical;"><%= loggedInUser.getAddress() %></textarea>
          </div>
        </div>
      </div>

      <!-- Payment Selection Card (visual only - COD is the only method wired up) -->
      <div class="checkout-card">
        <h3>&#128179; Payment Method</h3>
        <div class="payment-method-selector">
          <div class="payment-option-card active" id="option-cod">
            <div style="display: flex; align-items: center; gap: 14px;">
              <input type="radio" id="pay-cod" checked>
              <div style="display: flex; flex-direction: column;">
                <label for="pay-cod" style="font-size: 15px; font-weight: 700; cursor: pointer; color: var(--charcoal);">Cash on Delivery (COD)</label>
                <span style="font-size: 12px; color: var(--steel);">Pay in cash or digital scan upon parcel arrival.</span>
              </div>
            </div>
            <i class="fa-solid fa-money-bill-wave" style="font-size: 20px; color: var(--leaf);"></i>
          </div>

          <div class="payment-option-card disabled" id="option-online">
            <div style="display: flex; align-items: center; gap: 14px;">
              <input type="radio" id="pay-online" disabled>
              <div style="display: flex; flex-direction: column;">
                <label for="pay-online" style="font-size: 15px; font-weight: 700; cursor: not-allowed; color: var(--steel);">Card / UPI / NetBanking (Coming Soon)</label>
                <span style="font-size: 12px; color: var(--steel);">Pay online securely. Gateway will be hooked later.</span>
              </div>
            </div>
            <i class="fa-solid fa-credit-card" style="font-size: 20px; color: var(--steel);"></i>
          </div>
        </div>
      </div>
    </div>

    <!-- Right Column: Order Summary & Place Order -->
    <div style="display: flex; flex-direction: column; gap: 30px;">
      <div class="checkout-card" style="position: sticky; top: 100px;">
        <h3>&#128203; Order Summary</h3>

        <div class="checkout-items-summary-list" id="checkout-items-list">
          <%
              for (CartItem item : checkoutCart) {
                  Food food = foodDAO.getFoodById(item.getFoodId());
                  String image = (food != null) ? food.getImage() : "";
          %>
          <div class="checkout-item-row">
            <div class="checkout-item-details-left">
              <img src="${pageContext.request.contextPath}/images/<%= image %>" alt="<%= item.getFoodName() %>" class="checkout-item-img">
              <div class="checkout-item-text">
                <h4><%= item.getFoodName() %></h4>
                <span>&#8377;<%= item.getPrice() %> x <%= item.getQuantity() %></span>
              </div>
            </div>
            <span class="checkout-item-subtotal">&#8377;<%= item.getSubtotal() %></span>
          </div>
          <%
              }
          %>
        </div>

        <div style="display: flex; flex-direction: column; gap: 12px; margin-top: 14px; border-top: 1px dashed rgba(140, 131, 120, 0.2); padding-top: 16px;">
          <div class="summary-row" style="font-size: 14px;">
            <span>Subtotal</span>
            <span><%= "\u20B9" + subtotal %></span>
          </div>
          <div class="summary-row" style="font-size: 14px;">
            <span>Delivery Charge</span>
            <span><%= delivery == 0 ? "FREE" : "\u20B9" + delivery %></span>
          </div>
          <div class="summary-row total-row" style="font-size: 18px; border-top: 1px dashed rgba(140,131,120,0.25); padding-top: 14px;">
            <span>Total Amount</span>
            <span style="font-size: 22px;"><%= "\u20B9" + total %></span>
          </div>
        </div>

        <button type="submit" class="btn-primary checkout-submit-btn" id="btn-place-order" style="margin-top: 16px;">
          Place Order <i class="fa-solid fa-circle-check"></i>
        </button>
      </div>
    </div>
  </form>
</main>

<%@ include file="footer.jsp" %>

<script src="${pageContext.request.contextPath}/js/checkout.js"></script>