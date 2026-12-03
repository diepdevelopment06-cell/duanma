<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.text.DecimalFormat, com.example.duanma.entity.SanPhamChiTiet, com.example.duanma.entity.NguoiDung, com.example.duanma.service.GioHangItem" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Cửa hàng mũ trực tuyến - KRONA CAP</title>
    <style>
        :root {
            --bg: #f4f6f9;
            --card: #ffffff;
            --ink: #0f172a;
            --muted: #64748b;
            --primary: #2563eb;
            --primary-dark: #1d4ed8;
            --accent: #f97316;
            --success-bg: #dcfce7;
            --success-ink: #166534;
            --border: #e2e8f0;
        }
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: var(--bg);
            color: var(--ink);
        }
        .header {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 60%, #1d4ed8 100%);
            color: #fff;
            padding: 14px 32px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 14px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.14);
        }
        .brand-logo {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: #fff;
        }
        .logo-badge {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: linear-gradient(135deg, #f97316, #fb923c);
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 12px rgba(249, 115, 22, 0.35);
        }
        .brand-name { font-size: 20px; font-weight: 800; letter-spacing: 0.5px; }
        .brand-sub { font-size: 11.5px; color: #cbd5e1; display: block; }
        .nav { display: flex; align-items: center; gap: 10px; flex-wrap: wrap; }
        .nav a {
            color: #f8fafc;
            text-decoration: none;
            padding: 8px 14px;
            border-radius: 9px;
            background: rgba(255, 255, 255, 0.12);
            font-size: 13.5px;
            font-weight: 600;
            transition: 0.2s;
        }
        .nav a:hover { background: var(--accent); color: #fff; }
        .user-chip {
            font-size: 13px;
            padding: 7px 12px;
            border-radius: 999px;
            background: rgba(255,255,255,0.16);
        }
        .container { max-width: 1200px; margin: 26px auto; padding: 0 20px; }
        .toast {
            background: var(--success-bg);
            color: var(--success-ink);
            border: 1px solid #86efac;
            padding: 12px 16px;
            border-radius: 12px;
            margin-bottom: 18px;
            font-weight: 600;
        }
        .card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 8px 24px rgba(15, 23, 42, 0.05);
        }
        .card-head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }
        .card-head h2 { margin: 0; font-size: 20px; }
        table { width: 100%; border-collapse: collapse; font-size: 14px; }
        th {
            background: #f8fafc;
            color: var(--muted);
            font-weight: 700;
            text-transform: uppercase;
            font-size: 12px;
            letter-spacing: 0.4px;
            padding: 12px 10px;
            text-align: left;
            border-bottom: 2px solid var(--border);
        }
        td {
            padding: 12px 10px;
            border-bottom: 1px solid var(--border);
            vertical-align: middle;
        }
        tr:hover td { background: #f8fafc; }
        .pill {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
            background: #eff6ff;
            color: var(--primary);
        }
        .price { font-weight: 800; color: var(--accent); font-size: 15px; }
        .qty {
            width: 62px;
            padding: 7px;
            border: 1px solid var(--border);
            border-radius: 8px;
            text-align: center;
            font-weight: 600;
        }
        .btn-add {
            background: var(--primary);
            color: #fff;
            border: none;
            border-radius: 8px;
            padding: 8px 13px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }
        .btn-add:hover { background: var(--primary-dark); transform: translateY(-1px); }
    </style>
</head>
<body>
<%
    String ctx = request.getContextPath();
    DecimalFormat vnd = new DecimalFormat("#,###' đ'");
    NguoiDung user = (NguoiDung) session.getAttribute("currentUser");
    String msg = (String) session.getAttribute("msg");
    if (msg != null) session.removeAttribute("msg");

    @SuppressWarnings("unchecked")
    List<GioHangItem> sessionCart = (List<GioHangItem>) session.getAttribute("cart");
    int tongSoLuongGio = 0;
    if (sessionCart != null) {
        for (GioHangItem it : sessionCart) {
            tongSoLuongGio += it.getSoLuong();
        }
    }

    List<SanPhamChiTiet> list = (List<SanPhamChiTiet>) request.getAttribute("listBienThe");
%>

<header class="header">
    <a href="<%= ctx %>/shop" class="brand-logo">
        <div class="logo-badge">
            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="#ffffff" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M3 15c0-5 4-9 9-9s9 4 9 9"/>
                <path d="M2 15h20c0 2-3 3-10 3s-10-1-10-3z"/>
                <circle cx="12" cy="6" r="1.2" fill="#ffffff"/>
            </svg>
        </div>
        <div>
            <span class="brand-name">KRONA CAP</span>
            <span class="brand-sub">Cửa hàng mũ thời trang &amp; phụ kiện</span>
        </div>
    </a>

    <nav class="nav">
        <% if (user != null) { %>
        <span class="user-chip">Xin chào, <strong><%= user.getHoTen() %></strong></span>
        <% } %>
        <a href="<%= ctx %>/gio-hang">Giỏ hàng (<%= tongSoLuongGio %>)</a>
        <a href="<%= ctx %>/admin/san-pham">Trang quản trị</a>
        <a href="<%= ctx %>/logout">Đăng xuất</a>
    </nav>
</header>

<main class="container">
    <% if (msg != null) { %>
    <div class="toast"><%= msg %></div>
    <% } %>

    <section class="card">
        <div class="card-head">
            <h2>Cửa hàng mũ trực tuyến</h2>
            <span class="pill"><%= list != null ? list.size() : 0 %> mẫu biến thể</span>
        </div>

        <table>
            <thead>
            <tr>
                <th>Sản phẩm</th>
                <th>Màu sắc</th>
                <th>Kích thước</th>
                <th>Giá bán</th>
                <th>Tồn kho</th>
                <th>Mua hàng</th>
            </tr>
            </thead>
            <tbody>
            <% if (list != null) for (SanPhamChiTiet ct : list) { %>
            <tr>
                <td><strong><%= ct.getSanPham() != null ? ct.getSanPham().getTenSanPham() : "" %></strong></td>
                <td><span class="pill"><%= ct.getMauSac() != null ? ct.getMauSac().getTenMau() : "" %></span></td>
                <td><%= ct.getKichThuoc() != null ? ct.getKichThuoc().getTenKichThuoc() : "" %></td>
                <td class="price"><%= ct.getGiaBan() != null ? vnd.format(ct.getGiaBan()) : "0 đ" %></td>
                <td><%= ct.getSoLuong() %></td>
                <td>
                    <% if (ct.getSoLuong() != null && ct.getSoLuong() > 0) { %>
                    <form action="<%= ctx %>/gio-hang" method="post" style="display:flex;gap:6px;align-items:center;margin:0;">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="idSpct" value="<%= ct.getId() %>">
                        <input type="number" name="soLuong" value="1" min="1" max="<%= ct.getSoLuong() %>" class="qty">
                        <button type="submit" class="btn-add">Thêm vào giỏ</button>
                    </form>
                    <% } else { %>
                    <span style="color:#dc2626;font-weight:600;">Hết hàng</span>
                    <% } %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </section>
</main>
</body>
</html>