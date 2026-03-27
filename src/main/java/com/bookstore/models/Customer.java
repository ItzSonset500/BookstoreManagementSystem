package com.bookstore.models;

public class Customer {
    private int customerID;
    private String fullName;
    private String phone;
    private int rewardPoints;

    public Customer() {}

    public Customer(int customerID, String fullName, String phone, int rewardPoints) {
        this.customerID = customerID;
        this.fullName = fullName;
        this.phone = phone;
        this.rewardPoints = rewardPoints;
    }

    public int getCustomerID() { return customerID; }
    public void setCustomerID(int customerID) { this.customerID = customerID; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public int getRewardPoints() { return rewardPoints; }
    public void setRewardPoints(int rewardPoints) { this.rewardPoints = rewardPoints; }
}
