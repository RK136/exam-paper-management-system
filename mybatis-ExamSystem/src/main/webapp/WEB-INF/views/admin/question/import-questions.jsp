<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>导入试题到题库</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/bootstrap.min.css">
</head>
<body>
<!-- 修正路径：从question目录上三级到views，再进入admin/common -->
<jsp:include page="../common/header.jsp"/>

<div class="container mt-4">
    <div class="card">
        <div class="card-header bg-primary text-white">
            <h5>导入试题到题库</h5>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/import-questions" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label for="subjectId" class="form-label">所属科目</label>
                    <select class="form-select" id="subjectId" name="subjectId" required>
                        <option value="">-- 请选择科目 --</option>
                        <c:forEach items="${subjectMap}" var="subject">
                            <option value="${subject.key}">${subject.value}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="difficulty" class="form-label">试题难度</label>
                    <select class="form-select" id="difficulty" name="difficulty" required>
                        <option value="easy">简单</option>
                        <option value="medium">中等</option>
                        <option value="hard">困难</option>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="file" class="form-label">上传Excel（列：题型、题干、选项、答案、分值）</label>
                    <input type="file" class="form-control" id="file" name="file" accept=".xlsx,.xls" required>
                </div>
                <button type="submit" class="btn btn-success">导入试题</button>
            </form>
        </div>
    </div>
</div>
<!-- 修正footer路径（若需要） -->
<jsp:include page="../common/footer.jsp"/>
<script src="${pageContext.request.contextPath}/static/js/bootstrap.bundle.min.js"></script>
</body>
</html>