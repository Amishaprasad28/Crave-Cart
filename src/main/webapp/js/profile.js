document.addEventListener('DOMContentLoaded', () => {
  // Profile data is rendered server-side in profile.jsp from the real
  // logged-in user, and "Save Changes" is a real POST to /profile (see
  // ProfileServlet). This file only handles toggling between display mode
  // and edit mode - no localStorage, no client-side profile state.

  const editProfileBtn = document.getElementById('edit-profile-btn');
  const cancelEditBtn = document.getElementById('cancel-edit-btn');
  const profileDisplayFields = document.getElementById('profile-display-fields');
  const profileEditForm = document.getElementById('profile-edit-form');

  if (editProfileBtn && cancelEditBtn && profileDisplayFields && profileEditForm) {
    editProfileBtn.addEventListener('click', () => {
      profileDisplayFields.classList.add('hidden');
      profileEditForm.classList.add('active');
      editProfileBtn.style.display = 'none';
    });

    cancelEditBtn.addEventListener('click', () => {
      profileDisplayFields.classList.remove('hidden');
      profileEditForm.classList.remove('active');
      editProfileBtn.style.display = 'inline-flex';
    });
  }
});