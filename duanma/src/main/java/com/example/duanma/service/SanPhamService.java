package com.example.duanma.service;

import com.example.duanma.entity.SanPham;
import com.example.duanma.repositoty.SanPhamRepository;

import java.util.Collections;
import java.util.List;

public class SanPhamService {
    private final SanPhamRepository sanPhamRepository = new SanPhamRepository();

    public List<SanPham> getAll() {
        return sanPhamRepository.findAll();
    }

    public SanPham getById(Integer id) {
        if (id == null || id <= 0) return null;
        return sanPhamRepository.findById(id);
    }

    public List<SanPham> searchByName(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return sanPhamRepository.findAll();
        }
        return sanPhamRepository.searchByName(keyword.trim());
    }

    public boolean saveOrUpdate(SanPham sanPham) {
        if (sanPham == null
                || sanPham.getTenSanPham() == null || sanPham.getTenSanPham().trim().isEmpty()
                || sanPham.getDanhMuc() == null
                || sanPham.getThuongHieu() == null
                || sanPham.getChatLieu() == null) {
            return false;
        }
        sanPham.setTenSanPham(sanPham.getTenSanPham().trim());
        if (sanPham.getMaSanPham() != null) {
            sanPham.setMaSanPham(sanPham.getMaSanPham().trim().toUpperCase());
        }
        if (sanPham.getTrangThai() == null) {
            sanPham.setTrangThai(1);
        }
        if (sanPham.getId() == null) {
            return sanPhamRepository.add(sanPham);
        }
        return sanPhamRepository.update(sanPham);
    }

    public boolean delete(Integer id) {
        if (id == null || id <= 0) return false;
        return sanPhamRepository.delete(id);
    }
}
