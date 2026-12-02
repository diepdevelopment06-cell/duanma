package com.example.duanma.controller;

import com.example.duanma.entity.DanhMuc;
import com.example.duanma.service.DanhMucService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/danh-muc")
public class DanhMucServlet extends HttpServlet {
    private final DanhMucService danhMucService = new DanhMucService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        String idParam = req.getParameter("id");

        if ("edit".equals(action) && idParam != null) {
            Integer id = Integer.parseInt(idParam);
            req.setAttribute("itemEdit", danhMucService.getById(id));
        } else if ("delete".equals(action) && idParam != null) {
            Integer id = Integer.parseInt(idParam);
            danhMucService.delete(id);
            resp.sendRedirect(req.getContextPath() + "/admin/danh-muc");
            return;
        }

        req.setAttribute("listDanhMuc", danhMucService.getAll());
        req.getRequestDispatcher("/views/admin/danh-muc.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String idStr = req.getParameter("id");
        String ma = req.getParameter("maDanhMuc");
        String ten = req.getParameter("tenDanhMuc");
        String trangThaiStr = req.getParameter("trangThai");

        DanhMuc dm = new DanhMuc();
        if (idStr != null && !idStr.trim().isEmpty()) {
            dm.setId(Integer.parseInt(idStr));
        }
        dm.setMaDanhMuc(ma);
        dm.setTenDanhMuc(ten);
        dm.setTrangThai(trangThaiStr != null ? Integer.parseInt(trangThaiStr) : 1);

        boolean ok = danhMucService.saveOrUpdate(dm);
        if (!ok) {
            req.setAttribute("error", "Lưu danh mục thất bại. Kiểm tra lại mã và tên danh mục.");
            req.setAttribute("itemEdit", dm);
            req.setAttribute("listDanhMuc", danhMucService.getAll());
            req.getRequestDispatcher("/views/admin/danh-muc.jsp").forward(req, resp);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/admin/danh-muc");
    }
}
