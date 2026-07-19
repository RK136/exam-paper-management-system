package com.exam.entity;

import lombok.Data;

@Data
public class PaperQuestion {
    private Integer id;
    private Integer paperId; // 试卷ID
    private Integer questionId; // 试题ID
    private Integer sort; // 排序
    // 辅助字段：关联的试题详情（非数据库字段）
    private Question question;
}