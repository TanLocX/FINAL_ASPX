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

CREATE TABLE NguyenLieuThietKe (
    MaNL INT IDENTITY(1,1) PRIMARY KEY,
    MaCode NVARCHAR(40) NOT NULL UNIQUE,
    TenNL NVARCHAR(100) NOT NULL,
    Nhom NVARCHAR(20) NOT NULL
        CONSTRAINT CK_NLTK_Nhom CHECK (Nhom IN (N'DayDeo', N'Charm', N'VongChan')),
    ChuDe NVARCHAR(50) NULL,
    Gia DECIMAL(18,0) NOT NULL CONSTRAINT CK_NLTK_Gia CHECK (Gia >= 0),
    HinhAnh NVARCHAR(255) NOT NULL,
    HinhTrenVong NVARCHAR(255) NULL,
    DangMoBan BIT NOT NULL DEFAULT 1
);
GO

-- 1. Tài khoản mẫu (8 tài khoản: 1 Admin, 7 User)
INSERT INTO NguoiDung (TenDangNhap, MatKhau, HoTen, Quyen) VALUES
(N'admin',    N'123', N'Quản trị viên',   N'Admin'),
(N'user',     N'123', N'Nguyễn Minh Anh', N'User'),
(N'ngocb',    N'123', N'Lê Thị Bảo Ngọc', N'User'),
(N'huypham',  N'123', N'Phạm Quốc Huy',   N'User'),
(N'vyhuynh',  N'123', N'Huỳnh Thảo Vy',   N'User'),
(N'kietdang', N'123', N'Đặng Tuấn Kiệt',  N'User'),
(N'phongbui', N'123', N'Bùi Thanh Phong', N'User'),
(N'duyenngo', N'123', N'Ngô Mỹ Duyên',    N'User');

-- 2. Phân loại vòng tay (4 loại)
INSERT INTO LoaiVong (TenLoai) VALUES
(N'Vòng tay đá phong thủy'),
(N'Lắc tay dây mảnh'),
(N'Vòng tay handmade charm'),
(N'Vòng tay bạc');

