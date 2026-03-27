package com.bookstore.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.bookstore.connection.DBContext;

public class OrderDAO {
    
    // Tạo hóa đơn và trừ tồn kho (Sử dụng Transaction)
    // Tạo hóa đơn và trừ tồn kho (Sử dụng Transaction)
    public boolean processCheckout(String username, Integer customerID, double totalAmount, double customerPaid, String[] cartItems) {
        Connection conn = null;
        try {
            conn = new DBContext().getConnection();
            conn.setAutoCommit(false); // Bắt đầu Transaction
            
            // 1. Tạo Order mới
            String insertOrder = "INSERT INTO tbl_Orders (TotalAmount, CustomerPaid, ChangeAmount, CreatedBy, CustomerID) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement psOrder = conn.prepareStatement(insertOrder, PreparedStatement.RETURN_GENERATED_KEYS);
            psOrder.setDouble(1, totalAmount);
            psOrder.setDouble(2, customerPaid);
            psOrder.setDouble(3, customerPaid - totalAmount);
            psOrder.setString(4, username);
            if (customerID != null) psOrder.setInt(5, customerID);
            else psOrder.setNull(5, java.sql.Types.INTEGER);
            psOrder.executeUpdate();
            
            // Lấy OrderID vừa tạo
            ResultSet rsID = psOrder.getGeneratedKeys();
            int orderID = 0;
            if(rsID.next()) orderID = rsID.getInt(1);
            
            // 2. Lưu chi tiết & Trừ tồn kho
            String insertDetail = "INSERT INTO tbl_OrderDetails (OrderID, BookID, Quantity, UnitPrice) VALUES (?, ?, ?, ?)";
            String updateStock = "UPDATE tbl_Books SET StockQuantity = StockQuantity - ? WHERE BookID = ?";
            
            PreparedStatement psDetail = conn.prepareStatement(insertDetail);
            PreparedStatement psStock = conn.prepareStatement(updateStock);
            
            for(String item : cartItems) {
                if(item == null || item.trim().isEmpty()) continue;
                String[] parts = item.split(":"); // Cấu trúc Data: BookID:Quantity:UnitPrice
                String bookID = parts[0];
                int qty = Integer.parseInt(parts[1]);
                double price = Double.parseDouble(parts[2]);
                
                // Lưu Order Detail
                psDetail.setInt(1, orderID);
                psDetail.setString(2, bookID);
                psDetail.setInt(3, qty);
                psDetail.setDouble(4, price);
                psDetail.addBatch();
                
                // Cập nhật Stock
                psStock.setInt(1, qty);
                psStock.setString(2, bookID);
                psStock.addBatch();
            }
            
            psDetail.executeBatch();
            psStock.executeBatch();
            
            // 3. Cộng điểm thưởng cho khách hàng (1% doanh thu)
            if (customerID != null) {
                int points = (int)(totalAmount / 100);
                String updatePoints = "UPDATE tbl_Customers SET RewardPoints = RewardPoints + ? WHERE CustomerID = ?";
                try (PreparedStatement psPoints = conn.prepareStatement(updatePoints)) {
                    psPoints.setInt(1, points);
                    psPoints.setInt(2, customerID);
                    psPoints.executeUpdate();
                }
            }
            
            // Nếu không có lỗi, Commit Transaction
            conn.commit();
            return true;
            
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if(conn != null) conn.rollback(); // Hủy bỏ nếu có lỗi
            } catch (Exception rollbackEx) {
                rollbackEx.printStackTrace();
            }
            return false;
        } finally {
            try {
                if(conn != null) conn.close();
            } catch (Exception closeEx) {
                closeEx.printStackTrace();
            }
        }
    }

    // Lấy tất cả hóa đơn
    public java.util.List<com.bookstore.models.Order> getAllOrders() {
        java.util.List<com.bookstore.models.Order> list = new java.util.ArrayList<>();
        String query = "SELECT o.OrderID, o.OrderDate, o.TotalAmount, o.CustomerPaid, o.ChangeAmount, o.CreatedBy, o.CustomerID, c.FullName as CustomerName " +
                       "FROM tbl_Orders o LEFT JOIN tbl_Customers c ON o.CustomerID = c.CustomerID " +
                       "ORDER BY o.OrderDate DESC";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                list.add(new com.bookstore.models.Order(
                    rs.getInt("OrderID"),
                    rs.getTimestamp("OrderDate"),
                    rs.getDouble("TotalAmount"),
                    rs.getDouble("CustomerPaid"),
                    rs.getDouble("ChangeAmount"),
                    rs.getString("CreatedBy"),
                    rs.getObject("CustomerID") != null ? rs.getInt("CustomerID") : null,
                    rs.getString("CustomerName")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Lấy chi tiết hóa đơn (kèm theo tên sách từ tbl_Books)
    public java.util.List<com.bookstore.models.OrderDetail> getOrderDetails(int orderID) {
        java.util.List<com.bookstore.models.OrderDetail> list = new java.util.ArrayList<>();
        String query = "SELECT d.DetailID, d.OrderID, d.BookID, b.Title, d.Quantity, d.UnitPrice " +
                       "FROM tbl_OrderDetails d " +
                       "JOIN tbl_Books b ON d.BookID = b.BookID " +
                       "WHERE d.OrderID = ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setInt(1, orderID);
            try(ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new com.bookstore.models.OrderDetail(
                        rs.getInt("DetailID"),
                        rs.getInt("OrderID"),
                        rs.getString("BookID"),
                        rs.getString("Title"),
                        rs.getInt("Quantity"),
                        rs.getDouble("UnitPrice")
                    ));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Lấy doanh thu theo ngày
    public java.util.Map<String, Double> getRevenueByDate() {
        java.util.Map<String, Double> mapData = new java.util.LinkedHashMap<>();
        // Định dạng ngày: yyyy-MM-dd cho tiện parse ở Frontend
        String query = "SELECT CAST(OrderDate AS DATE) as Date, SUM(TotalAmount) as Total " +
                       "FROM tbl_Orders " +
                       "GROUP BY CAST(OrderDate AS DATE) " +
                       "ORDER BY Date ASC";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                mapData.put(rs.getDate("Date").toString(), rs.getDouble("Total"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return mapData;
    }
}
