package com.exam.service;

import com.exam.entity.User;

public interface UserService {
    User login(String username, String password);
    boolean addStudent(User user);
    boolean updatePassword(Integer userId, String oldPassword, String newPassword);
}