// Client-side validation for the Registration form
function validateRegisterForm() {
    var name = document.getElementById("name").value.trim();
    var email = document.getElementById("email").value.trim();
    var password = document.getElementById("password").value;
    var phone = document.getElementById("phone").value.trim();
    var address = document.getElementById("address").value.trim();
    var errorSpan = document.getElementById("formError");

    errorSpan.textContent = "";

    if (name === "") {
        errorSpan.textContent = "Name is required.";
        return false;
    }

    var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
        errorSpan.textContent = "Please enter a valid email address.";
        return false;
    }

    if (password.length < 6) {
        errorSpan.textContent = "Password must be at least 6 characters.";
        return false;
    }

    var phonePattern = /^[0-9]{10}$/;
    if (!phonePattern.test(phone)) {
        errorSpan.textContent = "Phone number must be exactly 10 digits.";
        return false;
    }

    if (address === "") {
        errorSpan.textContent = "Address is required.";
        return false;
    }

    return true;
}

// Client-side validation for the Login form
function validateLoginForm() {
    var email = document.getElementById("email").value.trim();
    var password = document.getElementById("password").value;
    var errorSpan = document.getElementById("formError");

    errorSpan.textContent = "";

    var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
        errorSpan.textContent = "Please enter a valid email address.";
        return false;
    }

    if (password === "") {
        errorSpan.textContent = "Password is required.";
        return false;
    }

    return true;
}

// Confirmation dialog before removing a cart item
function confirmRemove() {
    return confirm("Are you sure you want to remove this item from your cart?");
}

// Client-side validation for the Checkout form
function validateCheckoutForm() {
    var address = document.getElementById("address").value.trim();
    var errorSpan = document.getElementById("formError");

    errorSpan.textContent = "";

    if (address === "") {
        errorSpan.textContent = "Delivery address is required.";
        return false;
    }

    return confirm("Confirm placing this order?");
}

// Client-side validation for the Admin Add/Edit Food form
function validateAddFoodForm() {
    var name = document.getElementById("foodName").value.trim();
    var description = document.getElementById("foodDescription").value.trim();
    var price = document.getElementById("foodPrice").value;
    var errorSpan = document.getElementById("formError");

    errorSpan.textContent = "";

    if (name === "") {
        errorSpan.textContent = "Food name is required.";
        return false;
    }

    if (description === "") {
        errorSpan.textContent = "Description is required.";
        return false;
    }

    if (price === "" || parseFloat(price) <= 0) {
        errorSpan.textContent = "Please enter a valid price greater than 0.";
        return false;
    }

    return true;
}

// Confirmation dialog before deleting a food item (admin)
function confirmDelete() {
    return confirm("Are you sure you want to delete this food item? This cannot be undone.");
}