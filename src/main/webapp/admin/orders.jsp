<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Order" %>
<%@ page import="java.util.List" %>
<%@ include file="admin-header.jsp" %>

<h2 class="mb-4">All Customer Orders</h2>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<% if (orders == null || orders.isEmpty()) { %>
    <p class="text-muted">No orders placed yet.</p>
<% } else { %>

<table class="table table-bordered align-middle">
    <thead class="table-light">
        <tr>
            <th>Order ID</th>
            <th>User ID</th>
            <th>Date</th>
            <th>Total</th>
            <th>Address</th>
            <th>Status</th>
            <th>Items</th>
            <th>Update Status</th>
        </tr>
    </thead>
    <tbody>
        <%
            for (Order o : orders) {
        %>
        <tr>
            <td>#<%= o.getId() %></td>
            <td><%= o.getUserId() %></td>
            <td><%= o.getOrderDate() %></td>
            <td>Rs. <%= o.getTotalAmount() %></td>
            <td><%= o.getAddress() %></td>
            <td><span class="badge bg-info text-dark"><%= o.getStatus() %></span></td>
            <td><a href="${pageContext.request.contextPath}/admin?action=viewOrderItems&id=<%= o.getId() %>" class="btn btn-sm btn-outline-primary">View</a></td>
            <td>
                <form action="${pageContext.request.contextPath}/admin" method="post" class="d-flex gap-1">
                    <input type="hidden" name="action" value="updateOrderStatus">
                    <input type="hidden" name="orderId" value="<%= o.getId() %>">
                    <select name="status" class="form-select form-select-sm">
                        <option value="PLACED" <%= "PLACED".equals(o.getStatus()) ? "selected" : "" %>>PLACED</option>
                        <option value="PREPARING" <%= "PREPARING".equals(o.getStatus()) ? "selected" : "" %>>PREPARING</option>
                        <option value="OUT_FOR_DELIVERY" <%= "OUT_FOR_DELIVERY".equals(o.getStatus()) ? "selected" : "" %>>OUT_FOR_DELIVERY</option>
                        <option value="DELIVERED" <%= "DELIVERED".equals(o.getStatus()) ? "selected" : "" %>>DELIVERED</option>
                        <option value="CANCELLED" <%= "CANCELLED".equals(o.getStatus()) ? "selected" : "" %>>CANCELLED</option>
                    </select>
                    <button type="submit" class="btn btn-sm btn-success">Update</button>
                </form>
            </td>
        </tr>
        <%
            }
        %>
    </tbody>
</table>

<% } %>

<%@ include file="admin-footer.jsp" %>