document.addEventListener('DOMContentLoaded', () => {
  // 1. Food Catalog mapping for homepage popular dishes
  const homepageItems = {
    1: {
      id: 1,
      name: "Margherita Pizza",
      category: "Pizza",
      price: 249,
      rating: 4.8,
      description: "Fresh basil, rich marinara sauce, and melted premium mozzarella on a hand-stretched sourdough base.",
      image: "images/pizza.jpg",
      isVeg: true
    },
    3: {
      id: 3,
      name: "Classic Cheeseburger",
      category: "Burgers",
      price: 199,
      rating: 4.7,
      description: "Juicy double flame-grilled chicken patty, melted cheddar cheese, fresh lettuce, tomatoes, and chef's signature sauce.",
      image: "images/burger.jpg",
      isVeg: false
    },
    5: {
      id: 5,
      name: "Chicken Biryani",
      category: "Indian",
      price: 299,
      rating: 4.9,
      description: "Aromatic long-grain basmati rice layered with succulent spiced chicken, fried onions, and hard-boiled egg.",
      image: "images/biryani.jpg",
      isVeg: false
    },
    7: {
      id: 7,
      name: "Hakka Noodles",
      category: "Chinese",
      price: 179,
      rating: 4.6,
      description: "Stir-fried wheat noodles tossed with crisp cabbage, colorful bell peppers, scallions, and savory soy sauce.",
      image: "images/noodles.jpg",
      isVeg: true
    },
    9: {
      id: 9,
      name: "Chocolate Brownie",
      category: "Desserts",
      price: 149,
      rating: 4.9,
      description: "Warm, dense chocolate fudge brownie with dark chocolate chips, served with rich hot chocolate drizzle.",
      image: "images/dessert.jpg",
      isVeg: true
    },
    11: {
      id: 11,
      name: "Cold Coffee",
      category: "Drinks",
      price: 129,
      rating: 4.8,
      description: "Creamy blended espresso coffee served chilled with whipped cream, chocolate syrup swirl, and ice cubes.",
      image: "images/drinks.jpg",
      isVeg: true
    }
  };

  // 2. Sticky Navigation Header
  const header = document.querySelector('.header');
  window.addEventListener('scroll', () => {
    if (window.scrollY > 50) {
      header.classList.add('scrolled');
    } else {
      header.classList.remove('scrolled');
    }
  });

  // 3. Mobile Menu Toggle
  const menuToggle = document.querySelector('.menu-toggle');
  const navLinks = document.querySelector('.nav-links');

  if (menuToggle && navLinks) {
    menuToggle.addEventListener('click', () => {
      menuToggle.classList.toggle('active');
      navLinks.classList.toggle('active');
    });

    const links = navLinks.querySelectorAll('a');
    links.forEach(link => {
      link.addEventListener('click', () => {
        menuToggle.classList.remove('active');
        navLinks.classList.remove('active');
      });
    });
  }

  // 4. Smooth Scrolling for Navigation
  const scrollLinks = document.querySelectorAll('a[href^="#"]');
  scrollLinks.forEach(link => {
    link.addEventListener('click', (e) => {
      e.preventDefault();
      const targetId = link.getAttribute('href');
      if (targetId === '#') return;
      
      const targetElement = document.querySelector(targetId);
      if (targetElement) {
        const headerOffset = 90;
        const elementPosition = targetElement.getBoundingClientRect().top;
        const offsetPosition = elementPosition + window.pageYOffset - headerOffset;

        window.scrollTo({
          top: offsetPosition,
          behavior: 'smooth'
        });
      }
    });
  });

  // 5. Cart Core State
  let cart = JSON.parse(localStorage.getItem('cravebox_cart')) || [];
  let favorites = JSON.parse(localStorage.getItem('cravebox_favorites')) || [];
  
  const cartCounter = document.querySelector('.cart-count');
  const addCartBtns = document.querySelectorAll('.btn-add-cart');
  const favBtns = document.querySelectorAll('.btn-favorite');

  // Sync badge count on load
  updateCartBadge();
  syncFavoriteButtons();

  // Add to Cart Handlers
  addCartBtns.forEach(btn => {
    btn.addEventListener('click', (e) => {
      e.stopPropagation();
      const id = btn.getAttribute('data-id');
      const item = homepageItems[id];
      if (!item) return;

      // Add to list
      cart.push(item);
      localStorage.setItem('cravebox_cart', JSON.stringify(cart));
      
      // Update badge
      updateCartBadge();
      if (cartCounter) {
        cartCounter.style.transform = 'scale(1.3)';
        setTimeout(() => {
          cartCounter.style.transform = 'scale(1)';
        }, 200);
      }
      
      // Toast message feedback
      createFloatingText(e.clientX, e.clientY, 'Added to cart! 🛍️');
    });
  });

  function updateCartBadge() {
    if (cartCounter) {
      cartCounter.textContent = cart.length;
    }
  }

  function createFloatingText(x, y, text) {
    const el = document.createElement('div');
    el.textContent = text;
    el.style.position = 'fixed';
    el.style.left = `${x}px`;
    el.style.top = `${y}px`;
    el.style.color = '#7A2E2E';
    el.style.fontWeight = 'bold';
    el.style.fontFamily = 'Inter, sans-serif';
    el.style.fontSize = '14px';
    el.style.pointerEvents = 'none';
    el.style.transform = 'translate(-50%, -50%)';
    el.style.zIndex = '9999';
    el.style.transition = 'all 0.8s cubic-bezier(0.25, 1, 0.5, 1)';
    
    document.body.appendChild(el);
    
    setTimeout(() => {
      el.style.top = `${y - 60}px`;
      el.style.opacity = '0';
    }, 10);

    setTimeout(() => {
      el.remove();
    }, 800);
  }

  // 6. Favorite Heart Toggles
  favBtns.forEach(btn => {
    btn.addEventListener('click', (e) => {
      e.stopPropagation();
      const id = parseInt(btn.getAttribute('data-id'));
      const icon = btn.querySelector('i');
      
      if (favorites.includes(id)) {
        favorites = favorites.filter(favId => favId !== id);
        btn.classList.remove('active');
        icon.classList.remove('fa-solid');
        icon.classList.add('fa-regular');
      } else {
        favorites.push(id);
        btn.classList.add('active');
        icon.classList.remove('fa-regular');
        icon.classList.add('fa-solid');
        createFloatingText(e.clientX, e.clientY, 'Liked! ❤️');
      }
      
      localStorage.setItem('cravebox_favorites', JSON.stringify(favorites));
    });
  });

  function syncFavoriteButtons() {
    favBtns.forEach(btn => {
      const id = parseInt(btn.getAttribute('data-id'));
      const icon = btn.querySelector('i');
      if (favorites.includes(id)) {
        btn.classList.add('active');
        icon.classList.remove('fa-regular');
        icon.classList.add('fa-solid');
      } else {
        btn.classList.remove('active');
        icon.classList.remove('fa-solid');
        icon.classList.add('fa-regular');
      }
    });
  }

  // 7. Search Bar Simulation
  const searchForm = document.querySelector('.search-form');
  const searchInput = document.querySelector('.search-form-input');

  if (searchForm && searchInput) {
    searchForm.addEventListener('submit', (e) => {
      e.preventDefault();
      const query = searchInput.value.trim();
      if (query !== '') {
        alert(`Searching CraveBox for "${query}"...\nThis will be integrated with the food database API in a future step!`);
      }
    });
  }

  // 8. Header Search Bar Simulation
  const headerSearchInput = document.querySelector('.search-input');
  if (headerSearchInput) {
    headerSearchInput.addEventListener('keydown', (e) => {
      if (e.key === 'Enter') {
        const query = headerSearchInput.value.trim();
        if (query !== '') {
          alert(`Searching CraveBox for "${query}"...\nThis will be integrated with the food database API in a future step!`);
          headerSearchInput.value = '';
        }
      }
    });
  }

  // 9. Category Card Filter Simulation (redirects to menu page with filter preset)
  const categoryCards = document.querySelectorAll('.category-card');
  categoryCards.forEach(card => {
    card.addEventListener('click', () => {
      const categoryName = card.querySelector('h3').textContent;
      window.location.href = `pages/menu.html?filter=${categoryName}`;
    });
  });

  // 10. Claims Offer Simulation
  const claimOfferBtn = document.querySelector('#btn-claim-offer');
  if (claimOfferBtn) {
    claimOfferBtn.addEventListener('click', () => {
      localStorage.setItem('craveboxAppliedCoupon', 'CRAVE20');
      alert('Offer Code "CRAVE20" applied! Navigating to your cart.');
      window.location.href = "pages/cart.html";
    });
  }

  // 11. Newsletter Form Simulation
  const newsletterForm = document.querySelector('.newsletter-form');
  if (newsletterForm) {
    newsletterForm.addEventListener('submit', (e) => {
      e.preventDefault();
      const emailInput = newsletterForm.querySelector('.newsletter-input');
      if (emailInput && emailInput.value.trim() !== '') {
        alert(`Thank you for subscribing, ${emailInput.value}! Welcome to the CraveBox family.`);
        emailInput.value = '';
      }
    });
  }

  // 12. Sync Logged-In User Profile Button in Navbar
  const loginBtn = document.getElementById('nav-login-btn');
  if (loginBtn) {
    const isLoggedIn = localStorage.getItem('cravebox_user_logged_in') === 'true';
    if (isLoggedIn) {
      const profilePath = window.location.pathname.includes('/pages/') ? 'profile.html' : 'pages/profile.html';
      const profileLink = document.createElement('a');
      profileLink.href = profilePath;
      profileLink.className = 'btn-icon';
      profileLink.id = 'nav-profile-btn';
      profileLink.setAttribute('aria-label', 'My Account');
      profileLink.innerHTML = '<i class="fa-solid fa-circle-user" style="font-size: 24px; color: var(--maroon);"></i>';
      loginBtn.parentNode.replaceChild(profileLink, loginBtn);
    }
  }
});
