<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.example.duanma.entity.DanhMuc" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Danh mục mũ</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 100%; margin-top: 16px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        .error { color: red; margin: 8px 0; }
        .form-row { margin-bottom: 10px; }
    </style>
</head>
<body>
<h2>Quản lý Danh mục mũ</h2>
<p>
    <a href="<%= request.getContextPath() %>/admin/san-pham">Sản phẩm</a> |
    <a href="<%= request.getContextPath() %>/admin/hoa-don">Hóa đơn</a> |
    <a href="<%= request.getContextPath() %>/shop">Trang bán hàng</a>
</p>

<%
    String error = (String) request.getAttribute("error");
    DanhMuc itemEdit = (DanhMuc) request.getAttribute("itemEdit");
    List<DanhMuc> list = (List<DanhMuc>) request.getAttribute("listDanhMuc");
%>

<% if (error != null) { %>
<div class="error"><%= error %></div>
<% } %>

<form action="<%= request.getContextPath() %>/admin/danh-muc" method="post">
    <input type="hidden" name="id" value="<%= itemEdit != null && itemEdit.getId() != null ? itemEdit.getId() : "" %>">
    <div class="form-row">
        <label>Mã danh mục:</label>
        <input type="text" name="maDanhMuc" required value="<%= itemEdit != null && itemEdit.getMaDanhMuc() != null ? itemEdit.getMaDanhMuc() : "" %>">
    </div>
    <div class="form-row">
        <label>Tên danh mục:</label>
        <input type="text" name="tenDanhMuc" required value="<%= itemEdit != null && itemEdit.getTenDanhMuc() != null ? itemEdit.getTenDanhMuc() : "" %>">
    </div>
    <div class="form-row">
        <label>Trạng thái:</label>
        <select name="trangThai">
            <option value="1" <%= (itemEdit == null || itemEdit.getTrangThai() == null || itemEdit.getTrangThai() == 1) ? "selected" : "" %>>Hoạt động</option>
            <option value="0" <%= (itemEdit != null && itemEdit.getTrangThai() != null && itemEdit.getTrangThai() == 0) ? "selected" : "" %>>Ngừng hoạt động</option>
        </select>
    </div>
    <button type="submit"><%= itemEdit != null && itemEdit.getId() != null ? "Cập nhật" : "Thêm mới" %></button>
    <% if (itemEdit != null && itemEdit.getId() != null) { %>
    <a href="<%= request.getContextPath() %>/admin/danh-muc">Hủy sửa</a>
    <% } %>
</form>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Mã</th>
        <th>Tên danh mục</th>
        <th>Trạng thái</th>
        <th>Thao tác</th>
    </tr>
    </thead>
    <tbody>
    <% if (list != null) {
        for (DanhMuc dm : list) { %>
    <tr>
        <td><%= dm.getId() %></td>
        <td><%= dm.getMaDanhMuc() %></td>
        <td><%= dm.getTenDanhMuc() %></td>
        <td><%= dm.getTrangThai() != null && dm.getTrangThai() == 1 ? "Hoạt động" : "Ngừng" %></td>
        <td>
            <a href="<%= request.getContextPath() %>/admin/danh-muc?action=edit&id=<%= dm.getId() %>">Sửa</a> |
            <a href="<%= request.getContextPath() %>/admin/danh-muc?action=delete&id=<%= dm.getId() %>" onclick="return confirm('Xóa danh mục này?')">Xóa</a>
        </td>
    </tr>
    <%  }
    } %>
    </tbody>
</table>
</body>
</html>