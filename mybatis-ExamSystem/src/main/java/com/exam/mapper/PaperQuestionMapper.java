package com.exam.mapper;

import com.exam.entity.PaperQuestion;
import java.util.List;

public interface PaperQuestionMapper {
    // 批量添加试卷-试题关联
    int batchInsert(List<PaperQuestion> list);
    // 按试卷ID删除所有关联
    int deleteByPaperId(Integer paperId);
    // 按试卷ID查询关联的试题
    List<PaperQuestion> selectByPaperId(Integer paperId);
}