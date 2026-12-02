<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.example.duanma.entity.SanPhamChiTiet" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Cửa hàng mũ - QuanLyBanMu</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 100%; margin-top: 16px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
    </style>
</head>
<body>
<h2>Cửa hàng mũ trực tuyến</h2>
<p>
    <a href="<%= request.getContextPath() %>/gio-hang">Xem giỏ hàng</a> |
    <a href="<%= request.getContextPath() %>/login">Đăng nhập</a> |
    <a href="<%= request.getContextPath() %>/admin/san-pham">Trang quản trị</a>
</p>

<%
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
        session.removeAttribute("msg");
%>
<p style="color: green;"><strong><%= msg %></strong></p>
<% } %>

<% List<SanPhamChiTiet> list = (List<SanPhamChiTiet>) request.getAttribute("listBienThe"); %>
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
        <td><%= ct.getSanPham() != null ? ct.getSanPham().getTenSanPham() : "" %></td>
        <td><%= ct.getMauSac() != null ? ct.getMauSac().getTenMau() : "" %></td>
        <td><%= ct.getKichThuoc() != null ? ct.getKichThuoc().getTenKichThuoc() : "" %></td>
        <td><%= ct.getGiaBan() %></td>
        <td><%= ct.getSoLuong() %></td>
        <td>
            <% if (ct.getSoLuong() != null && ct.getSoLuong() > 0) { %>
            <form action="<%= request.getContextPath() %>/gio-hang" method="post" style="display:inline;">
                <input type="hidden" name="action" value="add">
                <input type="hidden" name="idSpct" value="<%= ct.getId() %>">
                <input type="number" name="soLuong" value="1" min="1" max="<%= ct.getSoLuong() %>" style="width:60px;">
                <button type="submit">Thêm vào giỏ</button>
            </form>
            <% } else { %>
            <span>Hết hàng</span>
            <% } %>
        </td>
    </tr>
    <% } %>
    </tbody>
</table>
</body>
</html>