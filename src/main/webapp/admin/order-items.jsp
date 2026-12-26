<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.OrderItem" %>
<%@ page import="java.util.List" %>
<%@ include file="admin-header.jsp" %>

<a href="${pageContext.request.contextPath}/admin?action=viewOrders" class="btn btn-sm btn-outline-secondary mb-3">&larr; Back to All Orders</a>

<h4>Order #<%= request.getAttribute("orderId") %> - Items</h4>

<%
    List<OrderItem> items = (List<OrderItem>) request.getAttribute("orderItems");
%>

<% if (items == null || items.isEmpty()) { %>
    <p class="text-muted">No items found.</p>
<% } else { %>

<table class="table table-bordered">
    <thead class="table-light">
        <tr>
            <th>Food</th>
            <th>Quantity</th>
            <th>Price</th>
            <th>Subtotal</th>
        </tr>
    </thead>
    <tbody>
        <%
            for (OrderItem item : items) {
        %>
        <tr>
            <td><%= item.getFoodName() %></td>
            <td><%= item.getQuantity() %></td>
            <td>Rs. <%= item.getPrice() %></td>
            <td>Rs. <%= item.getQuantity() * item.getPrice() %></td>
        </tr>
        <%
            }
        %>
    </tbody>
</table>

<% } %>

<%@ include file="admin-footer.jsp" %>