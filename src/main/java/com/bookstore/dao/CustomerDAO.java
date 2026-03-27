package com.bookstore.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.bookstore.connection.DBContext;
import com.bookstore.models.Customer;

public class CustomerDAO {
    
    // Tìm khách hàng theo số điện thoại
    public Customer getCustomerByPhone(String phone) {
        String query = "SELECT CustomerID, FullName, Phone, RewardPoints FROM tbl_Customers WHERE Phone = ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, phone);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Customer(
                        rs.getInt("CustomerID"),
                        rs.getNString("FullName"),
                        rs.getString("Phone"),
                        rs.getInt("RewardPoints")
                    );
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Thêm khách hàng mới và trả về ID
    public int addCustomer(String fullName, String phone) {
        String query = "INSERT INTO tbl_Customers (FullName, Phone, RewardPoints) VALUES (?, ?, 0)";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query, PreparedStatement.RETURN_GENERATED_KEYS)) {
            ps.setNString(1, fullName);
            ps.setString(2, phone);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    // Cập nhật điểm thưởng
    public boolean updateRewardPoints(int customerID, int pointsToAdd) {
        String query = "UPDATE tbl_Customers SET RewardPoints = RewardPoints + ? WHERE CustomerID = ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, pointsToAdd);
            ps.setInt(2, customerID);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
