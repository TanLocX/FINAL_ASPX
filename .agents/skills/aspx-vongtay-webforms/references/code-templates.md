# Mẫu code chuẩn — ShopVongTay (ASP.NET Web Forms)

Toàn bộ mẫu dưới đây viết theo đúng phong cách đơn giản, trực tiếp của `KT_ClothesShop`, `bt1104` và `SEMI_FINAL_ASPX`.

---

## 1. `Web.config`

```xml
<?xml version="1.0" encoding="utf-8"?>
<configuration>
  <configSections>
    <section name="entityFramework" type="System.Data.Entity.Internal.ConfigFile.EntityFrameworkSection, EntityFramework, Version=6.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089" requirePermission="false" />
  </configSections>

  <connectionStrings>
    <add name="ShopVongTayModel"
         connectionString="data source=localhost;initial catalog=ShopVongTay;integrated security=True;trustservercertificate=True;MultipleActiveResultSets=True;App=EntityFramework"
         providerName="System.Data.SqlClient" />
  </connectionStrings>

  <appSettings>
    <add key="ValidationSettings:UnobtrusiveValidationMode" value="None" />
  </appSettings>

  <system.web>
    <globalization fileEncoding="utf-8" requestEncoding="utf-8" responseEncoding="utf-8" culture="vi-VN" uiCulture="vi-VN" />
    <compilation debug="true" targetFramework="4.7.2" />
    <httpRuntime targetFramework="4.7.2" maxRequestLength="20480" />
  </system.web>

  <system.webServer>
    <defaultDocument>
      <files>
        <add value="TrangChu.aspx" />
      </files>
    </defaultDocument>
    <security>
      <requestFiltering>
        <requestLimits maxAllowedContentLength="20971520" />
      </requestFiltering>
    </security>
  </system.webServer>

  <entityFramework>
    <providers>
      <provider invariantName="System.Data.SqlClient" type="System.Data.Entity.SqlServer.SqlProviderServices, EntityFramework.SqlServer" />
    </providers>
  </entityFramework>
</configuration>
```

---

## 2. `script.sql` (SQL Server 2016+)

```sql
CREATE DATABASE ShopVongTay;
GO
USE ShopVongTay;
GO

CREATE TABLE NguoiDung (
    MaND INT IDENTITY(1,1) PRIMARY KEY,
    TenDangNhap NVARCHAR(50) NOT NULL UNIQUE,
    MatKhau NVARCHAR(100) NOT NULL,
    HoTen NVARCHAR(100) NOT NULL,
    Quyen NVARCHAR(20) NOT NULL DEFAULT 'User'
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
    Gia DECIMAL(18,0) NOT NULL,
    SoLuong INT NOT NULL DEFAULT 0,
    HinhAnh NVARCHAR(255) NULL
);

CREATE TABLE DonHang (
    MaDH INT IDENTITY(1,1) PRIMARY KEY,
    TenKhach NVARCHAR(100) NOT NULL,
    SoDienThoai NVARCHAR(20) NOT NULL,
    DiaChi NVARCHAR(255) NOT NULL,
    NgayDat DATETIME NOT NULL DEFAULT GETDATE(),
    TongTien DECIMAL(18,0) NOT NULL
);

CREATE TABLE ChiTietDonHang (
    MaCT INT IDENTITY(1,1) PRIMARY KEY,
    MaDH INT NOT NULL FOREIGN KEY REFERENCES DonHang(MaDH),
    MaSP INT NOT NULL FOREIGN KEY REFERENCES SanPham(MaSP),
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18,0) NOT NULL
);
GO

INSERT INTO NguoiDung (TenDangNhap, MatKhau, HoTen, Quyen) VALUES
(N'admin', N'123', N'Quản trị viên', N'Admin'),
(N'user', N'123', N'Khách hàng mẫu', N'User');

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
(4, N'Lắc tay bạc tối giản', N'Bạc 925 trơn, dễ phối đồ hằng ngày.', 320000, 12, N'lac-bac.jpg');
GO
```

---

