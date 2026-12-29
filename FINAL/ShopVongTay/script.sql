USE master;
GO

IF DB_ID(N'ShopVongTay') IS NOT NULL
BEGIN
    ALTER DATABASE ShopVongTay SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ShopVongTay;
END
GO

CREATE DATABASE ShopVongTay;
GO

USE ShopVongTay;
GO

CREATE TABLE NguoiDung (
    MaND INT IDENTITY(1,1) PRIMARY KEY,
    TenDangNhap NVARCHAR(50) NOT NULL UNIQUE,
    MatKhau NVARCHAR(100) NOT NULL,
    HoTen NVARCHAR(100) NOT NULL,
    Quyen NVARCHAR(20) NOT NULL DEFAULT N'User'
        CONSTRAINT CK_NguoiDung_Quyen CHECK (Quyen IN (N'Admin', N'User'))
);

CREATE TABLE LoaiVong (
    MaLoai INT IDENTITY(1,1) PRIMARY KEY,
    TenLoai NVARCHAR(100) NOT NULL
);

CREATE TABLE SanPham (
    MaSP INT IDENTITY(1,1) PRIMARY KEY,
    MaLoai INT NOT NULL FOREIGN KEY REFERENCES LoaiVong(MaLoai),
    TenSP NVARCHAR(150) NOT NULL,
    MoTa NVARCHAR(500) NULL,
    Gia DECIMAL(18,0) NOT NULL CONSTRAINT CK_SanPham_Gia CHECK (Gia > 0),
    SoLuong INT NOT NULL DEFAULT 0 CONSTRAINT CK_SanPham_SoLuong CHECK (SoLuong >= 0),
    HinhAnh NVARCHAR(255) NULL
);

CREATE TABLE DonHang (
    MaDH INT IDENTITY(1,1) PRIMARY KEY,
    MaND INT NULL FOREIGN KEY REFERENCES NguoiDung(MaND),
    TenKhach NVARCHAR(100) NOT NULL,
    SoDienThoai NVARCHAR(20) NOT NULL,
    DiaChi NVARCHAR(255) NOT NULL,
    NgayDat DATETIME NOT NULL DEFAULT GETDATE(),
    PhiShip DECIMAL(18,0) NOT NULL DEFAULT 0 CONSTRAINT CK_DonHang_PhiShip CHECK (PhiShip >= 0),
    TrangThai NVARCHAR(30) NOT NULL DEFAULT N'Chờ xác nhận'
        CONSTRAINT CK_DonHang_TrangThai CHECK (TrangThai IN (N'Chờ xác nhận', N'Đang giao', N'Hoàn thành', N'Đã hủy')),
    TongTien DECIMAL(18,0) NOT NULL CONSTRAINT CK_DonHang_TongTien CHECK (TongTien >= 0)
);

CREATE TABLE ChiTietDonHang (
    MaCT INT IDENTITY(1,1) PRIMARY KEY,
    MaDH INT NOT NULL FOREIGN KEY REFERENCES DonHang(MaDH),
    MaSP INT NOT NULL FOREIGN KEY REFERENCES SanPham(MaSP),
    SoLuong INT NOT NULL CONSTRAINT CK_CTDH_SoLuong CHECK (SoLuong > 0),
    DonGia DECIMAL(18,0) NOT NULL CONSTRAINT CK_CTDH_DonGia CHECK (DonGia > 0)
);
GO

INSERT INTO NguoiDung (TenDangNhap, MatKhau, HoTen, Quyen) VALUES
(N'admin', N'123', N'Quản trị viên', N'Admin'),
(N'user', N'123', N'Nguyễn Minh Anh', N'User');

INSERT INTO LoaiVong (TenLoai) VALUES
(N'Vòng tay đá phong thủy'),
(N'Vòng tay hạt gỗ'),
(N'Vòng tay handmade charm'),
(N'Vòng tay bạc');

