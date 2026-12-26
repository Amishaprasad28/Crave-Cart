<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="model.Order" %>
<%@ page import="dao.OrderDAO" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    request.setAttribute("pageTitle", "Order Confirmed - CraveCart");
    request.setAttribute("pageDescription", "Thank you for ordering at CraveCart. Your delicious meal is on its way.");

    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int orderId = -1;
    try {
        orderId = Integer.parseInt(request.getParameter("orderId"));
    } catch (NumberFormatException e) {
        response.sendRedirect("menu.jsp");
        return;
    }

    OrderDAO orderDAO = new OrderDAO();
    Order order = orderDAO.getOrderById(orderId);

    // Make sure this order actually belongs to the logged-in user
    if (order == null || order.getUserId() != loggedInUser.getId()) {
        response.sendRedirect("menu.jsp");
        return;
    }
%>
<%@ include file="header.jsp" %>

<%
    String orderDateStr = "";
    if (order.getOrderDate() != null) {
        orderDateStr = order.getOrderDate().format(DateTimeFormatter.ofPattern("d MMM yyyy"));
    }

    String status = order.getStatus();
    boolean isCancelled = "CANCELLED".equals(status);

    // Real statuses your admin panel can set: PLACED, PREPARING, OUT_FOR_DELIVERY, DELIVERED.
    // (CraveCart's original design also had a "Confirmed" step - dropped since that status
    // doesn't exist in your database, only these 4 do.)
    int stepIndex = 1; // default PLACED
    if ("PREPARING".equals(status)) stepIndex = 2;
    else if ("OUT_FOR_DELIVERY".equals(status)) stepIndex = 3;
    else if ("DELIVERED".equals(status)) stepIndex = 4;

    int progressPercent = ((stepIndex - 1) * 100) / 3; // 0, 33, 66, 100
%>

<!-- 2. Main Order Confirmation Card Container -->
<main class="container" style="padding: 60px 0 80px 0;">
  <article class="confirmation-card">
    <% if (isCancelled) { %>
      <div class="confirmation-success-icon" style="color: var(--maroon);">
        <i class="fa-solid fa-circle-xmark"></i>
      </div>
      <h2>Order Cancelled</h2>
      <p class="subtitle">This order has been cancelled.</p>
    <% } else { %>
      <div class="confirmation-success-icon">
        <i class="fa-solid fa-circle-check"></i>
      </div>
      <h2>Order Confirmed! &#127881;</h2>
      <p class="subtitle">Your cravings are officially on the way.</p>
    <% } %>

    <!-- Receipt summary details card -->
    <div class="confirmation-receipt-details">
      <div class="confirmation-receipt-row">
        <label>Order ID</label>
        <span class="monospace">#<%= order.getId() %></span>
      </div>
      <div class="confirmation-receipt-row">
        <label>Order Date</label>
        <span><%= orderDateStr %></span>
      </div>
      <div class="confirmation-receipt-row">
        <label>Total Paid</label>
        <span class="price">&#8377;<%= order.getTotalAmount() %></span>
      </div>
      <div class="confirmation-receipt-row">
        <label>Payment Method</label>
        <span>Cash on Delivery (COD)</span>
      </div>
      <div class="confirmation-receipt-row">
        <label>Delivery Address</label>
        <span><%= order.getAddress() %></span>
      </div>
      <% if (!isCancelled) { %>
      <div class="confirmation-receipt-row">
        <label>Estimated Delivery</label>
        <span style="color: var(--maroon); font-weight: 700;">30&ndash;45 minutes</span>
      </div>
      <% } %>
    </div>

    <% if (!isCancelled) { %>
    <!-- Tracking Progress Timeline -->
    <div class="confirmation-timeline-container">
      <h4 style="font-size: 16px; margin-bottom: 24px; font-family: 'Fraunces', serif; text-align: left;">Order Status</h4>

      <div class="timeline-container">
        <div class="timeline-line"></div>
        <div class="timeline-line-progress" style="width: <%= progressPercent %>%;"></div>

        <div class="timeline-step <%= stepIndex >= 1 ? "active" : "" %>">
          <div class="timeline-circle"><i class="fa-solid fa-receipt"></i></div>
          <span class="timeline-label">Order Placed</span>
        </div>

        <div class="timeline-step <%= stepIndex >= 2 ? "active" : "" %>">
          <div class="timeline-circle"><i class="fa-solid fa-fire-burner"></i></div>
          <span class="timeline-label">Preparing</span>
        </div>

        <div class="timeline-step <%= stepIndex >= 3 ? "active" : "" %>">
          <div class="timeline-circle"><i class="fa-solid fa-motorcycle"></i></div>
          <span class="timeline-label">Out for Delivery</span>
        </div>

        <div class="timeline-step <%= stepIndex >= 4 ? "active" : "" %>">
          <div class="timeline-circle"><i class="fa-solid fa-circle-check"></i></div>
          <span class="timeline-label">Delivered</span>
        </div>
      </div>
    </div>
    <% } %>

    <!-- Actions Buttons -->
    <div class="confirmation-actions-container">
      <a href="${pageContext.request.contextPath}/order" class="btn-primary" style="display: inline-flex;">
        Track Order <i class="fa-solid fa-clock-rotate-left"></i>
      </a>
      <a href="${pageContext.request.contextPath}/menu.jsp" class="btn-secondary" style="display: inline-flex;">
        Continue Shopping <i class="fa-solid fa-utensils"></i>
      </a>
    </div>
  </article>
</main>

<%@ include file="footer.jsp" %>