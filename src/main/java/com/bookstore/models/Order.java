package com.bookstore.models;

import java.sql.Timestamp;

public class Order {
    private int orderID;
    private Timestamp orderDate;
    private double totalAmount;
    private double customerPaid;
    private double changeAmount;
    private String createdBy;
    private Integer customerID; // Nullable if guest
    private String customerName; // From JOIN

    public Order() {}

    public Order(int orderID, Timestamp orderDate, double totalAmount, double customerPaid, double changeAmount, String createdBy, Integer customerID, String customerName) {
        this.orderID = orderID;
        this.orderDate = orderDate;
        this.totalAmount = totalAmount;
        this.customerPaid = customerPaid;
        this.changeAmount = changeAmount;
        this.createdBy = createdBy;
        this.customerID = customerID;
        this.customerName = customerName;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public int getOrderID() {
        return orderID;
    }
    
    public Integer getCustomerID() {
        return customerID;
    }

    public void setCustomerID(Integer customerID) {
        this.customerID = customerID;
    }

    public void setOrderID(int orderID) {
        this.orderID = orderID;
    }

    public Timestamp getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public double getCustomerPaid() {
        return customerPaid;
    }

    public void setCustomerPaid(double customerPaid) {
        this.customerPaid = customerPaid;
    }

    public double getChangeAmount() {
        return changeAmount;
    }

    public void setChangeAmount(double changeAmount) {
        this.changeAmount = changeAmount;
    }

    public String getCreatedBy() {
        return createdBy;
    }

    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }
}
