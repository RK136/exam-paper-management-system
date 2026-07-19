package com.exam.controller;

import com.exam.entity.Question;
import com.exam.service.QuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;
import java.util.Arrays;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin/question")
public class QuestionController {

    @Autowired
    private QuestionService questionService;

    /**
     * 接口1：按条件查询题库试题（供弹窗筛选）
     * 前端调用示例：/admin/question/getQuestionList?subjectId=1&type=2
     */
    @GetMapping("/getQuestionList")
    @ResponseBody
    public List<Question> getQuestionList(
            @RequestParam(required = false) Integer subjectId,  // 科目ID（可选）
            @RequestParam(required = false) Integer type) {     // 题型（可选，1-4）
        // 关键修改：将findQuestions改为findBySubjectAndType，与Service方法名一致
        return questionService.findBySubjectAndType(subjectId, type);
    }

    /**
     * 接口2：批量查询已选试题详情（供已选列表展示）
     * 前端调用示例：/admin/question/getSelectedQuestions?ids=1,2,3
     */
    @GetMapping("/getSelectedQuestions")
    @ResponseBody
    public List<Question> getSelectedQuestions(@RequestParam String ids) {
        List<Integer> idList = Arrays.stream(ids.split(","))
                .map(Integer::parseInt)
                .collect(Collectors.toList());
        // 此处调用的findByIds与Service方法名一致，无需修改
        return questionService.findByIds(idList);
    }
}