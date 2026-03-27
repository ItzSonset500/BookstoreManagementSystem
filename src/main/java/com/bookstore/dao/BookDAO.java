package com.bookstore.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.bookstore.connection.DBContext;
import com.bookstore.models.Book;

public class BookDAO {

    // Lấy toàn bộ sách đang bán
    public List<Book> getAllBooks() {
        List<Book> list = new ArrayList<>();
        String query = "SELECT BookID, Title, Author, Price, StockQuantity FROM tbl_Books WHERE Status = 1";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                list.add(new Book(
                    rs.getString("BookID"),
                    rs.getString("Title"),
                    rs.getString("Author"),
                    rs.getDouble("Price"),
                    rs.getInt("StockQuantity")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Thêm sách mới
    public boolean insertBook(Book book) {
        String query = "INSERT INTO tbl_Books (BookID, Title, Author, Price, StockQuantity, Status) VALUES (?, ?, ?, ?, ?, 1)";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, book.getBookID());
            ps.setString(2, book.getTitle());
            ps.setString(3, book.getAuthor());
            ps.setDouble(4, book.getPrice());
            ps.setInt(5, book.getStockQuantity());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Cập nhật giá và tồn kho sách
    public boolean updateBook(Book book) {
        String query = "UPDATE tbl_Books SET Price = ?, StockQuantity = ? WHERE BookID = ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setDouble(1, book.getPrice());
            ps.setInt(2, book.getStockQuantity());
            ps.setString(3, book.getBookID());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