## 3. `Site.Master`

```aspx
<%@ Master Language="C#" AutoEventWireup="true" CodeBehind="Site.master.cs" Inherits="ShopVongTay.Site" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Shop Vòng Tay</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body { background: #f4f7f6; color: #2c3e50; }
        .dautrang { background: #0f766e; color: #fff; padding: 14px 0; }
        h5, .gia { color: #0f766e; }
        .thesp, .khungform { background: #fff; border: 1px solid #d5e2e0; border-radius: 6px; }
        .thesp:hover { border-color: #0f766e; }
        .anhsp { width: 100px; height: 100px; object-fit: cover; border: 1px solid #d5e2e0; border-radius: 4px; }
        .anhcard { width: 100%; height: 200px; object-fit: cover; border-radius: 6px 6px 0 0; }
        .form-control:focus, .form-select:focus { border-color: #0f766e; box-shadow: none; }
        footer { color: #64748b; border-top: 1px solid #d5e2e0; }
    </style>
    <asp:ContentPlaceHolder ID="head" runat="server" />
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">
        <header class="dautrang mb-4">
            <div class="container d-flex justify-content-between align-items-center">
                <div>
                    <h3 class="mb-0 fw-bold">
                        <a href="TrangChu.aspx" class="text-white text-decoration-none">SHOP VÒNG TAY</a>
                    </h3>
                    <small class="opacity-75">Vòng tay handmade & phong thủy</small>
                </div>
                <nav class="d-flex gap-3 align-items-center">
                    <a href="TrangChu.aspx" class="text-white text-decoration-none">Trang chủ</a>
                    <a href="GioHang.aspx" class="text-white text-decoration-none">Giỏ hàng</a>
                    <% if (Session["Quyen"] != null && Session["Quyen"].ToString() == "Admin") { %>
                        <a href="QuanLySanPham.aspx" class="text-white text-decoration-none fw-semibold">Quản lý SP</a>
                    <% } %>
                    <% if (Session["Username"] == null) { %>
                        <a href="Login.aspx" class="btn btn-light btn-sm">Đăng nhập</a>
                    <% } else { %>
                        <span class="small">Chào, <%= Session["HoTen"] %></span>
                        <a href="Logout.aspx" class="btn btn-outline-light btn-sm">Đăng xuất</a>
                    <% } %>
                </nav>
            </div>
        </header>

        <div class="container pb-4">
            <asp:ContentPlaceHolder ID="ContentPlaceHolder1" runat="server" />
            <footer class="text-center small pt-2 mt-4">
                Shop Vòng Tay - Đồ án ASP.NET Web Forms
            </footer>
        </div>
    </form>
</body>
</html>
```

---

## 4. Trang Admin `QuanLySanPham.aspx` & `QuanLySanPham.aspx.cs`

### `QuanLySanPham.aspx`

