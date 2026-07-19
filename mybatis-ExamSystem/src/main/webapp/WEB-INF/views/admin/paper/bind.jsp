<!-- 选择试题并排序 -->
<form action="/admin/paper/bind" method="post">
    <input type="hidden" name="paperId" value="${paper.id}">
    <!-- 左侧：可选试题（按科目筛选） -->
    <div class="col-md-6">
        <h5>可选试题（${subjectName}）</h5>
        <select class="form-select" multiple size="10" id="availableQuestions">
            <c:forEach items="${availableQuestions}" var="q">
                <option value="${q.id}">${q.typeName}：${q.content}（${q.score}分）</option>
            </c:forEach>
        </select>
    </div>
    <!-- 右侧：已选试题（可排序） -->
    <div class="col-md-6">
        <h5>已选试题（拖拽排序）</h5>
        <select class="form-select" multiple size="10" name="questionIds" id="selectedQuestions">
            <!-- 已选试题会显示在这里 -->
        </select>
    </div>
    <button type="submit" class="btn btn-success">保存试题关联</button>
</form>
