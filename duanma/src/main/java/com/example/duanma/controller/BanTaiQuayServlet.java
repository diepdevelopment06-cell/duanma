package com.example.duanma.controller;


import com.example.duanma.entity.HoaDon;
import com.example.duanma.entity.NguoiDung;
import com.example.duanma.entity.SanPhamChiTiet;
import com.example.duanma.service.GioHangItem;
import com.example.duanma.service.HoaDonService;
import com.example.duanma.service.NguoiDungService;
import com.example.duanma.service.SanPhamChiTietService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/ban-tai-quay")
public class BanTaiQuayServlet extends HttpServlet {
    private final SanPhamChiTietService spctService = new SanPhamChiTietService();
    private final NguoiDungService nguoiDungService = new NguoiDungService();
    private final HoaDonService hoaDonService = new HoaDonService();

    @SuppressWarnings("unchecked")
    private List<GioHangItem> getPosCart(HttpSession session) {
        List<GioHangItem> cart = (List<GioHangItem>) session.getAttribute("posCart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("posCart", cart);
        }
        return cart;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String keyword = req.getParameter("keyword");
        List<SanPhamChiTiet> allBienThe = spctService.getAll();
        List<SanPhamChiTiet> filtered = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            String kw = keyword.trim().toLowerCase();
            for (SanPhamChiTiet ct : allBienThe) {
                String tenSp = (ct.getSanPham() != null && ct.getSanPham().getTenSanPham() != null)
                        ? ct.getSanPham().getTenSanPham().toLowerCase() : "";
                String mau = (ct.getMauSac() != null && ct.getMauSac().getTenMau() != null)
                        ? ct.getMauSac().getTenMau().toLowerCase() : "";
                String size = (ct.getKichThuoc() != null && ct.getKichThuoc().getTenKichThuoc() != null)
                        ? ct.getKichThuoc().getTenKichThuoc().toLowerCase() : "";
                if (tenSp.contains(kw) || mau.contains(kw) || size.contains(kw)) {
                    filtered.add(ct);
                }
            }
        } else {
            filtered = allBienThe;
        }

        List<GioHangItem> cart = getPosCart(req.getSession());
        req.setAttribute("keyword", keyword != null ? keyword : "");
        req.setAttribute("listBienThe", filtered);
        req.setAttribute("listKhachHang", nguoiDungService.getAll());
        req.setAttribute("posCart", cart);
        req.setAttribute("tongTien", hoaDonService.tinhTongTienGioHang(cart));
        req.getRequestDispatcher("/views/admin/ban-tai-quay.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession();
        List<GioHangItem> cart = getPosCart(session);
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            Integer idSpct = Integer.parseInt(req.getParameter("idSpct"));
            Integer soLuong = Integer.parseInt(req.getParameter("soLuong"));
            SanPhamChiTiet spct = spctService.getById(idSpct);
            if (spct != null && soLuong > 0 && spct.getSoLuong() >= soLuong) {
                boolean found = false;
                for (GioHangItem item : cart) {
                    if (item.getSanPhamChiTiet().getId().equals(idSpct)) {
                        int newQty = item.getSoLuong() + soLuong;
                        if (newQty <= spct.getSoLuong()) {
                            item.setSoLuong(newQty);
                        }
                        found = true;
                        break;
                    }
                }
                if (!found) {
                    cart.add(new GioHangItem(spct, soLuong));
                }
            }
            resp.sendRedirect(req.getContextPath() + "/admin/ban-tai-quay");
            return;
        }

        if ("updateQty".equals(action)) {
            Integer idSpct = Integer.parseInt(req.getParameter("idSpct"));
            Integer soLuong = Integer.parseInt(req.getParameter("soLuong"));
            for (GioHangItem item : cart) {
                if (item.getSanPhamChiTiet().getId().equals(idSpct)) {
                    if (soLuong <= 0) {
                        cart.remove(item);
                    } else if (item.getSanPhamChiTiet().getSoLuong() >= soLuong) {
                        item.setSoLuong(soLuong);
                    }
                    break;
                }
            }
            resp.sendRedirect(req.getContextPath() + "/admin/ban-tai-quay");
            return;
        }

        if ("remove".equals(action)) {
            Integer idSpct = Integer.parseInt(req.getParameter("idSpct"));
            cart.removeIf(item -> item.getSanPhamChiTiet().getId().equals(idSpct));
            resp.sendRedirect(req.getContextPath() + "/admin/ban-tai-quay");
            return;
        }

        if ("clear".equals(action)) {
            cart.clear();
            resp.sendRedirect(req.getContextPath() + "/admin/ban-tai-quay");
            return;
        }

        if ("checkout".equals(action)) {
            String idKhStr = req.getParameter("idKhachHang");
            NguoiDung khachHang = (idKhStr != null && !idKhStr.trim().isEmpty())
                    ? nguoiDungService.getById(Integer.parseInt(idKhStr)) : null;

            String sdt = req.getParameter("soDienThoaiNhan");
            String diaChi = req.getParameter("diaChiGiao");
            String pttt = req.getParameter("phuongThucThanhToan");
            String ghiChu = req.getParameter("ghiChu");

            String tenPttt = "CHUYEN_KHOAN".equals(pttt) ? "Chuyển khoản" : "Tiền mặt";

            if ((sdt == null || sdt.trim().isEmpty()) && khachHang != null && khachHang.getSoDienThoai() != null) {
                sdt = khachHang.getSoDienThoai();
            }
            if (diaChi == null || diaChi.trim().isEmpty()) {
                diaChi = (khachHang != null && khachHang.getDiaChi() != null && !khachHang.getDiaChi().trim().isEmpty())
                        ? khachHang.getDiaChi() : "Nhận trực tiếp tại quầy";
            }

            String ghiChuDayDu = "Tại quầy | TT: " + tenPttt
                    + (ghiChu != null && !ghiChu.trim().isEmpty() ? " | " + ghiChu.trim() : "");

            HoaDon hd = hoaDonService.datHang(khachHang, cart, diaChi, sdt, ghiChuDayDu);

            if (hd != null) {
                cart.clear();
                session.setAttribute("posSuccess", "Tạo hóa đơn thành công! Mã HĐ: " + hd.getMaHoaDon() + " (" + tenPttt + ")");
            } else {
                session.setAttribute("posError", "Tạo hóa đơn thất bại. Kiểm tra tồn kho, giỏ hàng hoặc SĐT nhận.");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/ban-tai-quay");
        }
    }
}