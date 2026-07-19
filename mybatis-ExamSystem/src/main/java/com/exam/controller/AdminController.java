package com.exam.controller;

import com.exam.entity.Paper;
import com.exam.entity.Question;
import com.exam.service.ExamService;
import com.exam.service.PaperService;
import com.exam.service.QuestionService;
import com.exam.service.SubjectService;
import com.exam.util.ExcelUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.InputStream;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private ExamService examService; // 试卷CRUD服务
    @Autowired
    private SubjectService subjectService; // 科目服务（若需要动态获取科目）
    @Autowired
    private QuestionService questionService; // 试题服务（导入试题用）
    @Autowired
    private PaperService paperService; // 试卷保存服务

    // ========== 试卷基础CRUD功能 ==========
    @GetMapping("/index")
    public String adminIndex(Model model) {
        List<Paper> paperList = examService.findAllPapers();
        model.addAttribute("paperList", paperList);
        return "exam/index";
    }

    @GetMapping("/paper/add")
    public String toAddPaper(Model model) {
        // 传递科目列表到新增页面
        Map<Integer, String> subjectMap = new HashMap<>();
        subjectMap.put(1, "Java程序设计");
        subjectMap.put(2, "MySQL数据库");
        subjectMap.put(3, "Web前端开发");
        subjectMap.put(4, "Python编程");
        subjectMap.put(5, "数据结构与算法");
        model.addAttribute("subjectMap", subjectMap);
        return "admin/paper/add";
    }

    @PostMapping("/paper/add")
    public String addPaper(Paper paper) {
        paperService.savePaper(paper); // 保存试卷基础信息
        return "redirect:/admin/index";
    }

    @GetMapping("/paper/edit")
    public String toEditPaper(@RequestParam Integer id, Model model) {
        Paper paper = examService.findPaperById(id);
        // 传递科目列表到编辑页面
        Map<Integer, String> subjectMap = new HashMap<>();
        subjectMap.put(1, "Java程序设计");
        subjectMap.put(2, "MySQL数据库");
        subjectMap.put(3, "Web前端开发");
        subjectMap.put(4, "Python编程");
        subjectMap.put(5, "数据结构与算法");
        model.addAttribute("subjectMap", subjectMap);
        model.addAttribute("paper", paper);
        return "admin/paper/edit";
    }

    @PostMapping("/paper/edit")
    public String updatePaper(Paper paper) {
        examService.updatePaper(paper);
        return "redirect:/admin/index";
    }

    @GetMapping("/paper/delete")
    public String deletePaper(@RequestParam Integer id) {
        examService.deletePaper(id);
        return "redirect:/admin/index";
    }

    // ========== 试卷筛选功能 ==========
    @GetMapping("/paper/filter")
    public String filterPapers(
            @RequestParam(required = false, defaultValue = "0") Integer subjectId,
            Model model) {
        Map<Integer, String> subjectMap = new HashMap<>();
        subjectMap.put(1, "Java程序设计");
        subjectMap.put(2, "MySQL数据库");
        subjectMap.put(3, "Web前端开发");
        subjectMap.put(4, "Python编程");
        subjectMap.put(5, "数据结构与算法");
        model.addAttribute("subjectMap", subjectMap);

        List<Paper> paperList;
        if (subjectId == 0) {
            paperList = examService.findAllPapers();
        } else {
            paperList = examService.findPapersBySubjectId(subjectId);
        }
        model.addAttribute("paperList", paperList);
        return "exam/index";
    }

    // ========== 导入试题到题库功能 ==========
    @GetMapping("/import-questions-form")
    public String importQuestionsForm(Model model) {
        // 传递科目列表到导入试题页面
        Map<Integer, String> subjectMap = new HashMap<>();
        subjectMap.put(1, "Java程序设计");
        subjectMap.put(2, "MySQL数据库");
        subjectMap.put(3, "Web前端开发");
        subjectMap.put(4, "Python编程");
        subjectMap.put(5, "数据结构与算法");
        model.addAttribute("subjectMap", subjectMap);
        return "admin/question/import-questions"; // 对应JSP路径
    }

    @PostMapping("/import-questions")
    public String importQuestions(
            @RequestParam("subjectId") Integer subjectId,
            @RequestParam("difficulty") String difficulty,
            @RequestParam("file") MultipartFile file,
            Model model) {
        try {
            if (file.isEmpty()) {
                model.addAttribute("error", "导入失败：请选择Excel文件");
                return "admin/common/import-result";
            }

            InputStream inputStream = file.getInputStream();
            List<Question> questions = ExcelUtils.parseToQuestionLibrary(inputStream, subjectId, difficulty);
            questionService.saveBatch(questions);
            model.addAttribute("success", "试题已成功导入题库！");
        } catch (Exception e) {
            model.addAttribute("error", "导入失败：" + e.getMessage());
            e.printStackTrace();
        }
        return "admin/common/import-result";
    }

    // ========== 直接导入整套试卷功能 ==========
    @GetMapping("/import-paper-form")
    public String importPaperForm(Model model) {
        // 传递科目列表到导入试卷页面
        Map<Integer, String> subjectMap = new HashMap<>();
        subjectMap.put(1, "Java程序设计");
        subjectMap.put(2, "MySQL数据库");
        subjectMap.put(3, "Web前端开发");
        subjectMap.put(4, "Python编程");
        subjectMap.put(5, "数据结构与算法");
        model.addAttribute("subjectMap", subjectMap);
        return "admin/paper/import-paper"; // 对应JSP路径
    }

    @PostMapping("/import-paper")
    public String importPaper(
            @RequestParam("title") String title,
            @RequestParam("subjectId") Integer subjectId,
            @RequestParam("timeLimit") Integer timeLimit,
            @RequestParam("file") MultipartFile file,
            Model model) {
        try {
            if (file.isEmpty()) {
                model.addAttribute("error", "导入失败：请选择Excel文件");
                return "admin/common/import-result";
            }

            InputStream inputStream = file.getInputStream();
            Paper paper = ExcelUtils.parseToPaper(inputStream, title, subjectId, timeLimit);
            paperService.savePaper(paper);
            model.addAttribute("success", "试卷已成功导入并发布！");
        } catch (Exception e) {
            model.addAttribute("error", "导入失败：" + e.getMessage());
            e.printStackTrace();
        }
        return "admin/common/import-result";
    }
}