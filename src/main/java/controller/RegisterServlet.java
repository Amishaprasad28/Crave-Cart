package controller;

import java.io.IOException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read form fields
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // ===== Server-side validation (never trust the client alone) =====
        if (name == null || name.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.length() < 6
                || phone == null || !phone.matches("[0-9]{10}")
                || address == null || address.trim().isEmpty()) {

            request.setAttribute("errorMessage", "Please fill all fields correctly.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Check if email is already registered
        if (userDAO.isEmailExists(email)) {
            request.setAttribute("errorMessage", "This email is already registered. Please login instead.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Build the User object and save it
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setPhone(phone);
        user.setAddress(address);

        boolean success = userDAO.registerUser(user);

        if (success) {
            // Registration successful - send them to login page
            response.sendRedirect("login.jsp?registered=true");
        } else {
            request.setAttribute("errorMessage", "Something went wrong. Please try again.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}