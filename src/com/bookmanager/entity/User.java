package com.bookmanager.entity;

public class User {
    private int id;
    private String username;
    private String password;
    private String role;   // "admin" 或 "user"
    private java.util.Date createTime;

    public User() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public java.util.Date getCreateTime() { return createTime; }
    public void setCreateTime(java.util.Date createTime) { this.createTime = createTime; }

    public boolean isAdmin() {
        return "admin".equals(role);
    }
}