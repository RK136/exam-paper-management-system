package com.exam.service.impl;

import com.exam.entity.User;
import com.exam.mapper.UserMapper;
import com.exam.service.UserService;
import com.exam.util.MD5Util;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Override
    public User login(String username, String password) {
        User user = userMapper.selectByUsername(username);
        if (user == null) throw new RuntimeException("用户名不存在");
        if (!MD5Util.encode(password).equals(user.getPassword())) {
            throw new RuntimeException("密码错误");
        }
        if (user.getStatus() == 0) throw new RuntimeException("账号已禁用");
        return user;
    }

    @Override
    public boolean addStudent(User user) {
        user.setPassword(MD5Util.encode(user.getPassword()));
        user.setRole(2);
        user.setStatus(1);
        return userMapper.insert(user) > 0;
    }

    @Override
    public boolean updatePassword(Integer userId, String oldPassword, String newPassword) {
        User user = userMapper.selectById(userId);
        if (user == null) throw new RuntimeException("用户不存在");
        if (!MD5Util.encode(oldPassword).equals(user.getPassword())) {
            throw new RuntimeException("旧密码错误");
        }
        return userMapper.updatePassword(userId, MD5Util.encode(newPassword)) > 0;
    }
}