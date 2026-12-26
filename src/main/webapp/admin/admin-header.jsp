<%@ page import="model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin - CraveCart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%
        User navUser = (User) session.getAttribute("loggedInUser");
    %>
    <nav class="navbar navbar-expand-lg navbar-light" style="background-color: #fdfbf7; border-bottom: 1px solid #f2ece4; padding: 12px 0;">
        <div class="container">
            <a href="${pageContext.request.contextPath}/" class="logo" aria-label="CraveCart Home" style="text-decoration: none; font-size: 1.25rem; font-weight: 700;">
              <i class="fa-solid fa-box-archive" style="color: #6b2d2f;"></i> <span style="color: #4a2e2b;">Crave</span><span style="color: #d4a373;">Cart</span>
            </a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto" style="gap: 15px;">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin" style="color: #4a2e2b; font-weight: 500;">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin?action=manageFood" style="color: #4a2e2b; font-weight: 500;">Manage Food</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin?action=addFoodForm" style="color: #4a2e2b; font-weight: 500;">Add Food</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin?action=viewOrders" style="color: #4a2e2b; font-weight: 500;">Orders</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/logout" style="color: #4a2e2b; font-weight: 500;">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
    <div class="container mt-4">