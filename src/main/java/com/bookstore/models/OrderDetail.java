package com.bookstore.models;

public class OrderDetail {
    private int detailID;
    private int orderID;
    private String bookID;
    private String title; // Retrieved from Join with tbl_Books
    private int quantity;
    private double unitPrice;

    public OrderDetail() {}

    public OrderDetail(int detailID, int orderID, String bookID, String title, int quantity, double unitPrice) {
        this.detailID = detailID;
        this.orderID = orderID;
        this.bookID = bookID;
        this.title = title;
        this.quantity = quantity;
        this.unitPrice = unitPrice;
    }

    public int getDetailID() {
        return detailID;
    }

    public void setDetailID(int detailID) {
        this.detailID = detailID;
    }

    public int getOrderID() {
        return orderID;
    }

    public void setOrderID(int orderID) {
        this.orderID = orderID;
    }

    public String getBookID() {
        return bookID;
    }

    public void setBookID(String bookID) {
        this.bookID = bookID;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(double unitPrice) {
        this.unitPrice = unitPrice;
    }
    
    public double getSubTotal() {
        return this.quantity * this.unitPrice;
    }
}
