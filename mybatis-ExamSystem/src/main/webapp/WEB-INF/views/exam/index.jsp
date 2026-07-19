<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>试卷列表 - 教师端</title>
    <!-- 本地引入Bootstrap CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/bootstrap.min.css">
    <!-- 引入Bootstrap图标 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</head>
<body>
<!-- 导航栏 -->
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
                <!-- 替换原有“批量导入”的<li>标签 -->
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

<!-- 核心内容区：用container包裹，确保居中对齐 -->
<div class="container mt-4">
    <!-- 筛选+标题+新增按钮区域：优化对齐和间距 -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="mb-0"><i class="bi bi-book-half text-primary"></i> 试卷管理</h3>

        <!-- 筛选表单：添加form标签，确保筛选功能生效 -->
        <form action="${pageContext.request.contextPath}/admin/paper/filter" method="get" class="d-flex align-items-center">
            <select class="form-select me-2" name="subjectId" style="width: 180px;"> <!-- 适当加宽下拉框 -->
                <option value="0">全部科目</option>
                <c:forEach items="${subjectMap}" var="subject">
                    <option value="${subject.key}" ${param.subjectId == subject.key ? 'selected' : ''}>${subject.value}</option>
                </c:forEach>
            </select>
            <button type="submit" class="btn btn-primary">
                <i class="bi bi-filter"></i> 筛选 <!-- 加图标更直观 -->
            </button>
        </form>

        <!-- 新增按钮 -->
        <a href="${pageContext.request.contextPath}/admin/paper/add" class="btn btn-success">
            <i class="bi bi-plus-circle"></i> 新增试卷
        </a>
    </div>

    <!-- 试卷列表卡片 -->
    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-hover table-striped">
                <thead class="table-primary">
                <tr>
                    <!-- 分配列宽，确保对齐 -->
                    <th class="col-1">ID</th>
                    <th class="col-3">试卷标题</th>
                    <th class="col-2">所属科目</th>
                    <th class="col-1">总分</th>
                    <th class="col-2">时长（分钟）</th>
                    <th class="col-1">状态</th>
                    <th class="col-2">操作</th>
                </tr>
                </thead>
                <tbody>
                <!-- 无数据提示 -->
                <c:if test="${empty paperList}">
                    <tr>
                        <td colspan="7" class="text-center py-5 text-muted"> <!-- 加大内边距，更醒目 -->
                            <i class="bi bi-file-earmark-text-slash fs-3"></i> 暂无试卷数据，请点击"新增试卷"添加
                        </td>
                    </tr>
                </c:if>

                <!-- 有数据时遍历 -->
                <c:if test="${not empty paperList}">
                    <c:forEach items="${paperList}" var="paper">
                        <tr>
                            <td>${paper.id}</td>
                            <td>${paper.title}</td>
                            <td>
                                <!-- 动态渲染科目名称（从subjectMap中获取，替代硬编码） -->
                                    ${subjectMap[paper.subjectId]}
                            </td>
                            <td>${paper.totalScore}</td>
                            <td>${paper.timeLimit}</td>
                            <td>
                                <!-- 状态标签用圆角样式，更美观 -->
                                <span class="badge rounded-pill ${paper.status == 1 ? 'bg-success' : 'bg-secondary'}">
                                        ${paper.status == 1 ? '已发布' : '草稿'}
                                </span>
                            </td>
                            <td>
                                <!-- 操作按钮间距优化 -->
                                <a href="${pageContext.request.contextPath}/admin/paper/edit?id=${paper.id}"
                                   class="btn btn-sm btn-warning me-2">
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

<!-- 本地引入Bootstrap JS（放在body底部） -->
<script src="${pageContext.request.contextPath}/static/js/bootstrap.bundle.min.js"></script>
</body>
</html>