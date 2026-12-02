package com.example.duanma.service;

import com.example.duanma.entity.SanPhamChiTiet;
import com.example.duanma.repositoty.SanPhamChiTietRepository;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.List;

public class SanPhamChiTietService {
    private final SanPhamChiTietRepository spctRepository = new SanPhamChiTietRepository();

    public List<SanPhamChiTiet> getAll() {
        return spctRepository.findAll();
    }

    public SanPhamChiTiet getById(Integer id) {
        if (id == null || id <= 0) return null;
        return spctRepository.findById(id);
    }

    public List<SanPhamChiTiet> getBySanPhamId(Integer idSanPham) {
        if (idSanPham == null || idSanPham <= 0) return Collections.emptyList();
        return spctRepository.findBySanPhamId(idSanPham);
    }

    public boolean saveOrUpdate(SanPhamChiTiet spct) {
        if (spct == null
                || spct.getSanPham() == null
                || spct.getMauSac() == null
                || spct.getKichThuoc() == null
                || spct.getSoLuong() == null || spct.getSoLuong() < 0
                || spct.getGiaBan() == null || spct.getGiaBan().compareTo(BigDecimal.ZERO) <= 0) {
            return false;
        }
        if (spct.getTrangThai() == null) {
            spct.setTrangThai(1);
        }
        if (spct.getId() == null) {
            return spctRepository.add(spct);
        }
        return spctRepository.update(spct);
    }

    public boolean delete(Integer id) {
        if (id == null || id <= 0) return false;
        return spctRepository.delete(id);
    }
}
