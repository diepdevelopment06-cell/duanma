<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.example.duanma.entity.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Sản phẩm mũ - KRONA CAP</title>
    <style>
        :root {
            --bg: #f1f5f9;
            --card: #ffffff;
            --ink: #0f172a;
            --muted: #475569;
            --blue: #2563eb;
            --blue-dark: #1d4ed8;
            --orange: #ea580c;
            --green: #059669;
            --purple: #7c3aed;
            --red: #dc2626;
            --border: #e2e8f0;
        }
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: var(--bg);
            color: var(--ink);
        }
        .topbar {
            background: linear-gradient(120deg, #0f172a 0%, #1e3a8a 100%);
            color: #fff;
            padding: 14px 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            box-shadow: 0 4px 16px rgba(15, 23, 42, 0.15);
        }
        .brand { font-size: 19px; font-weight: 800; letter-spacing: 0.4px; }
        .brand span { color: #fb923c; }
        .nav { display: flex; gap: 8px; flex-wrap: wrap; }
        .nav a {
            text-decoration: none;
            color: #fff;
            font-size: 13px;
            font-weight: 700;
            padding: 8px 13px;
            border-radius: 9px;
            transition: 0.2s;
        }
        .nav a.n-dm { background: #0284c7; }
        .nav a.n-sp { background: #2563eb; box-shadow: inset 0 0 0 2px #93c5fd; }
        .nav a.n-hd { background: #d97706; }
        .nav a.n-pos { background: #059669; }
        .nav a.n-dt { background: #7c3aed; }
        .nav a.n-shop { background: #ea580c; }
        .nav a:hover { filter: brightness(1.12); transform: translateY(-1px); }

        .container { max-width: 1320px; margin: 24px auto; padding: 0 20px; }
        .card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 6px 20px rgba(15, 23, 42, 0.05);
        }
        .card-title { margin: 0 0 14px; font-size: 18px; font-weight: 800; color: var(--ink); }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 14px;
        }
        .full { grid-column: 1 / -1; }
        label { display: block; font-size: 13px; font-weight: 700; color: var(--muted); margin-bottom: 5px; }
        input, select, textarea {
            width: 100%;
            padding: 9px 12px;
            border: 1.5px solid var(--border);
            border-radius: 9px;
            font-size: 14px;
            font-family: inherit;
        }
        input:focus, select:focus, textarea:focus { outline: none; border-color: var(--blue); }

        .btn-save {
            background: var(--blue); color: #fff; border: none; border-radius: 9px;
            padding: 10px 18px; font-weight: 700; font-size: 14px; cursor: pointer;
        }
        .btn-save:hover { background: var(--blue-dark); }
        .btn-cancel {
            background: #e2e8f0; color: #1e293b; text-decoration: none;
            padding: 10px 15px; border-radius: 9px; font-weight: 700; font-size: 14px; margin-left: 8px;
        }

        table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
        th {
            background: #eff6ff; color: #1e3a8a; font-weight: 800;
            padding: 11px 9px; text-align: left; border-bottom: 2px solid #bfdbfe;
        }
        td { padding: 10px 9px; border-bottom: 1px solid var(--border); vertical-align: top; }
        tr:hover td { background: #f8fafc; }

        .badge-cat { background: #e0f2fe; color: #0369a1; padding: 3px 8px; border-radius: 999px; font-weight: 700; font-size: 12px; }
        .badge-brand { background: #fef3c7; color: #b45309; padding: 3px 8px; border-radius: 999px; font-weight: 700; font-size: 12px; }
        .desc-cell { max-width: 240px; color: var(--muted); font-size: 12.5px; line-height: 1.4; }

        .link-var { color: #7c3aed; font-weight: 700; text-decoration: none; background: #f3e8ff; padding: 4px 8px; border-radius: 7px; display: inline-block; }
        .link-edit { color: #1d4ed8; font-weight: 700; text-decoration: none; background: #dbeafe; padding: 4px 8px; border-radius: 7px; margin-right: 4px; }
        .link-del { color: #b91c1c; font-weight: 700; text-decoration: none; background: #fee2e2; padding: 4px 8px; border-radius: 7px; }
        .error { background: #fee2e2; color: #991b1b; padding: 10px 14px; border-radius: 9px; margin-bottom: 12px; font-weight: 700; }
    </style>
</head>
<body>
<%
    String ctx = request.getContextPath();
    String error = (String) request.getAttribute("error");
    SanPham spEdit = (SanPham) request.getAttribute("spEdit");
    List<SanPham> listSp = (List<SanPham>) request.getAttribute("listSanPham");
    List<DanhMuc> listDm = (List<DanhMuc>) request.getAttribute("listDanhMuc");
    List<ThuongHieu> listTh = (List<ThuongHieu>) request.getAttribute("listThuongHieu");
    List<ChatLieu> listCl = (List<ChatLieu>) request.getAttribute("listChatLieu");
%>

<header class="topbar">
    <div class="brand">KRONA <span>ADMIN</span> · Quản lý cửa hàng mũ</div>
    <nav class="nav">
        <a href="<%= ctx %>/admin/danh-muc" class="n-dm">Danh mục</a>
        <a href="<%= ctx %>/admin/san-pham" class="n-sp">Sản phẩm</a>
        <a href="<%= ctx %>/admin/hoa-don" class="n-hd">Hóa đơn</a>
        <a href="<%= ctx %>/admin/ban-tai-quay" class="n-pos">Bán tại quầy</a>
        <a href="<%= ctx %>/admin/doanh-thu-ma-giam-gia" class="n-dt">Doanh thu &amp; Mã giảm giá</a>
        <a href="<%= ctx %>/shop" class="n-shop">Trang bán hàng</a>
    </nav>
</header>

<main class="container">
    <div class="card">
        <h2 class="card-title"><%= spEdit != null && spEdit.getId() != null ? "Cập nhật sản phẩm mũ" : "Thêm sản phẩm mũ mới" %></h2>
        <% if (error != null) { %>
        <div class="error"><%= error %></div>
        <% } %>

        <form action="<%= ctx %>/admin/san-pham" method="post">
            <input type="hidden" name="id" value="<%= spEdit != null && spEdit.getId() != null ? spEdit.getId() : "" %>">
            <div class="form-grid">
                <div>
                    <label>Mã SP *</label>
                    <input type="text" name="maSanPham" required value="<%= spEdit != null && spEdit.getMaSanPham() != null ? spEdit.getMaSanPham() : "" %>">
                </div>
                <div>
                    <label>Tên mũ *</label>
                    <input type="text" name="tenSanPham" required value="<%= spEdit != null && spEdit.getTenSanPham() != null ? spEdit.getTenSanPham() : "" %>">
                </div>
                <div>
                    <label>Danh mục *</label>
                    <select name="idDanhMuc" required>
                        <% if (listDm != null) for (DanhMuc dm : listDm) {
                            boolean selected = spEdit != null && spEdit.getDanhMuc() != null && spEdit.getDanhMuc().getId().equals(dm.getId());
                        %>
                        <option value="<%= dm.getId() %>" <%= selected ? "selected" : "" %>><%= dm.getTenDanhMuc() %></option>
                        <% } %>
                    </select>
                </div>
                <div>
                    <label>Thương hiệu *</label>
                    <select name="idThuongHieu" required>
                        <% if (listTh != null) for (ThuongHieu th : listTh) {
                            boolean selected = spEdit != null && spEdit.getThuongHieu() != null && spEdit.getThuongHieu().getId().equals(th.getId());
                        %>
                        <option value="<%= th.getId() %>" <%= selected ? "selected" : "" %>><%= th.getTenThuongHieu() %></option>
                        <% } %>
                    </select>
                </div>
                <div>
                    <label>Chất liệu *</label>
                    <select name="idChatLieu" required>
                        <% if (listCl != null) for (ChatLieu cl : listCl) {
                            boolean selected = spEdit != null && spEdit.getChatLieu() != null && spEdit.getChatLieu().getId().equals(cl.getId());
                        %>
                        <option value="<%= cl.getId() %>" <%= selected ? "selected" : "" %>><%= cl.getTenChatLieu() %></option>
                        <% } %>
                    </select>
                </div>
                <div>
                    <label>Link / tên ảnh</label>
                    <input type="text" name="anhSanPham" value="<%= spEdit != null && spEdit.getAnhSanPham() != null ? spEdit.getAnhSanPham() : "" %>">
                </div>
                <div>
                    <label>Trạng thái</label>
                    <select name="trangThai">
                        <option value="1" <%= (spEdit == null || spEdit.getTrangThai() == null || spEdit.getTrangThai() == 1) ? "selected" : "" %>>Đang bán</option>
                        <option value="0" <%= (spEdit != null && spEdit.getTrangThai() != null && spEdit.getTrangThai() == 0) ? "selected" : "" %>>Ẩn</option>
                    </select>
                </div>
                <div class="full">
                    <label>Mô tả sản phẩm</label>
                    <textarea name="moTa" rows="2" placeholder="Nhập đặc điểm form mũ, chất liệu, cách phối đồ..."><%= spEdit != null && spEdit.getMoTa() != null ? spEdit.getMoTa() : "" %></textarea>
                </div>
            </div>

            <div style="margin-top:14px;">
                <button type="submit" class="btn-save"><%= spEdit != null && spEdit.getId() != null ? "Cập nhật sản phẩm" : "Thêm sản phẩm" %></button>
                <% if (spEdit != null && spEdit.getId() != null) { %>
                <a href="<%= ctx %>/admin/san-pham" class="btn-cancel">Hủy sửa</a>
                <% } %>
            </div>
        </form>
    </div>

    <div class="card">
        <h2 class="card-title">Danh sách sản phẩm mũ</h2>
        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Mã</th>
                <th>Tên sản phẩm</th>
                <th>Danh mục</th>
                <th>Thương hiệu</th>
                <th>Chất liệu</th>
                <th>Mô tả</th>
                <th>Biến thể</th>
                <th>Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <% if (listSp != null) for (SanPham sp : listSp) {
                String moTa = sp.getMoTa() != null ? sp.getMoTa().trim() : "";
            %>
            <tr>
                <td><%= sp.getId() %></td>
                <td><strong><%= sp.getMaSanPham() %></strong></td>
                <td><strong><%= sp.getTenSanPham() %></strong></td>
                <td><span class="badge-cat"><%= sp.getDanhMuc() != null ? sp.getDanhMuc().getTenDanhMuc() : "" %></span></td>
                <td><span class="badge-brand"><%= sp.getThuongHieu() != null ? sp.getThuongHieu().getTenThuongHieu() : "" %></span></td>
                <td><%= sp.getChatLieu() != null ? sp.getChatLieu().getTenChatLieu() : "" %></td>
                <td class="desc-cell"><%= moTa.isEmpty() ? "<span style='color:#94a3b8;'>Chưa có mô tả</span>" : moTa %></td>
                <td><a href="<%= ctx %>/admin/chi-tiet-san-pham?idSanPham=<%= sp.getId() %>" class="link-var">Màu / Size / Giá</a></td>
                <td>
                    <a href="<%= ctx %>/admin/san-pham?action=edit&id=<%= sp.getId() %>" class="link-edit">Sửa</a>
                    <a href="<%= ctx %>/admin/san-pham?action=delete&id=<%= sp.getId() %>" class="link-del" onclick="return confirm('Xóa sản phẩm này?')">Xóa</a>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>