-- 3. Sản phẩm mẫu (40 sản phẩm dùng ảnh thật trong hinh_anh/, có 2 mẫu hết hàng SoLuong = 0)
INSERT INTO SanPham (MaLoai, TenSP, MoTa, Gia, SoLuong, HinhAnh) VALUES
(4, N'Lắc tay bạc dây đôi đá vuông', N'Lắc tay bạc 925 thiết kế dây đôi mảnh kết hợp mặt đá trắng vuông lấp lánh.', 150000, 20, N'thach-anh-trang.jpg'),
(2, N'Lắc tay dây mảnh vàng trái tim đôi', N'Dây xích vàng mảnh điểm xuyết hai charm trái tim nhỏ xinh, dễ đeo hằng ngày.', 180000, 15, N'mat-ho-vang.jpg'),
(2, N'Lắc tay bạc cành lá đính đá', N'Thiết kế cành lá mảnh uốn mềm mại đính đá trắng lấp lánh, tôn nét dịu dàng.', 220000, 10, N'tram-huong.jpg'),
(2, N'Lắc tay vàng mảnh hoa 4 cánh đính đá', N'Dây mảnh mạ vàng phối 3 bông hoa nhỏ đính đá trắng tinh xảo, nữ tính.', 95000, 30, N'charm-hoa-cuc.jpg'),
(4, N'Lắc tay bạc tối giản', N'Bạc 925 trơn, dễ phối đồ hằng ngày.', 320000, 12, N'lac-bac.jpg'),
(2, N'Vòng tay mắt xích vàng đính đá', N'Dây xích vàng mảnh kết hợp một viên đá trắng tròn sáng, khóa càng cua chắc chắn.', 280000, 15, N'a1.jpg'),
(4, N'Lắc tay bạc dây đôi đá xanh biển', N'Thiết kế dây bạc đôi thanh lịch nổi bật với mặt đá xanh biển tròn ở trung tâm.', 360000, 12, N'b1.jpg'),
(4, N'Lắc tay bạc mặt sao đá xanh sapphire', N'Dây bạc mảnh phối mặt ngôi sao tám cánh đính đá xanh sapphire và đá trắng.', 390000, 10, N'c1.jpg'),
(1, N'Vòng kiềng hở bạc đá xanh lục bảo', N'Kiềng hở bạc bóng tối giản, hai đầu đính đá xanh lục bảo sang trọng.', 450000, 8, N'd1.jpg'),
(2, N'Vòng tay mắt xích vàng hồng đá hồng', N'Dây xích vàng hồng thanh lịch điểm nhấn đá tròn hồng nhẹ nhàng, khóa càng cua.', 290000, 14, N'e1.jpg'),
(2, N'Lắc tay dây đôi hoa đá xanh sapphire', N'Thiết kế dây đôi mạ vàng sang trọng kết hợp mặt hoa 6 cánh đính đá xanh sapphire.', 350000, 10, N'f1.jpg'),
(2, N'Lắc tay dây đôi hoa đá đỏ ruby', N'Thiết kế dây đôi mạ vàng nổi bật với mặt hoa 6 cánh đính đá đỏ ruby quyến rũ.', 360000, 12, N'g1.jpg'),
(2, N'Lắc tay dây đôi hoa đá xanh lục bảo', N'Dây đôi vàng hồng mảnh dịu dàng, mặt hoa 6 cánh đính đá xanh lục bảo tươi sáng.', 370000, 9, N'h1.jpg'),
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
(4, N'Lắc tay bạc tennis ngôi sao đá hồng', N'Dây mắt xích hình ngôi sao bạc xen kẽ ngôi sao đính đá hồng ngọt ngào.', 490000, 9, N'z1.jpg'),
(2, N'Vòng tay mắt xích vàng bản nhỏ thanh lịch', N'Phiên bản xích mảnh tinh tế, dễ phối cùng đồng hồ hoặc lắc tay khác.', 260000, 19, N'a2.jpg'),
(4, N'Lắc tay bạc xanh ngọc bích dây mảnh', N'Mặt đá xanh biển cắt giác tròn lấp lánh trên nền dây bạc 925 sáng bóng.', 395000, 0, N'b2.jpg'),
(4, N'Lắc tay bạc ngôi sao xanh dương cổ điển', N'Thiết kế ngôi sao may mắn kết hợp dây điều chỉnh độ dài theo cổ tay.', 410000, 14, N'c2.jpg'),
(1, N'Vòng kiềng hở phối ngọc lục bảo mảnh', N'Kiềng hở gọn nhẹ ôm sát cổ tay, tôn nét thanh lịch cho cả nam và nữ.', 470000, 5, N'd2.jpg'),
(2, N'Vòng tay xích vàng hồng mặt đá pastel', N'Tông vàng hồng nhẹ nhàng hợp làm quà tặng sinh nhật hoặc kỷ niệm.', 315000, 16, N'e2.jpg'),
(2, N'Lắc tay dây đôi vàng hoa xanh sapphire', N'Dây xích đôi mạ vàng thanh lịch kết hợp mặt hoa đá xanh sapphire sang trọng.', 245000, 17, N'f2.jpg'),
(2, N'Lắc tay dây đôi vàng hoa đỏ ruby', N'Dây xích đôi mạ vàng sáng bóng phối mặt hoa 6 cánh đính đá đỏ ruby nổi bật.', 265000, 12, N'g2.jpg'),
(2, N'Lắc tay dây đôi vàng hồng hoa xanh lục bảo', N'Thiết kế dây đôi vàng hồng thanh mảnh kết hợp mặt hoa 6 cánh đính đá xanh lục bảo tinh tế.', 295000, 0, N'h2.jpg'),
(4, N'Lắc tay bạc hoa cúc trắng viền kép', N'Mặt hoa sáu cánh đính đá trắng sáng kết hợp dây đôi mảnh chắc chắn.', 355000, 21, N'i2.jpg'),
(3, N'Vòng tay dây tết rút charm hồng dịu', N'Dây dù thủ công bền chắc, dễ nới rộng phù hợp mọi cỡ cổ tay.', 165000, 28, N'j2.jpg'),
(4, N'Lắc tay bạc tim lồng hai sắc trẻ trung', N'Biểu tượng trái tim hai tông màu vàng hồng và bạc trắng sang trọng.', 435000, 13, N'k2.jpg'),
(1, N'Lắc tay bạc đá tròn pha lê trong suốt', N'Viên đá chủ cắt giác sâu bắt sáng nổi bật trên viền halo đính đá nhỏ.', 510000, 6, N'l2.jpg'),
(3, N'Vòng tay dây đen cá tính mặt bạc chữ nhật', N'Kiểu dáng unisex hiện đại, dễ kết hợp trang phục công sở và dạo phố.', 325000, 15, N'm2.jpg'),
(3, N'Vòng tay da đôi khóa vàng đính charm', N'Dây da mềm không gây cấn tay, phối thanh charm mạ vàng tinh tế.', 345000, 11, N'n2.jpg'),
(1, N'Vòng kiềng vàng đính đá vàng chanh nổi bật', N'Phiên bản kiềng cứng bản vừa sắc nét, khóa bật tiện lợi chắc chắn.', 560000, 4, N'o2.jpg'),
(4, N'Vòng kiềng hở vàng hồng đầu lục giác đính đá', N'Kiềng hở thanh mảnh mạ vàng hồng, hai đầu lục giác đính đá trắng tối giản sang trọng.', 430000, 12, N'ab1.jpg'),
(1, N'Vòng tay đá khổng tước mặt cây sự sống', N'Chuỗi đá khổng tước xanh vân tự nhiên kết hợp mặt cây sự sống mạ vàng viền đá.', 460000, 10, N'ac1.jpg'),
(3, N'Vòng tay vàng hồng phối charm trụ đen', N'Vòng dáng cứng thanh lịch xen kẽ bi phay xước và charm trụ đen cá tính, khóa càng cua.', 320000, 15, N'ad1.jpg'),
(4, N'Vòng kiềng hở bạc ngôi sao đá đen', N'Kiềng hở bạc sáng bóng tạo hình sao băng đối xứng đính đá đen huyền bí.', 540000, 8, N'af1.jpg'),
(4, N'Vòng kiềng hở vàng hồng ngôi sao đá đỏ', N'Kiềng hở vàng hồng nổi bật với họa tiết sao băng đôi đính đá đỏ ruby lấp lánh.', 550000, 9, N'ag1.jpg'),
(3, N'Vòng tay da ba lớp charm tim đá xanh', N'Dây da đen 3 lớp phối thanh khắc tên bạc và charm trái tim đính đá xanh dương.', 350000, 16, N'ah1.jpg'),
(2, N'Lắc tay vàng hồng dáng lá uốn đính đá', N'Thiết kế dây đôi vàng hồng phối họa tiết lá hai tông ôm viên đá trắng ở trung tâm.', 410000, 11, N'at1.jpg'),
(2, N'Lắc tay mảnh vàng hồng 3 charm đá tròn', N'Dây mảnh vàng hồng nhẹ nhàng kèm 3 charm tròn treo đính đá trắng nhỏ xinh.', 295000, 20, N'p1.jpg'),
(1, N'Vòng kiềng vàng hình rắn đính đá trắng', N'Kiềng hở mạ vàng chạm vảy rắn tinh xảo kết hợp dải đá trắng sáng nổi bật.', 620000, 6, N'r1.jpg'),
(2, N'Lắc tay vàng dây đôi sóng lượn 3 đá trắng', N'Dây đôi mạ vàng nối thanh sóng uốn mềm mại đính 3 viên đá trắng bắt sáng.', 440000, 13, N'u1.jpg'),
(1, N'Vòng kiềng vàng bàn tay Hamsa đá vàng', N'Kiềng vàng đính đá vàng dọc thân kết hợp biểu tượng bàn tay Hamsa men xanh ngọc.', 580000, 7, N'v1.jpg'),
(1, N'Vòng kiềng vàng hồng Hamsa đá xanh sapphire', N'Kiềng vàng hồng nạm đá xanh sapphire nổi bật cùng charm bàn tay Hamsa men xanh ngọc.', 590000, 8, N'w1.jpg'),
(1, N'Chuỗi 108 hạt đá Obsidian đen ánh bạc', N'Hạt đá Obsidian tự nhiên 6mm ánh bạc sang trọng, hợp mệnh Thủy và Mộc.', 680000, 12, N'pt01.jpg'),
(1, N'Chuỗi mã não xanh lá quấn 3 vòng', N'Hạt mã não xanh lá 8mm đeo tay quấn 3 vòng hoặc đeo cổ, hợp mệnh Mộc và Hỏa.', 480000, 15, N'pt02.jpg'),
(1, N'Chuỗi mắt hổ xanh đen quấn 3 vòng', N'Đá mắt hổ xanh đen 8mm vân lụa tự nhiên, hợp mệnh Thủy và Mộc.', 610000, 10, N'pt03.jpg'),
(1, N'Chuỗi mắt hổ xanh lá quấn 3 vòng', N'Đá mắt hổ xanh lá 10mm ánh lụa sắc nét, hợp mệnh Mộc và Hỏa.', 580000, 11, N'pt04.jpg'),
(1, N'Chuỗi quấn 2 đá Obsidian mix tỳ hưu', N'Đá Obsidian đen ánh bạc 8mm phối linh vật tỳ hưu phong thủy, hợp mệnh Thủy và Mộc.', 660000, 9, N'pt05.jpg'),
(3, N'Chuỗi quấn 2 Obsidian mix charm đầu mèo', N'Hạt đá Obsidian 10mm ánh bạc kết hợp charm đầu mèo cá tính, hợp mệnh Thủy và Mộc.', 600000, 14, N'pt06.jpg'),
(1, N'Chuỗi quấn 3 đá Obsidian đen ánh vàng', N'Đá Obsidian đen ánh vàng 6mm nhẹ tay dễ đeo hằng ngày, hợp mệnh Thổ và Kim.', 580000, 13, N'pt07.jpg'),
(1, N'Chuỗi quấn 3 vòng đá Obsidian đen ánh bạc', N'Thiết kế quấn 3 vòng gọn gàng, đá Obsidian tự nhiên hợp mệnh Thủy và Mộc.', 590000, 12, N'pt08.jpg'),
(1, N'Vòng bản đá Mã não trắng tự nhiên', N'Vòng bản liền khối đá mã não trắng thanh khiết, hợp mệnh Kim và Thủy.', 1500000, 5, N'pt09.jpg'),
(1, N'Vòng bản đá Obsidian nâu xám', N'Vòng bản đá Obsidian nâu xám trầm ấm sang trọng, hợp mệnh Thổ và Kim.', 950000, 6, N'pt10.jpg'),
(1, N'Vòng chú Ommani Padme Hum đá đen', N'Khắc thần chú Ommani Padme Hum sắc nét trên nền đá đen phong thủy.', 300000, 22, N'pt11.jpg'),
(1, N'Vòng chú Ommani Padme Hum đá đỏ', N'Khắc thần chú Ommani Padme Hum nổi bật trên nền đá đỏ mang năng lượng tích cực.', 300000, 20, N'pt12.jpg'),
(1, N'Bộ vòng tay & vòng cổ đá Cẩm thạch xanh lá', N'Combo vòng tay và vòng cổ đá cẩm thạch xanh lá dịu mắt, hợp mệnh Mộc và Hỏa.', 840000, 8, N'pt13.jpg'),
(1, N'Bộ vòng đá Chalcedony đen cắt giác', N'Hạt đá Chalcedony đen cắt giác bắt sáng tinh tế, hợp mệnh Thủy và Mộc.', 790000, 9, N'pt14.jpg'),
(1, N'Bộ vòng tay & vòng cổ đá Mắt hổ xanh lá', N'Combo vòng tay và vòng cổ đá mắt hổ xanh lá tự nhiên, hợp mệnh Mộc và Hỏa.', 640000, 10, N'pt15.jpg'),
(3, N'Vòng đá Chalcedony đen mix charm', N'Đá Chalcedony đen bóng phối charm tinh xảo, hợp mệnh Thủy và Mộc.', 320000, 18, N'pt16.jpg');
GO

