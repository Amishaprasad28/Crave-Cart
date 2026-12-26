<!-- 5. Footer -->
<footer id="footer" class="footer">
  <div class="container">
    <div class="footer-grid">
      <div class="footer-brand">
        <a href="${pageContext.request.contextPath}/" class="logo">
          <i class="fa-solid fa-box-archive"></i> Crave<span>Cart</span>
        </a>
        <p>Elevating daily dining through curated ingredients and culinary craft. Your favorite comfort meals, boxed meticulously and delivered fresh.</p>
        <div class="social-links">
          <a href="#" class="social-icon" aria-label="Facebook"><i class="fa-brands fa-facebook-f"></i></a>
          <a href="#" class="social-icon" aria-label="Twitter"><i class="fa-brands fa-twitter"></i></a>
          <a href="#" class="social-icon" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
          <a href="#" class="social-icon" aria-label="Youtube"><i class="fa-brands fa-youtube"></i></a>
        </div>
      </div>

      <div>
        <h4>Quick Links</h4>
        <ul class="footer-links">
          <li><a href="${pageContext.request.contextPath}/">Home</a></li>
          <li><a href="${pageContext.request.contextPath}/menu.jsp">Explore Categories</a></li>
          <li><a href="${pageContext.request.contextPath}/offers.jsp">Special Offers</a></li>
          <li><a href="${pageContext.request.contextPath}/#why-choose">Why Choose Us</a></li>
        </ul>
      </div>

      <div>
        <h4>Customer Support</h4>
        <ul class="footer-links">
          <li><a href="#">FAQs</a></li>
          <li><a href="#">Help Center</a></li>
          <li><a href="#">Refund Policy</a></li>
          <li><a href="${pageContext.request.contextPath}/my-orders.jsp">Track Order</a></li>
          <li><a href="#">Contact Support</a></li>
        </ul>
      </div>

      <div class="footer-contact">
        <h4>Stay Updated</h4>
        <p>Subscribe to our newsletter for exclusive recipes, dining discounts, and chef news.</p>
        <form class="newsletter-form">
          <input type="email" class="newsletter-input" placeholder="Your email address" required aria-label="Your email address">
          <button type="submit" class="newsletter-btn" aria-label="Submit subscription">
            <i class="fa-solid fa-paper-plane"></i>
          </button>
        </form>
      </div>
    </div>

    <div class="footer-bottom">
      <p>&copy; 2026 CraveCart. All rights reserved.</p>
      <div class="footer-legal">
        <a href="#">Privacy Policy</a>
        <a href="#">Terms of Service</a>
        <a href="#">Delivery Info</a>
      </div>
    </div>
  </div>
</footer>

<!-- Common scripts used on every page (sticky header, mobile menu, newsletter) -->
<script src="${pageContext.request.contextPath}/js/common.js"></script>