INSERT INTO SanPham (MaLoai, TenSP, MoTa, Gia, SoLuong, HinhAnh) VALUES
(1, N'Vòng tay thạch anh trắng', N'Đá tự nhiên 8mm, dây co giãn bền đẹp.', 150000, 20, N'thach-anh-trang.jpg'),
(1, N'Vòng tay mắt hổ vàng', N'Tông nâu vàng cổ điển, phù hợp nam và nữ.', 180000, 15, N'mat-ho-vang.jpg'),
(2, N'Vòng tay trầm hương tốc', N'Mùi thơm nhẹ, hạt 10mm mộc mạc.', 220000, 10, N'tram-huong.jpg'),
(3, N'Vòng tay charm hoa cúc', N'Dây tết thủ công kèm charm hợp kim.', 95000, 30, N'charm-hoa-cuc.jpg'),
(4, N'Lắc tay bạc tối giản', N'Bạc 925 trơn, dễ phối đồ hằng ngày.', 320000, 12, N'lac-bac.jpg'),
(3, N'Vòng tay mắt xích vàng đính đá', N'Dây xích vàng mảnh kết hợp một viên đá trắng tròn sáng, khóa càng cua chắc chắn.', 280000, 15, N'a1.jpg'),
(4, N'Lắc tay bạc dây đôi đá xanh biển', N'Thiết kế dây bạc đôi thanh lịch nổi bật với mặt đá xanh biển tròn ở trung tâm.', 360000, 12, N'b1.jpg'),
(4, N'Lắc tay bạc mặt sao đá xanh sapphire', N'Dây bạc mảnh phối mặt ngôi sao tám cánh đính đá xanh sapphire và đá trắng.', 390000, 10, N'c1.jpg'),
(1, N'Vòng kiềng hở bạc đá xanh lục bảo', N'Kiềng hở bạc bóng tối giản, hai đầu đính đá xanh lục bảo sang trọng.', 450000, 8, N'd1.jpg'),
(3, N'Vòng tay mắt xích vàng hồng đá hồng', N'Dây xích vàng hồng thanh lịch điểm nhấn đá tròn hồng nhẹ nhàng, khóa càng cua.', 290000, 14, N'e1.jpg'),
(4, N'Lắc tay dây đôi hoa đá xanh sapphire', N'Thiết kế dây đôi mạ vàng sang trọng kết hợp mặt hoa 6 cánh đính đá xanh sapphire.', 350000, 10, N'f1.jpg'),
(4, N'Lắc tay dây đôi hoa đá đỏ ruby', N'Thiết kế dây đôi mạ vàng nổi bật với mặt hoa 6 cánh đính đá đỏ ruby quyến rũ.', 360000, 12, N'g1.jpg'),
(1, N'Lắc tay dây đôi hoa đá xanh lục bảo', N'Dây đôi vàng hồng mảnh dịu dàng, mặt hoa 6 cánh đính đá xanh lục bảo tươi sáng.', 370000, 9, N'h1.jpg'),
(4, N'Lắc tay bạc dây đôi hoa đá trắng', N'Dây bạc đôi tinh xảo phối mặt hoa 6 cánh đính đá trắng lấp lánh.', 340000, 15, N'i1.jpg'),
(3, N'Vòng tay dây rút đen đính đá hồng', N'Dây dù đen tết rút điều chỉnh linh hoạt, viền mặt vàng ôm đá tròn hồng nổi bật.', 180000, 25, N'j1.jpg'),
(4, N'Lắc tay bạc trái tim hai tông đính đá', N'Mặt trái tim cách điệu phối trắng và vàng hồng đính đá lấp lánh, dây bạc đôi.', 420000, 11, N'k1.jpg'),
(4, N'Lắc tay bạc mặt tròn halo đính đá', N'Mặt tròn halo đính đá trắng bao quanh viên chủ lớn sáng rực trên dây bạc đôi.', 480000, 8, N'l1.jpg'),
(3, N'Vòng tay dây đen bản rộng mặt bạc chạm', N'Dây đen bản rộng cá tính kết hợp mặt bạc họa tiết lưới đính đá trắng hiện đại.', 310000, 13, N'm1.jpg'),
(3, N'Vòng tay da nhiều lớp charm trái tim', N'Dây da đen 3 lớp phối thanh khắc tên mạ vàng và charm trái tim đính đá.', 330000, 16, N'n1.jpg'),
(1, N'Vòng kiềng vàng đính đá tim và đá vàng', N'Vòng kiềng bản dẹt mạ vàng phối xen kẽ đá trắng hình tim và đá tròn vàng sang trọng.', 520000, 7, N'o1.jpg'),
(3, N'Vòng kiềng vàng họa tiết hoa chạm rỗng', N'Vòng kiềng vàng chạm khắc hoa văn rỗng tinh xảo, khóa cài bên hông chắc chắn.', 460000, 10, N'q1.jpg'),
(1, N'Vòng tay ngọc trai phối charm trái tim', N'Chuỗi hạt ngọc trai trắng xen bi vàng nhỏ kèm charm trái tim mạ vàng dịu dàng.', 380000, 18, N's1.jpg'),
(1, N'Vòng kiềng vàng hồng đá tim và đá đen', N'Vòng kiềng bản dẹt vàng hồng kết hợp đá trắng hình tim và đá tròn đen huyền bí.', 540000, 6, N't1.jpg'),
(3, N'Vòng tay da quấn đôi charm mắt đính đá', N'Dây da đen quấn 2 vòng hiện đại kèm charm mắt mạ vàng đính đá cá tính.', 270000, 20, N'y1.jpg'),
(4, N'Lắc tay bạc tennis ngôi sao đá hồng', N'Dây mắt xích hình ngôi sao bạc xen kẽ ngôi sao đính đá hồng ngọt ngào.', 490000, 9, N'z1.jpg');
GO

