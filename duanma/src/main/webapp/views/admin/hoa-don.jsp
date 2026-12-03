<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.text.DecimalFormat, com.example.duanma.entity.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Hóa đơn - KRONA CAP</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: #f1f5f9;
            color: #0f172a;
        }
        .topbar {
            background: linear-gradient(120deg, #0f172a 0%, #92400e 100%);
            color: #fff;
            padding: 14px 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }
        .brand { font-size: 19px; font-weight: 800; }
        .brand span { color: #fbbf24; }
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
        .nav a.n-sp { background: #2563eb; }
        .nav a.n-hd { background: #d97706; box-shadow: inset 0 0 0 2px #fde68a; }
        .nav a.n-pos { background: #059669; }
        .nav a.n-dt { background: #7c3aed; }
        .nav a.n-shop { background: #ea580c; }
        .nav a:hover { transform: translateY(-2px); filter: brightness(1.1); }

        .container { max-width: 1280px; margin: 24px auto; padding: 0 20px; }
        .card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 6px 20px rgba(15, 23, 42, 0.05);
        }
        h2, h3 { margin-top: 0; }
        table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
        th {
            background: #fffbeb;
            color: #92400e;
            font-weight: 800;
            padding: 11px 9px;
            text-align: left;
            border-bottom: 2px solid #fde68a;
        }
        td { padding: 10px 9px; border-bottom: 1px solid #e2e8f0; vertical-align: middle; }
        tr:hover td { background: #f8fafc; }
        .st-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 700;
        }
        .st-0 { background: #fef3c7; color: #92400e; }
        .st-1 { background: #dbeafe; color: #1d4ed8; }
        .st-2 { background: #dcfce7; color: #166534; }
        .st-3 { background: #fee2e2; color: #b91c1c; }
        .money { font-weight: 800; color: #ea580c; }
        select {
            padding: 6px 10px;
            border: 1.5px solid #cbd5e1;
            border-radius: 8px;
            font-size: 13px;
            background: #fff;
        }
        .btn-save {
            background: #059669;
            color: #fff;
            border: none;
            border-radius: 8px;
            padding: 7px 12px;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
        }
        .btn-view {
            background: #eff6ff;
            color: #2563eb;
            text-decoration: none;
            padding: 6px 11px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 12.5px;
            display: inline-block;
        }
    </style>
</head>
<body>
<%
    String ctx = request.getContextPath();
    DecimalFormat vnd = new DecimalFormat("#,###' đ'");
    List<HoaDon> listHd = (List<HoaDon>) request.getAttribute("listHoaDon");
%>

<header class="topbar">
    <div class="brand">KRONA <span>ADMIN</span> · Quản lý hóa đơn</div>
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
        <h2>Danh sách hóa đơn</h2>
        <table>
            <thead>
            <tr>
                <th>Mã HĐ</th>
                <th>SĐT nhận</th>
                <th>Địa chỉ giao</th>
                <th>Tổng tiền</th>
                <th>Trạng thái</th>
                <th>Cập nhật</th>
                <th>Chi tiết</th>
            </tr>
            </thead>
            <tbody>
            <%
                if (listHd != null) {
                    for (HoaDon hd : listHd) {
                        int st = hd.getTrangThai() != null ? hd.getTrangThai() : 0;
                        String tenSt = (st == 0) ? "Chờ xác nhận" : ((st == 1) ? "Đang giao" : ((st == 2) ? "Hoàn thành" : "Đã hủy"));
            %>
            <tr>
                <td><strong><%= hd.getMaHoaDon() %></strong></td>
                <td><%= hd.getSoDienThoaiNhan() %></td>
                <td><%= hd.getDiaChiGiao() %></td>
                <td class="money"><%= hd.getTongTien() != null ? vnd.format(hd.getTongTien()) : "0 đ" %></td>
                <td><span class="st-badge st-<%= st %>"><%= tenSt %></span></td>
                <td>
                    <form action="<%= ctx %>/admin/hoa-don" method="post" style="display:flex;gap:6px;align-items:center;margin:0;">
                        <input type="hidden" name="idHoaDon" value="<%= hd.getId() %>">
                        <select name="trangThai">
                            <option value="0" <%= st == 0 ? "selected" : "" %>>Chờ xác nhận</option>
                            <option value="1" <%= st == 1 ? "selected" : "" %>>Đang giao</option>
                            <option value="2" <%= st == 2 ? "selected" : "" %>>Hoàn thành</option>
                            <option value="3" <%= st == 3 ? "selected" : "" %>>Đã hủy</option>
                        </select>
                        <button type="submit" class="btn-save">Lưu</button>
                    </form>
                </td>
                <td><a href="<%= ctx %>/admin/hoa-don?idChiTiet=<%= hd.getId() %>" class="btn-view">Xem</a></td>
            </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>

    <%
        HoaDon hdChon = (HoaDon) request.getAttribute("hoaDonChon");
        List<HoaDonChiTiet> listCt = (List<HoaDonChiTiet>) request.getAttribute("listChiTietHd");
        if (hdChon != null && listCt != null) {
    %>
    <div class="card">
        <h3>Chi tiết hóa đơn: <span style="color:#2563eb;"><%= hdChon.getMaHoaDon() %></span></h3>
        <% if (hdChon.getGhiChu() != null && !hdChon.getGhiChu().isEmpty()) { %>
        <p style="margin:0 0 12px;color:#475569;"><strong>Ghi chú / Thanh toán:</strong> <%= hdChon.getGhiChu() %></p>
        <% } %>
        <table>
            <thead>
            <tr>
                <th>Sản phẩm</th>
                <th>Màu</th>
                <th>Size</th>
                <th>Số lượng</th>
                <th>Đơn giá</th>
            </tr>
            </thead>
            <tbody>
            <% for (HoaDonChiTiet ct : listCt) { %>
            <tr>
                <td><strong><%= ct.getSanPhamChiTiet().getSanPham().getTenSanPham() %></strong></td>
                <td><%= ct.getSanPhamChiTiet().getMauSac().getTenMau() %></td>
                <td><%= ct.getSanPhamChiTiet().getKichThuoc().getTenKichThuoc() %></td>
                <td><%= ct.getSoLuong() %></td>
                <td class="money"><%= ct.getDonGia() != null ? vnd.format(ct.getDonGia()) : "0 đ" %></td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <% } %>
</main>
</body>
</html>