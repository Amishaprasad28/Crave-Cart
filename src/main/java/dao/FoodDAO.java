package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import model.Food;
import util.DBConnection;

public class FoodDAO {

    // Get all foods, joined with category name for display
    // This uses Statement (not PreparedStatement) because there is NO user input here -
    // it's a fixed query with no variables, so it's safe to demonstrate Statement usage.
    public List<Food> getAllFoods() {
        List<Food> foods = new ArrayList<>();
        String sql = "SELECT f.*, c.name AS category_name FROM foods f " +
                     "JOIN categories c ON f.category_id = c.id " +
                     "ORDER BY f.id";

        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                foods.add(mapRowToFood(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return foods;
    }

    // Get foods filtered by category - uses PreparedStatement because category_id is user input
    public List<Food> getFoodsByCategory(int categoryId) {
        List<Food> foods = new ArrayList<>();
        String sql = "SELECT f.*, c.name AS category_name FROM foods f " +
                     "JOIN categories c ON f.category_id = c.id " +
                     "WHERE f.category_id = ? ORDER BY f.id";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, categoryId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    foods.add(mapRowToFood(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return foods;
    }

    // Search foods by name - uses PreparedStatement (user input in search box)
    public List<Food> searchFoods(String keyword) {
        List<Food> foods = new ArrayList<>();
        String sql = "SELECT f.*, c.name AS category_name FROM foods f " +
                     "JOIN categories c ON f.category_id = c.id " +
                     "WHERE f.name LIKE ? ORDER BY f.id";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + keyword + "%");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    foods.add(mapRowToFood(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return foods;
    }

    // Get single food by id - used for food details page and cart operations
    public Food getFoodById(int id) {
        Food food = null;
        String sql = "SELECT f.*, c.name AS category_name FROM foods f " +
                     "JOIN categories c ON f.category_id = c.id " +
                     "WHERE f.id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    food = mapRowToFood(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return food;
    }

    // ===== ADMIN OPERATIONS =====

    public boolean addFood(Food food) {
        String sql = "INSERT INTO foods (name, description, price, category_id, image, available, is_veg) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, food.getName());
            ps.setString(2, food.getDescription());
            ps.setDouble(3, food.getPrice());
            ps.setInt(4, food.getCategoryId());
            ps.setString(5, food.getImage());
            ps.setBoolean(6, food.isAvailable());
            ps.setBoolean(7, food.isVeg());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateFood(Food food) {
        String sql = "UPDATE foods SET name=?, description=?, price=?, category_id=?, image=?, available=?, is_veg=? WHERE id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, food.getName());
            ps.setString(2, food.getDescription());
            ps.setDouble(3, food.getPrice());
            ps.setInt(4, food.getCategoryId());
            ps.setString(5, food.getImage());
            ps.setBoolean(6, food.isAvailable());
            ps.setBoolean(7, food.isVeg());
            ps.setInt(8, food.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteFood(int id) {
        String sql = "DELETE FROM foods WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean toggleAvailability(int id, boolean available) {
        String sql = "UPDATE foods SET available = ? WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setBoolean(1, available);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Helper method to avoid repeating the same mapping code in every method above
    private Food mapRowToFood(ResultSet rs) throws SQLException {
        Food food = new Food();
        food.setId(rs.getInt("id"));
        food.setName(rs.getString("name"));
        food.setDescription(rs.getString("description"));
        food.setPrice(rs.getDouble("price"));
        food.setCategoryId(rs.getInt("category_id"));
        food.setCategoryName(rs.getString("category_name"));
        food.setImage(rs.getString("image"));
        food.setAvailable(rs.getBoolean("available"));
        food.setVeg(rs.getBoolean("is_veg"));
        return food;
    }
}