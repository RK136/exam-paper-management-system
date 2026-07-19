package com.exam.mapper;

import com.exam.entity.Question;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

@Mapper
public interface QuestionMapper {
    // 原有方法保留
    void insert(Question question);
    void update(Question question);
    void deleteById(Integer id);
    Question selectById(Integer id);
    List<Question> selectBySubjectId(Integer subjectId);
    List<Question> selectAll();

    // 新增方法
    void insertBatch(List<Question> questions);
    List<Question> findBySubjectIdAndDifficulty(
            @Param("subjectId") Integer subjectId,
            @Param("difficulty") String difficulty
    );

    // 按科目和题型查询（已正确添加@Param）
    List<Question> selectBySubjectAndType(
            @Param("subjectId") Integer subjectId,
            @Param("type") Integer type
    );

    // 批量按ID查询（已正确添加@Param）
    List<Question> selectByIds(@Param("ids") List<Integer> ids);
}