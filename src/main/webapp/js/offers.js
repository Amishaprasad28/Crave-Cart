document.addEventListener('DOMContentLoaded', () => {
  // Sticky header, mobile menu, and newsletter are handled by common.js.
  // This file only handles copying a coupon code to the clipboard, and
  // stashing it so the cart page can auto-fill it (see cart.js).

  const copyBtns = document.querySelectorAll('.btn-copy-code');

  copyBtns.forEach(btn => {
    btn.addEventListener('click', (e) => {
      e.stopPropagation();
      const code = btn.getAttribute('data-code');
      if (!code) return;

      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(code).then(() => {
          showCopySuccess(btn, code);
        }).catch(() => {
          fallbackCopyText(btn, code);
        });
      } else {
        fallbackCopyText(btn, code);
      }
    });
  });

  function showCopySuccess(btn, code) {
    // Remembered so cart.jsp can auto-fill the coupon box - purely a UX
    // convenience, same cosmetic-preview scope as the coupon system itself.
    localStorage.setItem('craveboxAppliedCoupon', code);

    const originalText = btn.textContent;
    btn.textContent = "Copied! \u2713";
    btn.classList.add('copied');
    btn.disabled = true;

    createFloatingText(btn, 'Coupon copied to clipboard!');

    setTimeout(() => {
      btn.textContent = originalText;
      btn.classList.remove('copied');
      btn.disabled = false;
    }, 1500);
  }

  function fallbackCopyText(btn, code) {
    localStorage.setItem('craveboxAppliedCoupon', code);
    window.prompt("Copy coupon code manually:", code);
    showCopySuccess(btn, code);
  }

  function createFloatingText(targetBtn, text) {
    const rect = targetBtn.getBoundingClientRect();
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