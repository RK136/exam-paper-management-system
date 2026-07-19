package com.exam.entity;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.util.Date;

/**
 * 考试记录表
 * 记录用户整体考试情况（如开始时间、提交时间、切屏次数等）
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ExamRecord {
    // 主键ID
    private Integer id;

    // 用户ID（关联用户表）
    private Integer userId;

    // 试卷ID（关联试卷表）
    private Integer paperId;

    // 考试开始时间
    private Date startTime;

    // 考试提交时间（可为空）
    private Date submitTime;

    // 考试得分（-1表示未提交）
    private Integer score;

    // 切屏次数（防作弊统计）
    private Integer screenCount;
}