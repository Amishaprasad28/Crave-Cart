<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Category" %>
<%@ page import="java.util.List" %>
<%@ include file="admin-header.jsp" %>

<div class="row justify-content-center">
    <div class="col-md-6">
        <div class="card shadow-sm">
            <div class="card-body p-4">
                <h4 class="mb-3">Add New Food Item</h4>

                <form action="${pageContext.request.contextPath}/admin" method="post" onsubmit="return validateAddFoodForm()">
                    <input type="hidden" name="action" value="addFood">

                    <div class="mb-3">
                        <label class="form-label">Name</label>
                        <input type="text" id="foodName" name="name" class="form-control">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <textarea id="foodDescription" name="description" class="form-control"></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Price (Rs.)</label>
                        <input type="number" id="foodPrice" name="price" step="0.01" min="0" class="form-control">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Category</label>
                        <select name="categoryId" class="form-select">
                            <%
                                List<Category> categories = (List<Category>) request.getAttribute("categories");
                                if (categories != null) {
                                    for (Category c : categories) {
                            %>
                                <option value="<%= c.getId() %>"><%= c.getName() %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Image filename (e.g. pizza.jpg)</label>
                        <input type="text" id="foodImage" name="image" class="form-control">
                    </div>
                    <div class="mb-3 form-check">
                        <input type="checkbox" name="isVeg" class="form-check-input" id="foodIsVeg">
                        <label class="form-check-label" for="foodIsVeg">Vegetarian</label>
                    </div>

                    <div id="formError" class="text-danger mb-2"></div>
                    <button type="submit" class="btn btn-primary">Add Food</button>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="admin-footer.jsp" %>