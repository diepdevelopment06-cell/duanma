package com.example.duanma.entity;
import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "HoaDon")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class HoaDon {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "ma_hoa_don", length = 50, unique = true, nullable = false)
    private String maHoaDon;

    @ManyToOne
    @JoinColumn(name = "id_nguoi_dung")
    private NguoiDung nguoiDung;

    @Column(name = "ngay_tao")
    private LocalDateTime ngayTao = LocalDateTime.now();

    @Column(name = "tong_tien", precision = 18, scale = 2, nullable = false)
    private BigDecimal tongTien;

    @Column(name = "trang_thai")
    private Integer trangThai = 0;

    @Column(name = "dia_chi_giao", length = 255, nullable = false)
    private String diaChiGiao;

    @Column(name = "so_dien_thoai_nhan", length = 15, nullable = false)
    private String soDienThoaiNhan;

    @Column(name = "ghi_chu", columnDefinition = "NVARCHAR(MAX)")
    private String ghiChu;

    @OneToMany(mappedBy = "hoaDon")
    private List<HoaDonChiTiet> danhSachChiTiet;

}
