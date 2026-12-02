package com.example.duanma.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "ChatLieu")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ChatLieu {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "ma_chat_lieu", length = 50, unique = true, nullable = false)
    private String maChatLieu;

    @Column(name = "ten_chat_lieu", length = 100, nullable = false)
    private String tenChatLieu;

    @Column(name = "trang_thai")
    private Integer trangThai = 1;

    @OneToMany(mappedBy = "chatLieu")
    private List<SanPham> danhSachSanPham;
}
