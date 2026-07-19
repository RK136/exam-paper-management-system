package com.exam.entity;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.util.Date;

/**
 * 答题详情实体类
 * 记录用户每道题的作答情况（答案、是否正确、得分等）
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class AnswerDetail {
    // 主键ID
    private Integer id;

    // 考试记录ID（关联考试记录表）
    private Integer recordId;

    // 试题ID（关联试题表）
    private Integer questionId;

    // 用户提交的答案
    private String userAnswer;

    // 是否正确（1：正确，0：错误）
    private Integer isCorrect;

    // 答题时间（自动更新）
    private Date saveTime;
}