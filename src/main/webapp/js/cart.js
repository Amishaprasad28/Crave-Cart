document.addEventListener('DOMContentLoaded', () => {
  // Quantity +/-, Remove, and Checkout are now real links to your CartServlet
  // (see cart.jsp) - the server recalculates everything on each click, so
  // this file no longer needs to simulate cart state in localStorage.
  //
  // The only thing left here is the coupon code box. IMPORTANT: this is a
  // front-end-only preview. There's no coupons table in your database and
  // no discount column on orders, so applying a code here updates what's
  // shown on screen but does NOT reduce the amount actually charged at
  // checkout. Treat this the same as the "forgot password" flow - it looks
  // real but isn't wired to anything on the server yet.

  const summaryDiscountContainer = document.getElementById('summary-discount-container');
  const summaryDiscount = document.getElementById('summary-discount');
  const summaryTotal = document.getElementById('summary-total');

  const couponForm = document.getElementById('coupon-form');
  const couponInput = document.getElementById('coupon-input');
  const couponMessage = document.getElementById('coupon-message');

  // cartSubtotal / cartDelivery are injected by cart.jsp as real server-side values.
  const subtotal = (typeof cartSubtotal !== 'undefined') ? cartSubtotal : 0;
  const delivery = (typeof cartDelivery !== 'undefined') ? cartDelivery : 0;

  function showCouponMessage(text, type) {
    couponMessage.textContent = text;
    couponMessage.className = `coupon-message ${type}`;
    couponMessage.style.display = "block";
  }

  function applyDiscountPreview(discount) {
    const total = Math.max(subtotal + delivery - discount, 0);

    if (discount > 0) {
      summaryDiscountContainer.style.display = 'flex';
      summaryDiscount.textContent = `-₹${discount}`;
    } else {
      summaryDiscountContainer.style.display = 'none';
    }

    summaryTotal.textContent = `₹${total}`;
  }

  function tryApplyCoupon(rawCode) {
    const code = rawCode.trim().toUpperCase();
    let discount = 0;

    if (code === "") {
      applyDiscountPreview(0);
      couponMessage.style.display = "none";
      return;
    }

    if (code === "CRAVE20") {
      discount = Math.round(subtotal * 0.2);
      showCouponMessage("CRAVE20 applied! You saved 20% (preview only).", "success");
    } else if (code === "WELCOME50") {
      discount = 50;
      showCouponMessage("WELCOME50 applied! You saved ₹50 (preview only).", "success");
    } else if (code === "WEEKEND100") {
      discount = 100;
      showCouponMessage("WEEKEND100 applied! You saved ₹100 (preview only).", "success");
    } else {
      showCouponMessage("Invalid coupon code. Try CRAVE20 or WELCOME50.", "error");
      applyDiscountPreview(0);
      return;
    }

    if (discount > subtotal) discount = subtotal;
    applyDiscountPreview(discount);
  }

  if (couponForm) {
    couponForm.addEventListener('submit', (e) => {
      e.preventDefault();
      tryApplyCoupon(couponInput.value);
    });
  }

  // If the user copied a code from the Offers page, auto-fill and apply it here.
  // Cleared immediately after use so it doesn't silently reapply on every future visit.
  const handedOffCode = localStorage.getItem('craveboxAppliedCoupon');
  if (handedOffCode && couponInput) {
    couponInput.value = handedOffCode;
    tryApplyCoupon(handedOffCode);
    localStorage.removeItem('craveboxAppliedCoupon');
  }
});