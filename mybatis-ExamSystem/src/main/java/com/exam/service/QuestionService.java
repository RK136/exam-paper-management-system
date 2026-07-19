package com.exam.service;

import com.exam.entity.Question;
import org.apache.ibatis.annotations.Param; // 必须导入该注解
import java.util.List;

public interface QuestionService {
    // 原有方法保留
    void add(Question question);
    void update(Question question);
    void delete(Integer id);
    Question findById(Integer id);
    List<Question> findBySubjectId(Integer subjectId);
    List<Question> findAll();

    // 新增方法
    void saveBatch(List<Question> questions);
    List<Question> findBySubjectIdAndDifficulty(
            @Param("subjectId") Integer subjectId,
            @Param("difficulty") String difficulty
    );

    // 关键修改：添加@Param注解，与Mapper参数名一致
    List<Question> findBySubjectAndType(
            @Param("subjectId") Integer subjectId,  // 明确参数名：subjectId
            @Param("type") Integer type             // 明确参数名：type
    );

    // 关键修改：批量查询方法添加@Param注解
    List<Question> findByIds(@Param("ids") List<Integer> ids); // 明确参数名：ids
}