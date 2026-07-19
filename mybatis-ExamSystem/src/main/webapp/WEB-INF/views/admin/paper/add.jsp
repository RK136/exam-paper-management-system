<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新增试卷</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.4/dist/jquery.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
<jsp:include page="../../admin/common/header.jsp"/>

<div class="container mt-4">
    <div class="card shadow-sm" style="max-width: 800px; margin: 0 auto;">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0"><i class="bi bi-file-earmark-plus"></i> 新增试卷</h5>
        </div>
        <div class="card-body">
            <!-- 仅保留试卷基础信息表单，删除试题选择相关区域 -->
            <form action="${pageContext.request.contextPath}/admin/paper/add" method="post">
                <div class="mb-3">
                    <label for="title" class="form-label">试卷标题 <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="title" name="title"
                           placeholder="请输入试卷标题（如：Java期末测试卷）" required>
                </div>
                <div class="mb-3">
                    <label for="subjectId" class="form-label">所属科目 <span class="text-danger">*</span></label>
                    <select class="form-select" id="subjectId" name="subjectId" required>
                        <option value="">-- 请选择科目 --</option>
                        <option value="1">Java程序设计</option>
                        <option value="2">MySQL数据库</option>
                        <option value="3">Web前端开发</option>
                        <option value="4">Python编程</option>
                        <option value="5">数据结构与算法</option>
                    </select>
                </div>
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="totalScore" class="form-label">试卷总分 <span class="text-danger">*</span></label>
                        <input type="number" class="form-control" id="totalScore" name="totalScore"
                               min="1" max="100" value="100" required>
                    </div>
                    <div class="col-md-6">
                        <label for="timeLimit" class="form-label">考试时长（分钟） <span class="text-danger">*</span></label>
                        <input type="number" class="form-control" id="timeLimit" name="timeLimit"
                               min="10" max="180" value="60" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label for="status" class="form-label">状态 <span class="text-danger">*</span></label>
                    <select class="form-select" id="status" name="status" required>
                        <option value="0">草稿（仅自己可见）</option>
                        <option value="1">已发布（学生可查看）</option>
                    </select>
                </div>

                <!-- 仅保留基础提交/返回按钮 -->
                <div class="d-flex justify-content-end gap-2">
                    <a href="${pageContext.request.contextPath}/admin/index" class="btn btn-secondary">
                        <i class="bi bi-arrow-left"></i> 返回
                    </a>
                    <button type="submit" class="btn btn-success">
                        <i class="bi bi-save"></i> 保存试卷
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="../../admin/common/footer.jsp"/>
<!-- 删除所有试题选择相关JS -->
<script>
    // 仅保留必要的表单校验（可选，根据原功能决定）
    $(function() {
        // 若原功能无额外校验，可删除此函数
        $("form").submit(function() {
            const title = $("#title").val().trim();
            if (!title) {
                alert("请输入试卷标题！");
                return false;
            }
            return true;
        });
    });
</script>
</body>
</html>