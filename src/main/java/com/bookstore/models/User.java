package com.bookstore.models;

public class User {
    private String username;
    private String fullName;
    private String roleID;

    // Constructors
    public User() {}

    public User(String username, String fullName, String roleID) {
        this.username = username;
        this.fullName = fullName;
        this.roleID = roleID;
    }

    // Getters and Setters
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    
    public String getRoleID() { return roleID; }
    public void setRoleID(String roleID) { this.roleID = roleID; }
}
