package com.example.duanma.service;

import com.example.duanma.entity.HoaDon;
import com.example.duanma.entity.HoaDonChiTiet;
import com.example.duanma.entity.NguoiDung;
import com.example.duanma.entity.SanPhamChiTiet;
import com.example.duanma.repositoty.HoaDonChiTietRepository;
import com.example.duanma.repositoty.HoaDonRepository;
import com.example.duanma.repositoty.SanPhamChiTietRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public class HoaDonService {
    private final HoaDonRepository hoaDonRepository = new HoaDonRepository();
    private final HoaDonChiTietRepository hdctRepository = new HoaDonChiTietRepository();
    private final SanPhamChiTietRepository spctRepository = new SanPhamChiTietRepository();

    public List<HoaDon> getAll() {
        return hoaDonRepository.findAll();
    }

    public HoaDon getById(Integer id) {
        if (id == null || id <= 0) return null;
        return hoaDonRepository.findById(id);
    }

    public List<HoaDonChiTiet> getChiTietByHoaDonId(Integer idHoaDon) {
        if (idHoaDon == null || idHoaDon <= 0) return java.util.Collections.emptyList();
        return hdctRepository.findByHoaDonId(idHoaDon);
    }

    public BigDecimal tinhTongTienGioHang(List<GioHangItem> gioHang) {
        if (gioHang == null || gioHang.isEmpty()) return BigDecimal.ZERO;
        BigDecimal tong = BigDecimal.ZERO;
        for (GioHangItem item : gioHang) {
            tong = tong.add(item.getThanhTien());
        }
        return tong;
    }

    /**
     * Tạo hóa đơn từ giỏ hàng, lưu hóa đơn chi tiết và trừ tồn kho sản phẩm chi tiết
     */
    public HoaDon datHang(NguoiDung khachHang,
                          List<GioHangItem> gioHang,
                          String diaChiGiao,
                          String soDienThoaiNhan,
                          String ghiChu) {
        if (gioHang == null || gioHang.isEmpty()
                || diaChiGiao == null || diaChiGiao.trim().isEmpty()
                || soDienThoaiNhan == null || soDienThoaiNhan.trim().isEmpty()) {
            return null;
        }

        // 1. Kiểm tra tồn kho của toàn bộ sản phẩm trong giỏ trước khi tạo hóa đơn
        for (GioHangItem item : gioHang) {
            if (item.getSanPhamChiTiet() == null || item.getSanPhamChiTiet().getId() == null || item.getSoLuong() <= 0) {
                return null;
            }
            SanPhamChiTiet spctDb = spctRepository.findById(item.getSanPhamChiTiet().getId());
            if (spctDb == null || spctDb.getSoLuong() < item.getSoLuong()) {
                return null; // Hết hàng hoặc không đủ số lượng tồn
            }
        }

        // 2. Tạo và lưu HoaDon
        HoaDon hoaDon = new HoaDon();
        hoaDon.setMaHoaDon("HD" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        hoaDon.setNguoiDung(khachHang);
        hoaDon.setNgayTao(LocalDateTime.now());
        hoaDon.setTongTien(tinhTongTienGioHang(gioHang));
        hoaDon.setTrangThai(0); // 0: Chờ xác nhận
        hoaDon.setDiaChiGiao(diaChiGiao.trim());
        hoaDon.setSoDienThoaiNhan(soDienThoaiNhan.trim());
        hoaDon.setGhiChu(ghiChu != null ? ghiChu.trim() : "");

        boolean savedHd = hoaDonRepository.add(hoaDon);
        if (!savedHd) return null;

        // 3. Lưu từng HoaDonChiTiet và trừ tồn kho SanPhamChiTiet
        for (GioHangItem item : gioHang) {
            SanPhamChiTiet spctDb = spctRepository.findById(item.getSanPhamChiTiet().getId());

            HoaDonChiTiet hdct = new HoaDonChiTiet();
            hdct.setHoaDon(hoaDon);
            hdct.setSanPhamChiTiet(spctDb);
            hdct.setSoLuong(item.getSoLuong());
            hdct.setDonGia(spctDb.getGiaBan());
            hdctRepository.add(hdct);

            spctDb.setSoLuong(spctDb.getSoLuong() - item.getSoLuong());
            spctRepository.update(spctDb);
        }

        return hoaDon;
    }

    /**
     * Cập nhật trạng thái hóa đơn:
     * 0: Chờ xác nhận | 1: Đang giao | 2: Hoàn thành | 3: Đã hủy
     * Nếu chuyển sang 3 (Đã hủy) từ trạng thái chưa hủy, cộng lại tồn kho.
     */
    public boolean capNhatTrangThai(Integer idHoaDon, Integer trangThaiMoi) {
        if (idHoaDon == null || trangThaiMoi == null || trangThaiMoi < 0 || trangThaiMoi > 3) {
            return false;
        }
        HoaDon hoaDon = hoaDonRepository.findById(idHoaDon);
        if (hoaDon == null) return false;

        Integer trangThaiCu = hoaDon.getTrangThai();
        if (trangThaiCu != null && trangThaiCu != 3 && trangThaiMoi == 3) {
            List<HoaDonChiTiet> chiTietList = hdctRepository.findByHoaDonId(idHoaDon);
            for (HoaDonChiTiet hdct : chiTietList) {
                SanPhamChiTiet spctDb = spctRepository.findById(hdct.getSanPhamChiTiet().getId());
                if (spctDb != null) {
                    spctDb.setSoLuong(spctDb.getSoLuong() + hdct.getSoLuong());
                    spctRepository.update(spctDb);
                }
            }
        }

        hoaDon.setTrangThai(trangThaiMoi);
        return hoaDonRepository.update(hoaDon);
    }
}
