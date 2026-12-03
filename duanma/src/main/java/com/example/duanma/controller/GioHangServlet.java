package com.example.duanma.controller;


import com.example.duanma.entity.HoaDon;
import com.example.duanma.entity.NguoiDung;
import com.example.duanma.entity.SanPhamChiTiet;
import com.example.duanma.service.GioHangItem;
import com.example.duanma.service.HoaDonService;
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

@WebServlet("/gio-hang")
public class GioHangServlet extends HttpServlet {
    private final SanPhamChiTietService spctService = new SanPhamChiTietService();
    private final HoaDonService hoaDonService = new HoaDonService();

    @SuppressWarnings("unchecked")
    private List<GioHangItem> getCart(HttpSession session) {
        List<GioHangItem> cart = (List<GioHangItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        List<GioHangItem> cart = getCart(req.getSession());
        req.setAttribute("cart", cart);
        req.setAttribute("tongTien", hoaDonService.tinhTongTienGioHang(cart));
        req.getRequestDispatcher("/views/shop/gio-hang.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession();
        List<GioHangItem> cart = getCart(session);
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            Integer idSpct = Integer.parseInt(req.getParameter("idSpct"));
            Integer soLuong = Integer.parseInt(req.getParameter("soLuong"));
            SanPhamChiTiet spct = spctService.getById(idSpct);

            if (spct != null && soLuong > 0 && spct.getSoLuong() != null && spct.getSoLuong() >= soLuong) {
                boolean found = false;
                for (GioHangItem item : cart) {
                    if (item.getSanPhamChiTiet().getId().equals(idSpct)) {
                        int newQty = item.getSoLuong() + soLuong;
                        item.setSoLuong(Math.min(newQty, spct.getSoLuong()));
                        found = true;
                        break;
                    }
                }
                if (!found) {
                    cart.add(new GioHangItem(spct, soLuong));
                }
                String tenSp = spct.getSanPham() != null ? spct.getSanPham().getTenSanPham() : "Sản phẩm";
                session.setAttribute("msg", "Đã thêm \"" + tenSp + "\" vào giỏ hàng!");
            } else {
                session.setAttribute("msg", "Số lượng không hợp lệ hoặc vượt quá tồn kho!");
            }

            resp.sendRedirect(req.getContextPath() + "/shop");
            return;
        }

        if ("remove".equals(action)) {
            Integer idSpct = Integer.parseInt(req.getParameter("idSpct"));
            cart.removeIf(item -> item.getSanPhamChiTiet().getId().equals(idSpct));
            resp.sendRedirect(req.getContextPath() + "/gio-hang");
            return;
        }

        if ("checkout".equals(action)) {
            String diaChi = req.getParameter("diaChiGiao");
            String sdt = req.getParameter("soDienThoaiNhan");
            String pttt = req.getParameter("phuongThucThanhToan");
            String ghiChuNhap = req.getParameter("ghiChu");

            String tenPttt = "CHUYEN_KHOAN".equals(pttt) ? "Chuyển khoản ngân hàng" : "Tiền mặt";
            String ghiChuDayDu = "Thanh toán: " + tenPttt
                    + (ghiChuNhap != null && !ghiChuNhap.trim().isEmpty() ? " | " + ghiChuNhap.trim() : "");

            NguoiDung user = (NguoiDung) session.getAttribute("currentUser");

            HoaDon hd = hoaDonService.datHang(user, cart, diaChi, sdt, ghiChuDayDu);
            if (hd != null) {
                cart.clear();
                session.setAttribute("msg", "Đặt hàng thành công! Mã HĐ: " + hd.getMaHoaDon() + " (" + tenPttt + ")");
                resp.sendRedirect(req.getContextPath() + "/shop");
                return;
            } else {
                req.setAttribute("error", "Đặt hàng thất bại. Kiểm tra số lượng tồn kho hoặc thông tin nhận hàng.");
                req.setAttribute("cart", cart);
                req.setAttribute("tongTien", hoaDonService.tinhTongTienGioHang(cart));
                req.getRequestDispatcher("/views/shop/gio-hang.jsp").forward(req, resp);
            }
        }
    }
}