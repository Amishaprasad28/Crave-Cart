package controller;

import java.io.IOException;
import java.util.List;

import dao.CategoryDAO;
import dao.FoodDAO;
import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Category;
import model.Food;
import model.Order;
import model.OrderItem;
import model.User;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private FoodDAO foodDAO = new FoodDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();
    private OrderDAO orderDAO = new OrderDAO();

    private boolean isAdmin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return false;
        }
        return true;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        String action = request.getParameter("action");

        if ("addFoodForm".equals(action)) {
            List<Category> categories = categoryDAO.getAllCategories();
            request.setAttribute("categories", categories);
            request.getRequestDispatcher("admin/add-food.jsp").forward(request, response);
            return;
        }

        if ("manageFood".equals(action)) {
            List<Food> foods = foodDAO.getAllFoods();
            request.setAttribute("foods", foods);
            request.getRequestDispatcher("admin/manage-food.jsp").forward(request, response);
            return;
        }

        if ("editFoodForm".equals(action)) {
            int foodId = Integer.parseInt(request.getParameter("id"));
            Food food = foodDAO.getFoodById(foodId);
            List<Category> categories = categoryDAO.getAllCategories();
            request.setAttribute("food", food);
            request.setAttribute("categories", categories);
            request.getRequestDispatcher("admin/edit-food.jsp").forward(request, response);
            return;
        }

        if ("deleteFood".equals(action)) {
            int foodId = Integer.parseInt(request.getParameter("id"));
            foodDAO.deleteFood(foodId);
            response.sendRedirect("admin?action=manageFood");
            return;
        }

        if ("toggleAvailability".equals(action)) {
            int foodId = Integer.parseInt(request.getParameter("id"));
            boolean currentStatus = Boolean.parseBoolean(request.getParameter("current"));
            foodDAO.toggleAvailability(foodId, !currentStatus);
            response.sendRedirect("admin?action=manageFood");
            return;
        }

        if ("viewOrders".equals(action)) {
            List<Order> orders = orderDAO.getAllOrders();
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("admin/orders.jsp").forward(request, response);
            return;
        }

        if ("viewOrderItems".equals(action)) {
            int orderId = Integer.parseInt(request.getParameter("id"));
            List<OrderItem> items = orderDAO.getOrderItems(orderId);
            request.setAttribute("orderItems", items);
            request.setAttribute("orderId", orderId);
            request.getRequestDispatcher("admin/order-items.jsp").forward(request, response);
            return;
        }

        // Default: dashboard
        request.getRequestDispatcher("admin/dashboard.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        String action = request.getParameter("action");

        if ("addFood".equals(action)) {
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            String image = request.getParameter("image");
            boolean isVeg = "on".equals(request.getParameter("isVeg"));

            Food food = new Food();
            food.setName(name);
            food.setDescription(description);
            food.setPrice(price);
            food.setCategoryId(categoryId);
            food.setImage(image);
            food.setAvailable(true);
            food.setVeg(isVeg);

            foodDAO.addFood(food);

            response.sendRedirect("admin?action=manageFood");
            return;
        }

        if ("editFood".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            String image = request.getParameter("image");
            boolean available = "on".equals(request.getParameter("available"));
            boolean isVeg = "on".equals(request.getParameter("isVeg"));

            Food food = new Food();
            food.setId(id);
            food.setName(name);
            food.setDescription(description);
            food.setPrice(price);
            food.setCategoryId(categoryId);
            food.setImage(image);
            food.setAvailable(available);
            food.setVeg(isVeg);

            foodDAO.updateFood(food);

            response.sendRedirect("admin?action=manageFood");
            return;
        }
    }
}