<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Category" %>
<%@ page import="model.Food" %>
<%@ page import="dao.FoodDAO" %>
<%@ page import="dao.CategoryDAO" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("pageTitle", "CraveCart - Your cravings, one box away.");
    request.setAttribute("pageDescription", "Order gourmet pizzas, burgers, biryanis, and desserts online from CraveCart. Fresh ingredients, fast delivery.");
%>
<%@ include file="header.jsp" %>

<%
    FoodDAO foodDAO = new FoodDAO();
    List<Food> allFoods = foodDAO.getAllFoods();

    // Category cards use an icon instead of a photo, since the categories
    // table has no image column. Matched by keyword, generic fallback icon.
%>

<!-- 2. Hero Section -->
<section class="hero">
  <div class="container hero-grid">
    <div class="hero-content">
      <span class="tagline-badge">Fresh. Fast. Flavorful.</span>
      <h1>Your Cravings, <span>One Click Away.</span></h1>
      <p class="hero-desc">Gourmet meals made with fresh ingredients, boxed meticulously, and delivered right to your door. From sizzling pizzas to comforting biryanis.</p>
      <div class="hero-actions">
        <a href="${pageContext.request.contextPath}/menu.jsp" class="btn-primary">
          Order Now <i class="fa-solid fa-utensils"></i>
        </a>
        <a href="${pageContext.request.contextPath}/offers.jsp" class="btn-secondary">
          View Offers <i class="fa-solid fa-tag"></i>
        </a>
      </div>
    </div>
    <div class="hero-image-container">
      <div class="hero-image-bg"></div>
      <img src="${pageContext.request.contextPath}/images/hero.jpg" alt="Delicious CraveCart meal" class="hero-img">
      <div class="promo-badge">
        <div class="promo-icon"><i class="fa-solid fa-bolt"></i></div>
        <div class="promo-text">
          <h4>Fast Delivery</h4>
          <p>Hot &amp; fresh, every time</p>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- 3. Search Section -->
<section class="search-section">
  <div class="container">
    <div class="search-box-wrapper">
      <form action="${pageContext.request.contextPath}/food" method="get" class="search-form">
        <div class="search-form-group">
          <i class="fa-solid fa-magnifying-glass"></i>
          <input type="text" name="keyword" class="search-form-input" placeholder="Search for pizza, burgers, biryani..." aria-label="Search food item by name">
        </div>
        <button type="submit" class="btn-primary">Search</button>
      </form>
    </div>
  </div>
</section>

<!-- 4. Categories Section -->
<section class="categories">
  <div class="container">
    <div class="section-header">
      <div class="section-title">
        <h2>Explore Categories</h2>
        <p>Find exactly what you're craving.</p>
      </div>
    </div>
    <%
        CategoryDAO categoryDAO = new CategoryDAO();
        List<Category> allCategories = categoryDAO.getAllCategories();
    %>
    <div class="category-grid">
      <%
          for (Category c : allCategories) {
              String nameLower = c.getName().toLowerCase();
              String icon = "fa-solid fa-utensils"; // generic fallback
              if (nameLower.contains("pizza")) icon = "fa-solid fa-pizza-slice";
              else if (nameLower.contains("burger")) icon = "fa-solid fa-burger";
              else if (nameLower.contains("biryani") || nameLower.contains("rice")) icon = "fa-solid fa-bowl-rice";
              else if (nameLower.contains("chinese") || nameLower.contains("noodle")) icon = "fa-solid fa-bowl-food";
              else if (nameLower.contains("dessert") || nameLower.contains("sweet") || nameLower.contains("ice cream")) icon = "fa-solid fa-ice-cream";
              else if (nameLower.contains("drink") || nameLower.contains("beverage") || nameLower.contains("shake")) icon = "fa-solid fa-mug-saucer";
              else if (nameLower.contains("curry") || nameLower.contains("indian")) icon = "fa-solid fa-bowl-food";
              else if (nameLower.contains("bread") || nameLower.contains("bakery")) icon = "fa-solid fa-bread-slice";
      %>
      <a href="${pageContext.request.contextPath}/food?categoryId=<%= c.getId() %>" class="category-card">
        <div class="category-img-wrapper" style="display: flex; align-items: center; justify-content: center; background-color: rgba(232, 163, 61, 0.12);">
          <i class="<%= icon %>" style="font-size: 32px; color: var(--turmeric);"></i>
        </div>
        <h3><%= c.getName() %></h3>
      </a>
      <%
          }
      %>
    </div>
  </div>
