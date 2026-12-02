package com.example.duanma.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "MauSac")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MauSac {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "ma_mau", length = 50, unique = true, nullable = false)
    private String maMau;

    @Column(name = "ten_mau", length = 50, nullable = false)
    private String tenMau;

    @OneToMany(mappedBy = "mauSac")
    private List<SanPhamChiTiet> danhSachChiTiet;
}
