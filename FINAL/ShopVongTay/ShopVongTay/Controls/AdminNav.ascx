<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="AdminNav.ascx.cs" Inherits="ShopVongTay.Controls.AdminNav" %>
<div class="d-flex flex-wrap gap-2">
    <a href='<%= ResolveUrl("~/Admin/AdminDashboard.aspx") %>' class='<%= LayClass("Dashboard") %>'>Dashboard &amp; Thống kê</a>
    <a href='<%= ResolveUrl("~/Admin/QuanLySanPham.aspx") %>' class='<%= LayClass("SanPham") %>'>Quản lý sản phẩm</a>
    <a href='<%= ResolveUrl("~/Admin/QuanLyLoai.aspx") %>' class='<%= LayClass("Loai") %>'>Quản lý loại vòng</a>
    <a href='<%= ResolveUrl("~/Admin/QuanLyDonHang.aspx") %>' class='<%= LayClass("DonHang") %>'>Quản lý đơn hàng</a>
    <a href='<%= ResolveUrl("~/ThietKe/QuanLyThietKe.aspx") %>' class='<%= LayClass("ThietKe") %>'>Quản lý thiết kế</a>
    <a href='<%= ResolveUrl("~/TrangChu.aspx") %>' class="nutvien py-1 px-3">Về cửa hàng</a>
</div>
