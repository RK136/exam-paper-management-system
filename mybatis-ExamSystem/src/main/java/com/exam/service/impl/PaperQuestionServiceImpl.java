package com.exam.service.impl;

import com.exam.entity.PaperQuestion;
import com.exam.mapper.PaperQuestionMapper;
import com.exam.service.PaperQuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class PaperQuestionServiceImpl implements PaperQuestionService {
    @Autowired
    private PaperQuestionMapper paperQuestionMapper; // 自动注入PaperQuestionMapper接口，用于数据库操作

/**
 * 批量添加试卷题目关联信息
 * @param list 包含多个PaperQuestion对象的列表，每个对象代表试卷与题目的一条关联记录
 */
    @Override
    public void batchAdd(List<PaperQuestion> list) {
        // 调用paperQuestionMapper的batchInsert方法执行批量插入操作
        paperQuestionMapper.batchInsert(list); // 通过Mapper将试卷与题目的关联关系批量插入到数据库
    }
}