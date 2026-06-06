package org.library.model;

public class User {
    private int id;
    private String full_Name;
    private String email;
    private String password;
    private String phoneNumber;
    private String role;


    public User() {}

    public User(int id, String full_Name, String email, String password, String phoneNumber, String role) {
        this.id = id;
        this.full_Name = full_Name;
        this.email = email;
        this.password = password;
        this.phoneNumber = phoneNumber;
        this.role = role;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getFull_Name() { return full_Name; }
    public void setFullName(String fullName) { this.full_Name = fullName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}
