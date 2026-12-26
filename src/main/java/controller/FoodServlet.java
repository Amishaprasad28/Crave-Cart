package controller;

import java.io.IOException;
import java.util.List;

import dao.CategoryDAO;
import dao.FoodDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Category;
import model.Food;

@WebServlet("/food")
public class FoodServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private FoodDAO foodDAO = new FoodDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("details".equals(action)) {
            // Show a single food's details
            int foodId = Integer.parseInt(request.getParameter("id"));
            Food food = foodDAO.getFoodById(foodId);
            request.setAttribute("food", food);
            request.getRequestDispatcher("food-details.jsp").forward(request, response);
            return;
        }

        // Default: show the menu, optionally filtered by category or search keyword
        String categoryIdParam = request.getParameter("categoryId");
        String keyword = request.getParameter("keyword");

        List<Food> foods;

        if (keyword != null && !keyword.trim().isEmpty()) {
            foods = foodDAO.searchFoods(keyword.trim());
        } else if (categoryIdParam != null && !categoryIdParam.trim().isEmpty()) {
            int categoryId = Integer.parseInt(categoryIdParam);
            foods = foodDAO.getFoodsByCategory(categoryId);
        } else {
            foods = foodDAO.getAllFoods();
        }

        List<Category> categories = categoryDAO.getAllCategories();

        request.setAttribute("foods", foods);
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("menu.jsp").forward(request, response);
    }
}