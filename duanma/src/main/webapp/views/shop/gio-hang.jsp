<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.math.BigDecimal, java.text.DecimalFormat, com.example.duanma.service.GioHangItem, com.example.duanma.entity.NguoiDung" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Giỏ hàng &amp; Thanh toán - KRONA CAP</title>
    <style>
        :root {
            --bg: #f4f6f9;
            --card: #ffffff;
            --ink: #0f172a;
            --muted: #64748b;
            --primary: #2563eb;
            --accent: #f97316;
            --success: #16a34a;
            --border: #e2e8f0;
        }
        * { box-sizing: border-box; }
        body { margin: 0; font-family: "Segoe UI", Roboto, Arial, sans-serif; background: var(--bg); color: var(--ink); }
        .header {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 60%, #1d4ed8 100%);
            color: #fff; padding: 14px 32px; display: flex; justify-content: space-between; align-items: center;
        }
        .brand-logo { display: flex; align-items: center; gap: 10px; text-decoration: none; color: #fff; font-weight: 800; font-size: 19px; }
        .logo-badge {
            width: 40px; height: 40px; border-radius: 11px;
            background: linear-gradient(135deg, #f97316, #fb923c);
            display: flex; align-items: center; justify-content: center;
        }
        .header a.back-link {
            color: #fff; text-decoration: none; padding: 8px 14px; border-radius: 9px;
            background: rgba(255,255,255,0.14); font-weight: 600; font-size: 13.5px; transition: 0.2s;
        }
        .header a.back-link:hover { background: var(--accent); transform: translateY(-1px); }
        .container { max-width: 1060px; margin: 26px auto; padding: 0 20px; }
        .card {
            background: var(--card); border: 1px solid var(--border); border-radius: 16px;
            padding: 22px; margin-bottom: 20px; box-shadow: 0 8px 24px rgba(15,23,42,0.05);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .card:hover { transform: translateY(-2px); box-shadow: 0 12px 28px rgba(15,23,42,0.08); }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; font-size: 14px; }
        th { background: #f8fafc; color: var(--muted); padding: 11px 10px; text-align: left; border-bottom: 2px solid var(--border); }
        td { padding: 11px 10px; border-bottom: 1px solid var(--border); transition: background 0.15s; }
        tr:hover td { background: #f8fafc; }
        .price { font-weight: 700; color: var(--accent); }
        .total-line { display: flex; justify-content: space-between; align-items: center; padding: 14px 0; font-size: 18px; font-weight: 800; }
        .total-line span:last-child { color: var(--accent); font-size: 22px; }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; font-size: 13.5px; font-weight: 700; margin-bottom: 6px; color: var(--ink); }
        .form-group input[type="text"] {
            width: 100%; padding: 10px 12px; border: 1.5px solid var(--border); border-radius: 10px; font-size: 14px;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        .form-group input[type="text"]:focus {
            outline: none; border-color: var(--primary); box-shadow: 0 0 0 3px rgba(37,99,235,0.14);
        }
        .pay-options { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 12px; }
        .pay-card {
            border: 1.5px solid var(--border); border-radius: 12px; padding: 12px 14px;
            display: flex; align-items: center; gap: 10px; cursor: pointer; background: #f8fafc;
            transition: all 0.2s ease;
        }
        .pay-card:hover { border-color: var(--primary); background: #eff6ff; transform: translateY(-1px); }
        .pay-card input { accent-color: var(--primary); width: 17px; height: 17px; }

        .qr-box {
            display: none;
            margin-top: 14px;
            padding: 16px;
            border-radius: 14px;
            border: 1.5px dashed #2563eb;
            background: #eff6ff;
            animation: fadeSlide 0.25s ease;
        }
        .qr-box.show { display: flex; gap: 18px; align-items: center; flex-wrap: wrap; }
        @keyframes fadeSlide {
            from { opacity: 0; transform: translateY(-6px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .qr-frame {
            background: #fff;
            padding: 10px;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(37,99,235,0.14);
            text-align: center;
        }
        .btn-submit {
            background: var(--success); color: #fff; border: none; border-radius: 10px;
            padding: 12px 22px; font-size: 15px; font-weight: 700; cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-submit:hover { background: #15803d; transform: translateY(-2px); box-shadow: 0 8px 18px rgba(22,163,74,0.25); }
        .btn-del {
            background: #fee2e2; color: #b91c1c; border: none; border-radius: 7px;
            padding: 6px 10px; font-weight: 600; cursor: pointer; transition: 0.18s;
        }
        .btn-del:hover { background: #fecaca; transform: scale(1.04); }
        .error { background: #fee2e2; color: #991b1b; padding: 11px 14px; border-radius: 10px; margin-bottom: 14px; font-weight: 600; }
    </style>
</head>
<body>
<%
    String ctx = request.getContextPath();
    DecimalFormat vnd = new DecimalFormat("#,###' đ'");
    String error = (String) request.getAttribute("error");
    List<GioHangItem> cart = (List<GioHangItem>) request.getAttribute("cart");
    BigDecimal tongTien = (BigDecimal) request.getAttribute("tongTien");
    NguoiDung user = (NguoiDung) session.getAttribute("currentUser");
    long amountLong = tongTien != null ? tongTien.longValue() : 0L;
%>

<header class="header">
    <a href="<%= ctx %>/shop" class="brand-logo">
        <div class="logo-badge">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.2">
                <path d="M3 15c0-5 4-9 9-9s9 4 9 9"/><path d="M2 15h20c0 2-3 3-10 3s-10-1-10-3z"/>
            </svg>
        </div>
        <span>KRONA CAP</span>
    </a>
    <a href="<%= ctx %>/shop" class="back-link">← Tiếp tục mua sắm</a>
</header>

<main class="container">
    <div class="card">
        <h2 style="margin-top:0;">Giỏ hàng của bạn</h2>
        <% if (error != null) { %>
        <div class="error"><%= error %></div>
        <% } %>

        <table>
            <thead>
            <tr>
                <th>Sản phẩm</th>
                <th>Màu</th>
                <th>Size</th>
                <th>Đơn giá</th>
                <th>Số lượng</th>
                <th>Thành tiền</th>
                <th>Xóa</th>
            </tr>
            </thead>
            <tbody>
            <% if (cart != null && !cart.isEmpty()) for (GioHangItem item : cart) { %>
            <tr>
                <td><strong><%= item.getSanPhamChiTiet().getSanPham().getTenSanPham() %></strong></td>
                <td><%= item.getSanPhamChiTiet().getMauSac().getTenMau() %></td>
                <td><%= item.getSanPhamChiTiet().getKichThuoc().getTenKichThuoc() %></td>
                <td><%= vnd.format(item.getSanPhamChiTiet().getGiaBan()) %></td>
                <td><%= item.getSoLuong() %></td>
                <td class="price"><%= vnd.format(item.getThanhTien()) %></td>
                <td>
                    <form action="<%= ctx %>/gio-hang" method="post" style="margin:0;">
                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="idSpct" value="<%= item.getSanPhamChiTiet().getId() %>">
                        <button type="submit" class="btn-del">Xóa</button>
                    </form>
                </td>
            </tr>
            <% } else { %>
            <tr><td colspan="7" style="text-align:center;color:#64748b;padding:20px;">Giỏ hàng đang trống.</td></tr>
            <% } %>
            </tbody>
        </table>

        <div class="total-line">
            <span>Tổng thanh toán</span>
            <span><%= tongTien != null ? vnd.format(tongTien) : "0 đ" %></span>
        </div>
    </div>

    <% if (cart != null && !cart.isEmpty()) { %>
    <div class="card">
        <h3 style="margin-top:0;">Thông tin nhận hàng &amp; Phương thức thanh toán</h3>
        <form action="<%= ctx %>/gio-hang" method="post">
            <input type="hidden" name="action" value="checkout">

            <div class="form-group">
                <label>Số điện thoại nhận hàng *</label>
                <input type="text" name="soDienThoaiNhan" required value="<%= user != null && user.getSoDienThoai() != null ? user.getSoDienThoai() : "" %>">
            </div>

            <div class="form-group">
                <label>Địa chỉ giao hàng *</label>
                <input type="text" name="diaChiGiao" required value="<%= user != null && user.getDiaChi() != null ? user.getDiaChi() : "" %>">
            </div>

            <div class="form-group">
                <label>Phương thức thanh toán *</label>
                <div class="pay-options">
                    <label class="pay-card">
                        <input type="radio" name="phuongThucThanhToan" value="TIEN_MAT" checked onchange="toggleQrBox()">
                        <span><strong>Tiền mặt</strong> (Thanh toán khi nhận hàng)</span>
                    </label>
                    <label class="pay-card">
                        <input type="radio" name="phuongThucThanhToan" value="CHUYEN_KHOAN" onchange="toggleQrBox()">
                        <span><strong>Chuyển khoản</strong> (Hiện mã QR ngân hàng)</span>
                    </label>
                </div>

                <div id="qrTransferBox" class="qr-box">
                    <div class="qr-frame">
                        <img id="qrImg"
                             src="https://quickchart.io/qr?text=KRONA%20CAP%20-%20So%20tien:%20<%= amountLong %>&size=150"
                             alt="Mã QR chuyển khoản"
                             width="150" height="150"
                             onerror="this.style.display='none'; document.getElementById('qrFallback').style.display='block';">
                        <div id="qrFallback" style="display:none;width:150px;height:150px;line-height:150px;font-weight:800;color:#1d4ed8;border:1px solid #cbd5e1;border-radius:8px;">
                            QR KRONA CAP
                        </div>
                        <div style="font-size:11.5px;color:#475569;margin-top:4px;font-weight:600;">Quét mã để chuyển khoản</div>
                    </div>
                    <div style="font-size:13.5px;line-height:1.6;">
                        <div style="font-weight:800;color:#1e3a8a;font-size:15px;">Thông tin chuyển khoản mẫu</div>
                        <div><strong>Ngân hàng:</strong> MB Bank (Quân đội)</div>
                        <div><strong>Số tài khoản:</strong> 090123456789</div>
                        <div><strong>Chủ tài khoản:</strong> KRONA CAP STUDIO</div>
                        <div><strong>Số tiền:</strong> <span style="color:#ea580c;font-weight:800;"><%= tongTien != null ? vnd.format(tongTien) : "0 đ" %></span></div>
                        <div><strong>Nội dung CK:</strong> Mua mu KRONA CAP</div>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label>Ghi chú thêm</label>
                <input type="text" name="ghiChu" placeholder="VD: Giao giờ hành chính, gọi trước khi tới...">
            </div>

            <button type="submit" class="btn-submit">Xác nhận đặt hàng</button>
        </form>
    </div>
    <% } %>
</main>

<script>
    function toggleQrBox() {
        var isTransfer = document.querySelector('input[name="phuongThucThanhToan"][value="CHUYEN_KHOAN"]').checked;
        var box = document.getElementById("qrTransferBox");
        if (box) {
            if (isTransfer) {
                box.classList.add("show");
            } else {
                box.classList.remove("show");
            }
        }
    }
    document.addEventListener("DOMContentLoaded", toggleQrBox);
</script>
</body>
</html>