```aspx
<%@ Page Title="Quản lý vòng tay" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="QuanLySanPham.aspx.cs" Inherits="ShopVongTay.QuanLySanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row g-4">
        <div class="col-7">
            <h5 class="mb-3">Tổng số vòng tay:
                <asp:Label ID="lblTongSP" runat="server" Text="0" />
            </h5>
            <asp:Repeater ID="RepeaterSP" runat="server" OnItemCommand="RepeaterSP_ItemCommand">
                <ItemTemplate>
                    <div class="d-flex gap-3 thesp p-2 mb-2 align-items-center">
                        <img src='hinh_anh/<%# Eval("HinhAnh") %>' class="anhsp" alt="Ảnh" />
                        <div class="flex-grow-1">
                            <div class="fw-bold"><%# Eval("TenSP") %></div>
                            <div class="text-muted small">
                                Loại: <%# Eval("TenLoai") %> | Số lượng: <%# Eval("SoLuong") %>
                            </div>
                            <div class="gia fw-semibold mb-1"><%# Eval("Gia", "{0:N0}") %> VNĐ</div>
                            <asp:Button ID="btnSelect" runat="server" Text="Select" CommandName="Select"
                                CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                                CssClass="btn btn-outline-primary btn-sm" />
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="Delete"
                                CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                                CssClass="btn btn-outline-danger btn-sm" />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="col-5">
            <div class="sticky-top" style="top: 15px;">
                <asp:Label ID="lblKQ" runat="server" Text="" CssClass="fw-bold d-block mb-2" />
                <asp:Panel ID="PanelSP" runat="server" CssClass="khungform p-3">
                    <h5 class="mb-3">Thông tin sản phẩm</h5>
                    <div class="mb-2">
                        Mã sản phẩm:
                        <asp:TextBox ID="txtMaSP" runat="server" CssClass="form-control form-control-sm" ReadOnly="true" />
                    </div>
                    <div class="mb-2">
                        Tên vòng tay:
                        <asp:RequiredFieldValidator ID="rfvTenSP" runat="server" ControlToValidate="txtTenSP"
                            ValidationGroup="valSP" Text="*" ErrorMessage="Tên sản phẩm không được rỗng!" ForeColor="Red" />
                        <asp:TextBox ID="txtTenSP" runat="server" CssClass="form-control form-control-sm" />
                    </div>
                    <div class="mb-2">
                        Loại vòng:
                        <asp:DropDownList ID="ddlLoaiHang" runat="server" CssClass="form-select form-select-sm" />
                    </div>
                    <div class="mb-2">
                        Mô tả:
                        <asp:TextBox ID="txtMoTa" runat="server" TextMode="MultiLine" Rows="2"
                            CssClass="form-control form-control-sm" />
                    </div>
                    <div class="mb-2">
                        Giá tiền:
                        <asp:RequiredFieldValidator ID="rfvGia" runat="server" ControlToValidate="txtGia"
                            ValidationGroup="valSP" Text="*" ErrorMessage="Giá tiền không được rỗng!" ForeColor="Red" />
                        <asp:RangeValidator ID="rvGia" runat="server" ControlToValidate="txtGia"
                            ValidationGroup="valSP" Type="Double" MinimumValue="1000" MaximumValue="100000000"
                            Text="Giá từ 1.000 đến 100.000.000"
                            ErrorMessage="Giá tiền phải từ 1.000 đến 100.000.000!" ForeColor="Red" />
                        <asp:TextBox ID="txtGia" runat="server" CssClass="form-control form-control-sm" />
                    </div>
                    <div class="mb-2">
                        Số lượng:
                        <asp:RequiredFieldValidator ID="rfvSoLuong" runat="server" ControlToValidate="txtSoLuong"
                            ValidationGroup="valSP" Text="*" ErrorMessage="Số lượng không được rỗng!" ForeColor="Red" />
                        <asp:RangeValidator ID="rvSoLuong" runat="server" ControlToValidate="txtSoLuong"
                            ValidationGroup="valSP" Type="Integer" MinimumValue="0" MaximumValue="10000"
                            Text="Số lượng từ 0 đến 10.000"
                            ErrorMessage="Số lượng phải từ 0 đến 10.000!" ForeColor="Red" />
                        <asp:TextBox ID="txtSoLuong" runat="server" CssClass="form-control form-control-sm" />
                    </div>
                    <div class="mb-3">
                        Ảnh sản phẩm:
                        <asp:FileUpload ID="fuHinhAnh" runat="server" ClientIDMode="Static"
                            CssClass="form-control form-control-sm" onchange="xemAnh()" />
                        <asp:Image ID="imgSP" runat="server" CssClass="anhsp mt-2" Style="display:none;" ClientIDMode="Static" />
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ValidationGroup="valSP"
                        ForeColor="Red" ShowMessageBox="True" />
                    <asp:Button ID="BtnInsert" runat="server" Text="INSERT" ValidationGroup="valSP"
                        OnClick="BtnInsert_Click" CssClass="btn btn-success btn-sm" />
                    <asp:Button ID="btnUpdate" runat="server" Text="UPDATE" ValidationGroup="valSP"
                        OnClick="btnUpdate_Click" CssClass="btn btn-primary btn-sm" />
                    <asp:Button ID="BtnCancel" runat="server" Text="CANCEL" CausesValidation="false"
                        OnClick="BtnCancel_Click" CssClass="btn btn-secondary btn-sm" />
                </asp:Panel>
            </div>
        </div>
    </div>

    <script>
        function xemAnh() {
            var fu = document.getElementById('fuHinhAnh');
            var img = document.getElementById('imgSP');
            img.src = URL.createObjectURL(fu.files[0]);
            img.style.display = 'block';
        }
    </script>
</asp:Content>
```

