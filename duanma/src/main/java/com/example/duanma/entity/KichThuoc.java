package com.example.duanma.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "KichThuoc")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class KichThuoc {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "ma_kich_thuoc", length = 50, unique = true, nullable = false)
    private String maKichThuoc;

    @Column(name = "ten_kich_thuoc", length = 50, nullable = false)
    private String tenKichThuoc;

    @OneToMany(mappedBy = "kichThuoc")
    private List<SanPhamChiTiet> danhSachChiTiet;

}
