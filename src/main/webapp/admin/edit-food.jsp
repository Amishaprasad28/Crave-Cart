<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Food" %>
<%@ page import="model.Category" %>
<%@ page import="java.util.List" %>
<%@ include file="admin-header.jsp" %>

<%
    Food food = (Food) request.getAttribute("food");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
%>

<% if (food == null) { %>
    <p class="text-muted">Food item not found.</p>
<% } else { %>

<div class="row justify-content-center">
    <div class="col-md-6">
        <div class="card shadow-sm">
            <div class="card-body p-4">
                <h4 class="mb-3">Edit Food Item</h4>

                <form action="${pageContext.request.contextPath}/admin" method="post" onsubmit="return validateAddFoodForm()">
                    <input type="hidden" name="action" value="editFood">
                    <input type="hidden" name="id" value="<%= food.getId() %>">

                    <div class="mb-3">
                        <label class="form-label">Name</label>
                        <input type="text" id="foodName" name="name" class="form-control" value="<%= food.getName() %>">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <textarea id="foodDescription" name="description" class="form-control"><%= food.getDescription() %></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Price (Rs.)</label>
                        <input type="number" id="foodPrice" name="price" step="0.01" min="0" class="form-control" value="<%= food.getPrice() %>">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Category</label>
                        <select name="categoryId" class="form-select">
                            <%
                                if (categories != null) {
                                    for (Category c : categories) {
                                        String selected = (c.getId() == food.getCategoryId()) ? "selected" : "";
                            %>
                                <option value="<%= c.getId() %>" <%= selected %>><%= c.getName() %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Image filename</label>
                        <input type="text" id="foodImage" name="image" class="form-control" value="<%= food.getImage() %>">
                    </div>
                    <div class="mb-3 form-check">
                        <input type="checkbox" name="isVeg" class="form-check-input" id="foodIsVeg" <%= food.isVeg() ? "checked" : "" %>>
                        <label class="form-check-label" for="foodIsVeg">Vegetarian</label>
                    </div>
                    <div class="mb-3 form-check">
                        <input type="checkbox" name="available" class="form-check-input" <%= food.isAvailable() ? "checked" : "" %>>
                        <label class="form-check-label">Available</label>
                    </div>

                    <div id="formError" class="text-danger mb-2"></div>
                    <button type="submit" class="btn btn-primary">Save Changes</button>
                </form>
            </div>
        </div>
    </div>
</div>

<% } %>

<%@ include file="admin-footer.jsp" %>