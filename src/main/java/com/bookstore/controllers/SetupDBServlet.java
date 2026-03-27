package com.bookstore.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.bookstore.connection.DBContext;

@WebServlet("/SetupDB")
public class SetupDBServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        out.println("<html><body>");
        
        try (Connection conn = new DBContext().getConnection();
             Statement stmt = conn.createStatement()) {
            
            out.println("<h3>Đang cập nhật CSDL BookstoreDB...</h3>");

            // 1. Cập nhật bảng tbl_Orders thêm CustomerID
            String alterOrders = "IF COL_LENGTH('tbl_Orders', 'CustomerID') IS NULL " +
                                "ALTER TABLE tbl_Orders ADD CustomerID INT NULL FOREIGN KEY REFERENCES tbl_Customers(CustomerID);";
            stmt.execute(alterOrders);
            out.println("<p>✅ Đã cập nhật bảng tbl_Orders (CustomerID).</p>");

            // 2. Kiểm tra RewardPoints trong tbl_Customers
            String alterCustomers = "IF COL_LENGTH('tbl_Customers', 'RewardPoints') IS NULL " +
                                   "ALTER TABLE tbl_Customers ADD RewardPoints INT DEFAULT 0;";
            stmt.execute(alterCustomers);
            out.println("<p>✅ Đã cập nhật bảng tbl_Customers (RewardPoints).</p>");

            // 3. Chèn khách hàng mẫu nếu chưa có
            String insertCust = "IF NOT EXISTS (SELECT * FROM tbl_Customers WHERE Phone = '0988888888') " +
                                "INSERT INTO tbl_Customers (FullName, Phone, RewardPoints) VALUES (N'Khách Quen', '0988888888', 100);";
            stmt.execute(insertCust);
            out.println("<p>✅ Đã chèn dữ liệu khách hàng mẫu.</p>");

            out.println("<h2 style='color: green;'>Cấu trúc CSDL đã sẵn sàng!</h2>");
            out.println("<a href='index.jsp'>Quay lại Trang chủ</a>");
            
        } catch (Exception e) {
            out.println("<h2 style='color: red;'>Lỗi: " + e.getMessage() + "</h2>");
            e.printStackTrace(out);
        }
        
        out.println("</body></html>");
    }
}
