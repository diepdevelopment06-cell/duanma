<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.math.BigDecimal, com.example.duanma.service.GioHangItem, com.example.duanma.entity.NguoiDung" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Giỏ hàng & Thanh toán</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 100%; margin-top: 16px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        .form-row { margin-bottom: 10px; }
        .error { color: red; }
    </style>
</head>
<body>
<h2>Giỏ hàng của bạn</h2>
<p><a href="<%= request.getContextPath() %>/shop">Tiếp tục mua sắm</a></p>

<%
    String error = (String) request.getAttribute("error");
    List<GioHangItem> cart = (List<GioHangItem>) request.getAttribute("cart");
    BigDecimal tongTien = (BigDecimal) request.getAttribute("tongTien");
    NguoiDung user = (NguoiDung) session.getAttribute("currentUser");
%>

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
    <% if (cart != null) for (GioHangItem item : cart) { %>
    <tr>
        <td><%= item.getSanPhamChiTiet().getSanPham().getTenSanPham() %></td>
        <td><%= item.getSanPhamChiTiet().getMauSac().getTenMau() %></td>
        <td><%= item.getSanPhamChiTiet().getKichThuoc().getTenKichThuoc() %></td>
        <td><%= item.getSanPhamChiTiet().getGiaBan() %></td>
        <td><%= item.getSoLuong() %></td>
        <td><%= item.getThanhTien() %></td>
        <td>
            <form action="<%= request.getContextPath() %>/gio-hang" method="post" style="display:inline;">
                <input type="hidden" name="action" value="remove">
                <input type="hidden" name="idSpct" value="<%= item.getSanPhamChiTiet().getId() %>">
                <button type="submit">Xóa</button>
            </form>
        </td>
    </tr>
    <% } %>
    </tbody>
</table>

<h3>Tổng tiền: <%= tongTien != null ? tongTien : BigDecimal.ZERO %></h3>

<% if (cart != null && !cart.isEmpty()) { %>
<form action="<%= request.getContextPath() %>/gio-hang" method="post">
    <input type="hidden" name="action" value="checkout">
    <div class="form-row">
        <label>Số điện thoại nhận:</label>
        <input type="text" name="soDienThoaiNhan" required value="<%= user != null && user.getSoDienThoai() != null ? user.getSoDienThoai() : "" %>">
    </div>
    <div class="form-row">
        <label>Địa chỉ giao hàng:</label>
        <input type="text" name="diaChiGiao" required size="50" value="<%= user != null && user.getDiaChi() != null ? user.getDiaChi() : "" %>">
    </div>
    <div class="form-row">
        <label>Ghi chú:</label>
        <input type="text" name="ghiChu" size="50">
    </div>
    <button type="submit">Xác nhận đặt hàng</button>
</form>
<% } %>
</body>
</html>