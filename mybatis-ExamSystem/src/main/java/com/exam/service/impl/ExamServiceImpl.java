package com.exam.service.impl;

import com.exam.entity.ExamRecord;
import com.exam.entity.Paper; // 导入Paper实体
import com.exam.mapper.PaperMapper;
import com.exam.service.ExamService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Service // 只需要一个@Service注解，标记这是服务层实现类
public class  ExamServiceImpl implements ExamService {

    // 注入PaperMapper（MyBatis自动生成实现类）
    @Autowired
    private PaperMapper paperMapper;

    // 原有方法：创建考试记录
    @Override
    public ExamRecord createExamRecord(Integer paperId) {
        ExamRecord examRecord = new ExamRecord();
        examRecord.setPaperId(paperId);
        examRecord.setStartTime(new Date());
        examRecord.setScreenCount(0);
        examRecord.setScore(0); // 初始分数为0
        return examRecord;
    }

    // 原有方法：提交考试
    @Override
    public void submitExam(ExamRecord examRecord) {
        examRecord.setSubmitTime(new Date());
        // TODO: 后续添加保存到数据库的逻辑
    }

    // 原有方法：自动提交
    @Override
    public void autoSubmit(Integer recordId) {
        // TODO: 后续添加自动提交逻辑
    }

    // 新增方法：查询所有试卷（合并到当前类中）
    @Override
    public List<Paper> findAllPapers() {
        List<Paper> papers = paperMapper.selectAll();
        System.out.println("查询到的试卷数量：" + papers.size()); // 日志打印数量
        return papers;
    }

    // 补充：根据ID查询试卷（用于编辑页面回显数据）
    @Override
    public Paper findPaperById(Integer id) {
        // 调用Mapper的selectById方法查询单条数据
        return paperMapper.selectById(id);
    }

    @Override
    @Transactional // 事务：确保数据一致性
    public void addPaper(Paper paper) {
        paperMapper.insert(paper);
        // 预留扩展点：新增试卷后自动创建默认试题关联（未来可实现）
        // TODO: autoAddDefaultQuestions(paper.getId());
    }

    @Override
    @Transactional
    public void updatePaper(Paper paper) {
        paperMapper.update(paper);
        // 预留扩展点：修改试卷后通知已报名学生（未来可实现）
        // TODO: notifyStudents(paper.getId());
    }

    @Override
    @Transactional
    public void deletePaper(Integer id) {
        // 预留扩展点：删除前检查是否有学生已报名（未来可实现）
        // if (hasStudentSignedUp(id)) {
        //     throw new RuntimeException("该试卷已有学生报名，无法删除");
        // }
        paperMapper.deleteById(id);
    }

    @Override
    public List<Paper> findPapersBySubjectId(Integer subjectId) {
        return paperMapper.selectBySubjectId(subjectId);
    }
}