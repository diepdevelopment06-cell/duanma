<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập - KRONA CAP</title>
    <style>
        body {
            margin: 0; min-height: 100vh; display: flex; align-items: center; justify-content: center;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 55%, #1d4ed8 100%);
        }
        .login-box {
            width: 100%; max-width: 400px; background: #fff; border-radius: 18px;
            padding: 28px; box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }
        .logo-top { display: flex; align-items: center; justify-content: center; gap: 10px; margin-bottom: 18px; }
        .logo-badge {
            width: 44px; height: 44px; border-radius: 12px;
            background: linear-gradient(135deg, #f97316, #fb923c);
            display: flex; align-items: center; justify-content: center;
        }
        h2 { margin: 0 0 6px; text-align: center; font-size: 21px; color: #0f172a; }
        p.sub { margin: 0 0 20px; text-align: center; font-size: 13px; color: #64748b; }
        .form-group { margin-bottom: 14px; }
        label { display: block; font-size: 13px; font-weight: 700; margin-bottom: 6px; color: #334155; }
        input {
            width: 100%; padding: 10px 12px; border: 1px solid #cbd5e1; border-radius: 10px;
            font-size: 14px; box-sizing: border-box;
        }
        button {
            width: 100%; padding: 11px; border: none; border-radius: 10px;
            background: #2563eb; color: #fff; font-size: 15px; font-weight: 700; cursor: pointer;
        }
        button:hover { background: #1d4ed8; }
        .error { background: #fee2e2; color: #991b1b; padding: 10px; border-radius: 9px; font-size: 13px; margin-bottom: 14px; text-align: center; font-weight: 600; }
    </style>
</head>
<body>
<div class="login-box">
    <div class="logo-top">
        <div class="logo-badge">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.2">
                <path d="M3 15c0-5 4-9 9-9s9 4 9 9"/><path d="M2 15h20c0 2-3 3-10 3s-10-1-10-3z"/>
            </svg>
        </div>
        <span style="font-size:21px;font-weight:800;color:#0f172a;">KRONA CAP</span>
    </div>
    <h2>Đăng nhập hệ thống</h2>
    <p class="sub">Vui lòng đăng nhập để truy cập cửa hàng &amp; quản trị</p>

    <% String error = (String) request.getAttribute("error"); %>
    <% if (error != null) { %>
    <div class="error"><%= error %></div>
    <% } %>

    <form action="<%= request.getContextPath() %>/login" method="post">
        <div class="form-group">
            <label>Tên đăng nhập</label>
            <input type="text" name="tenDangNhap" required placeholder="VD: admin01 hoặc khachhang01">
        </div>
        <div class="form-group">
            <label>Mật khẩu</label>
            <input type="password" name="matKhau" required placeholder="Nhập mật khẩu">
        </div>
        <button type="submit">Đăng nhập</button>
    </form>
</div>
</body>
</html>