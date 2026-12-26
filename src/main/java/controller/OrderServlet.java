package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CartItem;
import model.Order;
import model.OrderItem;
import model.User;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private OrderDAO orderDAO = new OrderDAO();

    // Handles viewing "My Orders" page, and viewing a single order's details
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("details".equals(action)) {
            int orderId = Integer.parseInt(request.getParameter("id"));
            Order order = orderDAO.getOrderById(orderId);

            // Security check: make sure this order actually belongs to the logged-in user
            // (the old version trusted the "id" query param blindly)
            if (order == null || order.getUserId() != loggedInUser.getId()) {
                response.sendRedirect("order");
                return;
            }

            List<OrderItem> items = orderDAO.getOrderItems(orderId);
            request.setAttribute("order", order);
            request.setAttribute("orderItems", items);
            request.setAttribute("orderId", orderId);
            request.getRequestDispatcher("order-details.jsp").forward(request, response);
            return;
        }

        if ("reorder".equals(action)) {
            int orderId = Integer.parseInt(request.getParameter("id"));
            Order order = orderDAO.getOrderById(orderId);

            // Same ownership check - don't let someone reorder another user's order
            if (order != null && order.getUserId() == loggedInUser.getId()) {
                List<OrderItem> items = orderDAO.getOrderItems(orderId);

                @SuppressWarnings("unchecked")
                List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
                if (cart == null) {
                    cart = new ArrayList<>();
                }

                for (OrderItem oi : items) {
                    boolean found = false;
                    for (CartItem ci : cart) {
                        if (ci.getFoodId() == oi.getFoodId()) {
                            ci.setQuantity(ci.getQuantity() + oi.getQuantity());
                            found = true;
                            break;
                        }
                    }
                    if (!found) {
                        cart.add(new CartItem(oi.getFoodId(), oi.getFoodName(), oi.getPrice(), oi.getQuantity()));
                    }
                }

                session.setAttribute("cart", cart);
            }

            response.sendRedirect("cart");
            return;
        }

        List<Order> orders = orderDAO.getOrdersByUser(loggedInUser.getId());
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("my-orders.jsp").forward(request, response);
    }

    // Handles placing a new order
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        String address = request.getParameter("address");
        if (address == null || address.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Delivery address is required.");
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
            return;
        }

        double total = 0;
        for (CartItem item : cart) {
            total += item.getSubtotal();
        }

        Order order = new Order();
        order.setUserId(loggedInUser.getId());
        order.setTotalAmount(total);
        order.setAddress(address);

        List<OrderItem> orderItems = new ArrayList<>();
        for (CartItem cartItem : cart) {
            OrderItem oi = new OrderItem();
            oi.setFoodId(cartItem.getFoodId());
            oi.setQuantity(cartItem.getQuantity());
            oi.setPrice(cartItem.getPrice());
            orderItems.add(oi);
        }

        int newOrderId = orderDAO.placeOrder(order, orderItems);

        if (newOrderId > 0) {
            session.removeAttribute("cart");
            response.sendRedirect("order-success.jsp?orderId=" + newOrderId);
        } else {
            request.setAttribute("errorMessage", "Failed to place order. Please try again.");
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
        }
    }
}