package com.example.duanma.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "ThuongHieu")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class ThuongHieu {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "ma_thuong_hieu", length = 50, unique = true, nullable = false)
    private String maThuongHieu;

    @Column(name = "ten_thuong_hieu", length = 100, nullable = false)
    private String tenThuongHieu;

    @Column(name = "trang_thai")
    private Integer trangThai = 1;

    @OneToMany(mappedBy = "thuongHieu")
    private List<SanPham> danhSachSanPham;

}
