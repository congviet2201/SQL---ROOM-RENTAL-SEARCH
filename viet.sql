-- DỰ ÁN: HỆ THỐNG HỖ TRỢ TÌM TRỌ TẠI ĐÀ NẴNG

-- 1️ TẠO CƠ SỞ DỮ LIỆU
-- DROP DATABASE IF EXISTS QuanLyPhongTro;
CREATE DATABASE QuanLyPhongTro;
USE QuanLyPhongTro;

-- 2️ TẠO BẢNG CƠ BẢN
CREATE TABLE tblChuTro (
    MaChuTro INT PRIMARY KEY AUTO_INCREMENT,
    TenChuTro VARCHAR(100) NOT NULL,
    DienThoai VARCHAR(15),
    Email VARCHAR(100) UNIQUE NOT NULL,
    MatKhau VARCHAR(255) NOT NULL,
    DiaChiLienHe VARCHAR(255)
);

CREATE TABLE tblNguoiDung (
    MaNguoiDung INT PRIMARY KEY AUTO_INCREMENT,
    TenNguoiDung VARCHAR(100) NOT NULL,
    DienThoai VARCHAR(15),
    Email VARCHAR(100) UNIQUE NOT NULL,
    MatKhau VARCHAR(255) NOT NULL
);

CREATE TABLE tblDiaDiem (
    MaDiaDiem INT PRIMARY KEY AUTO_INCREMENT,
    TenDiaDiem VARCHAR(100) UNIQUE NOT NULL,
    ThanhPho VARCHAR(50) NOT NULL
);

