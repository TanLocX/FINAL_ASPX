---
name: aspx-vongtay-webforms
description: >-
  Use this skill when building, scaffolding, editing, or reviewing the
  ShopVongTay bracelet e-commerce final project in ASP.NET Web Forms (.aspx,
  .NET Framework 4.7.2, Entity Framework 6, SQL Server) using the student's
  simple, direct coding style and the LT Web Aspx course SlideBG curriculum.
---

# ASP.NET Web Forms — Web Bán Vòng Tay (Phong cách đơn giản)

Skill này khóa chặt công nghệ và phong cách code cho đồ án cuối kỳ môn **Lập trình Web ASPX**: website bán vòng tay có sẵn (khách hàng xem, lọc, thêm giỏ, đặt hàng) và trang Admin CRUD sản phẩm vòng tay.

## 1. Công nghệ bắt buộc

Không dùng ASP.NET Core MVC, Razor Pages hay SQLite. Luôn dùng đúng stack của môn học và `SlideBG`:

- **Framework:** ASP.NET Web Forms (`.aspx` + Code-Behind `.aspx.cs`), `.NET Framework 4.7.2`
- **IDE & CSDL:** Visual Studio 2019+, SQL Server 2016+ (`script.sql`)
- **Truy cập dữ liệu:** Entity Framework 6 (Code First from Database / `DbContext` trong `Models/`) + LINQ to Entities
- **Giao diện:** `Site.Master` + Bootstrap 5 CDN (`bootstrap@5.3.0`) + một ít CSS nội tuyến trong `<style>` của `Site.Master`

## 2. Nguyên tắc viết code: Đơn giản — Không phòng thủ rườm rà

- **Không thêm tầng kiến trúc thừa:** Không tạo Repository, Service Layer, DTO, AutoMapper, Dependency Injection, Web API hay AJAX phức tạp.
- **Không phòng thủ cầu kỳ:**
  - Không hash mật khẩu phức tạp (lưu thẳng trong DB demo như bài tập môn học).
  - Không viết logic chống BFCache, chống CSRF hay xoay vòng cookie/Session Fixation rườm rà.
  - Không kiểm tra MIME/magic-bytes hay sinh tên file UUID cho `FileUpload`.
- **Code-Behind trực tiếp, dễ đọc:**
  - Khai báo thẳng `private ShopVongTayModel csdl = new ShopVongTayModel();` ở đầu mỗi trang `.aspx.cs`.
  - Luôn bọc nạp dữ liệu ban đầu bằng `if (!IsPostBack)`.
  - Parse thẳng (`int.Parse`, `decimal.Parse`) vì đã có WebForms Validation Controls kiểm tra phía form.
  - Upload ảnh gọn 4 dòng: kiểm tra `fuHinhAnh.HasFile`, lấy `fuHinhAnh.FileName`, lưu bằng `Server.MapPath("~/hinh_anh/") + tenanh`, kèm hàm JS `xemAnh()` 5 dòng dùng `URL.createObjectURL(fu.files[0])`.
  - Phản hồi thao tác bằng `lblKQ.Text` (`"INSERT SUCCESS!"`, `"UPDATE SUCCESS!"`, `"REMOVE SUCCESS!"`, `"INSERT FAIL!"`, `"UPDATE FAIL!"`) với `Color.Green` / `Color.Red`.
  - Đăng nhập & phân quyền tối giản qua `Session["Username"]`, `Session["HoTen"]`, `Session["Quyen"]`. Đầu `Page_Load` trang Admin chỉ kiểm tra:
    ```csharp
    if (Session["Quyen"] == null || Session["Quyen"].ToString() != "Admin")
    {
        Response.Redirect("Login.aspx");
        return;
    }
    ```
- **Tránh 2 lỗi kỹ thuật hay gặp:**
  - Tuyệt đối không đặt thẻ `<form runat="server">` thứ 2 (đặc biệt trong UserControl `.ascx`); Web Forms chỉ cho phép 1 `<form runat="server">` nằm trong `Site.Master`.
  - Kiểm tra quyền Admin phải dùng `!= "Admin"`, không nhầm thành `!= null`.

## 3. Quy ước đặt tên & Giao diện quen tay

- **Prefix control:** `txt...`, `ddl...`, `lbl...`, `fuHinhAnh`, `imgSP`, `Repeater...`, `ListView...`, `DataPager...`, `Panel...`, `BtnInsert`, `btnUpdate`, `BtnCancel`, `rfv...`, `rv...`, `ValidationGroup="valSP"`.
- **Tên hàm quen thuộc:** `LoadLoaiHang()`, `LoadSanPham()`, `LamMoiForm()`, `RepeaterSP_ItemCommand`, `BtnInsert_Click`, `btnUpdate_Click`, `BtnCancel_Click`, `xemAnh()`.
- **Class CSS tiếng Việt ngắn gọn trong `Site.Master`:** `dautrang`, `thesp`, `anhsp`, `khungform`, `gia`; màu chủ đạo xanh teal `#0f766e` (hoặc đổi tông nhẹ hợp chủ đề vòng tay nhưng giữ nguyên cấu trúc CSS tối giản).
- **Bố cục Admin CRUD 2 cột (giống `KT_ClothesShop`):**
  - `col-7`: `Repeater` hiển thị danh sách thẻ sản phẩm, mỗi thẻ có nút `Select` và `Delete` (`CausesValidation="false"`).
  - `col-5`: `sticky-top` chứa `asp:Panel` form nhập liệu, Validation Controls (`ValidationSummary` với `ShowMessageBox="True"`), `FileUpload` + ảnh xem trước.

