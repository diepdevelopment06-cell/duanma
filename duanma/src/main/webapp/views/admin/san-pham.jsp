<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.example.duanma.entity.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Sản phẩm mũ</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 100%; margin-top: 16px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        .form-row { margin-bottom: 10px; }
        .error { color: red; }
    </style>
</head>
<body>
<h2>Quản lý Sản phẩm mũ</h2>
<p>
    <a href="<%= request.getContextPath() %>/admin/danh-muc">Danh mục</a> |
    <a href="<%= request.getContextPath() %>/admin/hoa-don">Hóa đơn</a> |
    <a href="<%= request.getContextPath() %>/shop">Trang bán hàng</a>
</p>

<%
    String error = (String) request.getAttribute("error");
    SanPham spEdit = (SanPham) request.getAttribute("spEdit");
    List<SanPham> listSp = (List<SanPham>) request.getAttribute("listSanPham");
    List<DanhMuc> listDm = (List<DanhMuc>) request.getAttribute("listDanhMuc");
    List<ThuongHieu> listTh = (List<ThuongHieu>) request.getAttribute("listThuongHieu");
    List<ChatLieu> listCl = (List<ChatLieu>) request.getAttribute("listChatLieu");
%>

<% if (error != null) { %>
<div class="error"><%= error %></div>
<% } %>

<form action="<%= request.getContextPath() %>/admin/san-pham" method="post">
    <input type="hidden" name="id" value="<%= spEdit != null && spEdit.getId() != null ? spEdit.getId() : "" %>">
    <div class="form-row">
        <label>Mã SP:</label>
        <input type="text" name="maSanPham" required value="<%= spEdit != null && spEdit.getMaSanPham() != null ? spEdit.getMaSanPham() : "" %>">
    </div>
    <div class="form-row">
        <label>Tên mũ:</label>
        <input type="text" name="tenSanPham" required value="<%= spEdit != null && spEdit.getTenSanPham() != null ? spEdit.getTenSanPham() : "" %>">
    </div>
    <div class="form-row">
        <label>Danh mục:</label>
        <select name="idDanhMuc" required>
            <% if (listDm != null) for (DanhMuc dm : listDm) {
                boolean selected = spEdit != null && spEdit.getDanhMuc() != null && spEdit.getDanhMuc().getId().equals(dm.getId());
            %>
            <option value="<%= dm.getId() %>" <%= selected ? "selected" : "" %>><%= dm.getTenDanhMuc() %></option>
            <% } %>
        </select>
    </div>
    <div class="form-row">
        <label>Thương hiệu:</label>
        <select name="idThuongHieu" required>
            <% if (listTh != null) for (ThuongHieu th : listTh) {
                boolean selected = spEdit != null && spEdit.getThuongHieu() != null && spEdit.getThuongHieu().getId().equals(th.getId());
            %>
            <option value="<%= th.getId() %>" <%= selected ? "selected" : "" %>><%= th.getTenThuongHieu() %></option>
            <% } %>
        </select>
    </div>
    <div class="form-row">
        <label>Chất liệu:</label>
        <select name="idChatLieu" required>
            <% if (listCl != null) for (ChatLieu cl : listCl) {
                boolean selected = spEdit != null && spEdit.getChatLieu() != null && spEdit.getChatLieu().getId().equals(cl.getId());
            %>
            <option value="<%= cl.getId() %>" <%= selected ? "selected" : "" %>><%= cl.getTenChatLieu() %></option>
            <% } %>
        </select>
    </div>
    <div class="form-row">
        <label>Link/tên ảnh:</label>
        <input type="text" name="anhSanPham" value="<%= spEdit != null && spEdit.getAnhSanPham() != null ? spEdit.getAnhSanPham() : "" %>">
    </div>
    <div class="form-row">
        <label>Mô tả:</label>
        <textarea name="moTa" rows="2" cols="40"><%= spEdit != null && spEdit.getMoTa() != null ? spEdit.getMoTa() : "" %></textarea>
    </div>
    <div class="form-row">
        <label>Trạng thái:</label>
        <select name="trangThai">
            <option value="1" <%= (spEdit == null || spEdit.getTrangThai() == null || spEdit.getTrangThai() == 1) ? "selected" : "" %>>Đang bán</option>
            <option value="0" <%= (spEdit != null && spEdit.getTrangThai() != null && spEdit.getTrangThai() == 0) ? "selected" : "" %>>Ẩn</option>
        </select>
    </div>
    <button type="submit"><%= spEdit != null && spEdit.getId() != null ? "Cập nhật" : "Thêm sản phẩm" %></button>
</form>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Mã</th>
        <th>Tên sản phẩm</th>
        <th>Danh mục</th>
        <th>Thương hiệu</th>
        <th>Chất liệu</th>
        <th>Biến thể</th>
        <th>Thao tác</th>
    </tr>
    </thead>
    <tbody>
    <% if (listSp != null) for (SanPham sp : listSp) { %>
    <tr>
        <td><%= sp.getId() %></td>
        <td><%= sp.getMaSanPham() %></td>
        <td><%= sp.getTenSanPham() %></td>
        <td><%= sp.getDanhMuc() != null ? sp.getDanhMuc().getTenDanhMuc() : "" %></td>
        <td><%= sp.getThuongHieu() != null ? sp.getThuongHieu().getTenThuongHieu() : "" %></td>
        <td><%= sp.getChatLieu() != null ? sp.getChatLieu().getTenChatLieu() : "" %></td>
        <td><a href="<%= request.getContextPath() %>/admin/chi-tiet-san-pham?idSanPham=<%= sp.getId() %>">Màu / Size / Giá</a></td>
        <td>
            <a href="<%= request.getContextPath() %>/admin/san-pham?action=edit&id=<%= sp.getId() %>">Sửa</a> |
            <a href="<%= request.getContextPath() %>/admin/san-pham?action=delete&id=<%= sp.getId() %>" onclick="return confirm('Xóa sản phẩm này?')">Xóa</a>
        </td>
    </tr>
    <% } %>
    </tbody>
</table>
</body>
</html>