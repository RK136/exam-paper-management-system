<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>试卷列表 - 教师端</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/index">试卷管理系统</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/index">试卷列表</a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        批量导入
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/import-questions-form">导入试题到题库</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/import-paper-form">直接导入整套试卷</a></li>
                    </ul>
                </li>
                <li class="nav-item">
                    <a class="nav-link disabled" href="#" tabindex="-1">成绩统计</a>
                </li>
            </ul>
            <div class="navbar-nav">
                <a class="nav-link text-light" href="${pageContext.request.contextPath}/logout"
                   onclick="return confirm('确定退出登录吗？')">
                    <i class="bi bi-box-arrow-right"></i> 退出
                </a>
            </div>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3><i class="bi bi-book-half text-primary"></i> 试卷管理</h3>
        <div>
            <a href="${pageContext.request.contextPath}/admin/paper/add" class="btn btn-success me-2">
                <i class="bi bi-plus-circle"></i> 新增试卷
            </a>
            <a href="${pageContext.request.contextPath}/admin/import-questions-form" class="btn btn-primary me-2">
                <i class="bi bi-file-earmark-spreadsheet"></i> 导入试题到题库
            </a>
            <a href="${pageContext.request.contextPath}/admin/import-paper-form" class="btn btn-info">
                <i class="bi bi-file-earmark-excel"></i> 直接导入整套试卷
            </a>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-hover table-striped">
                <thead class="table-primary">
                <tr>
                    <th>ID</th>
                    <th>试卷标题</th>
                    <th>所属科目</th>
                    <th>总分</th>
                    <th>时长（分钟）</th>
                    <th>状态</th>
                    <th>操作</th>
                </tr>
                </thead>
                <tbody>
                <c:if test="${empty paperList}">
                    <tr><td colspan="7" class="text-center py-3 text-muted">
                        <i class="bi bi-file-earmark-text-slash fs-3"></i> 暂无试卷数据，请点击"新增试卷"添加
                    </td></tr>
                </c:if>
                <c:if test="${not empty paperList}">
                    <c:forEach items="${paperList}" var="paper">
                        <tr>
                            <td>${paper.id}</td>
                            <td>${paper.title}</td>
                            <td>
                                <c:forEach items="${subjects}" var="subject">
                                    <c:if test="${paper.subjectId == subject.id}">${subject.name}</c:if>
                                </c:forEach>
                            </td>
                            <td>${paper.totalScore}</td>
                            <td>${paper.timeLimit}</td>
                            <td>
                                        <span class="badge ${paper.status == 1 ? 'bg-success' : 'bg-secondary'}">
                                                ${paper.status == 1 ? '已发布' : '草稿'}
                                        </span>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/paper/edit?id=${paper.id}"
                                   class="btn btn-sm btn-warning me-1">
                                    <i class="bi bi-pencil"></i> 编辑
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/paper/delete?id=${paper.id}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('确定删除【${paper.title}】吗？删除后不可恢复！')">
                                    <i class="bi bi-trash"></i> 删除
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>