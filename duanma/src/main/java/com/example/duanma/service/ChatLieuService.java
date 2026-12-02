package com.example.duanma.service;

import com.example.duanma.entity.ChatLieu;
import com.example.duanma.repositoty.ChatLieuRepository;

import java.util.List;

public class ChatLieuService {
    private final ChatLieuRepository chatLieuRepository = new ChatLieuRepository();

    public List<ChatLieu> getAll() {
        return chatLieuRepository.findAll();
    }

    public ChatLieu getById(Integer id) {
        if (id == null || id <= 0) return null;
        return chatLieuRepository.findById(id);
    }

    public boolean saveOrUpdate(ChatLieu chatLieu) {
        if (chatLieu == null || chatLieu.getTenChatLieu() == null || chatLieu.getTenChatLieu().trim().isEmpty()) {
            return false;
        }
        chatLieu.setTenChatLieu(chatLieu.getTenChatLieu().trim());
        if (chatLieu.getMaChatLieu() != null) {
            chatLieu.setMaChatLieu(chatLieu.getMaChatLieu().trim().toUpperCase());
        }
        if (chatLieu.getTrangThai() == null) {
            chatLieu.setTrangThai(1);
        }
        if (chatLieu.getId() == null) {
            return chatLieuRepository.add(chatLieu);
        }
        return chatLieuRepository.update(chatLieu);
    }

    public boolean delete(Integer id) {
        if (id == null || id <= 0) return false;
        return chatLieuRepository.delete(id);
    }
}
