<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/auth.css">
    <title>Đăng nhập</title>
</head>
<body>

<div class="auth-card">
    <h1>Đăng nhập</h1>
    <p class="subtitle">Hệ thống quản lý thư viện</p>

    <% String success = (String) request.getAttribute("success");
       if (success != null) { %>
        <div class="alert alert-success"><%= success %></div>
    <% } %>

    <% String error = (String) request.getAttribute("error");
       if (error != null) { %>
        <div class="alert alert-error"><%= error %></div>
    <% } %>

    <form action="${pageContext.request.contextPath}/login" method="POST">
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" placeholder="Nhập email" required>
        </div>

        <div class="form-group">
            <label for="password">Mật khẩu</label>
            <input type="password" id="password" name="password" placeholder="Nhập mật khẩu" required>
        </div>

        <button type="submit" class="btn-primary">Đăng nhập</button>
    </form>

    <div class="auth-footer">
        Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register">Đăng ký</a>
    </div>
</div>

</body>
</html>
