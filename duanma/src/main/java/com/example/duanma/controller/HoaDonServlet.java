package com.example.duanma.controller;

import com.example.duanma.service.HoaDonService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/hoa-don")
public class HoaDonServlet extends HttpServlet {
    private final HoaDonService hoaDonService = new HoaDonService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String idXem = req.getParameter("idChiTiet");
        if (idXem != null && !idXem.trim().isEmpty()) {
            Integer idHd = Integer.parseInt(idXem.trim());
            req.setAttribute("hoaDonChon", hoaDonService.getById(idHd));
            req.setAttribute("listChiTietHd", hoaDonService.getChiTietByHoaDonId(idHd));
        }

        req.setAttribute("listHoaDon", hoaDonService.getAll());
        req.getRequestDispatcher("/views/admin/hoa-don.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        Integer idHoaDon = Integer.parseInt(req.getParameter("idHoaDon"));
        Integer trangThai = Integer.parseInt(req.getParameter("trangThai"));

        hoaDonService.capNhatTrangThai(idHoaDon, trangThai);
        resp.sendRedirect(req.getContextPath() + "/admin/hoa-don");
    }
}
