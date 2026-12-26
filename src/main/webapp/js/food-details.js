document.addEventListener('DOMContentLoaded', () => {
  // 1. Food Database (Aligned with menu.js)
  const menuItems = [
    {
      id: 1,
      name: "Margherita Pizza",
      category: "Pizza",
      price: 249,
      rating: 4.8,
      description: "Fresh basil, rich marinara sauce, and melted premium mozzarella on a hand-stretched sourdough base.",
      image: "../images/pizza.jpg",
      badge: "Popular",
      isVeg: true,
      ingredients: ["Hand-stretched sourdough", "Italian San Marzano tomatoes", "Fresh Mozzarella di Bufala", "Extra virgin olive oil", "Fresh sweet basil leaves", "Sea salt"],
      longDescription: "The crown jewel of traditional Italian pizzas. Our Margherita starts with a slow-fermented sourdough crust that is stretched by hand and baked in a high-heat deck oven. We layer it with pureed San Marzano tomatoes, fresh buffalo mozzarella, aromatic sweet basil, and a generous drizzle of cold-pressed olive oil for a perfect crunch and pull."
    },
    {
      id: 2,
      name: "Farmhouse Pizza",
      category: "Pizza",
      price: 299,
      rating: 4.7,
      description: "Loaded with crisp onions, crunchy bell peppers, juicy tomatoes, mushrooms, and sweet corn.",
      image: "../images/farmhouse_pizza.jpg",
      badge: "Bestseller",
      isVeg: true,
      ingredients: ["Fresh pizza crust", "Spicy marinara sauce", "Mozzarella cheese", "Red onions", "Green bell peppers", "Button mushrooms", "Sweet corn kernels", "Farm-ripe tomatoes"],
      longDescription: "A rustic, wholesome harvest pizza. Loaded to the brim with colorful, freshly chopped vegetables from local farms. Every bite brings together the crunch of red onions and bell peppers, the earthy chew of sautéed button mushrooms, and the sweetness of golden corn, all layered over stringy mozzarella cheese."
    },
    {
      id: 3,
      name: "Classic Cheeseburger",
      category: "Burgers",
      price: 199,
      rating: 4.7,
      description: "Juicy double flame-grilled chicken patty, melted cheddar cheese, fresh lettuce, tomatoes, and chef's signature sauce.",
      image: "../images/burger.jpg",
      badge: "",
      isVeg: false,
      ingredients: ["Brioche burger bun", "Flame-grilled chicken patty", "Cheddar cheese slice", "Crispy butterhead lettuce", "Vine-ripened tomatoes", "Pickled dill cucumbers", "Chef's secret mustard spread"],
      longDescription: "A timeless fast-food favorite elevated. We grill our signature double chicken patties over open flame to seal in the juices, place a melting blanket of aged cheddar cheese on top, and sandwich it between toasted, buttery brioche buns along with crisp veggies and pickle slices."
    },
    {
      id: 4,
      name: "Crispy Chicken Burger",
      category: "Burgers",
      price: 229,
      rating: 4.6,
      description: "Deep-fried crispy chicken breast layered with spicy mayonnaise, dill pickles, and shredded lettuce.",
      image: "../images/chicken_burger.jpg",
      badge: "New",
      isVeg: false,
      ingredients: ["Sesame seed bun", "Buttermilk fried chicken breast", "Spicy chipotle mayo", "Shredded iceberg lettuce", "Pickle chips"],
      longDescription: "Craving a serious crunch? Our chicken breast is soaked in spiced buttermilk, dredged in seasoned flour, and deep-fried to golden perfection. Tossed with a kick of fiery chipotle mayonnaise and crunchy pickles inside soft sesame buns."
    },
    {
      id: 5,
      name: "Chicken Biryani",
      category: "Indian",
      price: 299,
      rating: 4.9,
      description: "Aromatic long-grain basmati rice layered with succulent spiced chicken, fried onions, and hard-boiled egg.",
      image: "../images/biryani.jpg",
      badge: "Recommended",
      isVeg: false,
      ingredients: ["Daawat basmati rice", "Marinated chicken pieces", "Kashmiri red chili spices", "Saffron strands", "Caramelized biryani onions", "Mint & coriander", "Hard-boiled egg"],
      longDescription: "An authentic, slow-cooked royal delicacy. Fragrant long-grain basmati rice is layered with chicken marinated in curd and traditional spices, then dum-cooked on low flame. Garnished with real saffron water, caramel-fried onions, and fresh mint leaves."
    },
    {
      id: 6,
      name: "Paneer Tikka",
      category: "Indian",
      price: 279,
      rating: 4.8,
      description: "Clay-oven grilled paneer cubes marinated in yogurt and spices with charred onions and peppers.",
      image: "../images/paneer_tikka.jpg",
      badge: "",
      isVeg: true,
      ingredients: ["Fresh cottage cheese (Paneer)", "Spiced hung yogurt marinade", "Tandoori garam masala", "Red & yellow bell peppers", "Red onions", "Lemon juice drizzle", "Chaat masala spice"],
      longDescription: "Soft, pillowy cubes of fresh cottage cheese are steeped in a heavy marinade of hung curd, ginger-garlic paste, and warm tandoori spices. Skewered alongside crunchy onions and peppers, then charcoal-grilled to smoky perfection."
    },
    {
      id: 7,
      name: "Hakka Noodles",
      category: "Chinese",
      price: 179,
      rating: 4.6,
      description: "Stir-fried wheat noodles tossed with crisp cabbage, colorful bell peppers, scallions, and savory soy sauce.",
      image: "../images/noodles.jpg",
      badge: "",
      isVeg: true,
      ingredients: ["Steamed wheat noodles", "Shredded green cabbage", "Julienned bell peppers", "Carrot thin strips", "Scallions & garlic", "Dark soy sauce", "Rice vinegar"],
      longDescription: "An Indo-Chinese street style staple. Steamed wheat noodles are stir-fried in a scorching hot wok with finely cut veggies, white pepper, premium dark soy sauce, and sesame oil. Every forkful has the perfect wok-hei smokiness."
    },
    {
      id: 8,
      name: "Fried Rice",
      category: "Chinese",
      price: 169,
      rating: 4.5,
      description: "Wok-tossed aromatic rice with finely chopped carrots, French beans, baby corn, spring onions, and garlic.",
      image: "../images/fried_rice.jpg",
      badge: "",
      isVeg: true,
      ingredients: ["Cold jasmine rice", "Diced orange carrots", "Finely chopped French beans", "Baby corn rings", "Spring onion greens", "Minced garlic", "Toasted sesame oil"],
      longDescription: "Flavorful and fragrant wok-fried rice. Prepared using chilled Jasmine rice cooked a day prior to ensure grains remain separate, then tossed over high heat with minced garlic, crisp garden vegetables, and a light dash of light soy seasoning."
    },
    {
      id: 9,
      name: "Chocolate Brownie",
      category: "Desserts",
      price: 149,
      rating: 4.9,
      description: "Warm, dense chocolate fudge brownie with dark chocolate chips, served with rich hot chocolate drizzle.",
      image: "../images/dessert.jpg",
      badge: "Popular",
      isVeg: true,
      ingredients: ["Cocoa powder", "Melted dark chocolate chunks", "Unsalted butter", "Sugar", "Vanilla bean paste", "Chocolate fudge sauce drizzle"],
      longDescription: "A cocoa lover's ultimate dream. Our brownies are baked with real melted dark chocolate chunks for a dense, cakey-fudge texture. Served warm so the chocolate chips melt, topped with a glossy hot fudge syrup drizzle."
    },
    {
      id: 10,
      name: "Red Velvet Cake",
      category: "Desserts",
      price: 189,
      rating: 4.8,
      description: "Delicate slice of layered cocoa-infused cake with rich whipped cream cheese frosting.",
      image: "../images/red_velvet.jpg",
      badge: "New",
      isVeg: true,
      ingredients: ["Buttermilk cake batter", "Cocoa powder hint", "Cream cheese icing", "Vanilla extract", "Red cake sponge crumbs"],
      longDescription: "Soft, crimson-hued sponge cake slice layered with a velvety cream cheese frosting. The buttermilk cake has just a hint of cocoa powder, balancing sweetness with a tangy cream cheese layer for a melt-in-your-mouth bite."
    },
    {
      id: 11,
      name: "Cold Coffee",
      category: "Drinks",
      price: 129,
      rating: 4.8,
      description: "Creamy blended espresso coffee served chilled with whipped cream, chocolate syrup swirl, and ice cubes.",
      image: "../images/drinks.jpg",
      badge: "",
      isVeg: true,
      ingredients: ["Double shot dark espresso", "Chilled full-cream milk", "Sugar syrup", "Crushed ice", "Whipped dairy cream", "Chocolate sauce swirl"],
      longDescription: "A refreshing caffeinated blend. Double shots of dark espresso blended with cold full-fat milk and crushed ice until thick and frothy. Served in a tall glass drizzled with chocolate sauce, topped with a swirl of whipped cream."
    },
    {
      id: 12,
      name: "Mango Shake",
      category: "Drinks",
      price: 139,
      rating: 4.7,
      description: "Thick, blended fresh mango pulp with milk, topped with sliced pistachios and a glaze cherry.",
      image: "../images/mango_shake.jpg",
      badge: "Recommended",
      isVeg: true,
      ingredients: ["Fresh Alphonso mango pulp", "Chilled whole milk", "Sugar syrup", "Slivered pistachios", "Glazed cherry decoration"],
      longDescription: "Summer in a glass. Prepared using pureed golden Alphonso mangoes, blended with cold milk into a luscious thick shake. Garnished with sliced green pistachios and a sweet maraschino cherry."
    }
  ];

  // Demo Reviews database (mapping by ID category)
  const sampleReviews = [
    { name: "Rahul Mehta", rating: 5, text: "Absolutely incredible! The portion size was great and the ingredients tasted so fresh.", date: "18 Aug 2026" },
    { name: "Sneha Nair", rating: 4, text: "Really delicious, though it arrived slightly lukewarm. Will definitely order again!", date: "15 Aug 2026" },
    { name: "Amit Sharma", rating: 5, text: "CraveBox never disappoints. Best value for money and premium taste.", date: "12 Aug 2026" }
  ];

  // 2. Parse Query Parameter ID
  const urlParams = new URLSearchParams(window.location.search);
  const foodId = parseInt(urlParams.get('id')) || 1; // Default to ID 1

  // Find item
  const foodItem = menuItems.find(item => item.id === foodId);
  if (!foodItem) {
    alert("Food item not found! Redirecting to menu catalog.");
    window.location.href = "menu.html";
    return;
  }

  // 3. Sync UI Header & Navigation states
  const cartCounter = document.querySelector('.cart-count');
  const header = document.querySelector('.header');
  const menuToggle = document.querySelector('.menu-toggle');
  const navLinks = document.querySelector('.nav-links');

  // Sticky header scroll helper
  window.addEventListener('scroll', () => {
    if (window.scrollY > 50) {
      header.classList.add('scrolled');
    } else {
      header.classList.remove('scrolled');
    }
  });

  // Mobile menu toggle
  if (menuToggle && navLinks) {
    menuToggle.addEventListener('click', () => {
      menuToggle.classList.toggle('active');
      navLinks.classList.toggle('active');
    });
  }

  // Sync Cart Count
  let cart = JSON.parse(localStorage.getItem('cravebox_cart')) || [];
  function updateCartBadge() {
    if (cartCounter) {
      cartCounter.textContent = cart.length;
    }
  }
  updateCartBadge();

  // Sync Logged-In User Profile Button in Navbar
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

  // 4. Fill Food Details Card fields
  const detailImg = document.getElementById('detail-img');
  const detailFavBtn = document.getElementById('detail-fav-btn');
  const detailCategory = document.getElementById('detail-category');
  const detailTitle = document.getElementById('detail-title');
  const detailRating = document.getElementById('detail-rating');
  const detailReviewsCount = document.getElementById('detail-reviews-count');
  const detailDietaryBadges = document.getElementById('detail-dietary-badges');
  const detailPrice = document.getElementById('detail-price');
  const detailShortDesc = document.getElementById('detail-short-desc');
  const detailLongDesc = document.getElementById('detail-long-desc');
  const detailIngredients = document.getElementById('detail-ingredients');
  const breadcrumbFoodName = document.getElementById('breadcrumb-food-name');

  // Breadcrumbs text update
  if (breadcrumbFoodName) breadcrumbFoodName.textContent = foodItem.name;

  // Visual text fills
  if (detailImg) {
    detailImg.src = foodItem.image;
    detailImg.alt = foodItem.name;
  }
  if (detailCategory) detailCategory.textContent = foodItem.category;
  if (detailTitle) detailTitle.textContent = foodItem.name;
  if (detailRating) detailRating.innerHTML = `<i class="fa-solid fa-star"></i> ${foodItem.rating}`;
  if (detailPrice) detailPrice.textContent = `₹${foodItem.price}`;
  if (detailShortDesc) detailShortDesc.textContent = foodItem.description;
  if (detailLongDesc) detailLongDesc.textContent = foodItem.longDescription || foodItem.description;

  // Reviews count calculation
  const totalReviews = Math.round(foodItem.id * 18 + 24);
  if (detailReviewsCount) detailReviewsCount.textContent = `${totalReviews} Customer Reviews`;

  // Render Dietary Badges
  if (detailDietaryBadges) {
    detailDietaryBadges.innerHTML = '';
    
    // Veg/Nonveg
    const vegBadge = document.createElement('span');
    vegBadge.className = foodItem.isVeg ? 'badge-veg' : 'badge-nonveg';
    vegBadge.style.boxShadow = 'var(--shadow-sm)';
    vegBadge.textContent = foodItem.isVeg ? 'Veg' : 'Non-Veg';
    detailDietaryBadges.appendChild(vegBadge);

    // Spicy
    if (foodItem.category === "Pizza" || foodItem.category === "Burgers" || foodItem.category === "Indian" || foodItem.category === "Chinese") {
      const spicyBadge = document.createElement('span');
      spicyBadge.className = 'dietary-badge spicy';
      spicyBadge.textContent = 'Spicy';
      detailDietaryBadges.appendChild(spicyBadge);
    }

    // Bestseller / Popular
    if (foodItem.badge) {
      const popularBadge = document.createElement('span');
      popularBadge.className = 'dietary-badge bestseller';
      popularBadge.textContent = foodItem.badge;
      detailDietaryBadges.appendChild(popularBadge);
    }
  }

  // Render Ingredients List
  if (detailIngredients && foodItem.ingredients) {
    detailIngredients.innerHTML = '';
    foodItem.ingredients.forEach(ing => {
      const li = document.createElement('li');
      li.textContent = ing;
      detailIngredients.appendChild(li);
    });
  }

  // 5. Quantity Adjustment triggers
  const qtyMinusBtn = document.getElementById('detail-qty-minus');
  const qtyPlusBtn = document.getElementById('detail-qty-plus');
  const qtyValEl = document.getElementById('detail-qty-val');
  let selectedQty = 1;

  if (qtyMinusBtn && qtyPlusBtn && qtyValEl) {
    qtyMinusBtn.addEventListener('click', () => {
      if (selectedQty > 1) {
        selectedQty--;
        qtyValEl.textContent = selectedQty;
      }
    });

    qtyPlusBtn.addEventListener('click', () => {
      selectedQty++;
      qtyValEl.textContent = selectedQty;
    });
  }

  // 6. Favorites toggler (using common localStorage favorites array)
  let favorites = JSON.parse(localStorage.getItem('cravebox_favorites')) || [];
  
  function updateFavoriteHeartState() {
    const isFav = favorites.includes(foodItem.id);
    if (detailFavBtn) {
      const icon = detailFavBtn.querySelector('i');
      if (isFav) {
        detailFavBtn.classList.add('active');
        icon.className = 'fa-solid fa-heart';
      } else {
        detailFavBtn.classList.remove('active');
        icon.className = 'fa-regular fa-heart';
      }
    }
  }

  updateFavoriteHeartState();

  if (detailFavBtn) {
    detailFavBtn.addEventListener('click', () => {
      const idx = favorites.indexOf(foodItem.id);
      if (idx === -1) {
        favorites.push(foodItem.id);
        createFloatingText(detailFavBtn, 'Loved! ❤️');
      } else {
        favorites.splice(idx, 1);
      }
      localStorage.setItem('cravebox_favorites', JSON.stringify(favorites));
      updateFavoriteHeartState();
    });
  }

  // 7. Tabs description / ingredients toggler
  const tabDescBtn = document.getElementById('tab-desc-btn');
  const tabIngBtn = document.getElementById('tab-ing-btn');
  const tabDescContent = document.getElementById('tab-desc-content');
  const tabIngContent = document.getElementById('tab-ing-content');

  if (tabDescBtn && tabIngBtn && tabDescContent && tabIngContent) {
    tabDescBtn.addEventListener('click', () => {
      tabDescBtn.classList.add('active');
      tabDescBtn.setAttribute('aria-selected', 'true');
      tabIngBtn.classList.remove('active');
      tabIngBtn.setAttribute('aria-selected', 'false');

      tabDescContent.style.display = 'block';
      tabIngContent.style.display = 'none';
    });

    tabIngBtn.addEventListener('click', () => {
      tabIngBtn.classList.add('active');
      tabIngBtn.setAttribute('aria-selected', 'true');
      tabDescBtn.classList.remove('active');
      tabDescBtn.setAttribute('aria-selected', 'false');

      tabDescContent.style.display = 'none';
      tabIngContent.style.display = 'block';
    });
  }

  // 8. Add to Cart & Buy Now action hooks
  const addCartBtn = document.getElementById('detail-add-cart-btn');
  const buyNowBtn = document.getElementById('detail-buy-now-btn');

  function pushItemsToCart() {
    // Reconstruct item fields to match menu structure
    const itemToPush = {
      id: foodItem.id,
      name: foodItem.name,
      price: foodItem.price,
      image: foodItem.image,
      category: foodItem.category,
      description: foodItem.description,
      rating: foodItem.rating,
      badge: foodItem.badge,
      isVeg: foodItem.isVeg
    };

    for (let i = 0; i < selectedQty; i++) {
      cart.push(itemToPush);
    }
    localStorage.setItem('cravebox_cart', JSON.stringify(cart));
    updateCartBadge();
  }

  if (addCartBtn) {
    addCartBtn.addEventListener('click', (e) => {
      pushItemsToCart();
      
      // Icon anim bounce
      const cartIcon = document.querySelector('.btn-icon');
      if (cartIcon) {
        cartIcon.style.transform = 'scale(1.3)';
        setTimeout(() => { cartIcon.style.transform = 'scale(1)'; }, 200);
      }

      createFloatingText(addCartBtn, `Added ${selectedQty} item(s) to Cart! 🛍️`);
    });
  }

  if (buyNowBtn) {
    buyNowBtn.addEventListener('click', () => {
      pushItemsToCart();
      window.location.href = "cart.html";
    });
  }

  // 9. Render Customer Reviews Preview list
  const reviewsContainer = document.getElementById('detail-reviews');
  if (reviewsContainer) {
    reviewsContainer.innerHTML = '';
    
    // Inject food specific text modifiers
    const reviewsToRender = sampleReviews.map((rev, idx) => {
      let text = rev.text;
      if (idx === 0) text = `Best ${foodItem.name} I've ever had! Spicy, hot and absolutely delicious.`;
      if (idx === 1) text = `Great recipe. Love the fresh texture of the ${foodItem.category}. Highly recommend.`;
      
      return { ...rev, text };
    });

    reviewsToRender.forEach(rev => {
      const card = document.createElement('div');
      card.className = 'review-item-card';
      
      // Star elements
      let starsHtml = '';
      for (let s = 1; s <= 5; s++) {
        starsHtml += s <= rev.rating ? '<i class="fa-solid fa-star" style="color: var(--turmeric); font-size: 12px; margin-right: 2px;"></i>' : '<i class="fa-regular fa-star" style="color: var(--steel); font-size: 12px; margin-right: 2px;"></i>';
      }

      card.innerHTML = `
        <div class="review-item-header">
          <div>
            <span class="review-author">${rev.name}</span>
            <div style="margin-top: 4px;">${starsHtml}</div>
          </div>
          <span class="review-date">${rev.date}</span>
        </div>
        <p class="review-text">"${rev.text}"</p>
      `;
      reviewsContainer.appendChild(card);
    });
  }

  // 10. Render Related Suggestions Grid (4 items)
  const relatedGrid = document.getElementById('related-items-grid');
  if (relatedGrid) {
    relatedGrid.innerHTML = '';

    // Filter items sharing the same category (excluding current)
    let related = menuItems.filter(item => item.category === foodItem.category && item.id !== foodItem.id);
    
    // If not enough items in same category, pull others to make it 4
    if (related.length < 4) {
      const remainingCount = 4 - related.length;
      const additional = menuItems.filter(item => item.category !== foodItem.category && item.id !== foodItem.id);
      related = [...related, ...additional.slice(0, remainingCount)];
    } else {
      related = related.slice(0, 4);
    }

    // Render related cards
    related.forEach(item => {
      const isFav = favorites.includes(item.id);
      const card = document.createElement('article');
      card.className = 'dish-card';
      
      const badgeHtml = item.badge ? `<span class="badge-tag">${item.badge}</span>` : '';
      const vegClass = item.isVeg ? 'badge-veg' : 'badge-nonveg';
      const vegText = item.isVeg ? 'Veg' : 'Non-Veg';

      card.innerHTML = `
        <div class="dish-img-container">
          <a href="food-details.html?id=${item.id}" class="dish-img-link">
            <img src="${item.image}" alt="${item.name}" class="dish-img" loading="lazy">
          </a>
          <div class="dish-badges">
            <span class="${vegClass}">${vegText}</span>
            ${badgeHtml}
          </div>
          <button class="btn-favorite-related btn-favorite ${isFav ? 'active' : ''}" data-id="${item.id}">
            <i class="${isFav ? 'fa-solid' : 'fa-regular'} fa-heart"></i>
          </button>
        </div>
        <div class="dish-content">
          <div class="dish-meta">
            <span>${item.category}</span>
            <span class="dish-rating"><i class="fa-solid fa-star"></i> ${item.rating}</span>
          </div>
          <h3><a href="food-details.html?id=${item.id}">${item.name}</a></h3>
          <p class="dish-desc">${item.description}</p>
          <div class="dish-footer">
            <span class="dish-price price">₹${item.price}</span>
            <button class="btn-add-cart-related btn-add-cart" data-id="${item.id}">
              <i class="fa-solid fa-plus"></i>
            </button>
          </div>
        </div>
      `;

      // Set up click handlers for favorite & cart on related items
      card.querySelector('.btn-favorite-related').addEventListener('click', (e) => {
        e.preventDefault();
        e.stopPropagation();
        
        let localFavs = JSON.parse(localStorage.getItem('cravebox_favorites')) || [];
        const btn = e.currentTarget;
        const icon = btn.querySelector('i');
        const fId = item.id;
        const fIdx = localFavs.indexOf(fId);

        if (fIdx === -1) {
          localFavs.push(fId);
          btn.classList.add('active');
          icon.className = 'fa-solid fa-heart';
        } else {
          localFavs.splice(fIdx, 1);
          btn.classList.remove('active');
          icon.className = 'fa-regular fa-heart';
        }
        localStorage.setItem('cravebox_favorites', JSON.stringify(localFavs));
        
        // If the current viewed item is favorited/unfavorited, sync the main heart
        if (fId === foodItem.id) {
          favorites = localFavs;
          updateFavoriteHeartState();
        }
      });

      card.querySelector('.btn-add-cart-related').addEventListener('click', (e) => {
        e.preventDefault();
        e.stopPropagation();

        const itemToPush = {
          id: item.id,
          name: item.name,
          price: item.price,
          image: item.image,
          category: item.category,
          description: item.description,
          rating: item.rating,
          badge: item.badge,
          isVeg: item.isVeg
        };

        cart.push(itemToPush);
        localStorage.setItem('cravebox_cart', JSON.stringify(cart));
        updateCartBadge();

        // Bounce badge
        const cartIcon = document.querySelector('.btn-icon');
        if (cartIcon) {
          cartIcon.style.transform = 'scale(1.3)';
          setTimeout(() => { cartIcon.style.transform = 'scale(1)'; }, 200);
        }

        createFloatingText(e.currentTarget, 'Added to Cart! 🛍️');
      });

      relatedGrid.appendChild(card);
    });
  }

  // Floating confirm text bubble generator
  function createFloatingText(targetEl, text) {
    const rect = targetEl.getBoundingClientRect();
    const x = rect.left + rect.width / 2;
    const y = rect.top;

    const el = document.createElement('div');
    el.textContent = text;
    el.style.position = 'fixed';
    el.style.left = `${x}px`;
    el.style.top = `${y}px`;
    el.style.color = '#5C7A4F';
    el.style.fontWeight = 'bold';
    el.style.fontFamily = 'Inter, sans-serif';
    el.style.fontSize = '13px';
    el.style.pointerEvents = 'none';
    el.style.transform = 'translate(-50%, -100%)';
    el.style.zIndex = '9999';
    el.style.transition = 'all 0.8s cubic-bezier(0.25, 1, 0.5, 1)';
    el.style.backgroundColor = 'var(--white)';
    el.style.padding = '6px 12px';
    el.style.borderRadius = '20px';
    el.style.boxShadow = 'var(--shadow-md)';
    el.style.border = '1px solid rgba(92,122,79,0.2)';
    
    document.body.appendChild(el);
    
    setTimeout(() => {
      el.style.top = `${y - 40}px`;
      el.style.opacity = '0';
    }, 10);

    setTimeout(() => {
      el.remove();
    }, 800);
  }
});
