package com.example.duanma.service;

import com.example.duanma.entity.KichThuoc;
import com.example.duanma.repositoty.KichThuocRepository;

import java.util.List;

public class KichThuocService {
    private final KichThuocRepository kichThuocRepository = new KichThuocRepository();

    public List<KichThuoc> getAll() {
        return kichThuocRepository.findAll();
    }

    public KichThuoc getById(Integer id) {
        if (id == null || id <= 0) return null;
        return kichThuocRepository.findById(id);
    }

    public boolean saveOrUpdate(KichThuoc kichThuoc) {
        if (kichThuoc == null || kichThuoc.getTenKichThuoc() == null || kichThuoc.getTenKichThuoc().trim().isEmpty()) {
            return false;
        }
        kichThuoc.setTenKichThuoc(kichThuoc.getTenKichThuoc().trim());
        if (kichThuoc.getMaKichThuoc() != null) {
            kichThuoc.setMaKichThuoc(kichThuoc.getMaKichThuoc().trim().toUpperCase());
        }
        if (kichThuoc.getId() == null) {
            return kichThuocRepository.add(kichThuoc);
        }
        return kichThuocRepository.update(kichThuoc);
    }

    public boolean delete(Integer id) {
        if (id == null || id <= 0) return false;
        return kichThuocRepository.delete(id);
    }
}
