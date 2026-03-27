package com.bookstore.controllers;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bookstore.dao.BookDAO;
import com.bookstore.models.Book;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    // Xử lý Lấy danh sách hiển thị
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Kiểm tra quyền (Admin)
        String role = (String) request.getSession().getAttribute("USER_ROLE");
        if(role == null || !role.equals("Admin")) {
            response.sendRedirect("jsp/login.jsp");
            return;
        }
        
        BookDAO dao = new BookDAO();
        List<Book> listBooks = dao.getAllBooks();
        request.setAttribute("LIST_BOOKS", listBooks);
        
        request.getRequestDispatcher("jsp/dashboard.jsp").forward(request, response);
    }

    // Xử lý Thêm sách mới
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        String action = request.getParameter("action");
        if("add".equals(action)) {
            String id = request.getParameter("txtBookID");
            String title = request.getParameter("txtTitle");
            String author = request.getParameter("txtAuthor");
            double price = Double.parseDouble(request.getParameter("txtPrice"));
            int stock = Integer.parseInt(request.getParameter("txtStock"));
            
            Book book = new Book(id, title, author, price, stock);
            BookDAO dao = new BookDAO();
            boolean isSuccess = dao.insertBook(book);
            
            if(isSuccess) {
                response.sendRedirect(request.getContextPath() + "/BookServlet?msg=success");
            } else {
                response.sendRedirect(request.getContextPath() + "/BookServlet?msg=error");
            }
        } else if("edit".equals(action)) {
            String id = request.getParameter("txtEditBookID");
            double price = Double.parseDouble(request.getParameter("txtEditPrice"));
            int stock = Integer.parseInt(request.getParameter("txtEditStock"));
            
            Book book = new Book();
            book.setBookID(id);
            book.setPrice(price);
            book.setStockQuantity(stock);
            
            BookDAO dao = new BookDAO();
            boolean isSuccess = dao.updateBook(book);
            
            if(isSuccess) {
                response.sendRedirect(request.getContextPath() + "/BookServlet?msg=success_edit");
            } else {
                response.sendRedirect(request.getContextPath() + "/BookServlet?msg=error_edit");
            }
        }
    }
}
