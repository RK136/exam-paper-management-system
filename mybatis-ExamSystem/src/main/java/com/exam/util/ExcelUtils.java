package com.exam.util;

import com.exam.entity.Paper;
import com.exam.entity.Question;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class ExcelUtils {

    // 原有方法：获取单元格值（兼容类型）
    private static String getCellValue(Cell cell) {
        if (cell == null) {
            return "";
        }
        String cellValue = "";
        switch (cell.getCellType()) {
            case NUMERIC:
                if (DateUtil.isCellDateFormatted(cell)) {
                    cellValue = cell.getDateCellValue().toString();
                } else {
                    // 避免数字处理数字类型（避免科学计数法）
                    cellValue = String.valueOf((long) cell.getNumericCellValue());
                }
                break;
            case STRING:
                cellValue = cell.getStringCellValue().trim();
                break;
            case BOOLEAN:
                cellValue = String.valueOf(cell.getBooleanCellValue());
                break;
            case FORMULA:
                cellValue = cell.getCellFormula();
                break;
            default:
                cellValue = "";
        }
        return cellValue;
    }

    // 新增：解析Excel为“试题库试题”（保持不变）
    public static List<Question> parseToQuestionLibrary(
            InputStream inputStream, Integer subjectId, String difficulty) throws Exception {
        List<Question> questions = new ArrayList<>();
        Workbook workbook = new XSSFWorkbook(inputStream);
        Sheet sheet = workbook.getSheetAt(0);

        // 从第2行开始解析（第1行为表头）
        for (int rowNum = 1; rowNum <= sheet.getLastRowNum(); rowNum++) {
            Row row = sheet.getRow(rowNum);
            if (row == null) continue;
            // 判断是否为空行
            boolean isEmptyRow = true;
            for (Cell cell : row) {
                if (!getCellValue(cell).isEmpty()) {
                    isEmptyRow = false;
                    break;
                }
            }
            if (isEmptyRow) {
                continue;
            }

            Question question = new Question();
            question.setSubjectId(subjectId);
            question.setDifficulty(difficulty);

            // 1. 解析题型（第1列，必须为1-4的数字）
            String typeStr = getCellValue(row.getCell(0));
            String pureType = extractNumbers(typeStr);
            if (pureType.isEmpty()) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【题型】不能为空，请填写1-4的数字（1=单选，2=填空，3=简答，4=应用）");
            }
            question.setType(Integer.parseInt(pureType));

            // 2. 解析题干（第2列，不能为空）
            String content = getCellValue(row.getCell(1));
            if (content.isEmpty()) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【题干】不能为空");
            }
            question.setContent(content);

            // 3. 解析选项（第3列）
            question.setOptions(getCellValue(row.getCell(2)));

            // 4. 解析答案（第4列）
            String answer = getCellValue(row.getCell(3));
            if (answer.isEmpty()) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【答案】不能为空");
            }
            question.setAnswer(answer);

            // 5. 解析分值（第5列）
            String scoreStr = getCellValue(row.getCell(4));
            String pureScore = extractNumbers(scoreStr);
            if (pureScore.isEmpty()) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【分值】不能为空，请填写正整数（如2、5、10）");
            }
            int score = Integer.parseInt(pureScore);
            if (score <= 0) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【分值】必须为正整数（当前值：" + score + "）");
            }
            question.setScore(score);

            questions.add(question);
        }

        workbook.close();
        inputStream.close();
        return questions;
    }

    // 重点修改：解析Excel为“整套试卷”（调整行号逻辑，跳过表头）
    public static Paper parseToPaper(
            InputStream inputStream, String title, Integer subjectId, Integer timeLimit) throws Exception {
        Paper paper = new Paper();
        List<Question> questions = new ArrayList<>();
        Workbook workbook = new XSSFWorkbook(inputStream);
        Sheet sheet = workbook.getSheetAt(0);

        // -------------------------- 关键修改1：跳过表头行，从第2行读取试卷信息 --------------------------
        // 第1行（rowNum=0）：表头，跳过；第2行（rowNum=1）：试卷信息；第3行及以后（rowNum≥2）：试题
        if (sheet.getLastRowNum() < 1) {
            throw new IllegalArgumentException("Excel内容为空，至少需要包含表头和试卷信息行");
        }

        // 1. 读取试卷信息行（第2行，rowNum=1）
        Row paperInfoRow = sheet.getRow(1);
        if (paperInfoRow != null) {
            // 试卷标题（第1列，若Excel有则用Excel的，否则用前端传的）
            String excelTitle = getCellValue(paperInfoRow.getCell(0));
            paper.setTitle(excelTitle.isEmpty() ? title : excelTitle);

            // 科目ID（第2列，容错处理：避免非数字字符串转Integer报错）
            String excelSubjectId = getCellValue(paperInfoRow.getCell(1));
            if (!excelSubjectId.isEmpty() && excelSubjectId.matches("\\d+")) { // 仅当是数字字符串时才转换
                paper.setSubjectId(Integer.parseInt(excelSubjectId));
            } else {
                paper.setSubjectId(subjectId); // 否则用前端传的
            }

            // 考试时长（第3列，容错处理）
            String excelTimeLimit = getCellValue(paperInfoRow.getCell(2));
            if (!excelTimeLimit.isEmpty() && excelTimeLimit.matches("\\d+")) {
                paper.setTimeLimit(Integer.parseInt(excelTimeLimit));
            } else {
                paper.setTimeLimit(timeLimit); // 否则用前端传的
            }
        } else {
            // 若没有试卷信息行，用前端传参
            paper.setTitle(title);
            paper.setSubjectId(subjectId);
            paper.setTimeLimit(timeLimit);
        }
        paper.setStatus(1); // 直接发布


        int totalScore = 0;
        // -------------------------- 关键修改2：试题行从第3行开始（rowNum≥2） --------------------------
        for (int rowNum = 2; rowNum <= sheet.getLastRowNum(); rowNum++) {
            Row row = sheet.getRow(rowNum);
            if (row == null) continue;

            // 过滤空行（避免空行干扰解析）
            boolean isEmptyRow = true;
            for (Cell cell : row) {
                if (!getCellValue(cell).isEmpty()) {
                    isEmptyRow = false;
                    break;
                }
            }
            if (isEmptyRow) continue;


            Question question = new Question();
            question.setSubjectId(paper.getSubjectId() != null ? paper.getSubjectId() : subjectId);
            // 解决difficulty为null问题：默认中等难度
            question.setDifficulty("medium");


            // 1. 解析题型（第1列，必须为1-4的数字）
            String typeStr = getCellValue(row.getCell(0));
            String pureType = extractNumbers(typeStr);
            if (pureType.isEmpty()) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【题型】不能为空，请填写1-4的数字（1=单选，2=填空，3=简答，4=应用）");
            }
            question.setType(Integer.parseInt(pureType));


            // 2. 解析题干（第2列，不能为空）
            String content = getCellValue(row.getCell(1));
            if (content.isEmpty()) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【题干】不能为空");
            }
            question.setContent(content);


            // 3. 解析选项（合并选项A-D：第3列=选项A，第4列=选项B，第5列=选项C，第6列=选项D）
            String optionA = getCellValue(row.getCell(2));
            String optionB = getCellValue(row.getCell(3));
            String optionC = getCellValue(row.getCell(4));
            String optionD = getCellValue(row.getCell(5));
            question.setOptions("A. " + optionA + "\n" + "B. " + optionB + "\n" + "C. " + optionC + "\n" + "D. " + optionD);


            // 4. 解析答案（第7列，不能为空）
            String answer = getCellValue(row.getCell(6));
            if (answer.isEmpty()) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【答案】不能为空");
            }
            question.setAnswer(answer);


            // 5. 解析分值（第8列，必须为正整数）
            String scoreStr = getCellValue(row.getCell(7));
            String pureScore = extractNumbers(scoreStr);
            if (pureScore.isEmpty()) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【分值】不能为空，请填写正整数（如2、5、10）");
            }
            int score = Integer.parseInt(pureScore);
            if (score <= 0) {
                throw new IllegalArgumentException("第" + (rowNum + 1) + "行的【分值】必须为正整数（当前值：" + score + "）");
            }
            question.setScore(score);
            totalScore += score;


            questions.add(question);
        }


        // 校验并设置试卷总分
        if (totalScore <= 0) {
            throw new IllegalArgumentException("试卷总分不能为0，请检查所有试题的分值是否正确");
        }
        paper.setTotalScore(totalScore);
        paper.setQuestions(questions);

        workbook.close();
        inputStream.close();
        return paper;
    }

    // 辅助方法：提取字符串中的纯数字（兼容“1（单选）”“5分”等格式）
    private static String extractNumbers(String input) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        Pattern pattern = Pattern.compile("\\d+");
        Matcher matcher = pattern.matcher(input);
        StringBuilder numbers = new StringBuilder();
        while (matcher.find()) {
            numbers.append(matcher.group());
        }
        return numbers.toString();
    }
}