-- 4. Đơn hàng mẫu (30 đơn hàng: 6 đơn cuối 2025 + 24 đơn đủ 12 tháng năm 2026)
-- Đủ 4 trạng thái: Hoàn thành (21), Đang giao (3), Chờ xác nhận (3), Đã hủy (3)
-- Tài khoản 'user' (MaND = 2) có 5 đơn đủ 4 trạng thái để demo DonHangCuaToi.aspx
INSERT INTO DonHang (MaND, TenKhach, SoDienThoai, DiaChi, NgayDat, PhiShip, TrangThai, TongTien) VALUES
-- Năm 2025 (6 đơn)
(3,    N'Lê Thị Bảo Ngọc', N'0987654323', N'Quận 1, TP.HCM',            '2025-09-10 09:20', 0, N'Hoàn thành',   0),
(4,    N'Phạm Quốc Huy',   N'0934567894', N'Ninh Kiều, Cần Thơ',        '2025-10-04 14:15', 0, N'Hoàn thành',   0),
(NULL, N'Trần Hoàng Nam',  N'0912345672', N'Sa Đéc, Đồng Tháp',         '2025-10-22 10:05', 0, N'Hoàn thành',   0),
(5,    N'Huỳnh Thảo Vy',   N'0965432187', N'Cao Lãnh, Đồng Tháp',       '2025-11-11 16:40', 0, N'Hoàn thành',   0),
(6,    N'Đặng Tuấn Kiệt',  N'0908765436', N'Biên Hòa, Đồng Nai',        '2025-12-06 11:30', 0, N'Đã hủy',       0),
(2,    N'Nguyễn Minh Anh', N'0901234561', N'Cao Lãnh, Đồng Tháp',       '2025-12-20 19:10', 0, N'Hoàn thành',   0),
-- Năm 2026 (24 đơn, mỗi tháng 2 đơn)
(7,    N'Bùi Thanh Phong', N'0945678918', N'Long Xuyên, An Giang',      '2026-01-08 08:45', 0, N'Hoàn thành',   0),
(NULL, N'Võ Ngọc Hân',     N'0978123455', N'Thủ Dầu Một, Bình Dương',   '2026-01-24 15:20', 0, N'Hoàn thành',   0),
(8,    N'Ngô Mỹ Duyên',    N'0923456789', N'Mỹ Tho, Tiền Giang',        '2026-02-12 10:15', 0, N'Hoàn thành',   0),
(3,    N'Lê Thị Bảo Ngọc', N'0987654323', N'Quận 1, TP.HCM',            '2026-02-26 17:05', 0, N'Hoàn thành',   0),
(4,    N'Phạm Quốc Huy',   N'0934567894', N'Ninh Kiều, Cần Thơ',        '2026-03-07 09:50', 0, N'Hoàn thành',   0),
(2,    N'Nguyễn Minh Anh', N'0901234561', N'Cao Lãnh, Đồng Tháp',       '2026-03-21 13:40', 0, N'Hoàn thành',   0),
(5,    N'Huỳnh Thảo Vy',   N'0965432187', N'Cao Lãnh, Đồng Tháp',       '2026-04-09 11:10', 0, N'Hoàn thành',   0),
(NULL, N'Lý Gia Bảo',      N'0919876540', N'Quận 3, TP.HCM',            '2026-04-25 18:25', 0, N'Đã hủy',       0),
(6,    N'Đặng Tuấn Kiệt',  N'0908765436', N'Biên Hòa, Đồng Nai',        '2026-05-05 10:30', 0, N'Hoàn thành',   0),
(7,    N'Bùi Thanh Phong', N'0945678918', N'Long Xuyên, An Giang',      '2026-05-19 14:55', 0, N'Hoàn thành',   0),
(8,    N'Ngô Mỹ Duyên',    N'0923456789', N'Mỹ Tho, Tiền Giang',        '2026-06-08 16:00', 0, N'Hoàn thành',   0),
(NULL, N'Nguyễn Đức Tài',  N'0933112233', N'Vĩnh Long',                 '2026-06-23 09:15', 0, N'Hoàn thành',   0),
(2,    N'Nguyễn Minh Anh', N'0901234561', N'Cao Lãnh, Đồng Tháp',       '2026-07-12 10:20', 0, N'Hoàn thành',   0),
(NULL, N'Trần Hoàng Nam',  N'0912345672', N'Sa Đéc, Đồng Tháp',         '2026-07-26 15:40', 0, N'Hoàn thành',   0),
(3,    N'Lê Thị Bảo Ngọc', N'0987654323', N'Quận 1, TP.HCM',            '2026-08-09 11:05', 0, N'Hoàn thành',   0),
(4,    N'Phạm Quốc Huy',   N'0934567894', N'Ninh Kiều, Cần Thơ',        '2026-08-22 19:30', 0, N'Hoàn thành',   0),
(NULL, N'Võ Ngọc Hân',     N'0978123455', N'Thủ Dầu Một, Bình Dương',   '2026-09-14 08:50', 0, N'Hoàn thành',   0),
(5,    N'Huỳnh Thảo Vy',   N'0965432187', N'Cao Lãnh, Đồng Tháp',       '2026-09-28 13:15', 0, N'Hoàn thành',   0),
(6,    N'Đặng Tuấn Kiệt',  N'0908765436', N'Biên Hòa, Đồng Nai',        '2026-10-05 17:45', 0, N'Hoàn thành',   0),
(2,    N'Nguyễn Minh Anh', N'0901234561', N'Cao Lãnh, Đồng Tháp',       '2026-10-21 10:00', 0, N'Đã hủy',       0),
(7,    N'Bùi Thanh Phong', N'0945678918', N'Long Xuyên, An Giang',      '2026-11-11 14:20', 0, N'Đang giao',    0),
(8,    N'Ngô Mỹ Duyên',    N'0923456789', N'Mỹ Tho, Tiền Giang',        '2026-11-27 16:35', 0, N'Đang giao',    0),
(2,    N'Nguyễn Minh Anh', N'0901234561', N'Cao Lãnh, Đồng Tháp',       '2026-12-03 09:40', 0, N'Đang giao',    0),
(NULL, N'Lý Gia Bảo',      N'0919876540', N'Quận 3, TP.HCM',            '2026-12-18 11:25', 0, N'Chờ xác nhận', 0);

