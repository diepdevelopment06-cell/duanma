<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.example.duanma.entity.DanhMuc" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Danh mục mũ - KRONA CAP</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: #f1f5f9;
            color: #0f172a;
        }
        .topbar {
            background: linear-gradient(120deg, #0f172a 0%, #0369a1 100%);
            color: #fff;
            padding: 14px 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            box-shadow: 0 4px 16px rgba(15, 23, 42, 0.15);
        }
        .brand { font-size: 19px; font-weight: 800; }
        .brand span { color: #38bdf8; }
        .nav { display: flex; gap: 8px; flex-wrap: wrap; }
        .nav a {
            text-decoration: none;
            color: #fff;
            font-size: 13px;
            font-weight: 700;
            padding: 8px 13px;
            border-radius: 9px;
            transition: all 0.2s ease;
        }
        .nav a.n-dm { background: #0284c7; box-shadow: inset 0 0 0 2px #bae6fd; }
        .nav a.n-sp { background: #2563eb; }
        .nav a.n-hd { background: #d97706; }
        .nav a.n-pos { background: #059669; }
        .nav a.n-dt { background: #7c3aed; }
        .nav a.n-shop { background: #ea580c; }
        .nav a:hover { transform: translateY(-2px); filter: brightness(1.1); }

        .container { max-width: 1160px; margin: 24px auto; padding: 0 20px; }
        .card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 6px 20px rgba(15, 23, 42, 0.05);
            transition: box-shadow 0.2s ease;
        }
        .card:hover { box-shadow: 0 10px 26px rgba(15, 23, 42, 0.08); }
        h2 { margin-top: 0; font-size: 18px; font-weight: 800; }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 14px;
        }
        label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: #475569;
            margin-bottom: 5px;
        }
        input, select {
            width: 100%;
            padding: 9px 12px;
            border: 1.5px solid #cbd5e1;
            border-radius: 9px;
            font-size: 14px;
            background: #fff;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #0284c7;
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.14);
        }

        .btn-add {
            background: #0284c7;
            color: #fff;
            border: none;
            border-radius: 9px;
            padding: 10px 18px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-add:hover { background: #0369a1; transform: translateY(-1px); }
        .btn-cancel {
            background: #e2e8f0;
            color: #1e293b;
            text-decoration: none;
            padding: 10px 15px;
            border-radius: 9px;
            font-weight: 700;
            font-size: 14px;
            margin-left: 8px;
            display: inline-block;
        }

        table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
        th {
            background: #f0f9ff;
            color: #0369a1;
            font-weight: 800;
            padding: 11px 10px;
            text-align: left;
            border-bottom: 2px solid #bae6fd;
        }
        td { padding: 11px 10px; border-bottom: 1px solid #e2e8f0; vertical-align: middle; }
        tr { transition: background 0.15s ease; }
        tr:hover td { background: #f8fafc; }

        .code-pill {
            display: inline-block;
            background: #e0f2fe;
            color: #0369a1;
            font-weight: 700;
            font-size: 12px;
            padding: 3px 9px;
            border-radius: 999px;
        }
        .st-active {
            display: inline-block;
            background: #dcfce7;
            color: #166534;
            font-weight: 700;
            font-size: 12px;
            padding: 4px 10px;
            border-radius: 999px;
        }
        .st-inactive {
            display: inline-block;
            background: #fee2e2;
            color: #991b1b;
            font-weight: 700;
            font-size: 12px;
            padding: 4px 10px;
            border-radius: 999px;
        }
        .link-edit {
            color: #1d4ed8;
            background: #dbeafe;
            text-decoration: none;
            font-weight: 700;
            padding: 5px 10px;
            border-radius: 7px;
            margin-right: 4px;
            display: inline-block;
            transition: 0.18s;
        }
        .link-edit:hover { background: #2563eb; color: #fff; }
        .link-del {
            color: #b91c1c;
            background: #fee2e2;
            text-decoration: none;
            font-weight: 700;
            padding: 5px 10px;
            border-radius: 7px;
            display: inline-block;
            transition: 0.18s;
        }
        .link-del:hover { background: #dc2626; color: #fff; }
        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 10px 14px;
            border-radius: 9px;
            margin-bottom: 12px;
            font-weight: 700;
        }
    </style>
</head>
<body>
<%
    String ctx = request.getContextPath();
    String error = (String) request.getAttribute("error");
    DanhMuc itemEdit = (DanhMuc) request.getAttribute("itemEdit");
    List<DanhMuc> listDanhMuc = (List<DanhMuc>) request.getAttribute("listDanhMuc");
%>

<header class="topbar">
    <div class="brand">KRONA <span>ADMIN</span> · Quản lý danh mục mũ</div>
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
        <h2><%= itemEdit != null && itemEdit.getId() != null ? "Cập nhật danh mục mũ" : "Thêm danh mục mũ mới" %></h2>
        <% if (error != null) { %>
        <div class="error"><%= error %></div>
        <% } %>

        <form action="<%= ctx %>/admin/danh-muc" method="post">
            <input type="hidden" name="id" value="<%= itemEdit != null && itemEdit.getId() != null ? itemEdit.getId() : "" %>">
            <div class="form-grid">
                <div>
                    <label>Mã danh mục *</label>
                    <input type="text" name="maDanhMuc" required placeholder="VD: DM_BERET"
                           value="<%= itemEdit != null && itemEdit.getMaDanhMuc() != null ? itemEdit.getMaDanhMuc() : "" %>">
                </div>
                <div>
                    <label>Tên danh mục *</label>
                    <input type="text" name="tenDanhMuc" required placeholder="VD: Mũ Beret / Nồi"
                           value="<%= itemEdit != null && itemEdit.getTenDanhMuc() != null ? itemEdit.getTenDanhMuc() : "" %>">
                </div>
                <div>
                    <label>Trạng thái</label>
                    <select name="trangThai">
                        <option value="1" <%= (itemEdit == null || itemEdit.getTrangThai() == null || itemEdit.getTrangThai() == 1) ? "selected" : "" %>>Hoạt động</option>
                        <option value="0" <%= (itemEdit != null && itemEdit.getTrangThai() != null && itemEdit.getTrangThai() == 0) ? "selected" : "" %>>Ngừng hoạt động</option>
                    </select>
                </div>
            </div>

            <div style="margin-top:14px;">
                <button type="submit" class="btn-add"><%= itemEdit != null && itemEdit.getId() != null ? "Cập nhật" : "Thêm mới" %></button>
                <% if (itemEdit != null && itemEdit.getId() != null) { %>
                <a href="<%= ctx %>/admin/danh-muc" class="btn-cancel">Hủy</a>
                <% } %>
            </div>
        </form>
    </div>

    <div class="card">
        <h2>Danh sách danh mục mũ</h2>
        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Mã</th>
                <th>Tên danh mục</th>
                <th>Trạng thái</th>
                <th>Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <% if (listDanhMuc != null) {
                for (DanhMuc dm : listDanhMuc) {
                    boolean active = dm.getTrangThai() == null || dm.getTrangThai() == 1;
            %>
            <tr>
                <td><%= dm.getId() %></td>
                <td><span class="code-pill"><%= dm.getMaDanhMuc() %></span></td>
                <td><strong><%= dm.getTenDanhMuc() %></strong></td>
                <td>
                        <span class="<%= active ? "st-active" : "st-inactive" %>">
                            <%= active ? "Hoạt động" : "Ngừng hoạt động" %>
                        </span>
                </td>
                <td>
                    <a href="<%= ctx %>/admin/danh-muc?action=edit&id=<%= dm.getId() %>" class="link-edit">Sửa</a>
                    <a href="<%= ctx %>/admin/danh-muc?action=delete&id=<%= dm.getId() %>" class="link-del" onclick="return confirm('Xóa danh mục này?')">Xóa</a>
                </td>
            </tr>
            <%  }
            } %>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>