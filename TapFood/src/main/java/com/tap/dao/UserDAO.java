package com.tap.dao;

import com.tap.model.User;

public interface UserDAO {
    User getUserByUsernameAndPassword(String username, String password);
    void updateLastLogin(int userid);
    void registerUser(User user); // Add method for registration
}
