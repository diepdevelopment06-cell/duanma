package com.example.duanma.util;

import com.example.duanma.entity.*;
import org.hibernate.SessionFactory;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Configuration;
import org.hibernate.cfg.Environment;
import org.hibernate.service.ServiceRegistry;

import java.util.Properties;

public class HibernateUtil {

    // Khai báo biến FACTORY ở ngoài cùng
    // FACTORY là nhà máy sản xuất ra các "Session" (phiên làm việc) với SQL. Cần 1 nhà máy duy nhất.
    private static final SessionFactory FACTORY;

    // Khối static {} đảm bảo đoạn code kết nối này chỉ chạy đúng 1 lần khi bật server
    // Bọc toàn bộ code thực thi vào khối static
    static {
        Configuration conf = new Configuration();
        Properties properties = new Properties();
        properties.put(Environment.DIALECT, "org.hibernate.dialect.SQLServer2016Dialect");
        properties.put(Environment.DRIVER, "com.microsoft.sqlserver.jdbc.SQLServerDriver");
        // Cần sửa "BTVNBuoi7" cho khớp với lệnh CREATE DATABASE
        properties.put(Environment.URL, "jdbc:sqlserver://localhost:1433;databaseName=QuanLyBanMu;encrypt=true;trustServerCertificate=true");
        properties.put(Environment.USER, "sa"); // Tài khoản SQL Server
        properties.put(Environment.PASS, "123"); // Mật khẩu SQL Server
        properties.put(Environment.SHOW_SQL, "true"); // In câu lệnh SQL ra log để dễ debug

        conf.setProperties(properties);

        // DK dung cac class trong Entity
        // Nộp bản vẽ Entity: Báo cho Hibernate biết có tồn tại bảng GiangVien cần quản lý
        conf.addAnnotatedClass(VaiTro.class);
        conf.addAnnotatedClass(NguoiDung.class);
        conf.addAnnotatedClass(DanhMuc.class);
        conf.addAnnotatedClass(ThuongHieu.class);
        conf.addAnnotatedClass(ChatLieu.class);
        conf.addAnnotatedClass(MauSac.class);
        conf.addAnnotatedClass(KichThuoc.class);
        conf.addAnnotatedClass(SanPham.class);
        conf.addAnnotatedClass(SanPhamChiTiet.class);
        conf.addAnnotatedClass(HoaDon.class);
        conf.addAnnotatedClass(HoaDonChiTiet.class);

        ServiceRegistry registry = new StandardServiceRegistryBuilder()
                .applySettings(conf.getProperties()).build();
        FACTORY = conf.buildSessionFactory(registry);
    }

    // Tạo hàm getter để các file Repository gọi ra dùng
    // Hàm public này để cho các file khác (như Repository) có thể lấy nhà máy FACTORY ra sử dụng
    public static SessionFactory getFACTORY() {
        return FACTORY;
    }
}
