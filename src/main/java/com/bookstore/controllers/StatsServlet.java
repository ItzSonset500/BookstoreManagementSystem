package com.bookstore.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bookstore.dao.OrderDAO;

@WebServlet("/StatsServlet")
public class StatsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        OrderDAO dao = new OrderDAO();
        Map<String, Double> revenueData = dao.getRevenueByDate();
        
        // Trả về JSON đơn giản bằng cách build chuỗi
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        StringBuilder json = new StringBuilder("{");
        int count = 0;
        for (Map.Entry<String, Double> entry : revenueData.entrySet()) {
            json.append("\"").append(entry.getKey()).append("\": ").append(entry.getValue());
            if (++count < revenueData.size()) {
                json.append(", ");
            }
        }
        json.append("}");
        
        out.print(json.toString());
        out.flush();
    }
}