### `QuanLySanPham.aspx.cs`

```csharp
using ShopVongTay.Models;
using System;
using System.Drawing;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class QuanLySanPham : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Quyen"] == null || Session["Quyen"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadLoaiHang();
                LoadSanPham();
                LamMoiForm();
            }
        }

        private void LoadLoaiHang()
        {
            var dsloai = csdl.LoaiVongs.OrderBy(x => x.TenLoai).ToList();
            ddlLoaiHang.DataSource = dsloai;
            ddlLoaiHang.DataTextField = "TenLoai";
            ddlLoaiHang.DataValueField = "MaLoai";
            ddlLoaiHang.DataBind();
        }

        private void LoadSanPham()
        {
            var dssp = (from sp in csdl.SanPhams
                        join lh in csdl.LoaiVongs on sp.MaLoai equals lh.MaLoai
                        select new
                        {
                            sp.MaSP,
                            sp.TenSP,
                            lh.TenLoai,
                            sp.Gia,
                            sp.SoLuong,
                            sp.HinhAnh
                        }).OrderByDescending(x => x.MaSP).ToList();

            RepeaterSP.DataSource = dssp;
            RepeaterSP.DataBind();
            lblTongSP.Text = dssp.Count.ToString();
        }

        private void LamMoiForm()
        {
            txtMaSP.Text = "";
            txtTenSP.Text = "";
            txtMoTa.Text = "";
            txtGia.Text = "";
            txtSoLuong.Text = "";
            BtnInsert.Enabled = true;
            btnUpdate.Enabled = false;
            imgSP.ImageUrl = "";
            imgSP.Style["display"] = "none";
        }

        protected void BtnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                SanPham spmoi = new SanPham();
                spmoi.TenSP = txtTenSP.Text.Trim();
                spmoi.MaLoai = int.Parse(ddlLoaiHang.SelectedValue);
                spmoi.MoTa = txtMoTa.Text.Trim();
                spmoi.Gia = decimal.Parse(txtGia.Text.Trim());
                spmoi.SoLuong = int.Parse(txtSoLuong.Text.Trim());

                if (fuHinhAnh.HasFile)
                {
                    string tenanh = fuHinhAnh.FileName;
                    fuHinhAnh.SaveAs(Server.MapPath("~/hinh_anh/") + tenanh);
                    spmoi.HinhAnh = tenanh;
                }

                csdl.SanPhams.Add(spmoi);
                csdl.SaveChanges();

                LoadSanPham();
                LamMoiForm();
                lblKQ.Text = "INSERT SUCCESS!";
                lblKQ.ForeColor = Color.Green;
            }
            catch (Exception)
            {
                lblKQ.Text = "INSERT FAIL!";
                lblKQ.ForeColor = Color.Red;
            }
        }

        protected void RepeaterSP_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int masp = int.Parse(e.CommandArgument.ToString());
            var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == masp);
            if (sp == null) return;

            if (e.CommandName == "Select")
            {
                txtMaSP.Text = sp.MaSP.ToString();
                txtTenSP.Text = sp.TenSP;
                txtMoTa.Text = sp.MoTa;
                txtGia.Text = sp.Gia.ToString("0");
                txtSoLuong.Text = sp.SoLuong.ToString();
                ddlLoaiHang.SelectedValue = sp.MaLoai.ToString();

                BtnInsert.Enabled = false;
                btnUpdate.Enabled = true;
                lblKQ.Text = "";

                if (!string.IsNullOrEmpty(sp.HinhAnh))
                {
                    imgSP.ImageUrl = "~/hinh_anh/" + sp.HinhAnh;
                    imgSP.Style["display"] = "block";
                }
                else
                {
                    imgSP.ImageUrl = "";
                    imgSP.Style["display"] = "none";
                }
            }
            else if (e.CommandName == "Delete")
            {
                var dsct = csdl.ChiTietDonHangs.Where(x => x.MaSP == masp).ToList();
                csdl.ChiTietDonHangs.RemoveRange(dsct);

                csdl.SanPhams.Remove(sp);
                csdl.SaveChanges();
                LoadSanPham();

                lblKQ.Text = "REMOVE SUCCESS!";
                lblKQ.ForeColor = Color.Green;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int masp = int.Parse(txtMaSP.Text);
            var spsua = csdl.SanPhams.FirstOrDefault(x => x.MaSP == masp);
            if (spsua != null)
            {
                spsua.TenSP = txtTenSP.Text.Trim();
                spsua.MaLoai = int.Parse(ddlLoaiHang.SelectedValue);
                spsua.MoTa = txtMoTa.Text.Trim();
                spsua.Gia = decimal.Parse(txtGia.Text.Trim());
                spsua.SoLuong = int.Parse(txtSoLuong.Text.Trim());

                if (fuHinhAnh.HasFile)
                {
                    string tenanh = fuHinhAnh.FileName;
                    fuHinhAnh.SaveAs(Server.MapPath("~/hinh_anh/") + tenanh);
                    spsua.HinhAnh = tenanh;
                }

                csdl.SaveChanges();
                LoadSanPham();
                LamMoiForm();

                lblKQ.Text = "UPDATE SUCCESS!";
                lblKQ.ForeColor = Color.Green;
            }
            else
            {
                lblKQ.Text = "UPDATE FAIL!";
                lblKQ.ForeColor = Color.Red;
            }
        }

        protected void BtnCancel_Click(object sender, EventArgs e)
        {
            LamMoiForm();
            lblKQ.Text = "";
        }
    }
}
```

