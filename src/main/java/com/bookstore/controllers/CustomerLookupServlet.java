package com.bookstore.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.bookstore.dao.CustomerDAO;
import com.bookstore.models.Customer;

@WebServlet("/CustomerLookup")
public class CustomerLookupServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String phone = request.getParameter("phone");
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        if (phone != null && !phone.trim().isEmpty()) {
            CustomerDAO dao = new CustomerDAO();
            Customer c = dao.getCustomerByPhone(phone);
            if (c != null) {
                out.print("{\"found\": true, \"name\": \"" + c.getFullName() + "\", \"points\": " + c.getRewardPoints() + "}");
            } else {
                out.print("{\"found\": false}");
            }
        } else {
            out.print("{\"found\": false}");
        }
    }
}
