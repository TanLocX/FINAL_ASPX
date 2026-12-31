<%@ Page Title="Chi tiết sản phẩm" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="ChiTietSanPham.aspx.cs" Inherits="ShopVongTay.ChiTietSanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <nav class="small text-muted mb-3">
        <a href='<%= ResolveUrl("~/TrangChu.aspx") %>' class="text-decoration-none text-muted">Cửa hàng</a>
        <span class="mx-2">/</span>
        <asp:Label ID="lblLoaiNav" runat="server" />
        <span class="mx-2">/</span>
        <span class="text-dark"><asp:Label ID="lblTenNav" runat="server" /></span>
    </nav>

    <div class="khungform p-4 mb-5">
        <div class="row g-4 g-lg-5 align-items-start">
            <div class="col-md-6">
                <div class="border rounded bg-white text-center overflow-hidden mx-auto" style="max-width:460px;height:440px;">
                    <asp:Image ID="imgSP" runat="server" ClientIDMode="Static"
                        CssClass="w-100 h-100" Style="object-fit: cover;" />
                </div>
                <asp:Panel ID="PanelAnhPhu" runat="server" Visible="false" CssClass="d-flex justify-content-center flex-wrap gap-2 mt-3">
                    <asp:Repeater ID="RepeaterAnh" runat="server">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl("~/hinh_anh/" + Container.DataItem) %>'
                                class='anhnho <%# Container.ItemIndex == 0 ? "anhnho-active" : "" %>'
                                onclick="doiAnh(this)" alt="Ảnh phụ" />
                        </ItemTemplate>
                    </asp:Repeater>
                </asp:Panel>
            </div>

            <div class="col-md-6">
                <asp:HiddenField ID="hfMaSP" runat="server" />
                <div class="nhan-loai mb-2" style="color:#b08d57;">
                    <asp:Label ID="lblLoai" runat="server" />
                </div>
                <h2 class="fw-semibold mb-3" style="color:#1c1917;line-height:1.3;">
                    <asp:Label ID="lblTenSP" runat="server" />
                </h2>
                <div class="gia fs-3 mb-3">
                    <asp:Label ID="lblGia" runat="server" /> VNĐ
                </div>
                <div class="small text-muted mb-3">
                    Tình trạng: <span class="text-dark fw-semibold"><asp:Label ID="lblSoLuong" runat="server" /></span>
                </div>
                <p class="text-muted mb-4" style="line-height:1.75;">
                    <asp:Label ID="lblMoTa" runat="server" />
                </p>

                <div class="mb-3" style="max-width: 190px;">
                    <label class="form-label small text-muted mb-1">Số lượng mua</label>
                    <asp:RequiredFieldValidator ID="rfvSLMua" runat="server" ControlToValidate="txtSoLuongMua"
                        ValidationGroup="valMua" Text="*" ErrorMessage="Vui lòng nhập số lượng!" ForeColor="Red" />
                    <asp:RangeValidator ID="rvSLMua" runat="server" ControlToValidate="txtSoLuongMua"
                        ValidationGroup="valMua" Type="Integer" MinimumValue="1" MaximumValue="100"
                        Text="Từ 1 đến 100" ErrorMessage="Số lượng mua từ 1 đến 100!" ForeColor="Red" />
                    <asp:TextBox ID="txtSoLuongMua" runat="server" Text="1" CssClass="form-control form-control-sm" />
                </div>

                <asp:ValidationSummary ID="vsMua" runat="server" ValidationGroup="valMua"
                    ForeColor="Red" ShowMessageBox="True" ShowSummary="False" />

                <div class="d-flex flex-wrap gap-2 mb-3">
                    <asp:Button ID="btnThemGio" runat="server" Text="Thêm vào giỏ hàng"
                        ValidationGroup="valMua" OnClick="btnThemGio_Click" CssClass="nutden px-4" />
                    <a href='<%= ResolveUrl("~/KhachHang/GioHang.aspx") %>' class="nutvien">Xem giỏ hàng</a>
                </div>

                <asp:Label ID="lblKQ" runat="server" CssClass="fw-semibold small d-block mb-3" />

                <div class="border-top pt-3 mt-3 small text-muted" style="line-height:2;">
                    <div>• Miễn phí giao hàng cho đơn từ 500.000đ (dưới 500.000đ phí ship 30.000đ)</div>
                    <div>• Kiểm tra hàng trước khi thanh toán</div>
                    <div>• Hỗ trợ chỉnh size dây miễn phí</div>
                </div>
            </div>
        </div>
    </div>

    <asp:Panel ID="PanelLienQuan" runat="server" CssClass="mt-4">
        <div class="d-flex justify-content-between align-items-end mb-3">
            <h4 class="mb-0 fw-semibold" style="color:#1c1917;">Sản phẩm cùng loại</h4>
            <a href='<%= ResolveUrl("~/TrangChu.aspx") %>' class="menu-link small">Xem tất cả ›</a>
        </div>
        <div class="row g-3 g-md-4">
            <asp:Repeater ID="RepeaterLienQuan" runat="server">
                <ItemTemplate>
                    <div class="col-6 col-md-3">
                        <div class="thesp h-100 d-flex flex-column">
                            <a href='ChiTietSanPham.aspx?id=<%# Eval("MaSP") %>' class="khunganh d-block">
                                <img src='<%# ResolveUrl("~/hinh_anh/" + Eval("HinhAnh")) %>' class="anhcard" alt='<%# Eval("TenSP") %>' />
                            </a>
                            <div class="p-3 d-flex flex-column flex-grow-1 text-center">
                                <a href='ChiTietSanPham.aspx?id=<%# Eval("MaSP") %>' class="ten-sp-card text-decoration-none mb-2">
                                    <%# Eval("TenSP") %>
                                </a>
                                <div class="gia mt-auto"><%# Eval("Gia", "{0:N0}") %> VNĐ</div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </asp:Panel>

    <script>
        // @ts-nocheck
        function doiAnh(el) {
            document.getElementById('imgSP').src = el.src;
            var ds = document.querySelectorAll('.anhnho');
            for (var i = 0; i < ds.length; i++) {
                ds[i].classList.remove('anhnho-active');
            }
            el.classList.add('anhnho-active');
        }
    </script>
</asp:Content>
