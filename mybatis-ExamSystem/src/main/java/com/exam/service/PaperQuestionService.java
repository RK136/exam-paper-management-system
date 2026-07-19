package com.exam.service;

import com.exam.entity.PaperQuestion;
import java.util.List;

/**
 * 题目服务接口
 * 该接口提供与题目相关的服务操作
 */
public interface PaperQuestionService {
    /**
     * 批量添加题目
     * @param list 包含多个PaperQuestion对象的列表，用于批量添加
     */
    void batchAdd(List<PaperQuestion> list);
}