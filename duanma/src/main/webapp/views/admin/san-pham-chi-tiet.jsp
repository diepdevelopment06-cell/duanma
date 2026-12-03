<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.text.DecimalFormat, com.example.duanma.entity.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Biến thể Sản phẩm - KRONA CAP</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: #f1f5f9;
            color: #0f172a;
        }
        .topbar {
            background: linear-gradient(120deg, #0f172a 0%, #5b21b6 100%);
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
        .brand span { color: #c4b5fd; }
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
        .nav a.n-dm { background: #0284c7; }
        .nav a.n-sp { background: #2563eb; box-shadow: inset 0 0 0 2px #bfdbfe; }
        .nav a.n-hd { background: #d97706; }
        .nav a.n-pos { background: #059669; }
        .nav a.n-dt { background: #7c3aed; }
        .nav a.n-shop { background: #ea580c; }
        .nav a:hover { transform: translateY(-2px); filter: brightness(1.1); }

        .container { max-width: 1240px; margin: 24px auto; padding: 0 20px; }
        .page-head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 18px;
        }
        .page-title {
            margin: 0;
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
        }
        .page-title span { color: #7c3aed; }
        .btn-back {
            display: inline-block;
            text-decoration: none;
            background: #e0e7ff;
            color: #3730a3;
            font-weight: 700;
            font-size: 13.5px;
            padding: 9px 15px;
            border-radius: 10px;
            transition: all 0.2s ease;
        }
        .btn-back:hover { background: #4f46e5; color: #fff; transform: translateY(-1px); }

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
        .card-title { margin: 0 0 14px; font-size: 17px; font-weight: 800; }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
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
            border-color: #7c3aed;
            box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.14);
        }

        .btn-submit {
            margin-top: 14px;
            background: linear-gradient(135deg, #7c3aed, #6d28d9);
            color: #fff;
            border: none;
            border-radius: 9px;
            padding: 10px 18px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-submit:hover { filter: brightness(1.08); transform: translateY(-1px); box-shadow: 0 6px 14px rgba(109, 40, 217, 0.25); }

        table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
        th {
            background: #f5f3ff;
            color: #5b21b6;
            font-weight: 800;
            padding: 11px 10px;
            text-align: left;
            border-bottom: 2px solid #ddd6fe;
        }
        td { padding: 11px 10px; border-bottom: 1px solid #e2e8f0; vertical-align: middle; }
        tr { transition: background 0.15s ease; }
        tr:hover td { background: #f8fafc; }

        .badge-color {
            display: inline-block;
            background: #e0f2fe;
            color: #0369a1;
            font-weight: 700;
            font-size: 12px;
            padding: 3px 9px;
            border-radius: 999px;
        }
        .badge-size {
            display: inline-block;
            background: #fef3c7;
            color: #b45309;
            font-weight: 700;
            font-size: 12px;
            padding: 3px 9px;
            border-radius: 999px;
        }
        .badge-stock {
            display: inline-block;
            background: #dcfce7;
            color: #166534;
            font-weight: 800;
            font-size: 12px;
            padding: 3px 9px;
            border-radius: 999px;
        }
        .price { font-weight: 800; color: #ea580c; }
        .link-del {
            color: #b91c1c;
            background: #fee2e2;
            text-decoration: none;
            font-weight: 700;
            padding: 5px 11px;
            border-radius: 7px;
            display: inline-block;
            transition: all 0.18s ease;
        }
        .link-del:hover { background: #dc2626; color: #fff; transform: translateY(-1px); }
    </style>
</head>
<body>
<%
    String ctx = request.getContextPath();
    DecimalFormat vnd = new DecimalFormat("#,###' đ'");
    SanPham spChon = (SanPham) request.getAttribute("sanPhamChon");
    List<SanPham> listSp = (List<SanPham>) request.getAttribute("listSanPham");
    List<MauSac> listMau = (List<MauSac>) request.getAttribute("listMauSac");
    List<KichThuoc> listSize = (List<KichThuoc>) request.getAttribute("listKichThuoc");
    List<SanPhamChiTiet> listBienThe = (List<SanPhamChiTiet>) request.getAttribute("listBienThe");
    String tenSpHienThi = (spChon != null && spChon.getTenSanPham() != null) ? spChon.getTenSanPham() : "Tất cả";
%>

<header class="topbar">
    <div class="brand">KRONA <span>ADMIN</span> · Biến thể mũ</div>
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
    <div class="page-head">
        <h2 class="page-title">Biến thể sản phẩm - <span><%= tenSpHienThi %></span></h2>
        <a href="<%= ctx %>/admin/san-pham" class="btn-back">← Quay lại danh sách sản phẩm</a>
    </div>

    <div class="card">
        <h3 class="card-title">Thêm biến thể mới (Màu / Size / Giá / Kho)</h3>
        <form action="<%= ctx %>/admin/chi-tiet-san-pham" method="post">
            <div class="form-grid">
                <div>
                    <label>Sản phẩm *</label>
                    <select name="idSanPham" required>
                        <% if (listSp != null) for (SanPham sp : listSp) {
                            boolean selected = spChon != null && spChon.getId() != null && spChon.getId().equals(sp.getId());
                        %>
                        <option value="<%= sp.getId() %>" <%= selected ? "selected" : "" %>><%= sp.getTenSanPham() %></option>
                        <% } %>
                    </select>
                </div>
                <div>
                    <label>Màu sắc *</label>
                    <select name="idMauSac" required>
                        <% if (listMau != null) for (MauSac m : listMau) { %>
                        <option value="<%= m.getId() %>"><%= m.getTenMau() %></option>
                        <% } %>
                    </select>
                </div>
                <div>
                    <label>Kích thước *</label>
                    <select name="idKichThuoc" required>
                        <% if (listSize != null) for (KichThuoc s : listSize) { %>
                        <option value="<%= s.getId() %>"><%= s.getTenKichThuoc() %></option>
                        <% } %>
                    </select>
                </div>
                <div>
                    <label>Số lượng tồn *</label>
                    <input type="number" name="soLuong" min="0" value="10" required>
                </div>
                <div>
                    <label>Giá bán *</label>
                    <input type="number" name="giaBan" min="0" step="100" required placeholder="VD: 350000">
                </div>
                <div>
                    <label>Giá nhập</label>
                    <input type="number" name="giaNhap" min="0" step="100" value="0">
                </div>
            </div>

            <button type="submit" class="btn-submit">Thêm biến thể</button>
        </form>
    </div>

    <div class="card">
        <h3 class="card-title">Danh sách biến thể hiện có</h3>
        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Sản phẩm</th>
                <th>Màu</th>
                <th>Size</th>
                <th>Tồn kho</th>
                <th>Giá bán</th>
                <th>Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <% if (listBienThe != null && !listBienThe.isEmpty()) {
                for (SanPhamChiTiet ct : listBienThe) {
            %>
            <tr>
                <td><%= ct.getId() %></td>
                <td><strong><%= ct.getSanPham() != null ? ct.getSanPham().getTenSanPham() : "" %></strong></td>
                <td><span class="badge-color"><%= ct.getMauSac() != null ? ct.getMauSac().getTenMau() : "" %></span></td>
                <td><span class="badge-size"><%= ct.getKichThuoc() != null ? ct.getKichThuoc().getTenKichThuoc() : "" %></span></td>
                <td><span class="badge-stock"><%= ct.getSoLuong() %></span></td>
                <td class="price"><%= ct.getGiaBan() != null ? vnd.format(ct.getGiaBan()) : "0 đ" %></td>
                <td>
                    <a href="<%= ctx %>/admin/chi-tiet-san-pham?action=delete&id=<%= ct.getId() %><%= spChon != null ? "&idSanPham=" + spChon.getId() : "" %>"
                       class="link-del"
                       onclick="return confirm('Xóa biến thể này?')">Xóa</a>
                </td>
            </tr>
            <%  }
            } else { %>
            <tr>
                <td colspan="7" style="text-align:center;color:#64748b;padding:20px;">Chưa có biến thể nào cho sản phẩm này.</td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>