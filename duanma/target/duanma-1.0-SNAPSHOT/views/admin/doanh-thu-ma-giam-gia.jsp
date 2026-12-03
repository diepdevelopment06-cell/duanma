<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, java.math.BigDecimal, java.text.DecimalFormat, com.example.duanma.entity.HoaDon" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Doanh thu &amp; Mã giảm giá - KRONA CAP</title>
    <style>
        body { margin: 0; font-family: "Segoe UI", Roboto, Arial, sans-serif; background: #f1f5f9; color: #0f172a; }
        .topbar {
            background: linear-gradient(120deg, #0f172a 0%, #4c1d95 100%);
            color: #fff; padding: 14px 28px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px;
        }
        .topbar a {
            color: #fff; text-decoration: none; font-size: 13px; font-weight: 700;
            padding: 8px 12px; border-radius: 9px; background: rgba(255,255,255,0.16); margin-left: 6px;
        }
        .topbar a:hover { background: #f97316; }
        .container { max-width: 1220px; margin: 24px auto; padding: 0 20px; }
        .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(230px, 1fr)); gap: 16px; margin-bottom: 20px; }
        .stat-box {
            border-radius: 14px; padding: 18px; color: #fff; box-shadow: 0 8px 20px rgba(15,23,42,0.12);
        }
        .s-blue { background: linear-gradient(135deg, #2563eb, #1d4ed8); }
        .s-amber { background: linear-gradient(135deg, #d97706, #b45309); }
        .s-green { background: linear-gradient(135deg, #059669, #047857); }
        .stat-label { font-size: 13px; opacity: 0.9; }
        .stat-val { font-size: 23px; font-weight: 800; margin-top: 6px; }

        .grid-2 { display: grid; grid-template-columns: repeat(auto-fit, minmax(340px, 1fr)); gap: 18px; margin-bottom: 20px; }
        .card { background: #fff; border: 1px solid #e2e8f0; border-radius: 14px; padding: 20px; }
        h3 { margin-top: 0; font-size: 17px; }
        .row-flex { display: flex; gap: 8px; flex-wrap: wrap; margin-top: 8px; }
        input, select { padding: 9px 12px; border: 1.5px solid #cbd5e1; border-radius: 9px; font-size: 14px; }
        .btn-purple { background: #7c3aed; color: #fff; border: none; border-radius: 9px; padding: 9px 15px; font-weight: 700; cursor: pointer; }
        .btn-green { background: #059669; color: #fff; border: none; border-radius: 9px; padding: 9px 15px; font-weight: 700; cursor: pointer; }
        .code-pill {
            display: inline-block; background: #ede9fe; color: #5b21b6; font-weight: 700;
            padding: 4px 10px; border-radius: 999px; font-size: 12.5px; margin: 4px 6px 0 0; cursor: pointer; text-decoration: none;
        }
        .msg { background: #dcfce7; color: #166534; padding: 10px 14px; border-radius: 9px; margin-bottom: 14px; font-weight: 700; }
        table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
        th { background: #f8fafc; padding: 10px; text-align: left; border-bottom: 2px solid #e2e8f0; }
        td { padding: 10px; border-bottom: 1px solid #e2e8f0; }
    </style>
</head>
<body>
<%
    String ctx = request.getContextPath();
    DecimalFormat vnd = new DecimalFormat("#,###' đ'");
    BigDecimal tongDoanhThu = (BigDecimal) request.getAttribute("tongDoanhThu");
    Integer soDonHopLe = (Integer) request.getAttribute("soDonHopLe");
    String maNhap = (String) request.getAttribute("maNhap");
    BigDecimal soTienGiam = (BigDecimal) request.getAttribute("soTienGiam");
    BigDecimal doanhThuSauGiam = (BigDecimal) request.getAttribute("doanhThuSauGiam");
    String thongBaoMa = (String) request.getAttribute("thongBaoMa");
    Map<String, Integer> vouchers = (Map<String, Integer>) request.getAttribute("vouchers");
    List<HoaDon> listHd = (List<HoaDon>) request.getAttribute("listHoaDon");
    String vMsg = (String) session.getAttribute("voucherMsg");
    if (vMsg != null) session.removeAttribute("voucherMsg");
%>

<header class="topbar">
    <div style="font-size:18px;font-weight:800;">DOANH THU &amp; MÃ GIẢM GIÁ</div>
    <div>
        <a href="<%= ctx %>/admin/san-pham">Sản phẩm</a>
        <a href="<%= ctx %>/admin/danh-muc">Danh mục</a>
        <a href="<%= ctx %>/admin/hoa-don">Hóa đơn</a>
        <a href="<%= ctx %>/admin/ban-tai-quay">Bán tại quầy</a>
        <a href="<%= ctx %>/shop">Shop</a>
    </div>
</header>

<main class="container">
    <% if (vMsg != null) { %><div class="msg"><%= vMsg %></div><% } %>
    <% if (thongBaoMa != null) { %><div class="msg"><%= thongBaoMa %></div><% } %>

    <div class="stats">
        <div class="stat-box s-blue">
            <div class="stat-label">Tổng doanh thu (<%= soDonHopLe != null ? soDonHopLe : 0 %> đơn hợp lệ)</div>
            <div class="stat-val"><%= tongDoanhThu != null ? vnd.format(tongDoanhThu) : "0 đ" %></div>
        </div>
        <div class="stat-box s-amber">
            <div class="stat-label">Số tiền được giảm</div>
            <div class="stat-val">-<%= soTienGiam != null ? vnd.format(soTienGiam) : "0 đ" %></div>
        </div>
        <div class="stat-box s-green">
            <div class="stat-label">Doanh thu sau áp mã</div>
            <div class="stat-val"><%= doanhThuSauGiam != null ? vnd.format(doanhThuSauGiam) : "0 đ" %></div>
        </div>
    </div>

    <div class="grid-2">
        <div class="card">
            <h3>Áp mã giảm giá vào doanh thu</h3>
            <form action="<%= ctx %>/admin/doanh-thu-ma-giam-gia" method="get" class="row-flex">
                <input type="text" name="maGiamGia" placeholder="Nhập mã (VD: CAP10)" value="<%= maNhap != null ? maNhap : "" %>" style="flex:1;">
                <button type="submit" class="btn-purple">Áp mã</button>
            </form>
            <div style="margin-top:12px;font-size:13px;color:#475569;">
                Mã có sẵn (bấm để áp nhanh):<br>
                <% if (vouchers != null) for (Map.Entry<String, Integer> entry : vouchers.entrySet()) { %>
                <a href="<%= ctx %>/admin/doanh-thu-ma-giam-gia?maGiamGia=<%= entry.getKey() %>" class="code-pill">
                    <%= entry.getKey() %> (-<%= entry.getValue() %>%)
                </a>
                <% } %>
            </div>
        </div>

        <div class="card">
            <h3>Tạo mã giảm giá mới</h3>
            <form action="<%= ctx %>/admin/doanh-thu-ma-giam-gia" method="post" class="row-flex">
                <input type="hidden" name="action" value="addVoucher">
                <input type="text" name="maMoi" required placeholder="Mã mới (VD: TET25)" style="flex:1;">
                <input type="number" name="phanTramMoi" required min="1" max="90" placeholder="% giảm" style="width:100px;">
                <button type="submit" class="btn-green">Tạo mã</button>
            </form>
        </div>
    </div>

    <div class="card">
        <h3>Danh sách hóa đơn tính doanh thu</h3>
        <table>
            <thead>
            <tr>
                <th>Mã HĐ</th>
                <th>SĐT nhận</th>
                <th>Địa chỉ</th>
                <th>Tổng tiền</th>
                <th>Trạng thái</th>
            </tr>
            </thead>
            <tbody>
            <% if (listHd != null) for (HoaDon hd : listHd) {
                int st = hd.getTrangThai() != null ? hd.getTrangThai() : 0;
            %>
            <tr>
                <td><strong><%= hd.getMaHoaDon() %></strong></td>
                <td><%= hd.getSoDienThoaiNhan() %></td>
                <td><%= hd.getDiaChiGiao() %></td>
                <td><%= hd.getTongTien() != null ? vnd.format(hd.getTongTien()) : "0 đ" %></td>
                <td><%= st == 3 ? "Đã hủy (không tính)" : "Tính doanh thu" %></td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>