package com.example.duanma.controller;

import com.example.duanma.entity.NguoiDung;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String path = req.getRequestURI().substring(req.getContextPath().length());

        // 1. Cho phép trang login, logout và tài nguyên tĩnh
        boolean isPublic = path.equals("/login")
                || path.equals("/logout")
                || path.startsWith("/views/auth/login.jsp")
                || path.equals("/login.jsp")
                || path.startsWith("/assets/")
                || path.startsWith("/css/")
                || path.startsWith("/images/");

        if (isPublic) {
            chain.doFilter(request, response);
            return;
        }

        // 2. Bắt buộc đăng nhập
        HttpSession session = req.getSession(false);
        NguoiDung user = (session != null) ? (NguoiDung) session.getAttribute("currentUser") : null;
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // 3. Phân quyền cho khu vực /admin
        if (path.startsWith("/admin")) {
            String role = (user.getVaiTro() != null && user.getVaiTro().getMaVaiTro() != null)
                    ? user.getVaiTro().getMaVaiTro().trim().toUpperCase()
                    : "";

            boolean isAdmin = "ADMIN".equals(role);
            boolean isStaffAllowed = "STAFF".equals(role)
                    && (path.startsWith("/admin/ban-tai-quay") || path.startsWith("/admin/hoa-don"));

            if (!isAdmin && !isStaffAllowed) {
                resp.sendRedirect(req.getContextPath() + "/shop");
                return;
            }
        }

        chain.doFilter(request, response);
    }
}