<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.example.duanma.entity.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Hóa đơn</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 100%; margin-top: 16px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
    </style>
</head>
<body>
<h2>Quản lý Hóa đơn</h2>
<p><a href="<%= request.getContextPath() %>/admin/san-pham">Sản phẩm</a> | <a href="<%= request.getContextPath() %>/shop">Trang bán hàng</a></p>

<% List<HoaDon> listHd = (List<HoaDon>) request.getAttribute("listHoaDon"); %>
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
    <% if (listHd != null) for (HoaDon hd : listHd) { %>
    <tr>
        <td><%= hd.getMaHoaDon() %></td>
        <td><%= hd.getSoDienThoaiNhan() %></td>
        <td><%= hd.getDiaChiGiao() %></td>
        <td><%= hd.getTongTien() %></td>
        <td>
            <%
                int st = hd.getTrangThai() != null ? hd.getTrangThai() : 0;
                String tenSt = st == 0 ? "Chờ xác nhận" : (st == 1 ? "Đang giao" : (st == 2 ? "Hoàn thành" : "Đã hủy"));
            %>
            <%= tenSt %>
        </td>
        <td>
            <form action="<%= request.getContextPath() %>/admin/hoa-don" method="post" style="display:inline;">
                <input type="hidden" name="idHoaDon" value="<%= hd.getId() %>">
                <select name="trangThai">
                    <option value="0" <%= st == 0 ? "selected" : "" %>>Chờ xác nhận</option>
                    <option value="1" <%= st == 1 ? "selected" : "" %>>Đang giao</option>
                    <option value="2" <%= st == 2 ? "selected" : "" %>>Hoàn thành</option>
                    <option value="3" <%= st == 3 ? "selected" : "" %>>Đã hủy</option>
                </select>
                <button type="submit">Lưu</button>
            </form>
        </td>
        <td><a href="<%= request.getContextPath() %>/admin/hoa-don?idChiTiet=<%= hd.getId() %>">Xem</a></td>
    </tr>
    <% } %>
    </tbody>
</table>

<%
    HoaDon hdChon = (HoaDon) request.getAttribute("hoaDonChon");
    List<HoaDonChiTiet> listCt = (List<HoaDonChiTiet>) request.getAttribute("listChiTietHd");
    if (hdChon != null && listCt != null) {
%>
<h3>Chi tiết hóa đơn: <%= hdChon.getMaHoaDon() %></h3>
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
        <td><%= ct.getSanPhamChiTiet().getSanPham().getTenSanPham() %></td>
        <td><%= ct.getSanPhamChiTiet().getMauSac().getTenMau() %></td>
        <td><%= ct.getSanPhamChiTiet().getKichThuoc().getTenKichThuoc() %></td>
        <td><%= ct.getSoLuong() %></td>
        <td><%= ct.getDonGia() %></td>
    </tr>
    <% } %>
    </tbody>
</table>
<% } %>
</body>
</html>