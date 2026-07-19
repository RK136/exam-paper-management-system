package com.exam.service.impl;

import com.exam.entity.Question;
import com.exam.mapper.QuestionMapper;
import com.exam.service.QuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Service
public class QuestionServiceImpl implements QuestionService {

    @Autowired
    private QuestionMapper questionMapper;

    // 原有方法实现（省略，保持不变）
    @Override
    public void add(Question question) {
        questionMapper.insert(question);
    }

    @Override
    public void update(Question question) {
        questionMapper.update(question);
    }

    @Override
    public void delete(Integer id) {
        questionMapper.deleteById(id);
    }

    @Override
    public Question findById(Integer id) {
        return questionMapper.selectById(id);
    }

    @Override
    public List<Question> findBySubjectId(Integer subjectId) {
        return questionMapper.selectBySubjectId(subjectId);
    }

    @Override
    public List<Question> findAll() {
        return questionMapper.selectAll();
    }

    @Override
    public void saveBatch(List<Question> questions) {
        questionMapper.insertBatch(questions);
    }

    @Override
    public List<Question> findBySubjectIdAndDifficulty(Integer subjectId, String difficulty) {
        return questionMapper.findBySubjectIdAndDifficulty(subjectId, difficulty);
    }

    // 关键实现：直接传递参数，与接口@Param名对应
    @Override
    public List<Question> findBySubjectAndType(Integer subjectId, Integer type) {
        // 调用Mapper的selectBySubjectAndType，参数名已通过@Param明确
        return questionMapper.selectBySubjectAndType(subjectId, type);
    }

    // 关键实现：批量查询传递List参数
    @Override
    public List<Question> findByIds(List<Integer> ids) {
        return questionMapper.selectByIds(ids);
    }
}