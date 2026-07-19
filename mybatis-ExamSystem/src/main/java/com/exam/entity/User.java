package com.exam.entity;

import lombok.Data;
import java.util.Date;

@Data
public class User {
    private Integer id;
    private String username;
    private String password;
    private Integer role; // 1=管理员,2=考生
    private Integer status; // 0=禁用,1=正常
    private Date createTime;
}