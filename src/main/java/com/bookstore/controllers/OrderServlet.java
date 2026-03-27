package com.bookstore.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bookstore.dao.OrderDAO;
import com.bookstore.models.Order;
import com.bookstore.models.OrderDetail;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        OrderDAO dao = new OrderDAO();
        
        if("details".equals(action)) {
            // Lấy Ajax details
            int orderId = Integer.parseInt(request.getParameter("id"));
            List<OrderDetail> details = dao.getOrderDetails(orderId);
            
            response.setContentType("text/html;charset=UTF-8");
            PrintWriter out = response.getWriter();
            if(details.isEmpty()) {
                out.print("<tr><td colspan='4'>Không tìm thấy chi tiết!</td></tr>");
            } else {
                for(OrderDetail d : details) {
                    out.print("<tr>");
                    out.print("<td>" + d.getTitle() + "</td>");
                    out.print("<td>" + d.getQuantity() + "</td>");
                    out.print("<td>" + String.format("%.0f", d.getUnitPrice()) + "</td>");
                    out.print("<td>" + String.format("%.0f", d.getSubTotal()) + "</td>");
                    out.print("</tr>");
                }
            }
            return;
        }

        // Action default: Lấy danh sách Order
        // Nhưng trước đó nhớ check nếu không phải Admin hay Staff sẽ không vào được, cho phép cả hai vào xem Order
        String role = (String) request.getSession().getAttribute("USER_ROLE");
        if(role == null) {
            response.sendRedirect("jsp/login.jsp");
            return;
        }

        List<Order> listOrders = dao.getAllOrders();
        request.setAttribute("LIST_ORDERS", listOrders);
        request.getRequestDispatcher("jsp/orders.jsp").forward(request, response);
    }
}
