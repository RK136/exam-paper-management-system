<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑试卷</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</head>
<body>
<jsp:include page="../../admin/common/header.jsp"/>

<div class="container mt-4">
    <div class="card shadow-sm" style="max-width: 800px; margin: 0 auto;">
        <div class="card-header bg-warning text-dark">
            <h5 class="mb-0"><i class="bi bi-pencil-square"></i> 编辑试卷</h5>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/paper/edit" method="post">
                <!-- 隐藏域：传递试卷ID -->
                <input type="hidden" name="id" value="${paper.id}">

                <div class="mb-3">
                    <label for="title" class="form-label">试卷标题 <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="title" name="title"
                           value="${paper.title}" required>
                </div>
                <div class="mb-3">
                    <label for="subjectId" class="form-label">所属科目 <span class="text-danger">*</span></label>
                    <select class="form-select" id="subjectId" name="subjectId" required>
                        <option value="">-- 请选择科目 --</option>
                        <!-- 循环渲染科目列表 -->
                        <c:forEach items="${subjectMap}" var="subject">
                            <option value="${subject.key}" ${paper.subjectId == subject.key ? 'selected' : ''}>
                                    ${subject.value}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="totalScore" class="form-label">试卷总分</label>
                        <input type="number" class="form-control" id="totalScore" name="totalScore"
                               min="1" max="100" value="${paper.totalScore}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="timeLimit" class="form-label">考试时长（分钟）</label>
                        <input type="number" class="form-control" id="timeLimit" name="timeLimit"
                               min="10" max="180" value="${paper.timeLimit}" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label for="status" class="form-label">状态</label>
                    <select class="form-select" id="status" name="status" required>
                        <option value="0" ${paper.status == 0 ? 'selected' : ''}>草稿</option>
                        <option value="1" ${paper.status == 1 ? 'selected' : ''}>已发布</option>
                    </select>
                </div>
                <div class="d-flex justify-content-end gap-2">
                    <a href="${pageContext.request.contextPath}/admin/index" class="btn btn-secondary">
                        <i class="bi bi-arrow-left"></i> 返回
                    </a>
                    <button type="submit" class="btn btn-warning text-dark">
                        <i class="bi bi-save"></i> 更新试卷
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>
<jsp:include page="../../admin/common/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
