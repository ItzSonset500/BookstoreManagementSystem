package com.bookstore.controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bookstore.dao.OrderDAO;
import com.bookstore.dao.CustomerDAO;
import com.bookstore.models.Customer;

@WebServlet("/POSServlet")
public class POSServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        // Nhận String dữ liệu giỏ hàng từ Frontend (VD: 978-123:2:85000,978-456:1:65000)
        String cartData = request.getParameter("cartData");
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        double customerPaid = Double.parseDouble(request.getParameter("customerPaid"));
        String username = (String) request.getSession().getAttribute("LOGIN_USER");
        String customerPhone = request.getParameter("customerPhone");
        String customerName = request.getParameter("customerName");
        
        Integer customerID = null;
        if (customerPhone != null && !customerPhone.trim().isEmpty()) {
            CustomerDAO cDao = new CustomerDAO();
            Customer c = cDao.getCustomerByPhone(customerPhone);
            if (c != null) {
                customerID = c.getCustomerID();
            } else if (customerName != null && !customerName.trim().isEmpty()) {
                // Thêm khách hàng mới nếu chưa có
                customerID = cDao.addCustomer(customerName, customerPhone);
            }
        }
        
        if (cartData != null && !cartData.isEmpty()) {
            String[] cartItems = cartData.split(","); // Chia thành từng mảng sản phẩm
            
            OrderDAO dao = new OrderDAO();
            boolean isSuccess = dao.processCheckout(username, customerID, totalAmount, customerPaid, cartItems);
            
            if(isSuccess) {
                response.sendRedirect(request.getContextPath() + "/jsp/pos.jsp?msg=CheckoutSuccess");
            } else {
                response.sendRedirect(request.getContextPath() + "/jsp/pos.jsp?msg=CheckoutFailed");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/jsp/pos.jsp?msg=EmptyCart");
        }
    }
}