## 4. Kiến trúc Web Bán Vòng Tay tối giản

- **CSDL SQL Server (`script.sql`) — 5 bảng gọn:**
  1. `NguoiDung` (`MaND`, `TenDangNhap`, `MatKhau`, `HoTen`, `Quyen`)
  2. `LoaiVong` (`MaLoai`, `TenLoai`)
  3. `SanPham` (`MaSP`, `MaLoai`, `TenSP`, `MoTa`, `Gia`, `SoLuong`, `HinhAnh`)
  4. `DonHang` (`MaDH`, `TenKhach`, `SoDienThoai`, `DiaChi`, `NgayDat`, `TongTien`)
  5. `ChiTietDonHang` (`MaCT`, `MaDH`, `MaSP`, `SoLuong`, `DonGia`)
- **Danh sách trang chính:**
  - `Site.Master`: `<form id="form1" runat="server" enctype="multipart/form-data">`, header gọn với link Trang chủ, Giỏ hàng, Đăng nhập / Quản trị (ẩn hiện theo `Session["Quyen"]`).
  - `TrangChu.aspx`: Liệt kê vòng tay có sẵn bằng `Repeater` (hoặc `ListView` + `DataPager`), lọc theo `LoaiVong` bằng `DropDownList`, tìm kiếm theo tên bằng LINQ `.Contains()`.
  - `ChiTietSanPham.aspx`: Đọc `Request.QueryString["id"]`, hiện thông tin vòng tay và nút thêm vào `Session["GioHang"]`.
  - `GioHang.aspx`: Hiện danh sách sản phẩm trong `Session["GioHang"]`, xóa dòng, nhập Tên/SĐT/Địa chỉ và lưu vào `DonHang` + `ChiTietDonHang`.
  - `Login.aspx` / `Logout.aspx`: Đăng nhập phân quyền `Admin` / `User` bằng EF6 + `Session`.
  - `QuanLySanPham.aspx` (Admin): CRUD vòng tay đúng bố cục 2 cột `KT_ClothesShop`; khi xóa sản phẩm thì xóa `ChiTietDonHang` liên quan trước (`RemoveRange`) để không vướng khóa ngoại.
  - *(Tùy chọn khi nhóm 3 người chia chức năng)*: `QuanLyLoai.aspx` hoặc `QuanLyDonHang.aspx`.

## 5. Khớp kiến thức `SlideBG` & Checklist nộp BTL

- **Kiến thức `SlideBG` đã áp dụng:**
  - Chương 1–2: HTML5, CSS3, Bootstrap 5 grid/card/navbar, JS client (`xemAnh()`), mô hình Code-Behind ASP.NET Web Forms (.NET 4.7.2).
  - Chương 3: Standard Controls, `FileUpload`, `PostBack` (`!IsPostBack`), `Session` (đăng nhập & giỏ hàng).
  - Chương 4: `RequiredFieldValidator`, `RangeValidator`, `ValidationSummary`, `ValidationGroup`, `UnobtrusiveValidationMode = None`.
  - Chương 7 P1 & P2: Entity Framework 6 (Code First from DB), LINQ Query Syntax (`join`) & Method Syntax (`.Where`, `.Contains`, `.OrderByDescending`, `.FirstOrDefault`, `.Add`, `.Remove`, `.RemoveRange`, `.SaveChanges`), `Repeater`, `ListView` + `DataPager`.
- **Checklist đóng gói `Nhom_x_TenDT`:**
  - File nén source code Web Forms (Visual Studio 2019+).
  - File `script.sql` chạy thẳng trên SQL Server 2016+ (đủ `CREATE TABLE` + `INSERT` dữ liệu mẫu tiếng Việt `N'...'`).
  - Quyển báo cáo (khớp khung `QBC/`) + file PowerPoint ngắn gọn demo 15 phút (giới thiệu CSDL, demo chức năng khách/Admin, demo cá nhân nếu có).

## 6. Mẫu code chuẩn

Xem đầy đủ snippet mẫu (`Web.config`, `script.sql`, `Site.Master`, `QuanLySanPham.aspx/.cs`, `TrangChu.aspx/.cs`, `Login.aspx.cs`) tại [code-templates.md](./references/code-templates.md).

## 7. Kiểm tra nhanh sau khi tạo dự án

1. Mở solution bằng Visual Studio, kiểm tra chuỗi kết nối trong `Web.config` khớp tên database `ShopVongTay` trên SQL Server local.
2. Chạy `script.sql` trên SSMS và xác nhận 5 bảng cùng dữ liệu mẫu tiếng Việt hiển thị đúng dấu.
3. Chạy thử `TrangChu.aspx` (xem/lọc/tìm kiếm), `Login.aspx` (`admin` / `123`), và `QuanLySanPham.aspx` (Insert có ảnh, Select, Update, Delete).
4. Kiểm tra thư mục `hinh_anh/` tồn tại để `FileUpload.SaveAs` không lỗi thiếu thư mục.
