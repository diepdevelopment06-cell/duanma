package com.example.duanma.controller;

import com.example.duanma.entity.ChatLieu;
import com.example.duanma.entity.DanhMuc;
import com.example.duanma.entity.SanPham;
import com.example.duanma.entity.ThuongHieu;
import com.example.duanma.service.ChatLieuService;
import com.example.duanma.service.DanhMucService;
import com.example.duanma.service.SanPhamService;
import com.example.duanma.service.ThuongHieuService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/san-pham")
public class SanPhamServlet extends HttpServlet {
    private final SanPhamService sanPhamService = new SanPhamService();
    private final DanhMucService danhMucService = new DanhMucService();
    private final ThuongHieuService thuongHieuService = new ThuongHieuService();
    private final ChatLieuService chatLieuService = new ChatLieuService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        String idParam = req.getParameter("id");
        String keyword = req.getParameter("keyword");

        if ("edit".equals(action) && idParam != null) {
            req.setAttribute("spEdit", sanPhamService.getById(Integer.parseInt(idParam)));
        } else if ("delete".equals(action) && idParam != null) {
            sanPhamService.delete(Integer.parseInt(idParam));
            resp.sendRedirect(req.getContextPath() + "/admin/san-pham");
            return;
        }

        req.setAttribute("listSanPham", sanPhamService.searchByName(keyword));
        req.setAttribute("listDanhMuc", danhMucService.getAll());
        req.setAttribute("listThuongHieu", thuongHieuService.getAll());
        req.setAttribute("listChatLieu", chatLieuService.getAll());
        req.getRequestDispatcher("/views/admin/san-pham.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        SanPham sp = new SanPham();
        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.trim().isEmpty()) {
            sp.setId(Integer.parseInt(idStr.trim()));
        }

        sp.setMaSanPham(req.getParameter("maSanPham"));
        sp.setTenSanPham(req.getParameter("tenSanPham"));
        sp.setMoTa(req.getParameter("moTa"));
        sp.setAnhSanPham(req.getParameter("anhSanPham"));
        String tt = req.getParameter("trangThai");
        sp.setTrangThai(tt != null ? Integer.parseInt(tt) : 1);

        DanhMuc dm = danhMucService.getById(Integer.parseInt(req.getParameter("idDanhMuc")));
        ThuongHieu th = thuongHieuService.getById(Integer.parseInt(req.getParameter("idThuongHieu")));
        ChatLieu cl = chatLieuService.getById(Integer.parseInt(req.getParameter("idChatLieu")));
        sp.setDanhMuc(dm);
        sp.setThuongHieu(th);
        sp.setChatLieu(cl);

        if (!sanPhamService.saveOrUpdate(sp)) {
            req.setAttribute("error", "Không lưu được sản phẩm. Kiểm tra các trường bắt buộc.");
            req.setAttribute("spEdit", sp);
            req.setAttribute("listSanPham", sanPhamService.getAll());
            req.setAttribute("listDanhMuc", danhMucService.getAll());
            req.setAttribute("listThuongHieu", thuongHieuService.getAll());
            req.setAttribute("listChatLieu", chatLieuService.getAll());
            req.getRequestDispatcher("/views/admin/san-pham.jsp").forward(req, resp);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/admin/san-pham");
    }
}
