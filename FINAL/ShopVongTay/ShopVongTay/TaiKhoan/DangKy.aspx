<%@ Page Title="Đăng ký tài khoản" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="DangKy.aspx.cs" Inherits="ShopVongTay.DangKy" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row justify-content-center py-4">
        <div class="col-md-6 col-lg-5">
            <div class="khungform p-4 p-md-5">
                <div class="text-center mb-4">
                    <div class="nhan-loai mb-1" style="color:#b08d57;">Tiệm Vòng Tay Mộc An</div>
                    <h3 class="fw-semibold mb-0" style="color:#1c1917;">Đăng ký tài khoản</h3>
                </div>

                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Họ và tên</label>
                    <asp:RequiredFieldValidator ID="rfvHoTen" runat="server" ControlToValidate="txtHoTen"
                        ValidationGroup="valDK" Text="*" ErrorMessage="Vui lòng nhập họ và tên!" ForeColor="Red" />
                    <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control form-control-sm" />
                </div>

                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Tên đăng nhập</label>
                    <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="txtUsername"
                        ValidationGroup="valDK" Text="*" ErrorMessage="Vui lòng nhập tên đăng nhập!" ForeColor="Red" />
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control form-control-sm" />
                </div>

                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Mật khẩu</label>
                    <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword"
                        ValidationGroup="valDK" Text="*" ErrorMessage="Vui lòng nhập mật khẩu!" ForeColor="Red" />
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control form-control-sm" />
                </div>

                <div class="mb-4">
                    <label class="form-label small text-muted mb-1">Nhập lại mật khẩu</label>
                    <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirm"
                        ValidationGroup="valDK" Text="*" ErrorMessage="Vui lòng nhập lại mật khẩu!" ForeColor="Red" />
                    <asp:CompareValidator ID="cvConfirm" runat="server" ControlToValidate="txtConfirm"
                        ControlToCompare="txtPassword" ValidationGroup="valDK"
                        Text="Không khớp" ErrorMessage="Mật khẩu nhập lại không khớp!" ForeColor="Red" />
                    <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" CssClass="form-control form-control-sm" />
                </div>

                <asp:ValidationSummary ID="vsDK" runat="server" ValidationGroup="valDK"
                    ForeColor="Red" ShowMessageBox="True" ShowSummary="False" />

                <asp:Button ID="btnDangKy" runat="server" Text="Tạo tài khoản" ValidationGroup="valDK"
                    OnClick="btnDangKy_Click" CssClass="nutden w-100 mb-3" />

                <asp:Label ID="lblKQ" runat="server" CssClass="fw-semibold small d-block text-center mb-2" />

                <div class="text-center small text-muted">
                    Đã có tài khoản? <a href='<%= ResolveUrl("~/TaiKhoan/Login.aspx") %>' style="color:#b08d57;" class="fw-semibold text-decoration-none">Đăng nhập</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
