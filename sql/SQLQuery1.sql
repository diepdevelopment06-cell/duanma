-- Tạo cơ sở dữ liệu
CREATE DATABASE QuanLyBanMu;
GO

USE QuanLyBanMu;
GO

-- 1. Bảng Vai Trò (Phân quyền: Quản lý, Nhân viên, Khách hàng)
CREATE TABLE VaiTro (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ma_vai_tro VARCHAR(50) UNIQUE NOT NULL,
    ten_vai_tro NVARCHAR(100) NOT NULL
);
GO

-- 2. Bảng Người Dùng (Quản lý, Nhân viên, Khách hàng)
CREATE TABLE NguoiDung (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ten_dang_nhap VARCHAR(50) UNIQUE NOT NULL,
    mat_khau VARCHAR(255) NOT NULL,
    ho_ten NVARCHAR(100) NOT NULL,
    email VARCHAR(100),
    so_dien_thoai VARCHAR(15),
    dia_chi NVARCHAR(255),
    trang_thai INT DEFAULT 1, -- 1: Hoạt động, 0: Khóa
    id_vai_tro INT FOREIGN KEY REFERENCES VaiTro(id)
);
GO

-- 3. Bảng Danh Mục (Loại mũ: Snapback, Bucket, Baseball Cap, Beanie...)
CREATE TABLE DanhMuc (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ma_danh_muc VARCHAR(50) UNIQUE NOT NULL,
    ten_danh_muc NVARCHAR(100) NOT NULL,
    trang_thai INT DEFAULT 1
);
GO

-- 4. Bảng Thương Hiệu (Nike, Adidas, MLB, Local Brand...)
CREATE TABLE ThuongHieu (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ma_thuong_hieu VARCHAR(50) UNIQUE NOT NULL,
    ten_thuong_hieu NVARCHAR(100) NOT NULL,
    trang_thai INT DEFAULT 1
);
GO

-- 5. Bảng Chất Liệu (Kaki, Cotton, Dạ, Len, Polyester...)
CREATE TABLE ChatLieu (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ma_chat_lieu VARCHAR(50) UNIQUE NOT NULL,
    ten_chat_lieu NVARCHAR(100) NOT NULL,
    trang_thai INT DEFAULT 1
);
GO

-- 6. Bảng Màu Sắc
CREATE TABLE MauSac (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ma_mau VARCHAR(50) UNIQUE NOT NULL,
    ten_mau NVARCHAR(50) NOT NULL
);
GO

-- 7. Bảng Kích Thước (FreeSize, S, M, L...)
CREATE TABLE KichThuoc (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ma_kich_thuoc VARCHAR(50) UNIQUE NOT NULL,
    ten_kich_thuoc NVARCHAR(50) NOT NULL
);
GO

-- 8. Bảng Sản Phẩm (Thông tin chung của mũ)
CREATE TABLE SanPham (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ma_san_pham VARCHAR(50) UNIQUE NOT NULL,
    ten_san_pham NVARCHAR(200) NOT NULL,
    id_danh_muc INT FOREIGN KEY REFERENCES DanhMuc(id),
    id_thuong_hieu INT FOREIGN KEY REFERENCES ThuongHieu(id),
    id_chat_lieu INT FOREIGN KEY REFERENCES ChatLieu(id),
    mo_ta NVARCHAR(MAX),
    anh_san_pham VARCHAR(255),
    trang_thai INT DEFAULT 1
);
GO

-- 9. Bảng Sản Phẩm Chi Tiết (Quản lý theo biến thể: Màu sắc, Kích thước, Giá, Tồn kho)
CREATE TABLE SanPhamChiTiet (
    id INT IDENTITY(1,1) PRIMARY KEY,
    id_san_pham INT FOREIGN KEY REFERENCES SanPham(id),
    id_mau_sac INT FOREIGN KEY REFERENCES MauSac(id),
    id_kich_thuoc INT FOREIGN KEY REFERENCES KichThuoc(id),
    so_luong INT NOT NULL,
    gia_ban DECIMAL(18,2) NOT NULL,
    gia_nhap DECIMAL(18,2),
    trang_thai INT DEFAULT 1
);
GO

-- 10. Bảng Hóa Đơn (Đơn hàng)
CREATE TABLE HoaDon (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ma_hoa_don VARCHAR(50) UNIQUE NOT NULL,
    id_nguoi_dung INT FOREIGN KEY REFERENCES NguoiDung(id), -- Khách hàng mua
    ngay_tao DATETIME DEFAULT GETDATE(),
    tong_tien DECIMAL(18,2) NOT NULL,
    trang_thai INT DEFAULT 0, -- 0: Chờ xác nhận, 1: Đang giao, 2: Hoàn thành, 3: Đã hủy
    dia_chi_giao NVARCHAR(255) NOT NULL,
    so_dien_thoai_nhan VARCHAR(15) NOT NULL,
    ghi_chu NVARCHAR(MAX)
);
GO

-- 11. Bảng Hóa Đơn Chi Tiết
CREATE TABLE HoaDonChiTiet (
    id INT IDENTITY(1,1) PRIMARY KEY,
    id_hoa_don INT FOREIGN KEY REFERENCES HoaDon(id),
    id_san_pham_chi_tiet INT FOREIGN KEY REFERENCES SanPhamChiTiet(id),
    so_luong INT NOT NULL,
    don_gia DECIMAL(18,2) NOT NULL
);
GO