CREATE TABLE tblLoaiPhong (
    MaLoaiPhong INT PRIMARY KEY AUTO_INCREMENT,
    TenLoaiPhong VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE tblTienIch (
    MaTienIch INT PRIMARY KEY AUTO_INCREMENT,
    TenTienIch VARCHAR(100) UNIQUE NOT NULL
);

-- 3️ BẢNG LIÊN KẾT
CREATE TABLE tblPhongTro (
    MaPhong INT PRIMARY KEY AUTO_INCREMENT,
    MaChuTro INT NOT NULL,
    MaDiaDiem INT NOT NULL,
    MaLoaiPhong INT NOT NULL,
    TieuDe VARCHAR(255) NOT NULL,
    MoTa TEXT,
    GiaThue DECIMAL(10, 2) NOT NULL,
    DienTich DECIMAL(5, 2),
    SoLuongPhong INT DEFAULT 1,
    TinhTrang ENUM('Còn trống', 'Đã thuê') DEFAULT 'Còn trống',
    NgayDang DATE NOT NULL,

    FOREIGN KEY (MaChuTro) REFERENCES tblChuTro(MaChuTro),
    FOREIGN KEY (MaDiaDiem) REFERENCES tblDiaDiem(MaDiaDiem),
    FOREIGN KEY (MaLoaiPhong) REFERENCES tblLoaiPhong(MaLoaiPhong),
    CHECK (GiaThue > 0 AND DienTich > 0)
);

CREATE TABLE tblPhong_TienIch (
    MaPhong INT NOT NULL,
    MaTienIch INT NOT NULL,
    PRIMARY KEY (MaPhong, MaTienIch),
    FOREIGN KEY (MaPhong) REFERENCES tblPhongTro(MaPhong) ON DELETE CASCADE,
    FOREIGN KEY (MaTienIch) REFERENCES tblTienIch(MaTienIch) ON DELETE CASCADE
);

CREATE TABLE tblHopDong (
    MaHopDong INT PRIMARY KEY AUTO_INCREMENT,
    MaNguoiDung INT NOT NULL,
    MaPhong INT NOT NULL,
    NgayBatDau DATE NOT NULL,
    NgayKetThuc DATE,
    TrangThai ENUM('Đang thuê', 'Đã hết hạn', 'Đã hủy') DEFAULT 'Đang thuê',
    GiaThueThucTe DECIMAL(10, 2),
    GhiChu TEXT,
    
    FOREIGN KEY (MaNguoiDung) REFERENCES tblNguoiDung(MaNguoiDung),
    FOREIGN KEY (MaPhong) REFERENCES tblPhongTro(MaPhong)
);

-- 4️ DỮ LIỆU MẪU

INSERT INTO tblChuTro (TenChuTro, DienThoai, Email, MatKhau, DiaChiLienHe) VALUES
('Nguyễn Văn A', '0905123456', 'a@gmail.com', '123456', 'Hải Châu, Đà Nẵng'),
('Trần Thị B', '0905678910', 'b@gmail.com', '123456', 'Thanh Khê, Đà Nẵng'),
('Lê Văn C', '0905345678', 'c@gmail.com', 'abc123', 'Sơn Trà, Đà Nẵng'),
('Phạm Thị D', '0905789456', 'd@gmail.com', 'xyz789', 'Ngũ Hành Sơn, Đà Nẵng'),
('Ngô Đức E', '0905566778', 'e@gmail.com', 'pass123', 'Liên Chiểu, Đà Nẵng');

INSERT INTO tblNguoiDung (TenNguoiDung, DienThoai, Email, MatKhau) VALUES
('Phạm Minh C', '0905111222', 'user1@gmail.com', 'abc123'),
('Lê Thị D', '0905333444', 'user2@gmail.com', '123abc'),
('Nguyễn Văn F', '0905445566', 'user3@gmail.com', '111aaa'),
('Trần Thị G', '0905222333', 'user4@gmail.com', 'xyz456'),
('Đỗ Hữu H', '0905999888', 'user5@gmail.com', '555zzz');

INSERT INTO tblDiaDiem (TenDiaDiem, ThanhPho) VALUES
('Hải Châu', 'Đà Nẵng'),
('Thanh Khê', 'Đà Nẵng'),
('Sơn Trà', 'Đà Nẵng'),
('Ngũ Hành Sơn', 'Đà Nẵng'),
('Liên Chiểu', 'Đà Nẵng');

INSERT INTO tblLoaiPhong (TenLoaiPhong) VALUES
('Phòng trọ thường'),
('Phòng cao cấp'),
('Chung cư mini'),
('Nhà nguyên căn'),
('Homestay');

INSERT INTO tblTienIch (TenTienIch) VALUES
('Wifi'),
('Máy lạnh'),
('Máy giặt'),
('Bãi đỗ xe'),
('Nước nóng'),
('Tủ lạnh'),
('Giường'),
('Camera an ninh');

INSERT INTO tblPhongTro (MaChuTro, MaDiaDiem, MaLoaiPhong, TieuDe, MoTa, GiaThue, DienTich, SoLuongPhong, TinhTrang, NgayDang) VALUES
(1, 1, 1, 'Phòng trọ gần cầu Rồng', 'Phòng sạch, có wifi, wc riêng', 2500000, 20.5, 2, 'Còn trống', '2025-10-10'),
(2, 2, 3, 'Chung cư mini trung tâm', 'Có thang máy, máy lạnh', 4000000, 35, 1, 'Còn trống', '2025-10-09'),
(3, 3, 2, 'Phòng cao cấp gần biển', 'Full nội thất, gần cầu Thuận Phước', 6000000, 30, 1, 'Đã thuê', '2025-09-30'),
(4, 4, 4, 'Nhà nguyên căn 2 tầng', 'Phù hợp gia đình, có sân để xe', 8000000, 60, 1, 'Còn trống', '2025-10-01'),
(5, 5, 5, 'Homestay sinh viên giá rẻ', 'Phòng 4 người, bao điện nước', 1800000, 25, 3, 'Còn trống', '2025-10-05');

INSERT INTO tblPhong_TienIch (MaPhong, MaTienIch) VALUES
(1, 1), (1, 5), (1, 7),
(2, 1), (2, 2), (2, 4),
(3, 1), (3, 2), (3, 3), (3, 8),
(4, 1), (4, 4), (4, 5), (4, 6),
(5, 1), (5, 5), (5, 7);

INSERT INTO tblHopDong (MaNguoiDung, MaPhong, NgayBatDau, NgayKetThuc, TrangThai, GiaThueThucTe, GhiChu) VALUES
(1, 3, '2025-09-01', '2026-09-01', 'Đang thuê', 6000000, 'Thuê 1 năm'),
(2, 2, '2025-10-05', NULL, 'Đang thuê', 4000000, 'Thuê ngắn hạn'),
(3, 1, '2025-10-06', NULL, 'Đang thuê', 2500000, 'Sinh viên thuê 6 tháng'),
(4, 4, '2025-09-15', NULL, 'Đã hết hạn', 8000000, 'Hợp đồng cũ'),
(5, 5, '2025-10-07', NULL, 'Đang thuê', 1800000, 'Homestay bạn trẻ');

-- 5️ VIEW
CREATE VIEW vThongTinPhong AS
SELECT 
    p.MaPhong,
    p.TieuDe,
    p.GiaThue,
    p.DienTich,
    p.TinhTrang,
    c.TenChuTro,
    d.TenDiaDiem,
    l.TenLoaiPhong
FROM tblPhongTro p
JOIN tblChuTro c ON p.MaChuTro = c.MaChuTro
JOIN tblDiaDiem d ON p.MaDiaDiem = d.MaDiaDiem
JOIN tblLoaiPhong l ON p.MaLoaiPhong = l.MaLoaiPhong;

CREATE VIEW vHopDongChiTiet AS
SELECT 
    h.MaHopDong,
    n.TenNguoiDung,
    p.TieuDe AS TenPhong,
    h.NgayBatDau,
    h.NgayKetThuc,
    h.TrangThai,
    h.GiaThueThucTe
FROM tblHopDong h
JOIN tblNguoiDung n ON h.MaNguoiDung = n.MaNguoiDung
JOIN tblPhongTro p ON h.MaPhong = p.MaPhong;


   -- TEST VIEW

SELECT * FROM vThongTinPhong;

SELECT * FROM vHopDongChiTiet;

-- Hoặc lọc dữ liệu:
SELECT * FROM vThongTinChiTiet WHERE TinhTrang = 'Còn trống';

-- 6️ FUNCTION
-- Hàm 1: Tính tổng doanh thu của 1 chủ trọ
DELIMITER //
CREATE FUNCTION fn_TongDoanhThu(MaChu INT)
RETURNS DECIMAL(15,2)
DETERMINISTIC
BEGIN
    DECLARE Tong DECIMAL(15,2);
    SELECT SUM(GiaThueThucTe)
    INTO Tong
    FROM tblHopDong h
    JOIN tblPhongTro p ON h.MaPhong = p.MaPhong
    WHERE p.MaChuTro = MaChu;
    RETURN IFNULL(Tong, 0);
END //
DELIMITER ;
-- Hàm 2: Kiểm tra phòng còn trống hay không
DELIMITER //
CREATE FUNCTION fn_PhongConTrong(MaPhong INT)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    DECLARE TrangThai VARCHAR(20);
    SELECT TinhTrang INTO TrangThai FROM tblPhongTro WHERE MaPhongTro = MaPhong;
    RETURN (TrangThai = 'Còn trống');
END //
DELIMITER ;

-- TEST HÀM 
-- Tính tổng doanh thu của chủ trọ có mã 1
SELECT fn_TongDoanhThu(1) AS TongDoanhThu_Chu1;

-- Kiểm tra thêm vài người khác
SELECT fn_TongDoanhThu(2) AS TongDoanhThu_Chu2;
SELECT fn_TongDoanhThu(3) AS TongDoanhThu_Chu3;

-- Kiểm tra phòng mã 1
SELECT fn_PhongConTrong(1) AS Phong1_ConTrong;

-- Kiểm tra phòng mã 3
SELECT fn_PhongConTrong(3) AS Phong3_ConTrong;


-- 7️ PROCEDURE
-- Thủ tục 1: Tìm phòng theo khoản giá 
DELIMITER //
CREATE PROCEDURE sp_TimPhongTheoGia(
    IN GiaMin DECIMAL(10,2),
    IN GiaMax DECIMAL(10,2)
)
BEGIN
    SELECT p.MaPhong, p.TieuDe, p.GiaThue, d.TenDiaDiem, c.TenChuTro
    FROM tblPhongTro p
    JOIN tblDiaDiem d ON p.MaDiaDiem = d.MaDiaDiem
    JOIN tblChuTro c ON p.MaChuTro = c.MaChuTro
    WHERE p.GiaThue BETWEEN GiaMin AND GiaMax;
END //
DELIMITER ;

-- Thủ tục 2: Tìm phòng theo tiện ích 
DELIMITER //
CREATE PROCEDURE sp_TimPhongTheoTienIch(
    IN TenTienIchTim VARCHAR(100)
)
BEGIN
    SELECT 
        p.MaPhong,
        p.TieuDe,
        p.GiaThue,
        d.TenDiaDiem,
        c.TenChuTro,
        GROUP_CONCAT(t.TenTienIch SEPARATOR ', ') AS DanhSachTienIch
    FROM tblPhongTro p
        JOIN tblChuTro c ON p.MaChuTro = c.MaChuTro
        JOIN tblDiaDiem d ON p.MaDiaDiem = d.MaDiaDiem
        JOIN tblPhong_TienIch pt ON p.MaPhong = pt.MaPhong
        JOIN tblTienIch t ON pt.MaTienIch = t.MaTienIch
    WHERE t.TenTienIch LIKE CONCAT('%', TenTienIchTim, '%')
    GROUP BY p.MaPhong
    ORDER BY p.GiaThue ASC;
END //
DELIMITER ;

 -- TEST THỦ TỤC 
 -- Gọi procedure để tìm phòng có giá từ 2 triệu đến 5 triệu
CALL sp_TimPhongTheoGia(2000000, 5000000);

-- Gọi procedure với giá từ 5 triệu đến 9 triệu
CALL sp_TimPhongTheoGia(5000000, 9000000);


CALL sp_TimPhongTheoTienIch('Wifi');

CALL sp_TimPhongTheoTienIch('Máy lạnh');

CALL sp_TimPhongTheoTienIch('Nhà vệ sinh');

 
-- 8️ INDEX
CREATE INDEX idx_giathue ON tblPhongTro(GiaThue);
CREATE INDEX idx_tendiachi ON tblDiaDiem(TenDiaDiem);
CREATE INDEX idx_emailNguoiDung ON tblNguoiDung(Email);
CREATE INDEX idx_emailChuTro ON tblChuTro(Email);
CREATE INDEX idx_TenLoaiPhong ON tblLoaiPhong(TenLoaiPhong);


	-- TEST INDEX
    -- Kiểm tra các index đã tạo
SHOW INDEXES FROM tblPhongTro;
SHOW INDEXES FROM tblDiaDiem;
SHOW INDEXES FROM tblNguoiDung;
SHOW INDEXES FROM tblChuTro;
SHOW INDEXES FROM tblLoaiPhong;

    
-- 9️TRIGGER
 -- Trigger 1: Khi thêm hợp đồng mới → cập nhật trạng thái phòng
DELIMITER //
CREATE TRIGGER trg_CapNhatTinhTrangPhong
AFTER INSERT ON tblHopDong
FOR EACH ROW
BEGIN
    UPDATE tblPhongTro
    SET TinhTrang = 'Đã thuê'
    WHERE MaPhong = NEW.MaPhong;
END //
DELIMITER ;

-- Trigger 2: Khi xóa hợp đồng → cập nhật lại trạng thái “Còn trống”
DELIMITER //
CREATE TRIGGER trg_CapNhatTinhTrangSauKhiXoa
AFTER DELETE ON tblHopDong
FOR EACH ROW
BEGIN
    UPDATE tblPhongTro
    SET TinhTrang = 'Còn trống'
    WHERE MaPhongTro = OLD.MaPhongTro;
END //
DELIMITER ;

    -- Kiểm tra phòng 5 trước khi thuê
SELECT MaPhong, TinhTrang FROM tblPhongTro WHERE MaPhong = 5;

-- Thêm hợp đồng mới thuê phòng 5
INSERT INTO tblHopDong (MaNguoiDung, MaPhong, NgayBatDau, TrangThai, GiaThueThucTe)
VALUES (1, 5, CURDATE(), 'Đang thuê', 1800000);

-- Kiểm tra lại xem trigger có cập nhật TinhTrang chưa
SELECT MaPhong, TinhTrang FROM tblPhongTro WHERE MaPhong = 5;

-- Xóa hợp đồng thuê phòng 5
DELETE FROM tblHopDong WHERE MaPhong = 5;

-- Kiểm tra lại trạng thái
SELECT MaPhong, TinhTrang FROM tblPhongTro WHERE MaPhong = 5;


