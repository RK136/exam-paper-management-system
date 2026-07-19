<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>登录 - 试卷管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/login.css">
</head>
<body>
<div class="login-box">
    <h1>试卷管理系统</h1>
    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="input-group">
            <label for="username">用户名</label>
            <input type="text" id="username" name="username" required>
        </div>
        <div class="input-group">
            <label for="password">密码</label>
            <input type="password" id="password" name="password" required>
        </div>
        <div class="error">${errorMsg}</div>
        <button type="submit" class="login-btn">登录</button>
    </form>
</div>
</body>
</html>
