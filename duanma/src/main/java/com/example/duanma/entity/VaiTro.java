package com.example.duanma.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "VaiTro")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class VaiTro {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "ma_vai_tro", length = 50, unique = true, nullable = false)
    private String maVaiTro;

    @Column(name = "ten_vai_tro", length = 100, nullable = false)
    private String tenVaiTro;

    @OneToMany(mappedBy = "vaiTro")
    private List<NguoiDung> danhSachNguoiDung;

}