-- Dữ liệu mẫu đơn hàng (tất cả đơn mẫu >= 500.000đ nên PhiShip = 0; 2 đơn gắn với tài khoản 'user' MaND = 2)
INSERT INTO DonHang (MaND, TenKhach, SoDienThoai, DiaChi, NgayDat, PhiShip, TrangThai, TongTien) VALUES
(2,    N'Nguyễn Minh Anh', N'0901234561', N'Cao Lãnh, Đồng Tháp',      '2026-07-12', 0, N'Hoàn thành',   510000),
(NULL, N'Trần Hoàng Nam',  N'0912345672', N'Sa Đéc, Đồng Tháp',        '2026-07-26', 0, N'Hoàn thành',   620000),
(NULL, N'Lê Thị Bảo Ngọc', N'0987654323', N'Quận 1, TP.HCM',           '2026-08-09', 0, N'Hoàn thành',   640000),
(NULL, N'Phạm Quốc Huy',   N'0934567894', N'Ninh Kiều, Cần Thơ',       '2026-08-22', 0, N'Hoàn thành',   840000),
(NULL, N'Võ Ngọc Hân',     N'0978123455', N'Thủ Dầu Một, Bình Dương',  '2026-09-14', 0, N'Hoàn thành',   1240000),
(NULL, N'Đặng Tuấn Kiệt',  N'0908765436', N'Biên Hòa, Đồng Nai',       '2026-10-05', 0, N'Hoàn thành',   830000),
(NULL, N'Huỳnh Thảo Vy',   N'0965432187', N'Cao Lãnh, Đồng Tháp',      '2026-10-21', 0, N'Hoàn thành',   1270000),
(NULL, N'Bùi Thanh Phong', N'0945678918', N'Long Xuyên, An Giang',     '2026-11-11', 0, N'Hoàn thành',   870000),
(2,    N'Nguyễn Minh Anh', N'0901234561', N'Cao Lãnh, Đồng Tháp',      '2026-12-03', 0, N'Đang giao',    1290000),
(NULL, N'Lý Gia Bảo',      N'0919876540', N'Quận 3, TP.HCM',           '2026-12-18', 0, N'Chờ xác nhận', 1350000);

INSERT INTO ChiTietDonHang (MaDH, MaSP, SoLuong, DonGia)
SELECT dh.MaDH, sp.MaSP, v.SoLuong, sp.Gia
FROM (VALUES
    (1,  N'lac-bac.jpg',       1),
    (1,  N'charm-hoa-cuc.jpg', 2),
    (2,  N'tram-huong.jpg',    2),
    (2,  N'mat-ho-vang.jpg',   1),
    (3,  N'a1.jpg',            1),
    (3,  N'b1.jpg',            1),
    (4,  N'd1.jpg',            1),
    (4,  N'c1.jpg',            1),
    (5,  N'l1.jpg',            1),
    (5,  N's1.jpg',            2),
    (6,  N'o1.jpg',            1),
    (6,  N'm1.jpg',            1),
    (7,  N'z1.jpg',            1),
    (7,  N'k1.jpg',            1),
    (7,  N'j1.jpg',            2),
    (8,  N't1.jpg',            1),
    (8,  N'n1.jpg',            1),
    (9,  N'e1.jpg',            2),
    (9,  N'f1.jpg',            1),
    (9,  N'g1.jpg',            1),
    (10, N'l1.jpg',            1),
    (10, N'z1.jpg',            1),
    (10, N's1.jpg',            1)
) AS v(MaDH, HinhAnh, SoLuong)
JOIN DonHang dh ON dh.MaDH = v.MaDH
JOIN SanPham sp ON sp.HinhAnh = v.HinhAnh;
GO
