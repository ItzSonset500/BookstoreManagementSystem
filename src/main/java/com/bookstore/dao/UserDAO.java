package com.bookstore.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.bookstore.connection.DBContext;
import com.bookstore.models.User;

public class UserDAO {
    
    // Hàm xác thực người dùng
    public User checkLogin(String username, String password) {
        String query = "SELECT FullName, RoleID FROM tbl_Users WHERE Username = ? AND PasswordHash = ?";
        
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, username);
            ps.setString(2, password); // Bản Draft dùng string thô để test trước
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String fullName = rs.getString("FullName");
                    String roleID = rs.getString("RoleID");
                    return new User(username, fullName, roleID);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        
        return null; // Đăng nhập thất bại
    }
}
