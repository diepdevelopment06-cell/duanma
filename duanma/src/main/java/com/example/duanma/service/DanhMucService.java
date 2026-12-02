package com.example.duanma.service;

import com.example.duanma.entity.DanhMuc;
import com.example.duanma.repositoty.DanhMucRepository;

import java.util.List;

public class DanhMucService {
    private final DanhMucRepository danhMucRepository = new DanhMucRepository();

    public List<DanhMuc> getAll() {
        return danhMucRepository.findAll();
    }

    public DanhMuc getById(Integer id) {
        if (id == null || id <= 0) return null;
        return danhMucRepository.findById(id);
    }

    public boolean saveOrUpdate(DanhMuc danhMuc) {
        if (danhMuc == null || danhMuc.getTenDanhMuc() == null || danhMuc.getTenDanhMuc().trim().isEmpty()) {
            return false;
        }
        danhMuc.setTenDanhMuc(danhMuc.getTenDanhMuc().trim());
        if (danhMuc.getMaDanhMuc() != null) {
            danhMuc.setMaDanhMuc(danhMuc.getMaDanhMuc().trim().toUpperCase());
        }
        if (danhMuc.getTrangThai() == null) {
            danhMuc.setTrangThai(1);
        }
        if (danhMuc.getId() == null) {
            return danhMucRepository.add(danhMuc);
        }
        return danhMucRepository.update(danhMuc);
    }

    public boolean delete(Integer id) {
        if (id == null || id <= 0) return false;
        return danhMucRepository.delete(id);
    }
}
