<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Food" %>
<%@ page import="java.util.List" %>
<%@ include file="admin-header.jsp" %>

<h2 class="mb-4">Manage Food Items</h2>

<%
    List<Food> foods = (List<Food>) request.getAttribute("foods");
%>

<table class="table table-bordered align-middle">
    <thead class="table-light">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Category</th>
            <th>Price</th>
            <th>Veg</th>
            <th>Available</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <%
            if (foods != null) {
                for (Food f : foods) {
        %>
        <tr>
            <td><%= f.getId() %></td>
            <td><%= f.getName() %></td>
            <td><%= f.getCategoryName() %></td>
            <td>Rs. <%= f.getPrice() %></td>
            <td>
                <span class="badge <%= f.isVeg() ? "badge-available" : "badge-unavailable" %>" style="color:black">
                    <%= f.isVeg() ? "Veg" : "Non-Veg" %>
                </span>
            </td>
            <td>
                <a href="${pageContext.request.contextPath}/admin?action=toggleAvailability&id=<%= f.getId() %>&current=<%= f.isAvailable() %>"
                   class="badge <%= f.isAvailable() ? "badge-available" : "badge-unavailable" %> text-decoration-none" style="color:black">
                    <%= f.isAvailable() ? "Yes" : "No" %>
                </a>
            </td>
            <td>
                <a href="${pageContext.request.contextPath}/admin?action=editFoodForm&id=<%= f.getId() %>" class="btn btn-sm btn-outline-primary">Edit</a>
                <a href="${pageContext.request.contextPath}/admin?action=deleteFood&id=<%= f.getId() %>"
                   class="btn btn-sm btn-outline-danger" onclick="return confirmDelete()">Delete</a>
            </td>
        </tr>
        <%
                }
            }
        %>
    </tbody>
</table>

<%@ include file="admin-footer.jsp" %>