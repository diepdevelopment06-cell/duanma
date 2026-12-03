package com.example.duanma.controller;


import com.example.duanma.entity.HoaDon;
import com.example.duanma.service.HoaDonService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/doanh-thu-ma-giam-gia")
public class DoanhThuMaGiamGiaServlet extends HttpServlet {
    private final HoaDonService hoaDonService = new HoaDonService();

    @SuppressWarnings("unchecked")
    private Map<String, Integer> getVoucherMap(HttpSession session) {
        Map<String, Integer> map = (Map<String, Integer>) session.getAttribute("voucherPercentMap");
        if (map == null) {
            map = new LinkedHashMap<>();
            map.put("CAP10", 10);
            map.put("CAP20", 20);
            map.put("VIP30", 30);
            session.setAttribute("voucherPercentMap", map);
        }
        return map;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession();
        Map<String, Integer> vouchers = getVoucherMap(session);

        List<HoaDon> allHoaDon = hoaDonService.getAll();
        BigDecimal tongDoanhThu = BigDecimal.ZERO;
        int soDonHopLe = 0;

        if (allHoaDon != null) {
            for (HoaDon hd : allHoaDon) {
                int st = hd.getTrangThai() != null ? hd.getTrangThai() : 0;
                if (st != 3 && hd.getTongTien() != null) { // Không tính đơn đã hủy (3)
                    tongDoanhThu = tongDoanhThu.add(hd.getTongTien());
                    soDonHopLe++;
                }
            }
        }

        String maNhap = req.getParameter("maGiamGia");
        Integer phanTramGiam = 0;
        String thongBaoMa = null;

        if (maNhap != null && !maNhap.trim().isEmpty()) {
            String code = maNhap.trim().toUpperCase();
            if (vouchers.containsKey(code)) {
                phanTramGiam = vouchers.get(code);
                thongBaoMa = "Đã áp mã " + code + " (giảm " + phanTramGiam + "%).";
            } else {
                thongBaoMa = "Mã giảm giá \"" + code + "\" không tồn tại.";
            }
        }

        BigDecimal soTienGiam = tongDoanhThu
                .multiply(BigDecimal.valueOf(phanTramGiam))
                .divide(BigDecimal.valueOf(100), 0, RoundingMode.HALF_UP);
        BigDecimal doanhThuSauGiam = tongDoanhThu.subtract(soTienGiam);

        req.setAttribute("tongDoanhThu", tongDoanhThu);
        req.setAttribute("soDonHopLe", soDonHopLe);
        req.setAttribute("maNhap", maNhap != null ? maNhap.trim().toUpperCase() : "");
        req.setAttribute("phanTramGiam", phanTramGiam);
        req.setAttribute("soTienGiam", soTienGiam);
        req.setAttribute("doanhThuSauGiam", doanhThuSauGiam);
        req.setAttribute("thongBaoMa", thongBaoMa);
        req.setAttribute("vouchers", vouchers);
        req.setAttribute("listHoaDon", allHoaDon);

        req.getRequestDispatcher("/views/admin/doanh-thu-ma-giam-gia.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession();
        Map<String, Integer> vouchers = getVoucherMap(session);

        String action = req.getParameter("action");
        if ("addVoucher".equals(action)) {
            String maMoi = req.getParameter("maMoi");
            String giamStr = req.getParameter("phanTramMoi");
            if (maMoi != null && !maMoi.trim().isEmpty() && giamStr != null) {
                int giam = Integer.parseInt(giamStr);
                if (giam >= 1 && giam <= 90) {
                    vouchers.put(maMoi.trim().toUpperCase(), giam);
                    session.setAttribute("voucherMsg", "Đã lưu mã giảm giá " + maMoi.trim().toUpperCase() + " (-" + giam + "%).");
                }
            }
            resp.sendRedirect(req.getContextPath() + "/admin/doanh-thu-ma-giam-gia");
            return;
        }

        String maAp = req.getParameter("maGiamGia");
        resp.sendRedirect(req.getContextPath() + "/admin/doanh-thu-ma-giam-gia?maGiamGia="
                + (maAp != null ? maAp.trim().toUpperCase() : ""));
    }
}
