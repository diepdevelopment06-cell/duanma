package com.example.duanma.service;

import com.example.duanma.entity.ThuongHieu;
import com.example.duanma.repositoty.ThuongHieuRepository;

import java.util.List;

public class ThuongHieuService {
    private final ThuongHieuRepository thuongHieuRepository = new ThuongHieuRepository();

    public List<ThuongHieu> getAll() {
        return thuongHieuRepository.findAll();
    }

    public ThuongHieu getById(Integer id) {
        if (id == null || id <= 0) return null;
        return thuongHieuRepository.findById(id);
    }

    public boolean saveOrUpdate(ThuongHieu thuongHieu) {
        if (thuongHieu == null || thuongHieu.getTenThuongHieu() == null || thuongHieu.getTenThuongHieu().trim().isEmpty()) {
            return false;
        }
        thuongHieu.setTenThuongHieu(thuongHieu.getTenThuongHieu().trim());
        if (thuongHieu.getMaThuongHieu() != null) {
            thuongHieu.setMaThuongHieu(thuongHieu.getMaThuongHieu().trim().toUpperCase());
        }
        if (thuongHieu.getTrangThai() == null) {
            thuongHieu.setTrangThai(1);
        }
        if (thuongHieu.getId() == null) {
            return thuongHieuRepository.add(thuongHieu);
        }
        return thuongHieuRepository.update(thuongHieu);
    }

    public boolean delete(Integer id) {
        if (id == null || id <= 0) return false;
        return thuongHieuRepository.delete(id);
    }
}
