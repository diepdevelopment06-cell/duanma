package com.example.duanma.controller;

import com.example.duanma.entity.KichThuoc;
import com.example.duanma.entity.MauSac;
import com.example.duanma.entity.SanPham;
import com.example.duanma.entity.SanPhamChiTiet;
import com.example.duanma.service.KichThuocService;
import com.example.duanma.service.MauSacService;
import com.example.duanma.service.SanPhamChiTietService;
import com.example.duanma.service.SanPhamService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/admin/chi-tiet-san-pham")
public class SanPhamChiTietServlet extends HttpServlet {
    private final SanPhamChiTietService spctService = new SanPhamChiTietService();
    private final SanPhamService sanPhamService = new SanPhamService();
    private final MauSacService mauSacService = new MauSacService();
    private final KichThuocService kichThuocService = new KichThuocService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String idSpParam = req.getParameter("idSanPham");
        String action = req.getParameter("action");
        String idParam = req.getParameter("id");

        Integer idSp = (idSpParam != null && !idSpParam.trim().isEmpty()) ? Integer.parseInt(idSpParam.trim()) : null;

        if ("delete".equals(action) && idParam != null) {
            SanPhamChiTiet target = spctService.getById(Integer.parseInt(idParam));
            if (target != null && target.getSanPham() != null) {
                idSp = target.getSanPham().getId();
            }
            spctService.delete(Integer.parseInt(idParam));
            resp.sendRedirect(req.getContextPath() + "/admin/chi-tiet-san-pham" + (idSp != null ? "?idSanPham=" + idSp : ""));
            return;
        }

        if (idSp != null) {
            req.setAttribute("sanPham", sanPhamService.getById(idSp));
            req.setAttribute("listChiTiet", spctService.getBySanPhamId(idSp));
        } else {
            req.setAttribute("listChiTiet", spctService.getAll());
        }

        req.setAttribute("listSanPham", sanPhamService.getAll());
        req.setAttribute("listMauSac", mauSacService.getAll());
        req.setAttribute("listKichThuoc", kichThuocService.getAll());
        req.getRequestDispatcher("/views/admin/san-pham-chi-tiet.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        Integer idSanPham = Integer.parseInt(req.getParameter("idSanPham"));
        Integer idMauSac = Integer.parseInt(req.getParameter("idMauSac"));
        Integer idKichThuoc = Integer.parseInt(req.getParameter("idKichThuoc"));
        Integer soLuong = Integer.parseInt(req.getParameter("soLuong"));
        BigDecimal giaBan = new BigDecimal(req.getParameter("giaBan"));
        String giaNhapStr = req.getParameter("giaNhap");
        BigDecimal giaNhap = (giaNhapStr != null && !giaNhapStr.trim().isEmpty()) ? new BigDecimal(giaNhapStr.trim()) : BigDecimal.ZERO;

        SanPham sp = sanPhamService.getById(idSanPham);
        MauSac ms = mauSacService.getById(idMauSac);
        KichThuoc kt = kichThuocService.getById(idKichThuoc);

        SanPhamChiTiet spct = new SanPhamChiTiet();
        spct.setSanPham(sp);
        spct.setMauSac(ms);
        spct.setKichThuoc(kt);
        spct.setSoLuong(soLuong);
        spct.setGiaBan(giaBan);
        spct.setGiaNhap(giaNhap);
        spct.setTrangThai(1);

        spctService.saveOrUpdate(spct);
        resp.sendRedirect(req.getContextPath() + "/admin/chi-tiet-san-pham?idSanPham=" + idSanPham);
    }
}
