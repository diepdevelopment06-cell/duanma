package com.example.duanma.service;

import com.example.duanma.entity.NguoiDung;
import com.example.duanma.entity.VaiTro;
import com.example.duanma.repositoty.NguoiDungRepository;
import com.example.duanma.repositoty.VaiTroRepository;

import java.util.List;

public class NguoiDungService {
    private final NguoiDungRepository nguoiDungRepository = new NguoiDungRepository();
    private final VaiTroRepository vaiTroRepository = new VaiTroRepository();

    public List<NguoiDung> getAll() {
        return nguoiDungRepository.findAll();
    }

    public NguoiDung getById(Integer id) {
        if (id == null || id <= 0) return null;
        return nguoiDungRepository.findById(id);
    }

    public NguoiDung login(String tenDangNhap, String matKhau) {
        if (tenDangNhap == null || matKhau == null || tenDangNhap.trim().isEmpty() || matKhau.isEmpty()) {
            return null;
        }
        NguoiDung user = nguoiDungRepository.findByTenDangNhap(tenDangNhap.trim());
        if (user == null) return null;
        // Kiểm tra tài khoản còn hoạt động (trangThai == 1) và khớp mật khẩu
        if (user.getTrangThai() != null && user.getTrangThai() == 1 && matKhau.equals(user.getMatKhau())) {
            return user;
        }
        return null;
    }

    public boolean registerCustomer(NguoiDung nguoiDung) {
        if (nguoiDung == null
                || nguoiDung.getTenDangNhap() == null || nguoiDung.getTenDangNhap().trim().isEmpty()
                || nguoiDung.getMatKhau() == null || nguoiDung.getMatKhau().trim().isEmpty()
                || nguoiDung.getHoTen() == null || nguoiDung.getHoTen().trim().isEmpty()) {
            return false;
        }
        String username = nguoiDung.getTenDangNhap().trim();
        if (nguoiDungRepository.findByTenDangNhap(username) != null) {
            return false; // Trùng tên đăng nhập
        }
        nguoiDung.setTenDangNhap(username);
        nguoiDung.setHoTen(nguoiDung.getHoTen().trim());
        nguoiDung.setTrangThai(1);

        // Gán mặc định vai trò khách hàng nếu chưa truyền vai trò
        if (nguoiDung.getVaiTro() == null || nguoiDung.getVaiTro().getId() == null) {
            List<VaiTro> roles = vaiTroRepository.findAll();
            for (VaiTro role : roles) {
                if ("KHACH_HANG".equalsIgnoreCase(role.getMaVaiTro())
                        || "CUSTOMER".equalsIgnoreCase(role.getMaVaiTro())
                        || role.getTenVaiTro().toLowerCase().contains("khách")) {
                    nguoiDung.setVaiTro(role);
                    break;
                }
            }
        }
        return nguoiDungRepository.add(nguoiDung);
    }

    public boolean saveOrUpdate(NguoiDung nguoiDung) {
        if (nguoiDung == null || nguoiDung.getTenDangNhap() == null || nguoiDung.getTenDangNhap().trim().isEmpty()) {
            return false;
        }
        if (nguoiDung.getTrangThai() == null) {
            nguoiDung.setTrangThai(1);
        }
        if (nguoiDung.getId() == null) {
            return nguoiDungRepository.add(nguoiDung);
        }
        return nguoiDungRepository.update(nguoiDung);
    }

    public boolean delete(Integer id) {
        if (id == null || id <= 0) return false;
        return nguoiDungRepository.delete(id);
    }
}
