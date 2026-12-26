package util;

import java.sql.Connection;

public class TestConnection {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                System.out.println("SUCCESS: Connected to food_ordering database!");
            }
        } catch (Exception e) {
            System.out.println("FAILED to connect. Error details below:");
            e.printStackTrace();
        }
    }
}