---

## 5. Trang khách hàng `TrangChu.aspx` & `TrangChu.aspx.cs`

### `TrangChu.aspx` (lưới thẻ `Repeater` gọn — có thể đổi sang `ListView + DataPager` nếu muốn phân trang)

```aspx
<%@ Page Title="Trang chủ" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="TrangChu.aspx.cs" Inherits="ShopVongTay.TrangChu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row g-2 mb-4 align-items-end">
        <div class="col-md-4">
            <label class="form-label small mb-1">Loại vòng tay</label>
            <asp:DropDownList ID="ddlLoaiLoc" runat="server" CssClass="form-select form-select-sm"
                AutoPostBack="true" OnSelectedIndexChanged="ddlLoaiLoc_SelectedIndexChanged" />
        </div>
        <div class="col-md-6">
            <label class="form-label small mb-1">Tìm kiếm</label>
            <asp:TextBox ID="txtTimKiem" runat="server" CssClass="form-control form-control-sm"
                placeholder="Nhập tên vòng tay..." />
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnTim" runat="server" Text="Tìm" CssClass="btn btn-success btn-sm w-100"
                OnClick="btnTim_Click" />
        </div>
    </div>

    <div class="row g-3">
        <asp:Repeater ID="RepeaterVong" runat="server">
            <ItemTemplate>
                <div class="col-6 col-md-4 col-lg-3">
                    <div class="thesp h-100 d-flex flex-column">
                        <img src='hinh_anh/<%# Eval("HinhAnh") %>' class="anhcard" alt='<%# Eval("TenSP") %>' />
                        <div class="p-2 d-flex flex-column flex-grow-1">
                            <div class="fw-bold"><%# Eval("TenSP") %></div>
                            <div class="text-muted small mb-1"><%# Eval("TenLoai") %></div>
                            <div class="gia fw-semibold mb-2"><%# Eval("Gia", "{0:N0}") %> VNĐ</div>
                            <a href='ChiTietSanPham.aspx?id=<%# Eval("MaSP") %>'
                               class="btn btn-outline-success btn-sm mt-auto">Xem chi tiết</a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
```

