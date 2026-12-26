package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.FoodDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CartItem;
import model.Food;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private FoodDAO foodDAO = new FoodDAO();

    // Handles "Add to Cart" form submission (POST from food-details.jsp)
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int foodId = Integer.parseInt(request.getParameter("foodId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        if (quantity < 1) {
            quantity = 1;
        }

        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        // Check if this food is already in the cart - if so, just increase quantity
        boolean found = false;
        for (CartItem item : cart) {
            if (item.getFoodId() == foodId) {
                item.setQuantity(item.getQuantity() + quantity);
                found = true;
                break;
            }
        }

        if (!found) {
            Food food = foodDAO.getFoodById(foodId);
            if (food != null) {
                CartItem newItem = new CartItem(food.getId(), food.getName(), food.getPrice(), quantity);
                cart.add(newItem);
            }
        }

        session.setAttribute("cart", cart);
        // "Buy Now" (from food-details.jsp) skips the cart page and goes straight to checkout
        if ("true".equals(request.getParameter("buyNow"))) {
            response.sendRedirect("checkout.jsp");
        } else {
            response.sendRedirect("cart");
        }
    }

    // Handles increase/decrease/remove/view via GET requests
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");

        if (action != null) {
            int foodId = Integer.parseInt(request.getParameter("foodId"));

            if ("increase".equals(action)) {
                for (CartItem item : cart) {
                    if (item.getFoodId() == foodId) {
                        item.setQuantity(item.getQuantity() + 1);
                        break;
                    }
                }
            } else if ("decrease".equals(action)) {
                for (CartItem item : cart) {
                    if (item.getFoodId() == foodId) {
                        int newQty = item.getQuantity() - 1;
                        if (newQty <= 0) {
                            cart.remove(item);
                        } else {
                            item.setQuantity(newQty);
                        }
                        break;
                    }
                }
            } else if ("remove".equals(action)) {
                cart.removeIf(item -> item.getFoodId() == foodId);
            }

            session.setAttribute("cart", cart);
        }

        // Calculate total
        double total = 0;
        for (CartItem item : cart) {
            total += item.getSubtotal();
        }

        request.setAttribute("cart", cart);
        request.setAttribute("cartTotal", total);
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
}