package com.exam.service;
import com.exam.entity.Paper; // 导入Paper实体
import com.exam.entity.ExamRecord;
import org.springframework.stereotype.Service;

import java.util.List;       // 导入List集合
@Service // 添加@Service注解，让Spring识别为服务
public interface ExamService {

    /**
     * 创建考试记录
     * @param paperId 试卷ID
     * @return 创建的考试记录
     */
    ExamRecord createExamRecord(Integer paperId);

    /**
     * 提交考试
     * @param examRecord 考试记录
     */
    void submitExam(ExamRecord examRecord);

    /**
     * 自动提交考试（用于切屏等情况）
     * @param recordId 考试记录ID
     */
    void autoSubmit(Integer recordId);
    List<Paper> findAllPapers();
    Paper findPaperById(Integer id); // 编辑试卷需要

    // 新增：添加试卷的方法声明（必须与实现类的方法签名一致）
    void addPaper(Paper paper);

    // 补充：编辑和删除试卷的方法声明（后续会用到）
    void updatePaper(Paper paper);
    void deletePaper(Integer id);
    List<Paper> findPapersBySubjectId(Integer subjectId); // 新增：按科目筛选
}