### `TrangChu.aspx.cs`

```csharp
using ShopVongTay.Models;
using System;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class TrangChu : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLoai();
                LoadSanPham();
            }
        }

        private void LoadLoai()
        {
            ddlLoaiLoc.DataSource = csdl.LoaiVongs.OrderBy(x => x.TenLoai).ToList();
            ddlLoaiLoc.DataTextField = "TenLoai";
            ddlLoaiLoc.DataValueField = "MaLoai";
            ddlLoaiLoc.DataBind();
            ddlLoaiLoc.Items.Insert(0, new ListItem("-- Tất cả loại --", "0"));
        }

        private void LoadSanPham()
        {
            int maLoai = int.Parse(ddlLoaiLoc.SelectedValue);
            string tuKhoa = txtTimKiem.Text.Trim();

            var query = from sp in csdl.SanPhams
                        join lh in csdl.LoaiVongs on sp.MaLoai equals lh.MaLoai
                        select new
                        {
                            sp.MaSP,
                            sp.MaLoai,
                            sp.TenSP,
                            lh.TenLoai,
                            sp.Gia,
                            sp.HinhAnh
                        };

            if (maLoai != 0)
                query = query.Where(x => x.MaLoai == maLoai);

            if (tuKhoa != "")
                query = query.Where(x => x.TenSP.Contains(tuKhoa));

            RepeaterVong.DataSource = query.OrderByDescending(x => x.MaSP).ToList();
            RepeaterVong.DataBind();
        }

        protected void ddlLoaiLoc_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadSanPham();
        }

        protected void btnTim_Click(object sender, EventArgs e)
        {
            LoadSanPham();
        }
    }
}
```

### Biến thể phân trang `ListView + DataPager` (từ `bt1104`)

```aspx
<asp:ListView ID="ListViewSP" runat="server">
    <LayoutTemplate>
        <div class="row g-3" runat="server" id="itemPlaceholderContainer">
            <span runat="server" id="itemPlaceholder" />
        </div>
    </LayoutTemplate>
    <ItemTemplate>
        <%-- Đặt thẻ col-6 col-md-4 col-lg-3 như trên --%>
    </ItemTemplate>
</asp:ListView>
<asp:DataPager ID="DataPagerSP" runat="server" PagedControlID="ListViewSP"
    OnPreRender="DataPagerSP_PreRender" PageSize="8">
    <Fields>
        <asp:NumericPagerField ButtonType="Link" />
        <asp:NextPreviousPagerField ButtonType="Button" ShowFirstPageButton="true" ShowLastPageButton="true" />
    </Fields>
</asp:DataPager>
```

---

## 6. `Login.aspx.cs` & `Logout.aspx.cs` (Tối giản)

```csharp
using ShopVongTay.Models;
using System;
using System.Drawing;
using System.Linq;

namespace ShopVongTay
{
    public partial class Login : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string u = txtUsername.Text.Trim();
            string p = txtPassword.Text.Trim();

            var nd = csdl.NguoiDungs.FirstOrDefault(x => x.TenDangNhap == u && x.MatKhau == p);
            if (nd != null)
            {
                Session["Username"] = nd.TenDangNhap;
                Session["HoTen"] = nd.HoTen;
                Session["Quyen"] = nd.Quyen;

                if (nd.Quyen == "Admin")
                    Response.Redirect("QuanLySanPham.aspx");
                else
                    Response.Redirect("TrangChu.aspx");
            }
            else
            {
                lblKQ.Text = "Sai tài khoản hoặc mật khẩu!";
                lblKQ.ForeColor = Color.Red;
            }
        }
    }
}
```

```csharp
// Logout.aspx.cs
protected void Page_Load(object sender, EventArgs e)
{
    Session.Clear();
    Session.Abandon();
    Response.Redirect("TrangChu.aspx");
}
```
