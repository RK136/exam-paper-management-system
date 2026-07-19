<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>直接导入整套试卷</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/bootstrap.min.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/admin/common/header.jsp"/>

<div class="container mt-4">
    <div class="card">
        <div class="card-header bg-primary text-white">
            <h5>直接导入整套试卷</h5>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/import-paper" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label for="title" class="form-label">试卷标题</label>
                    <input type="text" class="form-control" id="title" name="title" required>
                </div>
                <div class="mb-3">
                    <label for="subjectId" class="form-label">所属科目</label>
                    <select class="form-select" id="subjectId" name="subjectId" required>
                        <option value="">-- 请选择科目 --</option>
                        <!-- 循环渲染科目列表 -->
                        <c:forEach items="${subjectMap}" var="subject">
                            <option value="${subject.key}">${subject.value}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="timeLimit" class="form-label">考试时长（分钟）</label>
                    <input type="number" class="form-control" id="timeLimit" name="timeLimit" required>
                </div>
                <div class="mb-3">
                    <label for="file" class="form-label">上传Excel（列：题型、题干、选项、答案、分值）</label>
                    <input type="file" class="form-control" id="file" name="file" accept=".xlsx,.xls" required>
                </div>
                <button type="submit" class="btn btn-success">导入试卷</button>
            </form>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/static/js/bootstrap.bundle.min.js"></script>
</body>
</html>