</section>

<!-- 5. Featured / Popular Foods Section -->
<section class="featured">
  <div class="container">
    <div class="section-header">
      <div class="section-title">
        <h2>Popular Near You</h2>
        <p>Customer favorites, made fresh daily.</p>
      </div>
      <a href="${pageContext.request.contextPath}/menu.jsp" class="btn-secondary" style="padding: 10px 20px; font-size: 14px;">
        View Full Menu <i class="fa-solid fa-arrow-right"></i>
      </a>
    </div>
    <div class="featured-grid">
      <%
          int shown = 0;
          for (Food f : allFoods) {
              if (!f.isAvailable() || shown >= 6) continue;
              shown++;
              String vegClass = f.isVeg() ? "badge-veg" : "badge-nonveg";
              String vegText = f.isVeg() ? "Veg" : "Non-Veg";
      %>
      <article class="dish-card">
        <div class="dish-img-container">
          <a href="${pageContext.request.contextPath}/food?action=details&id=<%= f.getId() %>" class="dish-img-link">
            <img src="${pageContext.request.contextPath}/images/<%= f.getImage() %>" alt="<%= f.getName() %>" class="dish-img" loading="lazy">
          </a>
          <div class="dish-badges">
            <span class="<%= vegClass %>"><%= vegText %></span>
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
            <form action="${pageContext.request.contextPath}/cart" method="post" style="margin: 0;">
              <input type="hidden" name="foodId" value="<%= f.getId() %>">
              <input type="hidden" name="quantity" value="1">
              <button type="submit" class="btn-add-cart" aria-label="Add <%= f.getName() %> to Cart">
                <i class="fa-solid fa-plus"></i>
              </button>
            </form>
          </div>
        </div>
      </article>
      <%
          }
      %>
    </div>
  </div>
</section>

<!-- 6. Special Offer Banner -->
<section class="special-offers">
  <div class="container">
    <div class="offer-banner">
      <div class="offer-content">
        <span class="offer-badge">Limited Time</span>
        <h2>Get 20% Off Your First Order</h2>
        <p>Use code <strong>CRAVE20</strong> at checkout and save on your favorite meals. Free delivery on orders above &#8377;500.</p>
      </div>
      <div class="offer-action">
        <a href="${pageContext.request.contextPath}/offers.jsp" class="btn-primary">
          View All Offers <i class="fa-solid fa-tag"></i>
        </a>
      </div>
    </div>
  </div>
</section>

<!-- 7. Why Choose CraveCart Section -->
<section class="why-choose" id="why-choose">
  <div class="container">
    <div class="section-header" style="justify-content: center; text-align: center;">
      <div class="section-title" style="align-items: center;">
        <h2>Why Choose CraveCart?</h2>
        <p>We're obsessed with getting it right, every single time.</p>
      </div>
    </div>
    <div class="why-grid">
      <div class="why-card">
        <div class="why-icon"><i class="fa-solid fa-bolt"></i></div>
        <h3>Fast Delivery</h3>
        <p>Hot, fresh meals delivered to your door in record time.</p>
      </div>
      <div class="why-card">
        <div class="why-icon"><i class="fa-solid fa-leaf"></i></div>
        <h3>Quality Ingredients</h3>
        <p>Sourced fresh daily, cooked with care by our culinary team.</p>
      </div>
      <div class="why-card">
        <div class="why-icon"><i class="fa-solid fa-tags"></i></div>
        <h3>Best Prices</h3>
        <p>Great meals shouldn't break the bank. Fair pricing, always.</p>
      </div>
      <div class="why-card">
        <div class="why-icon"><i class="fa-solid fa-mobile-screen"></i></div>
        <h3>Easy Ordering</h3>
        <p>A few taps and your cravings are on their way to you.</p>
      </div>
    </div>
  </div>
</section>

<%@ include file="footer.jsp" %>