-- Thêm 2 đơn nhỏ (< 500.000đ) để kiểm tra hiển thị phí ship 30.000đ ở Hóa đơn & Quản lý đơn
INSERT INTO DonHang (MaND, TenKhach, SoDienThoai, DiaChi, NgayDat, PhiShip, TrangThai, TongTien) VALUES
(3,    N'Lê Thị Bảo Ngọc', N'0987654323', N'Quận 1, TP.HCM',            '2026-12-22 14:10', 0, N'Chờ xác nhận', 0),
(4,    N'Phạm Quốc Huy',   N'0934567894', N'Ninh Kiều, Cần Thơ',        '2026-12-27 20:05', 0, N'Chờ xác nhận', 0);

-- 5. Chi tiết đơn hàng (~72 dòng chi tiết phủ đủ 4 loại vòng)
INSERT INTO ChiTietDonHang (MaDH, MaSP, SoLuong, DonGia)
SELECT dh.MaDH, sp.MaSP, v.SoLuong, sp.Gia
FROM (VALUES
    (1,  N'lac-bac.jpg',       1), (1,  N'a1.jpg',            1),
    (2,  N'tram-huong.jpg',    2), (2,  N'thach-anh-trang.jpg', 1),
    (3,  N'charm-hoa-cuc.jpg', 3), (3,  N'j1.jpg',            1),
    (4,  N'f2.jpg',            2), (4,  N'b1.jpg',            1),
    (5,  N'm1.jpg',            1), (5,  N'n1.jpg',            1),
    (6,  N'd1.jpg',            1), (6,  N'c1.jpg',            1), (6,  N'charm-hoa-cuc.jpg', 1),
    (7,  N'o1.jpg',            1), (7,  N'l1.jpg',            1),
    (8,  N'tram-huong.jpg',    1), (8,  N'g2.jpg',            1),
    (9,  N'z1.jpg',            1), (9,  N'e1.jpg',            1),
    (10, N's1.jpg',            2), (10, N'k1.jpg',            1),
    (11, N'a2.jpg',            1), (11, N'f1.jpg',            1),
    (12, N'lac-bac.jpg',       1), (12, N'j2.jpg',            2),
    (13, N'h1.jpg',            1), (13, N'i1.jpg',            1), (13, N'mat-ho-vang.jpg', 1),
    (14, N't1.jpg',            1), (14, N'q1.jpg',            1),
    (15, N'g1.jpg',            1), (15, N'h2.jpg',            1), (15, N'm2.jpg', 1),
    (16, N'l2.jpg',            1), (16, N'c2.jpg',            1),
    (17, N'b2.jpg',            1), (17, N'd2.jpg',            1),
    (18, N'e2.jpg',            1), (18, N'n2.jpg',            1),
    (19, N'lac-bac.jpg',       1), (19, N'charm-hoa-cuc.jpg', 2),
    (20, N'tram-huong.jpg',    2), (20, N'mat-ho-vang.jpg',   1),
    (21, N'a1.jpg',            1), (21, N'b1.jpg',            1),
    (22, N'd1.jpg',            1), (22, N'c1.jpg',            1),
    (23, N'l1.jpg',            1), (23, N's1.jpg',            2),
    (24, N'o2.jpg',            1), (24, N'i2.jpg',            1), (24, N'f2.jpg', 1),
    (25, N'o1.jpg',            1), (25, N'm1.jpg',            1),
    (26, N'k2.jpg',            1), (26, N'j1.jpg',            1),
    (27, N't1.jpg',            1), (27, N'n1.jpg',            1),
    (28, N'g2.jpg',            2), (28, N'y1.jpg',            1),
    (29, N'e1.jpg',            2), (29, N'f1.jpg',            1), (29, N'g1.jpg', 1),
    (30, N'l1.jpg',            1), (30, N'z1.jpg',            1), (30, N's1.jpg', 1),
    (31, N'charm-hoa-cuc.jpg', 2),
    (32, N'j2.jpg',            1), (32, N'thach-anh-trang.jpg', 1)
) AS v(MaDH, HinhAnh, SoLuong)
JOIN DonHang dh ON dh.MaDH = v.MaDH
JOIN SanPham sp ON sp.HinhAnh = v.HinhAnh;
GO

