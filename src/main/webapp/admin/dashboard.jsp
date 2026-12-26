<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ include file="admin-header.jsp" %>

<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
%>

<h2 class="mb-4">Welcome, Admin </h2>

<div class="row g-4">
    <div class="col-md-4">
        <div class="card shadow-sm text-center p-4">
            <h5>Manage Food</h5>
            <p class="text-muted small">View, edit, delete, and toggle availability of food items.</p>
            <a href="${pageContext.request.contextPath}/admin?action=manageFood" class="btn btn-outline-primary">Go</a>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card shadow-sm text-center p-4">
            <h5>Add Food</h5>
            <p class="text-muted small">Add a new item to the menu.</p>
            <a href="${pageContext.request.contextPath}/admin?action=addFoodForm" class="btn btn-outline-primary">Go</a>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card shadow-sm text-center p-4">
            <h5>View Orders</h5>
            <p class="text-muted small">See all customer orders and update their status.</p>
            <a href="${pageContext.request.contextPath}/admin?action=viewOrders" class="btn btn-outline-primary">Go</a>
        </div>
    </div>
</div>

<%@ include file="admin-footer.jsp" %>