package com.exam.entity;

import lombok.Data;
import java.util.List;

@Data
public class Paper {
    private Integer id;
    private String title;
    private Integer subjectId;
    private Integer totalScore;
    private Integer timeLimit; // 分钟
    private Integer status; // 0=草稿,1=发布

    // 新增：临时存储试卷包含的试题（仅用于导入时传递数据，不存入数据库）
    private List<Question> questions;
}