-- Tự động tính chuẩn PhiShip và TongTien cho mọi đơn hàng từ ChiTietDonHang
-- Quy tắc: Tạm tính >= 500.000đ -> miễn phí ship, ngược lại 30.000đ
UPDATE dh
SET
    dh.PhiShip = CASE WHEN ct.TamTinh >= 500000 THEN 0 ELSE 30000 END,
    dh.TongTien = ct.TamTinh + CASE WHEN ct.TamTinh >= 500000 THEN 0 ELSE 30000 END
FROM DonHang dh
JOIN (
    SELECT MaDH, SUM(SoLuong * DonGia) AS TamTinh
    FROM ChiTietDonHang
    GROUP BY MaDH
) ct ON ct.MaDH = dh.MaDH;
GO

-- 6. Nguyên liệu ảnh thật cho xưởng tự thiết kế vòng (68 dòng: 12 dây đeo, 15 vòng chặn/khoen, 41 charm)
INSERT INTO NguyenLieuThietKe (MaCode, TenNL, Nhom, ChuDe, Gia, HinhAnh, HinhTrenVong, DangMoBan) VALUES
(N'day-cuoc-1', N'Dây cước xoắn #1', N'DayDeo', N'Dây cước', 40000, N'day_CUOC-1.png', NULL, 1),
(N'day-cuoc-2', N'Dây cước xoắn #2', N'DayDeo', N'Dây cước', 40000, N'day_CUOC-2.png', NULL, 1),
(N'day-cuoc-3', N'Dây cước xoắn #3', N'DayDeo', N'Dây cước', 40000, N'day_CUOC-3.png', NULL, 1),
(N'day-cuoc-4', N'Dây cước xoắn #4', N'DayDeo', N'Dây cước', 40000, N'day_CUOC-4.png', NULL, 1),
(N'day-cuoc-5', N'Dây cước xoắn #5', N'DayDeo', N'Dây cước', 40000, N'day_CUOC-5.png', NULL, 1),
(N'day-cuoc-6', N'Dây cước xoắn #6', N'DayDeo', N'Dây cước', 40000, N'day_CUOC-6.png', NULL, 1),
(N'day-dan-1', N'Dây đan thủ công #1', N'DayDeo', N'Dây đan', 50000, N'day_DAN-1.png', NULL, 1),
(N'day-dan-2', N'Dây đan thủ công #2', N'DayDeo', N'Dây đan', 50000, N'day_DAN-2.png', NULL, 1),
(N'day-dan-10', N'Dây đan thủ công #10', N'DayDeo', N'Dây đan', 50000, N'day_DAN-10.png', NULL, 1),
(N'day-dan-11', N'Dây đan thủ công #11', N'DayDeo', N'Dây đan', 50000, N'day_DAN-11.png', NULL, 1),
(N'day-dan-14', N'Dây đan thủ công #14', N'DayDeo', N'Dây đan', 50000, N'day_DAN-14.png', NULL, 1),
(N'day-dan-15', N'Dây đan thủ công #15', N'DayDeo', N'Dây đan', 50000, N'day_DAN-15.png', NULL, 1),
(N'vc-vc-1', N'Hạt trơn #1', N'VongChan', N'Hạt trơn', 15000, N'vc_VC-1.png', N'vc_VC-1_trenvong.png', 1),
(N'vc-vc-2', N'Hạt trơn #2', N'VongChan', N'Hạt trơn', 15000, N'vc_VC-2.png', N'vc_VC-2_trenvong.png', 1),
(N'vc-vc-10', N'Hạt trơn #10', N'VongChan', N'Hạt trơn', 15000, N'vc_VC-10.png', N'vc_VC-10_trenvong.png', 1),
(N'vc-vc-11', N'Hạt trơn #11', N'VongChan', N'Hạt trơn', 15000, N'vc_VC-11.png', N'vc_VC-11_trenvong.png', 1),
(N'vc-hoa-1', N'Hạt hoa #1', N'VongChan', N'Hạt hoa', 25000, N'vc_HOA-1.png', N'vc_HOA-1_trenvong.png', 1),
(N'vc-hoa-2', N'Hạt hoa #2', N'VongChan', N'Hạt hoa', 25000, N'vc_HOA-2.png', N'vc_HOA-2_trenvong.png', 1),
(N'vc-hoa-3', N'Hạt hoa #3', N'VongChan', N'Hạt hoa', 25000, N'vc_HOA-3.png', N'vc_HOA-3_trenvong.png', 1),
(N'vc-dua-1', N'Hạt dứa #1', N'VongChan', N'Hạt dứa', 30000, N'vc_DUA-1.png', N'vc_DUA-1_trenvong.png', 1),
(N'vc-dua-2', N'Hạt dứa #2', N'VongChan', N'Hạt dứa', 30000, N'vc_DUA-2.png', N'vc_DUA-2_trenvong.png', 1),
(N'vc-dua-3', N'Hạt dứa #3', N'VongChan', N'Hạt dứa', 30000, N'vc_DUA-3.png', N'vc_DUA-3_trenvong.png', 1),
(N'vc-nhu-1', N'Hạt nhũ #1', N'VongChan', N'Hạt nhũ', 20000, N'vc_NHU-1.png', N'vc_NHU-1_trenvong.png', 1),
(N'vc-nhu-2', N'Hạt nhũ #2', N'VongChan', N'Hạt nhũ', 20000, N'vc_NHU-2.png', N'vc_NHU-2_trenvong.png', 1),
(N'vc-khoen-1', N'Khoen vàng #1', N'VongChan', N'Khoen kim loại', 25000, N'vc_KHOEN-1.png', NULL, 1),
(N'vc-khoen-2', N'Khoen bạc #2', N'VongChan', N'Khoen kim loại', 25000, N'vc_KHOEN-2.png', NULL, 1),
(N'vc-khoen-3', N'Khoen tròn #3', N'VongChan', N'Khoen kim loại', 25000, N'vc_KHOEN-3.png', NULL, 1),
(N'charm-bear-1', N'Butter Bear #1', N'Charm', N'Butter Bear', 65000, N'charm_BEAR-1.png', NULL, 1),
(N'charm-bear-5', N'Butter Bear #5', N'Charm', N'Butter Bear', 65000, N'charm_BEAR-5.png', NULL, 1),
(N'charm-bear-6', N'Butter Bear #6', N'Charm', N'Butter Bear', 65000, N'charm_BEAR-6.png', NULL, 1),
(N'charm-bear-8', N'Butter Bear #8', N'Charm', N'Butter Bear', 65000, N'charm_BEAR-8.png', NULL, 1),
(N'charm-bear-10', N'Butter Bear #10', N'Charm', N'Butter Bear', 65000, N'charm_BEAR-10.png', NULL, 1),
(N'charm-hk-1', N'Hello Kitty #1', N'Charm', N'Hello Kitty', 65000, N'charm_HK-1.png', NULL, 1),
(N'charm-hk-10', N'Hello Kitty #10', N'Charm', N'Hello Kitty', 65000, N'charm_HK-10.png', NULL, 1),
(N'charm-hk-100', N'Hello Kitty #100', N'Charm', N'Hello Kitty', 65000, N'charm_HK-100.png', NULL, 1),
(N'charm-hk-101', N'Hello Kitty #101', N'Charm', N'Hello Kitty', 65000, N'charm_HK-101.png', NULL, 1),
(N'charm-cinna-1', N'Cinnamoroll #1', N'Charm', N'Cinnamoroll', 65000, N'charm_CINNA-1.png', NULL, 1),
(N'charm-cinna-2', N'Cinnamoroll #2', N'Charm', N'Cinnamoroll', 65000, N'charm_CINNA-2.png', NULL, 1),
(N'charm-cinna-3', N'Cinnamoroll #3', N'Charm', N'Cinnamoroll', 65000, N'charm_CINNA-3.png', NULL, 1),
(N'charm-cinna-10', N'Cinnamoroll #10', N'Charm', N'Cinnamoroll', 65000, N'charm_CINNA-10.png', NULL, 1),
(N'charm-kuromi-12', N'Kuromi #12', N'Charm', N'Kuromi', 65000, N'charm_SANRIO-12.png', NULL, 1),
(N'charm-kuromi-19', N'Kuromi #19', N'Charm', N'Kuromi', 65000, N'charm_SANRIO-19.png', NULL, 1),
(N'charm-kuromi-20', N'Kuromi #20', N'Charm', N'Kuromi', 65000, N'charm_SANRIO-20.png', NULL, 1),
(N'charm-kuromi-21', N'Kuromi #21', N'Charm', N'Kuromi', 65000, N'charm_SANRIO-21.png', NULL, 1),
(N'charm-melody-1', N'Melody #1', N'Charm', N'Melody', 65000, N'charm_SANRIO-1.png', NULL, 1),
(N'charm-melody-10', N'Melody #10', N'Charm', N'Melody', 65000, N'charm_SANRIO-10.png', NULL, 1),
(N'charm-melody-11', N'Melody #11', N'Charm', N'Melody', 65000, N'charm_SANRIO-11.png', NULL, 1),
(N'charm-melody-13', N'Melody #13', N'Charm', N'Melody', 65000, N'charm_SANRIO-13.png', NULL, 1),
(N'charm-ht-100', N'Ống khắc chú #100', N'Charm', N'Hoạ tiết', 75000, N'charm_DT-100.png', N'charm_DT-100_trenvong.png', 1),
(N'charm-ht-101', N'Ống khắc #101', N'Charm', N'Hoạ tiết', 75000, N'charm_DT-101.png', N'charm_DT-101_trenvong.png', 1),
(N'charm-ht-103', N'Hoạ tiết #103', N'Charm', N'Hoạ tiết', 75000, N'charm_DT-103.png', NULL, 1),
(N'charm-ht-104', N'Hoạ tiết #104', N'Charm', N'Hoạ tiết', 75000, N'charm_DT-104.png', NULL, 1),
(N'charm-banh-1', N'Bánh ngọt #1', N'Charm', N'Bánh ngọt', 55000, N'charm_BANH-1.png', NULL, 1),
(N'charm-banh-2', N'Bánh ngọt #2', N'Charm', N'Bánh ngọt', 55000, N'charm_BANH-2.png', NULL, 1),
(N'charm-banh-3', N'Bánh ngọt #3', N'Charm', N'Bánh ngọt', 55000, N'charm_BANH-3.png', NULL, 1),
(N'charm-banh-4', N'Bánh ngọt #4', N'Charm', N'Bánh ngọt', 55000, N'charm_BANH-4.png', NULL, 1),
(N'charm-phat-1', N'Phật vàng #1', N'Charm', N'Phật', 85000, N'charm_PHAT-1.png', NULL, 1),
(N'charm-phat-2', N'Phật vàng #2', N'Charm', N'Phật', 85000, N'charm_PHAT-2.png', NULL, 1),
(N'charm-phat-3', N'Phật vàng #3', N'Charm', N'Phật', 85000, N'charm_PHAT-3.png', NULL, 1),
(N'charm-phat-4', N'Phật vàng #4', N'Charm', N'Phật', 85000, N'charm_PHAT-4.png', NULL, 1),
(N'charm-bcinna-bac', N'Cinna treo bạc', N'Charm', N'Charm bạc', 90000, N'charm_BCINNA-1_bac.png', NULL, 1),
(N'charm-bcinna-vang', N'Cinna treo vàng', N'Charm', N'Charm bạc', 90000, N'charm_BCINNA-1_vang.png', NULL, 1),
(N'charm-bgau-bac', N'Gấu treo bạc', N'Charm', N'Charm bạc', 90000, N'charm_BGAU-1_bac.png', NULL, 1),
(N'charm-bgau-vang', N'Gấu treo vàng', N'Charm', N'Charm bạc', 90000, N'charm_BGAU-1_vang.png', NULL, 1),
(N'charm-bhk-bac', N'Kitty treo bạc', N'Charm', N'Charm bạc', 90000, N'charm_BHK-10_bac.png', NULL, 1),
(N'charm-bhk-vang', N'Kitty treo vàng', N'Charm', N'Charm bạc', 90000, N'charm_BHK-10_vang.png', NULL, 1),
(N'charm-bkuro-bac', N'Kuromi treo bạc', N'Charm', N'Charm bạc', 90000, N'charm_BKURO-1_bac.png', NULL, 1),
(N'charm-bmelo-bac', N'Melody treo bạc', N'Charm', N'Charm bạc', 90000, N'charm_BMELO-10_bac.png', NULL, 1);
GO
