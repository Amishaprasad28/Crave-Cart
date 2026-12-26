document.addEventListener('DOMContentLoaded', () => {
  // Order cards, status badges, view-details, reorder, and logout are all
  // real server-rendered content/links now (see my-orders.jsp and
  // OrderServlet) - no cart/order simulation needed here anymore.
  // This file only handles the sidebar links that have no real feature
  // behind them yet (Favorites, Settings).

  const comingSoonTriggers = document.querySelectorAll('.coming-soon-trigger');
  comingSoonTriggers.forEach(trigger => {
    trigger.addEventListener('click', (e) => {
      e.preventDefault();
      alert("Coming Soon! This feature will be integrated with the user dashboard soon.");
    });
  });
});