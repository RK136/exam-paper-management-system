package com.exam.mapper;

import com.exam.entity.User;
import org.apache.ibatis.annotations.Param;

public interface UserMapper {
    User selectByUsername(String username);
    int insert(User user);
    int updatePassword(@Param("id") Integer id, @Param("newPassword") String newPassword);
    User selectById(Integer id);
}