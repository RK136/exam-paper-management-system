<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>导入结果</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/bootstrap.min.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/admin/common/header.jsp"/>

<div class="container mt-4">
    <div class="card">
        <div class="card-header bg-primary text-white">
            <h5>导入结果</h5>
        </div>
        <div class="card-body">
            <c:if test="${not empty success}">
                <div class="alert alert-success">${success}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>
            <a href="${pageContext.request.contextPath}/admin/index" class="btn btn-primary">返回首页</a>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/static/js/bootstrap.bundle.min.js"></script>
</body>
</html>
