<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>批量导入试卷 - 教师端</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</head>
<body>
<!-- 导航栏（与之前页面保持一致） -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/index">试卷管理系统</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/index">试卷列表</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/paper/import">批量导入</a>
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
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0"><i class="bi bi-file-earmark-spreadsheet"></i> 批量导入试卷</h5>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/paper/import" method="post" enctype="multipart/form-data">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="title" class="form-label">试卷标题</label>
                        <input type="text" class="form-control" id="title" name="title" required>
                    </div>
                    <div class="col-md-6">
                        <label for="subjectId" class="form-label">所属科目</label>
                        <select class="form-select" id="subjectId" name="subjectId" required>
                            <c:forEach items="${subjectMap}" var="subject">
                                <option value="${subject.key}">${subject.value}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="timeLimit" class="form-label">考试时长（分钟）</label>
                        <input type="number" class="form-control" id="timeLimit" name="timeLimit" value="60" required>
                    </div>
                    <div class="col-md-6">
                        <label for="file" class="form-label">上传试卷（Excel）</label>
                        <div class="input-group">
                            <input type="file" class="form-control" id="file" name="file" accept=".xlsx,.xls" required>
                        </div>
                        <small class="form-text text-muted">格式要求：科目ID、题型、题干、选项、答案、分值</small>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-success">
                            <i class="bi bi-upload"></i> 导入试卷
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/static/js/bootstrap.bundle.min.js"></script>
</body>
</html>