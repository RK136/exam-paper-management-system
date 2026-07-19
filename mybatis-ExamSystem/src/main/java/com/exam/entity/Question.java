package com.exam.entity;

import lombok.Data;
import javax.persistence.Column; // 导入JPA的Column注解（需确保依赖存在）
import java.util.Date;

@Data
public class Question {
    // 关键修改：添加@Column，指定对应数据库字段为question_id
    @Column(name = "question_id")
    private Integer id;

    private Integer subjectId; // 所属科目ID（默认驼峰映射→数据库subject_id，没问题）
    private Integer type; // 题型（1-4）
    private String content; // 题干
    private String options; // 选项（单选/多选）
    private String answer; // 答案
    private Integer score; // 分值
    private String difficulty; // 试题难度

    // 辅助字段：用于前端显示科目名称（非数据库字段）
    private String subjectName;

    // 辅助字段：题型名称（非数据库字段）
    public String getTypeName() {
        switch (type) {
            case 1: return "单选题"; // 对应Excel题型1
            case 2: return "填空题"; // 对应Excel题型2（原“多选题”错误）
            case 3: return "简答题"; // 对应Excel题型3（原“判断题”错误）
            case 4: return "应用题"; // 对应Excel题型4
            default: return "未知题型";
        }
    }
}