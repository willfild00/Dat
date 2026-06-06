package org.library.singleton;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBContext {
    private static DBContext instance;
    private static Connection connection;

    private DBContext() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL driver not found", e);
        }
    }

    public static synchronized DBContext getInstance() {
        if (instance == null) {
            instance = new DBContext();
        }
        return instance;
    }

    public static Connection getConnection() throws SQLException {
        if (connection == null || connection.isClosed()) {
            connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/dat?useSSL=false&serverTimezone=Asia/Ho_Chi_Minh&characterEncoding=UTF-8",
                "root", "123456");
        }
        return connection;
    }

    public static void main(String[] args) {
        try {
            Connection conn = DBContext.getInstance().getConnection();
            System.out.println("Connected: " + (conn != null && !conn.isClosed()));
            conn.close();
        } catch (SQLException e) {
            System.err.println("Connection failed: " + e.getMessage());
        }
    }
}
