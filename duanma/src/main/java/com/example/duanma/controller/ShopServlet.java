package com.example.duanma.controller;

import com.example.duanma.service.SanPhamChiTietService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/shop")
public class ShopServlet extends HttpServlet {
    private final SanPhamChiTietService spctService = new SanPhamChiTietService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        req.setAttribute("listBienThe", spctService.getAll());
        req.getRequestDispatcher("/views/shop/shop.jsp").forward(req, resp);
    }
}
