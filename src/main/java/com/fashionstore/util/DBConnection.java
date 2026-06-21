package com.fashionstore.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // ===== LOCAL MySQL CONFIGURATION =====
    private static final String HOST     = "localhost";
    private static final String PORT     = "3306";
    private static final String DATABASE = "fashion_store";
    private static final String USER     = "root";
    private static final String PASSWORD = "suhaschougla@2989";

    public static Connection getConnection() {
        try {
            // Load MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = "jdbc:mysql://" + HOST + ":" + PORT + "/" + DATABASE
                    + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";

            Connection conn = DriverManager.getConnection(url, USER, PASSWORD);

            if (conn != null) {
                System.out.println("✅ DB CONNECTED SUCCESSFULLY to " + DATABASE + " on " + HOST);
                return conn;
            }

        } catch (ClassNotFoundException e) {
            System.out.println("❌ JDBC Driver not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("❌ DB CONNECTION FAILED: " + e.getMessage());
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("❌ UNEXPECTED ERROR: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }
}