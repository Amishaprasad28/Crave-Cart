<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Order" %>
<%@ page import="model.OrderItem" %>
<%@ page import="dao.FoodDAO" %>
<%@ page import="model.Food" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    request.setAttribute("pageTitle", "Order Details - CraveCart");
    request.setAttribute("pageDescription", "View the items, status, and receipt for this CraveCart order.");
%>
<%@ include file="header.jsp" %>

<%
    Order order = (Order) request.getAttribute("order");
    List<OrderItem> items = (List<OrderItem>) request.getAttribute("orderItems");
    FoodDAO foodDAO = new FoodDAO();

    String orderDateStr = "";
    if (order.getOrderDate() != null) {
        orderDateStr = order.getOrderDate().format(DateTimeFormatter.ofPattern("d MMM yyyy"));
    }

    String status = order.getStatus();
    boolean isCancelled = "CANCELLED".equals(status);

    int stepIndex = 1;
    if ("PREPARING".equals(status)) stepIndex = 2;
    else if ("OUT_FOR_DELIVERY".equals(status)) stepIndex = 3;
    else if ("DELIVERED".equals(status)) stepIndex = 4;
    int progressPercent = ((stepIndex - 1) * 100) / 3;
%>

<!-- 2. Breadcrumbs -->
<section class="menu-header-section" style="padding-bottom: 20px;">
  <div class="container">
    <div class="breadcrumb" role="navigation" aria-label="Breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a>
      <span>/</span>
      <a href="${pageContext.request.contextPath}/order">My Orders</a>
      <span>/</span>
      <span aria-current="page">Order #<%= order.getId() %></span>
    </div>
  </div>
</section>

<main class="container" style="padding-bottom: 80px;">
  <article class="confirmation-card">
    <h2>Order #<%= order.getId() %></h2>
    <p class="subtitle">Placed on <%= orderDateStr %></p>

    <!-- Items Ordered -->
    <div style="margin-top: 30px; text-align: left;">
      <h4 style="font-size: 16px; margin-bottom: 16px; font-family: 'Fraunces', serif;">Items Ordered</h4>
      <%
          for (OrderItem item : items) {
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
        <span class="checkout-item-subtotal">&#8377;<%= item.getPrice() * item.getQuantity() %></span>
      </div>
      <%
          }
      %>
    </div>

    <!-- Receipt summary -->
    <div class="confirmation-receipt-details" style="margin-top: 20px;">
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
    <% } else { %>
      <p style="color: var(--maroon); font-weight: 700; margin-top: 24px;">This order was cancelled.</p>
    <% } %>

    <!-- Actions -->
    <div class="confirmation-actions-container">
      <% if (!isCancelled) { %>
      <a href="${pageContext.request.contextPath}/order?action=reorder&id=<%= order.getId() %>" class="btn-primary" style="display: inline-flex;">
        Reorder <i class="fa-solid fa-arrow-rotate-right"></i>
      </a>
      <% } %>
      <a href="${pageContext.request.contextPath}/order" class="btn-secondary" style="display: inline-flex;">
        Back to My Orders <i class="fa-solid fa-clock-rotate-left"></i>
      </a>
    </div>
  </article>
</main>

<%@ include file="footer.jsp" %>