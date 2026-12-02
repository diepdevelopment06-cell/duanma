<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.example.duanma.entity.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Biến thể Sản phẩm</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 100%; margin-top: 16px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        .form-row { margin-bottom: 10px; }
    </style>
</head>
<body>
<%
    SanPham sp = (SanPham) request.getAttribute("sanPham");
    List<SanPham> listSp = (List<SanPham>) request.getAttribute("listSanPham");
    List<MauSac> listMau = (List<MauSac>) request.getAttribute("listMauSac");
    List<KichThuoc> listSize = (List<KichThuoc>) request.getAttribute("listKichThuoc");
    List<SanPhamChiTiet> listCt = (List<SanPhamChiTiet>) request.getAttribute("listChiTiet");
%>

<h2>Biến thể sản phẩm <%= sp != null ? "- " + sp.getTenSanPham() : "" %></h2>
<p><a href="<%= request.getContextPath() %>/admin/san-pham">Quay lại danh sách sản phẩm</a></p>

<form action="<%= request.getContextPath() %>/admin/chi-tiet-san-pham" method="post">
    <div class="form-row">
        <label>Sản phẩm:</label>
        <select name="idSanPham" required>
            <% if (listSp != null) for (SanPham item : listSp) {
                boolean selected = sp != null && sp.getId().equals(item.getId());
            %>
            <option value="<%= item.getId() %>" <%= selected ? "selected" : "" %>><%= item.getTenSanPham() %></option>
            <% } %>
        </select>
    </div>
    <div class="form-row">
        <label>Màu sắc:</label>
        <select name="idMauSac" required>
            <% if (listMau != null) for (MauSac m : listMau) { %>
            <option value="<%= m.getId() %>"><%= m.getTenMau() %></option>
            <% } %>
        </select>
    </div>
    <div class="form-row">
        <label>Kích thước:</label>
        <select name="idKichThuoc" required>
            <% if (listSize != null) for (KichThuoc k : listSize) { %>
            <option value="<%= k.getId() %>"><%= k.getTenKichThuoc() %></option>
            <% } %>
        </select>
    </div>
    <div class="form-row">
        <label>Số lượng tồn:</label>
        <input type="number" name="soLuong" min="0" required value="10">
    </div>
    <div class="form-row">
        <label>Giá bán:</label>
        <input type="number" step="0.01" name="giaBan" min="1" required>
    </div>
    <div class="form-row">
        <label>Giá nhập:</label>
        <input type="number" step="0.01" name="giaNhap" min="0" value="0">
    </div>
    <button type="submit">Thêm biến thể</button>
</form>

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
    <% if (listCt != null) for (SanPhamChiTiet ct : listCt) { %>
    <tr>
        <td><%= ct.getId() %></td>
        <td><%= ct.getSanPham() != null ? ct.getSanPham().getTenSanPham() : "" %></td>
        <td><%= ct.getMauSac() != null ? ct.getMauSac().getTenMau() : "" %></td>
        <td><%= ct.getKichThuoc() != null ? ct.getKichThuoc().getTenKichThuoc() : "" %></td>
        <td><%= ct.getSoLuong() %></td>
        <td><%= ct.getGiaBan() %></td>
        <td><a href="<%= request.getContextPath() %>/admin/chi-tiet-san-pham?action=delete&id=<%= ct.getId() %>" onclick="return confirm('Xóa biến thể này?')">Xóa</a></td>
    </tr>
    <% } %>
    </tbody>
</table>
</body>
</html>