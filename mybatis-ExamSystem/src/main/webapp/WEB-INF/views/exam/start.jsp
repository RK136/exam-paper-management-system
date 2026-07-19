<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>考试进行中</title>
    <link rel="stylesheet" href="/static/css/style.css">
</head>
<body>
<div class="exam-container">
    <div class="exam-header">
        <h1>${currentExam.paper.title}</h1>
        <div class="timer">剩余时间：<span id="timer">${currentExam.remainingTime}</span>分钟</div>
    </div>

    <div class="exam-content">
        <!-- 题目内容将在这里动态加载 -->
    </div>

    <div class="exam-footer">
        <button id="submitBtn" class="btn-submit">提交考试</button>
    </div>
</div>

<script src="/static/js/exam.js"></script>
</body>
</html>
