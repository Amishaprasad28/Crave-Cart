package controller;

import java.io.IOException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String rememberMe = request.getParameter("rememberMe"); // "on" if checked, null if not

        // Server-side validation
        if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("errorMessage", "Please enter both email and password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        User user = userDAO.login(email, password);

        if (user == null) {
            request.setAttribute("errorMessage", "Invalid email or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // ===== Login successful: create session =====
        HttpSession session = request.getSession(); // creates a new session if one doesn't exist
        session.setAttribute("loggedInUser", user);
        session.setMaxInactiveInterval(30 * 60); // session expires after 30 minutes of inactivity

        // ===== Handle "Remember Email" cookie =====
        if ("on".equals(rememberMe)) {
            Cookie emailCookie = new Cookie("rememberedEmail", email);
            emailCookie.setMaxAge(7 * 24 * 60 * 60); // remember for 7 days
            emailCookie.setPath("/"); // available across the whole app
            response.addCookie(emailCookie);
        } else {
            // If unchecked, remove any previously saved cookie
            Cookie emailCookie = new Cookie("rememberedEmail", "");
            emailCookie.setMaxAge(0); // deletes the cookie
            emailCookie.setPath("/");
            response.addCookie(emailCookie);
        }

        // ===== Role-based redirect =====
        if ("ADMIN".equals(user.getRole())) {
            response.sendRedirect("admin/dashboard.jsp");
        } else {
            response.sendRedirect("food");
        }
    }
}