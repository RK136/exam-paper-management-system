package com.exam.controller;

import com.exam.entity.ExamRecord;
import com.exam.service.ExamService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/exam")
public class ExamController {

    @Autowired
    private ExamService examService;

    // 考试首页
    @GetMapping({"/", ""})
    public String examIndex() {
        return "exam/index";
    }

    // 开始考试
    @GetMapping("/start")
    public String startExam(@RequestParam Integer paperId,
                            HttpSession session) {
        // 创建考试记录
        ExamRecord examRecord = examService.createExamRecord(paperId);
        // 将考试记录存入session
        session.setAttribute("currentExam", examRecord);
        return "exam/start";
    }

    // 提交考试
    @PostMapping("/submit")
    public String submitExam(@SessionAttribute("currentExam") ExamRecord examRecord,
                             HttpSession session) {
        // 提交考试
        examService.submitExam(examRecord);
        // 清除session中的考试记录
        session.removeAttribute("currentExam");
        return "redirect:/result";
    }

    // 自动提交（用于切屏等特殊情况）
    @GetMapping("/autoSubmit")
    public String autoSubmit(@RequestParam Integer recordId) {
        examService.autoSubmit(recordId);
        return "redirect:/result";
    }
}
