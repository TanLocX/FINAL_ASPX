<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs" Inherits="ShopVongTay.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row justify-content-center py-4">
        <div class="col-md-5 col-lg-4">
            <div class="khungform p-4 p-md-5">
                <div class="text-center mb-4">
                    <div class="nhan-loai mb-1" style="color:#b08d57;">Tiệm Vòng Tay Mộc An</div>
                    <h3 class="fw-semibold mb-0" style="color:#1c1917;">Đăng nhập</h3>
                </div>

                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Tên đăng nhập</label>
                    <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="txtUsername"
                        ValidationGroup="valLogin" Text="*" ErrorMessage="Vui lòng nhập tên đăng nhập!" ForeColor="Red" />
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control form-control-sm" />
                </div>

                <div class="mb-4">
                    <label class="form-label small text-muted mb-1">Mật khẩu</label>
                    <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword"
                        ValidationGroup="valLogin" Text="*" ErrorMessage="Vui lòng nhập mật khẩu!" ForeColor="Red" />
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control form-control-sm" />
                </div>

                <asp:ValidationSummary ID="vsLogin" runat="server" ValidationGroup="valLogin"
                    ForeColor="Red" ShowMessageBox="True" ShowSummary="False" />

                <asp:Button ID="btnLogin" runat="server" Text="Đăng nhập" ValidationGroup="valLogin"
                    OnClick="btnLogin_Click" CssClass="nutden w-100 mb-3" />

                <asp:Label ID="lblKQ" runat="server" CssClass="fw-semibold small d-block text-center mb-3" />

                <div class="text-center small text-muted mb-3">
                    Chưa có tài khoản? <a href='<%= ResolveUrl("~/TaiKhoan/DangKy.aspx") %>' style="color:#b08d57;" class="fw-semibold text-decoration-none">Đăng ký ngay</a>
                </div>

                <div class="p-2 rounded small text-muted text-center" style="background:#faf8f5;border:1px solid #ece7df;">
                    Tài khoản mẫu: <strong>admin / 123</strong> &bull; <strong>user / 123</strong>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
