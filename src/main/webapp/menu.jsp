<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Food" %>
<%@ page import="model.Category" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("pageTitle", "CraveCart Menu - Find something delicious for every craving");
    request.setAttribute("pageDescription", "Browse our complete list of gourmet pizzas, burgers, biryanis, Hakka stir-fries, and beverages. Order today from CraveCart.");
%>
<%@ include file="header.jsp" %>

<%
    List<Food> foods = (List<Food>) request.getAttribute("foods");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    String selectedCategoryId = request.getParameter("categoryId");
    String keyword = request.getParameter("keyword");
    if (keyword == null) keyword = "";
%>

<!-- 2. Menu Page Header & Breadcrumb -->
<section class="menu-header-section">
  <div class="container">
    <div class="breadcrumb" role="navigation" aria-label="Breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a>
      <span>/</span>
      <span aria-current="page">Menu</span>
    </div>
    <div class="menu-header-title">
      <h1>Explore Our Menu</h1>
      <p>Find something delicious for every craving. Freshly prepared, boxed meticulously.</p>
    </div>
  </div>
</section>

<!-- 3. Search and Filter Area -->
<section class="search-section" style="margin-top: 0; padding-bottom: 30px;">
  <div class="container">
    <div class="menu-controls">
      <div class="controls-row-top">
        <!-- Search input: real GET form to /food -->
        <form action="${pageContext.request.contextPath}/food" method="get" class="menu-search-wrapper" style="flex: 1;">
          <i class="fa-solid fa-magnifying-glass"></i>
          <input type="text" name="keyword" id="menu-search" class="menu-search-input" placeholder="Search for pizza, burgers, biryani..." aria-label="Search food item by name" value="<%= keyword %>">
        </form>

        <!-- Sort Dropdown: client-side re-order of the cards already on the page -->
        <div class="sort-wrapper">
          <label for="menu-sort" class="sort-label">Sort By:</label>
          <select id="menu-sort" class="sort-select">
            <option value="default">Default</option>
            <option value="price-asc">Price: Low to High</option>
            <option value="price-desc">Price: High to Low</option>
          </select>
        </div>
      </div>

      <!-- Category Filter Row: real categories from the database -->
      <div class="category-filter-row" role="tablist" aria-label="Menu Categories">
        <a href="${pageContext.request.contextPath}/food" class="category-filter-btn <%= (selectedCategoryId == null || selectedCategoryId.trim().isEmpty()) ? "active" : "" %>" role="tab">All</a>
        <%
            if (categories != null) {
                for (Category c : categories) {
                    boolean isActive = String.valueOf(c.getId()).equals(selectedCategoryId);
        %>
        <a href="${pageContext.request.contextPath}/food?categoryId=<%= c.getId() %>" class="category-filter-btn <%= isActive ? "active" : "" %>" role="tab"><%= c.getName() %></a>
        <%
                }
            }
        %>
      </div>
    </div>
  </div>
</section>

<!-- 4. Food Grid: rendered server-side from real data -->
<main class="featured" style="padding-top: 0; padding-bottom: 80px;">
  <div class="container">
    <div class="featured-grid menu-page-grid" id="menu-grid">
      <% if (foods == null || foods.isEmpty()) { %>
        <div class="empty-state" style="grid-column: 1 / -1; text-align: center; padding: 60px 20px;">
          <i class="fa-solid fa-cookie-bite" style="font-size: 64px; color: var(--steel); opacity: 0.5; margin-bottom: 20px; display: block;"></i>
          <h3>No delicacies found</h3>
          <p style="color: var(--steel); margin-top: 8px;">Try adjusting your search or category filter.</p>
        </div>
      <% } else {
          for (Food f : foods) {
              String vegClass = f.isVeg() ? "badge-veg" : "badge-nonveg";
              String vegText = f.isVeg() ? "Veg" : "Non-Veg";
      %>
        <article class="dish-card" data-price="<%= f.getPrice() %>">
          <div class="dish-img-container">
            <a href="${pageContext.request.contextPath}/food?action=details&id=<%= f.getId() %>" class="dish-img-link">
              <img src="${pageContext.request.contextPath}/images/<%= f.getImage() %>" alt="<%= f.getName() %>" class="dish-img" loading="lazy">
            </a>
            <div class="dish-badges">
              <span class="<%= vegClass %>"><%= vegText %></span>
              <% if (!f.isAvailable()) { %>
                <span class="badge-tag" style="background: #999;">Unavailable</span>
              <% } %>
            </div>
          </div>
          <div class="dish-content">
            <div class="dish-meta">
              <span><%= f.getCategoryName() %></span>
            </div>
            <h3><a href="${pageContext.request.contextPath}/food?action=details&id=<%= f.getId() %>"><%= f.getName() %></a></h3>
            <p class="dish-desc"><%= f.getDescription() %></p>
            <div class="dish-footer">
              <span class="dish-price price">&#8377;<%= f.getPrice() %></span>
              <% if (f.isAvailable()) { %>
                <form action="${pageContext.request.contextPath}/cart" method="post" style="margin: 0;">
                  <input type="hidden" name="foodId" value="<%= f.getId() %>">
                  <input type="hidden" name="quantity" value="1">
                  <button type="submit" class="btn-add-cart" aria-label="Add <%= f.getName() %> to Cart">
                    <i class="fa-solid fa-plus"></i>
                  </button>
                </form>
              <% } else { %>
                <button class="btn-add-cart" disabled style="opacity: 0.5; cursor: not-allowed;" aria-label="Unavailable">
                  <i class="fa-solid fa-ban"></i>
                </button>
              <% } %>
            </div>
          </div>
        </article>
      <%
          }
      } %>
    </div>
  </div>
</main>

<%@ include file="footer.jsp" %>

<script src="${pageContext.request.contextPath}/js/menu.js"></script>