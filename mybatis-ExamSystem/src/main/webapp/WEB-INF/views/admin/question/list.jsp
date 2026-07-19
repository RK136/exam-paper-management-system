<!-- 试题列表表格 -->
<table class="table table-hover">
    <thead>
    <tr>
        <th>ID</th>
        <th>科目</th>
        <th>题型</th>
        <th>题干</th>
        <th>分值</th>
        <th>操作</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${questionList}" var="q">
        <tr>
            <td>${q.id}</td>
            <td>${q.subjectName}</td>
            <td>${q.typeName}</td>
            <td>${q.content}</td>
            <td>${q.score}</td>
            <td>
                <a href="/admin/question/edit?id=${q.id}" class="btn btn-sm btn-warning">编辑</a>
                <a href="/admin/question/delete?id=${q.id}" class="btn btn-sm btn-danger">删除</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
