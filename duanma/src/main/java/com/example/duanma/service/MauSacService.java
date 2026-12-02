package com.example.duanma.service;

import com.example.duanma.entity.MauSac;
import com.example.duanma.repositoty.MauSacRepository;

import java.util.List;

public class MauSacService {
    private final MauSacRepository mauSacRepository = new MauSacRepository();

    public List<MauSac> getAll() {
        return mauSacRepository.findAll();
    }

    public MauSac getById(Integer id) {
        if (id == null || id <= 0) return null;
        return mauSacRepository.findById(id);
    }

    public boolean saveOrUpdate(MauSac mauSac) {
        if (mauSac == null || mauSac.getTenMau() == null || mauSac.getTenMau().trim().isEmpty()) {
            return false;
        }
        mauSac.setTenMau(mauSac.getTenMau().trim());
        if (mauSac.getMaMau() != null) {
            mauSac.setMaMau(mauSac.getMaMau().trim().toUpperCase());
        }
        if (mauSac.getId() == null) {
            return mauSacRepository.add(mauSac);
        }
        return mauSacRepository.update(mauSac);
    }

    public boolean delete(Integer id) {
        if (id == null || id <= 0) return false;
        return mauSacRepository.delete(id);
    }
}
