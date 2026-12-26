<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Food" %>
<%@ page import="dao.FoodDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%
    Food food = (Food) request.getAttribute("food");

    request.setAttribute("pageTitle", (food != null ? food.getName() + " - CraveCart" : "Food Item Not Found - CraveCart"));
    request.setAttribute("pageDescription", (food != null ? food.getDescription() : "This food item could not be found."));
%>
<%@ include file="header.jsp" %>

<!-- 2. Breadcrumbs Header Area -->
<section class="menu-header-section" style="padding-bottom: 20px;">
  <div class="container">
    <div class="breadcrumb" role="navigation" aria-label="Breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a>
      <span>/</span>
      <a href="${pageContext.request.contextPath}/menu.jsp">Menu</a>
      <span>/</span>
      <span aria-current="page"><%= (food != null ? food.getName() : "Not Found") %></span>
    </div>
  </div>
</section>

<main class="container" style="padding-bottom: 80px;">
  <% if (food == null) { %>
    <div style="text-align: center; padding: 100px 20px;">
      <i class="fa-solid fa-triangle-exclamation" style="font-size: 64px; color: var(--turmeric); margin-bottom: 20px; display: block;"></i>
      <h2>Food item not found</h2>
      <p style="color: var(--steel); margin: 12px 0 30px 0;">This dish may have been removed from the menu.</p>
      <a href="${pageContext.request.contextPath}/menu.jsp" class="btn-primary" style="display: inline-flex;">Back to Menu <i class="fa-solid fa-utensils"></i></a>
    </div>
  <% } else {
      String vegClass = food.isVeg() ? "badge-veg" : "badge-nonveg";
      String vegText = food.isVeg() ? "Veg" : "Non-Veg";
  %>
  <div class="food-details-grid">
    <!-- Left side: Large Food Visual -->
    <section class="food-details-visual">
      <img src="${pageContext.request.contextPath}/images/<%= food.getImage() %>" alt="<%= food.getName() %>" class="food-details-img">
    </section>

    <!-- Right side: Info details -->
    <section class="food-details-info">
      <span class="food-details-category"><%= food.getCategoryName() %></span>

      <h1 class="food-details-title"><%= food.getName() %></h1>

      <!-- Dietary + availability badges -->
      <div class="dietary-badges-row">
        <span class="<%= vegClass %>"><%= vegText %></span>
        <% if (!food.isAvailable()) { %>
          <span class="badge-tag" style="background: #999;">Currently Unavailable</span>
        <% } %>
      </div>

      <!-- Price display -->
      <div class="food-details-price">&#8377;<%= food.getPrice() %></div>

      <!-- Description -->
      <p class="dish-desc" style="font-size: 15px; line-height: 1.6;"><%= food.getDescription() %></p>

      <% if (food.isAvailable()) { %>
      <!-- Actions Panel -->
      <form action="${pageContext.request.contextPath}/cart" method="post" class="details-action-area" id="details-form">
        <input type="hidden" name="foodId" value="<%= food.getId() %>">

        <div class="details-qty-controller">
          <button type="button" class="details-qty-btn" id="detail-qty-minus" aria-label="Decrease quantity">&minus;</button>
          <span class="details-qty-val" id="detail-qty-val">1</span>
          <button type="button" class="details-qty-btn" id="detail-qty-plus" aria-label="Increase quantity">+</button>
        </div>
        <!-- The real quantity value submitted with the form -->
        <input type="hidden" name="quantity" id="detail-qty-input" value="1">

        <div style="display: flex; gap: 12px; flex: 1;">
          <button type="submit" class="btn-secondary" style="flex: 1; height: 50px; justify-content: center;">
            Add to Cart <i class="fa-solid fa-cart-plus"></i>
          </button>
          <button type="submit" name="buyNow" value="true" class="btn-primary" style="flex: 1; height: 50px; justify-content: center;">
            Buy Now <i class="fa-solid fa-bag-shopping"></i>
          </button>
        </div>
      </form>
      <% } else { %>
        <button class="btn-secondary" disabled style="opacity: 0.5; cursor: not-allowed; height: 50px;">Currently Unavailable</button>
      <% } %>
    </section>
  </div>

  <!-- Related Foods: real same-category items from the database -->
  <%
      FoodDAO foodDAO = new FoodDAO();
      List<Food> categoryFoods = foodDAO.getFoodsByCategory(food.getCategoryId());
      List<Food> related = new ArrayList<>();
      for (Food f : categoryFoods) {
          if (f.getId() != food.getId() && related.size() < 4) {
              related.add(f);
          }
      }
  %>
  <% if (!related.isEmpty()) { %>
  <section class="related-section">
    <h3 style="font-size: 26px; margin-bottom: 30px; font-family: 'Fraunces', serif;">You May Also Like</h3>
    <div class="featured-grid">
      <%
          for (Food r : related) {
              String rVegClass = r.isVeg() ? "badge-veg" : "badge-nonveg";
              String rVegText = r.isVeg() ? "Veg" : "Non-Veg";
      %>
      <article class="dish-card">
        <div class="dish-img-container">
          <a href="${pageContext.request.contextPath}/food?action=details&id=<%= r.getId() %>" class="dish-img-link">
            <img src="${pageContext.request.contextPath}/images/<%= r.getImage() %>" alt="<%= r.getName() %>" class="dish-img" loading="lazy">
          </a>
          <div class="dish-badges">
            <span class="<%= rVegClass %>"><%= rVegText %></span>
          </div>
        </div>
        <div class="dish-content">
          <div class="dish-meta">
            <span><%= r.getCategoryName() %></span>
          </div>
          <h3><a href="${pageContext.request.contextPath}/food?action=details&id=<%= r.getId() %>"><%= r.getName() %></a></h3>
          <p class="dish-desc"><%= r.getDescription() %></p>
          <div class="dish-footer">
            <span class="dish-price price">&#8377;<%= r.getPrice() %></span>
            <% if (r.isAvailable()) { %>
              <form action="${pageContext.request.contextPath}/cart" method="post" style="margin: 0;">
                <input type="hidden" name="foodId" value="<%= r.getId() %>">
                <input type="hidden" name="quantity" value="1">
                <button type="submit" class="btn-add-cart" aria-label="Add <%= r.getName() %> to Cart">
                  <i class="fa-solid fa-plus"></i>
                </button>
              </form>
            <% } %>
          </div>
        </div>
      </article>
      <%
          }
      %>
    </div>
  </section>
  <% } %>

  <% } %>
</main>

<%@ include file="footer.jsp" %>

<script src="${pageContext.request.contextPath}/js/food-details.js"></script>