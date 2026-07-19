package com.exam.mapper;
import com.exam.entity.Paper;
import java.util.List;

public interface PaperMapper {
    List<Paper> selectAll(); // 已实现
    Paper selectById(Integer id);
    int insert(Paper paper);
    int update(Paper paper);
    int deleteById(Integer id);
    List<Paper> selectBySubjectId(Integer subjectId); // 新增：按科目ID查询
}