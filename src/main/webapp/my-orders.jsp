<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Order" %>
<%@ page import="model.OrderItem" %>
<%@ page import="dao.OrderDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%

    request.setAttribute("pageTitle", "My Orders - CraveCart");
    request.setAttribute("pageDescription", "Track your CraveCart orders and reorder your favorite meals.");
%>
<%@ include file="header.jsp" %>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    OrderDAO orderDAOforItems = new OrderDAO();
    DateTimeFormatter fmt = DateTimeFormatter.ofPattern("d MMM yyyy");
%>

<!-- 2. Orders Header Area -->
<section class="menu-header-section" style="padding-bottom: 20px;">
  <div class="container">
    <div class="breadcrumb" role="navigation" aria-label="Breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a>
      <span>/</span>
      <span aria-current="page">My Orders</span>
    </div>
    <div class="menu-header-title">
      <h1>My Orders</h1>
      <p>Track your cravings from order to doorstep.</p>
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
            <a href="${pageContext.request.contextPath}/profile.jsp" class="sidebar-link">
              <i class="fa-solid fa-user"></i> Profile
            </a>
          </li>
          <li>
            <a href="${pageContext.request.contextPath}/order" class="sidebar-link active">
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
      <% if (orders == null || orders.isEmpty()) { %>
        <div id="empty-orders-state" style="text-align: center; padding: 80px 20px;">
          <div style="font-size: 80px; color: var(--steel); margin-bottom: 24px; opacity: 0.5;">
            <i class="fa-solid fa-box-open"></i>
          </div>
          <h2>Your order history is empty</h2>
          <p style="color: var(--steel); margin: 12px 0 30px 0; font-size: 16px;">Once you place your first order, your delicious journey will appear here.</p>
          <a href="${pageContext.request.contextPath}/menu.jsp" class="btn-primary" style="display: inline-flex;">
            Explore Menu <i class="fa-solid fa-utensils"></i>
          </a>
        </div>
      <% } else { %>
        <div class="orders-list-container" id="orders-list">
          <%
              for (Order o : orders) {
                  List<OrderItem> items = orderDAOforItems.getOrderItems(o.getId());
                  StringBuilder itemsSummary = new StringBuilder();
                  for (int i = 0; i < items.size(); i++) {
                      OrderItem oi = items.get(i);
                      if (i > 0) itemsSummary.append(", ");
                      itemsSummary.append(oi.getQuantity()).append("x ").append(oi.getFoodName());
                  }

                  String status = o.getStatus();
                  String badgeClass;
                  String badgeStyle = "";
                  switch (status) {
                      case "PREPARING": badgeClass = "preparing"; break;
                      case "OUT_FOR_DELIVERY": badgeClass = "out-for-delivery"; break;
                      case "DELIVERED": badgeClass = "delivered"; break;
                      case "CANCELLED": badgeClass = ""; badgeStyle = "background: var(--maroon); color: #fff;"; break;
                      default: badgeClass = "placed";
                  }
                  String badgeLabel = status.replace("_", " ");
                  String dateStr = (o.getOrderDate() != null) ? o.getOrderDate().format(fmt) : "";
          %>
          <article class="order-history-card">
            <div class="order-card-header">
              <div class="order-header-meta">
                <div class="order-meta-item">
                  <label>Order ID</label>
                  <span class="monospace">#<%= o.getId() %></span>
                </div>
                <div class="order-meta-item">
                  <label>Date Placed</label>
                  <span><%= dateStr %></span>
                </div>
                <div class="order-meta-item">
                  <label>Total Paid</label>
                  <span class="price">&#8377;<%= o.getTotalAmount() %></span>
                </div>
              </div>
              <span class="order-status-badge <%= badgeClass %>" style="<%= badgeStyle %>"><%= badgeLabel %></span>
            </div>
            <div class="order-card-body">
              <div class="order-items-summary">
                <h4><%= items.size() %> Delicious Item(s)</h4>
                <p><%= itemsSummary.toString() %></p>
              </div>
              <div class="order-card-actions">
                <a href="${pageContext.request.contextPath}/order?action=details&id=<%= o.getId() %>" class="btn-secondary" style="padding: 10px 16px; font-size: 13px;">
                  View Details <i class="fa-solid fa-clock-rotate-left"></i>
                </a>
                <% if (!"CANCELLED".equals(status)) { %>
                <a href="${pageContext.request.contextPath}/order?action=reorder&id=<%= o.getId() %>" class="btn-primary" style="padding: 10px 16px; font-size: 13px; background-color: var(--leaf); border-color: var(--leaf);">
                  Reorder <i class="fa-solid fa-arrow-rotate-right"></i>
                </a>
                <% } %>
              </div>
            </div>
          </article>
          <%
              }
          %>
        </div>
      <% } %>
    </div>
  </div>
</main>

<%@ include file="footer.jsp" %>

<script src="${pageContext.request.contextPath}/js/orders.js"></script>