<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>
</head>
<body>
<h2>Đăng nhập hệ thống</h2>
<% String error = (String) request.getAttribute("error"); %>
<% if (error != null) { %>
<p style="color:red;"><%= error %></p>
<% } %>
<form action="<%= request.getContextPath() %>/login" method="post">
    <p><label>Tên đăng nhập:</label> <input type="text" name="tenDangNhap" required></p>
    <p><label>Mật khẩu:</label> <input type="password" name="matKhau" required></p>
    <button type="submit">Đăng nhập</button>
</form>
</body>
</html>