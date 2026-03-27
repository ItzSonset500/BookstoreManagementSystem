package com.bookstore.controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bookstore.dao.UserDAO;
import com.bookstore.models.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String user = request.getParameter("txtUsername");
        String pass = request.getParameter("txtPassword");
        
        UserDAO dao = new UserDAO();
        User loggedInUser = dao.checkLogin(user, pass);
        
        if (loggedInUser != null) {
            // Đăng nhập thành công, tạo phiên làm việc (Session)
            HttpSession session = request.getSession();
            session.setAttribute("LOGIN_USER", loggedInUser.getUsername());
            session.setAttribute("USER_ROLE", loggedInUser.getRoleID());
            session.setAttribute("FULL_NAME", loggedInUser.getFullName());
            
            // Điều hướng dựa trên chức vụ
            if (loggedInUser.getRoleID().equals("Admin")) {
                response.sendRedirect(request.getContextPath() + "/BookServlet");
            } else {
                response.sendRedirect("jsp/pos.jsp"); // Nhân viên vào luôn trang thu ngân
            }
            
        } else {
            // Sai mật khẩu
            response.sendRedirect("jsp/login.jsp?error=invalid");
        }
    }
}
