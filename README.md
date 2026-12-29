# ShopVongTay — Đồ án Lập trình Web ASP.NET Web Forms

Website bán vòng tay xây dựng bằng **ASP.NET Web Forms (.NET Framework 4.7.2)**, **Entity Framework 6**, **SQL Server 2016+** và **Bootstrap 5**.

## Cấu trúc thư mục

```text
FINAL_ASPX/
├── FINAL/ShopVongTay/
│   ├── script.sql                  # Script tạo CSDL ShopVongTay và dữ liệu mẫu (25 SP, 10 đơn hàng)
│   ├── ShopVongTay.slnx            # File solution mở bằng Visual Studio
│   └── ShopVongTay/                # Mã nguồn chính (Web Forms, Models EF6, hinh_anh/)
├── QBC/                            # Quyển báo cáo LaTeX (XeLaTeX) + document.pdf
├── SLIDE/                          # Slide trình bày demo
├── YC/                             # Tài liệu yêu cầu và biểu mẫu của môn học
└── .agents/                        # Workspace skill theo chuẩn dự án
```

## Công nghệ sử dụng

- **Backend:** ASP.NET Web Forms (`.aspx` / `.aspx.cs`), C# (`.NET Framework 4.7.2`)
- **ORM & Truy vấn:** Entity Framework 6 (Code First from Database) + LINQ to Entities
- **Cơ sở dữ liệu:** Microsoft SQL Server (`ShopVongTay` — 5 bảng: `NguoiDung`, `LoaiVong`, `SanPham`, `DonHang`, `ChiTietDonHang`)
- **Frontend:** Bootstrap 5.3, Google Fonts (`Playfair Display`, `Be Vietnam Pro`), `Chart.js` (biểu đồ doanh thu)

## Chức năng chính

### Khách hàng
- **`TrangChu.aspx`:** Hero banner, lọc theo loại vòng, tìm kiếm theo tên, sắp xếp giá, phân trang `ListView + DataPager` (12 sản phẩm/trang).
- **`ChiTietSanPham.aspx`:** Xem chi tiết, gallery 3–4 ảnh đổi ảnh trực tiếp, gợi ý sản phẩm cùng loại, thêm vào giỏ hàng (`Session`).
- **`GioHang.aspx`:** Quản lý giỏ hàng, xóa món, đặt hàng lưu vào `DonHang` + `ChiTietDonHang` và tự động trừ tồn kho.

### Quản trị viên (Admin)
- **`AdminDashboard.aspx`:** 4 thẻ KPI, 2 biểu đồ `Chart.js` (doanh thu theo tháng & theo loại vòng), Top 5 sản phẩm bán chạy, 10 đơn hàng gần đây, lọc theo năm, xuất báo cáo Excel (`.csv`).
- **`QuanLySanPham.aspx`:** Bảng sản phẩm có tìm kiếm/lọc/phân trang + form Thêm / Sửa / Xóa sản phẩm, Validation Controls và Upload ảnh có xem trước.

## Hướng dẫn chạy dự án

1. **Tạo CSDL:** Mở **SQL Server Management Studio (SSMS)** và chạy file `FINAL/ShopVongTay/script.sql`.
2. **Mở project:** Mở `FINAL/ShopVongTay/ShopVongTay.slnx` bằng **Visual Studio 2019 trở lên**.
3. **Khôi phục gói NuGet:** Chuột phải vào Solution → chọn **Restore NuGet Packages** (do thư mục `packages/` được bỏ qua trong `.gitignore`).
4. **Kiểm tra kết nối & chạy:** Kiểm tra chuỗi kết nối `ShopVongTayConn` trong `FINAL/ShopVongTay/ShopVongTay/Web.config` khớp với SQL Server trên máy, sau đó nhấn **F5** để chạy.

## Tài khoản mẫu

| Quyền | Tên đăng nhập | Mật khẩu | Trang sau đăng nhập |
| :--- | :--- | :--- | :--- |
| Admin | `admin` | `123` | `AdminDashboard.aspx` |
| User | `user` | `123` | `TrangChu.aspx` |
