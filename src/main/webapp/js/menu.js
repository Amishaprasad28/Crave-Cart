document.addEventListener('DOMContentLoaded', () => {
  // The food grid itself is rendered server-side in menu.jsp from real
  // database data. This file only handles the one piece of pure client-side
  // UI behavior left on this page: re-ordering the already-rendered cards
  // when the user picks a sort option.

  const menuGrid = document.getElementById('menu-grid');
  const sortSelect = document.getElementById('menu-sort');

  if (sortSelect && menuGrid) {
    sortSelect.addEventListener('change', (e) => {
      const cards = Array.from(menuGrid.querySelectorAll('.dish-card'));
      if (cards.length === 0) return;

      const sortValue = e.target.value;

      if (sortValue === 'price-asc') {
        cards.sort((a, b) => parseFloat(a.dataset.price) - parseFloat(b.dataset.price));
      } else if (sortValue === 'price-desc') {
        cards.sort((a, b) => parseFloat(b.dataset.price) - parseFloat(a.dataset.price));
      }
      // "default" leaves the original server-rendered order (by food id) as-is.

      cards.forEach(card => menuGrid.appendChild(card));
    });
  }
});