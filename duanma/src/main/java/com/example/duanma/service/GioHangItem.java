package com.example.duanma.service;

import com.example.duanma.entity.SanPhamChiTiet;
import lombok.*;
import java.math.BigDecimal;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor

public class GioHangItem {
    private SanPhamChiTiet sanPhamChiTiet;
    private Integer soLuong;

    public BigDecimal getThanhTien() {
        if (sanPhamChiTiet == null || sanPhamChiTiet.getGiaBan() == null || soLuong == null) {
            return BigDecimal.ZERO;
        }
        return sanPhamChiTiet.getGiaBan().multiply(BigDecimal.valueOf(soLuong));
    }
}
