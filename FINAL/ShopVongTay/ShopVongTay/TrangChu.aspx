<%@ Page Title="Cửa hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="TrangChu.aspx.cs" Inherits="ShopVongTay.TrangChu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="hero mb-4">
        <div class="row g-0 align-items-center">
            <div class="col-md-7 p-4 p-lg-5">
                <div class="nhan-loai mb-2" style="color:#b08d57;">Tiệm vòng tay Mộc An &bull; Cao Lãnh</div>
                <h1 class="display-6 fw-semibold mb-3" style="color:#1c1917;line-height:1.25;">
                    Vòng tay bạc, đá tự nhiên &amp; charm thủ công
                </h1>
                <p class="text-muted mb-4" style="max-width:460px;line-height:1.7;">
                    Ảnh chụp thật từng mẫu, đủ kiểu dễ phối đồ hằng ngày cho nam và nữ. Miễn phí giao hàng cho đơn từ 500.000đ.
                </p>
                <a href="#bosuutap" class="nutden">Xem các mẫu có sẵn</a>
            </div>
            <div class="col-md-5">
                <img src="hinh_anh/a1.jpg" class="hero-img" alt="Vòng tay Mộc An" />
            </div>
        </div>
    </section>

    <section id="bosuutap" class="pt-2">
        <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-3">
            <div>
                <h3 class="mb-1 fw-semibold" style="color:#1c1917;">Tất cả sản phẩm</h3>
                <div class="text-muted small">
                    Hiển thị <asp:Label ID="lblTong" runat="server" Text="0" CssClass="fw-semibold text-dark" /> mẫu vòng tay
                </div>
            </div>
        </div>

        <div class="khungform p-3 mb-4">
            <div class="row g-2 align-items-end">
                <div class="col-md-3">
                    <label class="form-label small text-muted mb-1">Loại vòng tay</label>
                    <asp:DropDownList ID="ddlLoaiLoc" runat="server" CssClass="form-select form-select-sm"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlLoaiLoc_SelectedIndexChanged" />
                </div>
                <div class="col-md-3">
                    <label class="form-label small text-muted mb-1">Sắp xếp theo</label>
                    <asp:DropDownList ID="ddlSapXep" runat="server" CssClass="form-select form-select-sm"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlSapXep_SelectedIndexChanged">
                        <asp:ListItem Text="Mới nhất" Value="moi" />
                        <asp:ListItem Text="Giá tăng dần" Value="tang" />
                        <asp:ListItem Text="Giá giảm dần" Value="giam" />
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label small text-muted mb-1">Tìm kiếm</label>
                    <asp:TextBox ID="txtTimKiem" runat="server" CssClass="form-control form-control-sm"
                        placeholder="Nhập tên vòng tay..." />
                </div>
                <div class="col-md-2">
                    <asp:Button ID="btnTim" runat="server" Text="Tìm kiếm" CssClass="nutden w-100 py-1"
                        OnClick="btnTim_Click" />
                </div>
            </div>
        </div>

        <asp:ListView ID="ListViewSP" runat="server">
            <LayoutTemplate>
                <div class="row g-3 g-md-4" runat="server" id="itemPlaceholderContainer">
                    <span runat="server" id="itemPlaceholder" />
                </div>
            </LayoutTemplate>
            <ItemTemplate>
                <div class="col-6 col-md-4 col-lg-3">
                    <div class="thesp h-100 d-flex flex-column">
                        <a href='ChiTietSanPham.aspx?id=<%# Eval("MaSP") %>' class="khunganh d-block">
                            <img src='hinh_anh/<%# Eval("HinhAnh") %>' class="anhcard" alt='<%# Eval("TenSP") %>' />
                            <%# Convert.ToInt32(Eval("SoLuong")) <= 0 ? "<span class='nhan-het'>Hết hàng</span>" : "" %>
                        </a>
                        <div class="p-3 d-flex flex-column flex-grow-1 text-center">
                            <div class="nhan-loai mb-1"><%# Eval("TenLoai") %></div>
                            <a href='ChiTietSanPham.aspx?id=<%# Eval("MaSP") %>' class="ten-sp-card text-decoration-none mb-2">
                                <%# Eval("TenSP") %>
                            </a>
                            <div class="gia mb-3"><%# Eval("Gia", "{0:N0}") %> VNĐ</div>
                            <a href='ChiTietSanPham.aspx?id=<%# Eval("MaSP") %>' class="nutvien mt-auto w-100 py-1">
                                Xem chi tiết
                            </a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
            <EmptyDataTemplate>
                <div class="khungform p-5 text-center text-muted">
                    Không tìm thấy mẫu vòng tay phù hợp.
                </div>
            </EmptyDataTemplate>
        </asp:ListView>

        <div class="phantrang text-center mt-4">
            <asp:DataPager ID="DataPagerSP" runat="server" PagedControlID="ListViewSP"
                OnPreRender="DataPagerSP_PreRender" PageSize="12">
                <Fields>
                    <asp:NextPreviousPagerField ButtonType="Button" ShowFirstPageButton="false"
                        ShowPreviousPageButton="true" PreviousPageText="‹ Trước" ShowNextPageButton="false" />
                    <asp:NumericPagerField ButtonType="Link" />
                    <asp:NextPreviousPagerField ButtonType="Button" ShowPreviousPageButton="false"
                        ShowNextPageButton="true" NextPageText="Sau ›" ShowLastPageButton="false" />
                </Fields>
            </asp:DataPager>
        </div>
    </section>
</asp:Content>
