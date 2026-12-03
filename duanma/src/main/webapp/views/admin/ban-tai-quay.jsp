<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.math.BigDecimal, java.text.DecimalFormat, com.example.duanma.entity.*, com.example.duanma.service.GioHangItem" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Bán hàng tại quầy (POS) - KRONA CAP</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: #f1f5f9;
            color: #0f172a;
        }
        .topbar {
            background: linear-gradient(120deg, #0f172a 0%, #065f46 100%);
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
        .brand span { color: #34d399; }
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
        .nav a.n-hd { background: #d97706; }
        .nav a.n-pos { background: #059669; box-shadow: inset 0 0 0 2px #a7f3d0; }
        .nav a.n-dt { background: #7c3aed; }
        .nav a.n-shop { background: #ea580c; }
        .nav a:hover { transform: translateY(-2px); filter: brightness(1.1); }

        .container { max-width: 1360px; margin: 22px auto; padding: 0 20px; }
        .alert-ok { background: #dcfce7; color: #166534; border: 1px solid #86efac; padding: 12px 16px; border-radius: 10px; margin-bottom: 16px; font-weight: 700; }
        .alert-err { background: #fee2e2; color: #991b1b; border: 1px solid #fca5a5; padding: 12px 16px; border-radius: 10px; margin-bottom: 16px; font-weight: 700; }

        .pos-grid { display: grid; grid-template-columns: 1.55fr 1fr; gap: 20px; align-items: start; }
        @media (max-width: 980px) { .pos-grid { grid-template-columns: 1fr; } }

        .card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 18px;
            box-shadow: 0 6px 20px rgba(15, 23, 42, 0.05);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .card:hover { box-shadow: 0 10px 24px rgba(15, 23, 42, 0.08); }
        .card-title { margin: 0 0 14px; font-size: 16px; font-weight: 800; display: flex; justify-content: space-between; align-items: center; }

        .search-bar { display: flex; gap: 8px; margin-bottom: 14px; }
        .search-bar input {
            flex: 1; padding: 10px 14px; border: 1.5px solid #cbd5e1; border-radius: 10px; font-size: 14px;
        }
        table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
        th { background: #ecfdf5; color: #065f46; padding: 10px 8px; text-align: left; border-bottom: 2px solid #a7f3d0; }
        td { padding: 10px 8px; border-bottom: 1px solid #e2e8f0; vertical-align: middle; }
        tr { transition: background 0.15s; }
        tr:hover td { background: #f8fafc; }

        .badge { display: inline-block; padding: 3px 8px; border-radius: 999px; font-size: 11.5px; font-weight: 700; background: #e2e8f0; color: #0f172a; }
        .b-ok { background: #dcfce7; color: #166534; }
        .b-low { background: #fef3c7; color: #92400e; }
        .b-out { background: #fee2e2; color: #991b1b; }
        .price { font-weight: 800; color: #ea580c; }

        .btn {
            border: none; border-radius: 8px; padding: 7px 12px; font-size: 13px; font-weight: 700;
            cursor: pointer; transition: all 0.18s ease;
        }
        .btn:hover { transform: translateY(-1px); }
        .btn-add { background: #2563eb; color: #fff; }
        .btn-green { background: #059669; color: #fff; width: 100%; padding: 12px; font-size: 15px; }
        .btn-ghost { background: #e2e8f0; color: #0f172a; text-decoration: none; display: inline-flex; align-items: center; }
        .btn-del { background: #fee2e2; color: #b91c1c; }
        .qty-input { width: 56px; padding: 6px; border: 1.5px solid #cbd5e1; border-radius: 7px; text-align: center; }

        .form-group { margin-bottom: 12px; }
        .form-group label { display: block; font-size: 13px; font-weight: 700; margin-bottom: 5px; color: #475569; }
        .form-group input, .form-group select {
            width: 100%; padding: 9px 12px; border: 1.5px solid #cbd5e1; border-radius: 9px; font-size: 14px;
        }
        .pay-row { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
        .pay-opt {
            border: 1.5px solid #cbd5e1; border-radius: 10px; padding: 9px 11px;
            display: flex; align-items: center; gap: 8px; cursor: pointer; background: #f8fafc; font-size: 13px; font-weight: 700;
        }
        .qr-box {
            display: none; margin-top: 10px; padding: 12px; border-radius: 12px;
            border: 1.5px dashed #059669; background: #ecfdf5; animation: popIn 0.2s ease;
        }
        .qr-box.show { display: flex; gap: 14px; align-items: center; flex-wrap: wrap; }
        @keyframes popIn { from { opacity: 0; transform: translateY(-4px); } to { opacity: 1; transform: translateY(0); } }

        .total-box {
            background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 12px;
            padding: 13px 14px; margin: 14px 0; display: flex; justify-content: space-between; align-items: center;
        }
        .total-val { font-size: 20px; font-weight: 800; color: #ea580c; }
        .empty { text-align: center; color: #64748b; padding: 22px 10px; }
    </style>
</head>
<body>
<%
    String ctx = request.getContextPath();
    DecimalFormat vnd = new DecimalFormat("#,###' đ'");
    String keyword = (String) request.getAttribute("keyword");
    List<SanPhamChiTiet> listBienThe = (List<SanPhamChiTiet>) request.getAttribute("listBienThe");
    List<NguoiDung> listKh = (List<NguoiDung>) request.getAttribute("listKhachHang");
    List<GioHangItem> posCart = (List<GioHangItem>) request.getAttribute("posCart");
    BigDecimal tongTien = (BigDecimal) request.getAttribute("tongTien");
    long amountLong = tongTien != null ? tongTien.longValue() : 0L;

    String okMsg = (String) session.getAttribute("posSuccess");
    String errMsg = (String) session.getAttribute("posError");
    if (okMsg != null) session.removeAttribute("posSuccess");
    if (errMsg != null) session.removeAttribute("posError");
%>

<header class="topbar">
    <div class="brand">KRONA <span>POS</span> · Bán hàng tại quầy</div>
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
    <% if (okMsg != null) { %><div class="alert-ok"><%= okMsg %></div><% } %>
    <% if (errMsg != null) { %><div class="alert-err"><%= errMsg %></div><% } %>

    <div class="pos-grid">
        <div class="card">
            <div class="card-title">
                <span>Danh sách mẫu mũ tại quầy</span>
                <span class="badge"><%= listBienThe != null ? listBienThe.size() : 0 %> biến thể</span>
            </div>

            <form action="<%= ctx %>/admin/ban-tai-quay" method="get" class="search-bar">
                <input type="text" name="keyword" placeholder="Tìm tên mũ, màu sắc, kích thước..." value="<%= keyword != null ? keyword : "" %>">
                <button type="submit" class="btn btn-add">Tìm</button>
                <% if (keyword != null && !keyword.isEmpty()) { %>
                <a href="<%= ctx %>/admin/ban-tai-quay" class="btn btn-ghost">Xóa lọc</a>
                <% } %>
            </form>

            <table>
                <thead>
                <tr>
                    <th>Sản phẩm</th>
                    <th>Màu / Size</th>
                    <th>Giá bán</th>
                    <th>Tồn</th>
                    <th>Thêm</th>
                </tr>
                </thead>
                <tbody>
                <% if (listBienThe != null && !listBienThe.isEmpty()) {
                    for (SanPhamChiTiet ct : listBienThe) {
                        int ton = ct.getSoLuong() != null ? ct.getSoLuong() : 0;
                        String bClass = ton == 0 ? "b-out" : (ton <= 5 ? "b-low" : "b-ok");
                %>
                <tr>
                    <td><strong><%= ct.getSanPham() != null ? ct.getSanPham().getTenSanPham() : "" %></strong></td>
                    <td>
                        <span class="badge"><%= ct.getMauSac() != null ? ct.getMauSac().getTenMau() : "" %></span>
                        <span class="badge"><%= ct.getKichThuoc() != null ? ct.getKichThuoc().getTenKichThuoc() : "" %></span>
                    </td>
                    <td class="price"><%= ct.getGiaBan() != null ? vnd.format(ct.getGiaBan()) : "0 đ" %></td>
                    <td><span class="badge <%= bClass %>"><%= ton %></span></td>
                    <td>
                        <% if (ton > 0) { %>
                        <form action="<%= ctx %>/admin/ban-tai-quay" method="post" style="display:flex;gap:5px;align-items:center;margin:0;">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="idSpct" value="<%= ct.getId() %>">
                            <input type="number" name="soLuong" value="1" min="1" max="<%= ton %>" class="qty-input">
                            <button type="submit" class="btn btn-add">+ Chọn</button>
                        </form>
                        <% } else { %>
                        <span style="color:#dc2626;font-size:12px;font-weight:700;">Hết hàng</span>
                        <% } %>
                    </td>
                </tr>
                <%  }
                } else { %>
                <tr><td colspan="5" class="empty">Không có biến thể mũ nào.</td></tr>
                <% } %>
                </tbody>
            </table>
        </div>

        <div class="card">
            <div class="card-title">
                <span>Phiếu thanh toán tại quầy</span>
                <% if (posCart != null && !posCart.isEmpty()) { %>
                <form action="<%= ctx %>/admin/ban-tai-quay" method="post" style="margin:0;">
                    <input type="hidden" name="action" value="clear">
                    <button type="submit" class="btn btn-del">Làm mới</button>
                </form>
                <% } %>
            </div>

            <table>
                <thead>
                <tr>
                    <th>Mũ</th>
                    <th>SL</th>
                    <th>Thành tiền</th>
                    <th></th>
                </tr>
                </thead>
                <tbody>
                <% if (posCart != null && !posCart.isEmpty()) {
                    for (GioHangItem item : posCart) {
                        SanPhamChiTiet ct = item.getSanPhamChiTiet();
                %>
                <tr>
                    <td>
                        <strong><%= ct.getSanPham().getTenSanPham() %></strong><br>
                        <small style="color:#64748b;"><%= ct.getMauSac().getTenMau() %> · <%= ct.getKichThuoc().getTenKichThuoc() %></small>
                    </td>
                    <td>
                        <form action="<%= ctx %>/admin/ban-tai-quay" method="post" style="display:flex;gap:4px;margin:0;">
                            <input type="hidden" name="action" value="updateQty">
                            <input type="hidden" name="idSpct" value="<%= ct.getId() %>">
                            <input type="number" name="soLuong" value="<%= item.getSoLuong() %>" min="0" max="<%= ct.getSoLuong() %>" class="qty-input">
                            <button type="submit" class="btn btn-ghost">OK</button>
                        </form>
                    </td>
                    <td class="price"><%= vnd.format(item.getThanhTien()) %></td>
                    <td>
                        <form action="<%= ctx %>/admin/ban-tai-quay" method="post" style="margin:0;">
                            <input type="hidden" name="action" value="remove">
                            <input type="hidden" name="idSpct" value="<%= ct.getId() %>">
                            <button type="submit" class="btn btn-del">×</button>
                        </form>
                    </td>
                </tr>
                <%  }
                } else { %>
                <tr><td colspan="4" class="empty">Chưa chọn mũ vào phiếu quầy.</td></tr>
                <% } %>
                </tbody>
            </table>

            <div class="total-box">
                <span><strong>Tổng tiền</strong></span>
                <span class="total-val"><%= tongTien != null ? vnd.format(tongTien) : "0 đ" %></span>
            </div>

            <form action="<%= ctx %>/admin/ban-tai-quay" method="post">
                <input type="hidden" name="action" value="checkout">
                <div class="form-group">
                    <label>Khách hàng</label>
                    <select name="idKhachHang">
                        <option value="">-- Khách vãng lai tại quầy --</option>
                        <% if (listKh != null) for (NguoiDung kh : listKh) { %>
                        <option value="<%= kh.getId() %>"><%= kh.getHoTen() %> (<%= kh.getSoDienThoai() != null ? kh.getSoDienThoai() : kh.getTenDangNhap() %>)</option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Số điện thoại liên hệ *</label>
                    <input type="text" name="soDienThoaiNhan" required placeholder="VD: 0912345678">
                </div>
                <div class="form-group">
                    <label>Địa chỉ / Hình thức nhận</label>
                    <input type="text" name="diaChiGiao" value="Nhận trực tiếp tại quầy">
                </div>
                <div class="form-group">
                    <label>Thanh toán tại quầy</label>
                    <div class="pay-row">
                        <label class="pay-opt">
                            <input type="radio" name="phuongThucThanhToan" value="TIEN_MAT" checked onchange="togglePosQr()">
                            <span>Tiền mặt</span>
                        </label>
                        <label class="pay-opt">
                            <input type="radio" name="phuongThucThanhToan" value="CHUYEN_KHOAN" onchange="togglePosQr()">
                            <span>Chuyển khoản</span>
                        </label>
                    </div>
                    <div id="posQrBox" class="qr-box">
                        <img src="https://quickchart.io/qr?text=POS%20KRONA%20CAP%20-%20<%= amountLong %>&size=120"
                             alt="QR quầy" width="120" height="120"
                             style="background:#fff;padding:6px;border-radius:8px;"
                             onerror="this.style.display='none';">
                        <div style="font-size:12.5px;line-height:1.5;">
                            <div style="font-weight:800;color:#065f46;">QR thanh toán tại quầy</div>
                            <div><strong>STK:</strong> 090123456789 (MB Bank)</div>
                            <div><strong>Chủ TK:</strong> KRONA CAP STUDIO</div>
                            <div><strong>Số tiền:</strong> <span class="price"><%= tongTien != null ? vnd.format(tongTien) : "0 đ" %></span></div>
                        </div>
                    </div>
                </div>
                <div class="form-group">
                    <label>Ghi chú</label>
                    <input type="text" name="ghiChu" placeholder="Ghi chú thêm nếu có...">
                </div>
                <button type="submit" class="btn btn-green" <%= (posCart == null || posCart.isEmpty()) ? "disabled" : "" %>>
                    Tạo hóa đơn &amp; Trừ kho
                </button>
            </form>
        </div>
    </div>
</main>

<script>
    function togglePosQr() {
        var isCk = document.querySelector('input[name="phuongThucThanhToan"][value="CHUYEN_KHOAN"]').checked;
        var box = document.getElementById("posQrBox");
        if (box) box.classList.toggle("show", isCk);
    }
    document.addEventListener("DOMContentLoaded", togglePosQr);
</script>
</body>
</html>