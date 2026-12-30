<%@ Page Title="Cửa hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="TrangChu.aspx.cs" Inherits="ShopVongTay.TrangChu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        #heroCarousel .carousel-item {
            transition: opacity 0.9s cubic-bezier(0.4, 0, 0.2, 1);
            overflow: hidden;
        }
        #heroCarousel .carousel-item img {
            transform: scale(1);
            transition: transform 3.2s ease-out;
        }
        #heroCarousel .carousel-item.active img {
            transform: scale(1.06);
        }
        #heroCarousel .carousel-control-prev,
        #heroCarousel .carousel-control-next {
            opacity: 0.35;
            transition: opacity 0.25s;
        }
        #heroCarousel:hover .carousel-control-prev,
        #heroCarousel:hover .carousel-control-next {
            opacity: 0.85;
        }
        .khung-loc {
            background: #ffffff;
            border: 1px solid #ece7df;
            border-radius: 8px;
        }
        .hang-tab {
            display: flex;
            flex-wrap: wrap;
            gap: 22px;
            padding: 0 20px;
            border-bottom: 1px solid #f0ebe2;
        }
        .tab-loai {
            display: inline-block;
            padding: 13px 2px;
            font-size: 13.5px;
            color: #57534e;
            text-decoration: none;
            border-bottom: 2px solid transparent;
            transition: all 0.2s;
            white-space: nowrap;
        }
        .tab-loai:hover {
            color: #1c1917;
        }
        .tab-loai-active {
            color: #1c1917;
            font-weight: 600;
            border-bottom-color: #b08d57;
        }
        .tab-dem {
            font-size: 12px;
            color: #a8a29e;
            font-weight: 400;
            margin-left: 3px;
        }
        .o-tim {
            border: 1px solid #d6cec2;
            border-radius: 5px;
            overflow: hidden;
            background: #faf8f5;
        }
        .o-tim:focus-within {
            border-color: #b08d57;
            background: #ffffff;
            box-shadow: 0 0 0 0.15rem rgba(176, 141, 87, 0.16);
        }
        .o-tim .input-group-text,
        .o-tim .form-control {
            border: none;
            background: transparent;
            box-shadow: none;
        }
        .o-tim .nutden {
            border-radius: 0;
            border: none;
        }
    </style>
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
                <div class="d-flex flex-wrap gap-2">
                    <a href="#bosuutap" class="nutden">Xem các mẫu có sẵn</a>
                    <a href="ThietKeVong.aspx" class="nutvien">Tự thiết kế vòng</a>
                </div>
            </div>
            <div class="col-md-5">
                <div id="heroCarousel" class="carousel slide carousel-fade carousel-dark bg-white">
                    <div class="carousel-indicators mb-2">
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active" aria-current="true"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="3"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="4"></button>
                        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="5"></button>
                    </div>
                    <div class="carousel-inner">
                        <div class="carousel-item active">
                            <img src="hinh_anh/a1.jpg" class="hero-img d-block w-100" style="object-fit:contain;background:#fff;" alt="Vòng tay mắt xích vàng đính đá" />
                        </div>
                        <div class="carousel-item">
                            <img src="hinh_anh/b1.jpg" class="hero-img d-block w-100" style="object-fit:contain;background:#fff;" alt="Lắc tay bạc dây đôi đá xanh biển" />
                        </div>
                        <div class="carousel-item">
                            <img src="hinh_anh/d1.jpg" class="hero-img d-block w-100" style="object-fit:contain;background:#fff;" alt="Vòng kiềng hở bạc đá xanh lục bảo" />
                        </div>
                        <div class="carousel-item">
                            <img src="hinh_anh/l1.jpg" class="hero-img d-block w-100" style="object-fit:contain;background:#fff;" alt="Lắc tay bạc mặt tròn halo đính đá" />
                        </div>
                        <div class="carousel-item">
                            <img src="hinh_anh/o1.jpg" class="hero-img d-block w-100" style="object-fit:contain;background:#fff;" alt="Vòng kiềng vàng đính đá tim và đá vàng" />
                        </div>
                        <div class="carousel-item">
                            <img src="hinh_anh/z1.jpg" class="hero-img d-block w-100" style="object-fit:contain;background:#fff;" alt="Lắc tay bạc tennis ngôi sao đá hồng" />
                        </div>
                    </div>
                    <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
                        <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    </button>
                </div>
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

        <div class="khung-loc mb-4">
            <asp:HiddenField ID="hfMaLoai" runat="server" Value="0" />
            <div class="hang-tab">
                <asp:Repeater ID="RepeaterLoai" runat="server" OnItemCommand="RepeaterLoai_ItemCommand">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkLoai" runat="server" CommandName="ChonLoai"
                            CommandArgument='<%# Eval("MaLoai") %>'
                            CssClass='<%# LayClassTab(Eval("MaLoai")) %>'>
                            <%# Eval("TenLoai") %><span class="tab-dem">(<%# Eval("SoSP") %>)</span>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <div class="p-3">
                <div class="row g-2 align-items-center">
                    <div class="col-lg-5">
                        <div class="input-group input-group-sm o-tim">
                            <span class="input-group-text text-muted ps-3 pe-1">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <circle cx="11" cy="11" r="8"></circle>
                                    <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                                </svg>
                            </span>
                            <asp:TextBox ID="txtTimKiem" runat="server" CssClass="form-control form-control-sm"
                                placeholder="Tìm tên vòng tay..." />
                            <asp:Button ID="btnTim" runat="server" Text="Tìm" CssClass="nutden py-1 px-3"
                                OnClick="btnTim_Click" />
                        </div>
                    </div>
                    <div class="col-6 col-md-4 col-lg-2">
                        <asp:DropDownList ID="ddlKhoangGia" runat="server" CssClass="form-select form-select-sm"
                            AutoPostBack="true" OnSelectedIndexChanged="BoLoc_Changed">
                            <asp:ListItem Text="Tất cả giá" Value="" />
                            <asp:ListItem Text="Dưới 300k" Value="duoi300" />
                            <asp:ListItem Text="300k – 500k" Value="300-500" />
                            <asp:ListItem Text="Trên 500k" Value="tren500" />
                        </asp:DropDownList>
                    </div>
                    <div class="col-6 col-md-4 col-lg-2">
                        <asp:DropDownList ID="ddlSapXep" runat="server" CssClass="form-select form-select-sm"
                            AutoPostBack="true" OnSelectedIndexChanged="BoLoc_Changed">
                            <asp:ListItem Text="Mới nhất" Value="moi" />
                            <asp:ListItem Text="Giá tăng dần" Value="tang" />
                            <asp:ListItem Text="Giá giảm dần" Value="giam" />
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-4 col-lg-3 d-flex align-items-center justify-content-lg-end gap-3">
                        <asp:CheckBox ID="chkConHang" runat="server" Text=" Còn hàng"
                            AutoPostBack="true" OnCheckedChanged="BoLoc_Changed" CssClass="small text-muted text-nowrap" />
                        <asp:LinkButton ID="btnXoaLoc" runat="server" Visible="false" OnClick="btnXoaLoc_Click"
                            CssClass="small text-decoration-none text-nowrap" Style="color:#b08d57;font-weight:500;">
                            ✕ Xóa lọc
                        </asp:LinkButton>
                    </div>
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

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var el = document.getElementById('heroCarousel');
            var c = new bootstrap.Carousel(el, { interval: 2800, pause: false, ride: 'carousel' });
            c.cycle();
        });
    </script>
</asp:Content>
