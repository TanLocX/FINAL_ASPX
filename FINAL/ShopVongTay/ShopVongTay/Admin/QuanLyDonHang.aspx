<%@ Page Title="Quản lý đơn hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="QuanLyDonHang.aspx.cs" Inherits="ShopVongTay.QuanLyDonHang" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="uc" TagName="AdminNav" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .anh-don-nho {
            width: 38px;
            height: 38px;
            object-fit: contain;
            background: #fcfbf9;
            border: 1px solid #ece7df;
            border-radius: 6px;
        }
        .anh-ct-don {
            width: 60px;
            height: 60px;
            min-width: 60px;
            object-fit: contain;
            background: #fcfbf9;
            border: 1px solid #ece7df;
            border-radius: 6px;
            cursor: zoom-in;
            transition: border-color 0.15s;
        }
        .anh-ct-don:hover {
            border-color: #b08d57;
        }
        .badge-tk {
            display: inline-block;
            font-size: 10.5px;
            font-weight: 600;
            padding: 1px 6px;
            border: 1px solid #e6d3ad;
            background: #faf4e8;
            color: #7c5c2b;
            white-space: nowrap;
        }
        .badge-them-sp {
            position: absolute;
            right: -5px;
            bottom: -4px;
            background: #1c1917;
            color: #fff;
            font-size: 9.5px;
            font-weight: 600;
            padding: 0 4px;
            border-radius: 4px;
            line-height: 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="mb-4 pb-3 border-bottom">
        <uc:AdminNav ID="AdminNav1" runat="server" ActiveTab="DonHang" />
    </div>

    <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-3">
        <div>
            <h3 class="fw-semibold mb-1" style="color:#1c1917;">Quản lý đơn hàng</h3>
            <div class="text-muted small">Xem chi tiết đơn hàng, cập nhật trạng thái giao hàng và in hóa đơn</div>
        </div>
        <asp:DropDownList ID="ddlLocTrangThai" runat="server" CssClass="form-select form-select-sm"
            Style="width:200px;" AutoPostBack="true" OnSelectedIndexChanged="ddlLocTrangThai_SelectedIndexChanged">
            <asp:ListItem Text="-- Tất cả trạng thái --" Value="" />
            <asp:ListItem Text="Chờ xác nhận" Value="Chờ xác nhận" />
            <asp:ListItem Text="Đang giao" Value="Đang giao" />
            <asp:ListItem Text="Hoàn thành" Value="Hoàn thành" />
            <asp:ListItem Text="Đã hủy" Value="Đã hủy" />
        </asp:DropDownList>
    </div>

    <asp:Label ID="lblKQ" runat="server" CssClass="small fw-semibold d-block mb-2" />

    <div class="row g-4 align-items-start">
        <div class="col-lg-7">
            <div class="khungform overflow-hidden">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead style="background:#faf8f5;border-bottom:1px solid #ece7df;">
                            <tr class="nhan-loai">
                                <th class="ps-3 py-3">Mã</th>
                                <th class="py-3">Khách hàng</th>
                                <th class="py-3">Ngày đặt</th>
                                <th class="py-3">Trạng thái</th>
                                <th class="py-3 text-end">Tổng tiền</th>
                                <th class="pe-3 py-3 text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="RepeaterDH" runat="server" OnItemCommand="RepeaterDH_ItemCommand">
                                <ItemTemplate>
                                    <tr class="small">
                                        <td class="ps-3 fw-semibold">
                                            <div class="d-flex align-items-center gap-2">
                                                <div class="position-relative flex-shrink-0">
                                                    <img src='<%# ResolveUrl("~/hinh_anh/" + Eval("AnhDaiDien")) %>' class="anh-don-nho" alt="Sản phẩm" />
                                                    <%# Convert.ToInt32(Eval("SoMatHang")) > 1 ? "<span class=\"badge-them-sp\">+" + (Convert.ToInt32(Eval("SoMatHang")) - 1) + "</span>" : "" %>
                                                </div>
                                                <span>#<%# Eval("MaDH") %></span>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="fw-medium">
                                                <%# Eval("TenKhach") %>
                                                <%# (bool)Eval("CoThietKe") ? " <span class=\"badge-tk\">Tự thiết kế</span>" : "" %>
                                            </div>
                                            <div class="text-muted" style="font-size:11.5px;"><%# Eval("SoDienThoai") %></div>
                                        </td>
                                        <td><%# Eval("NgayDat", "{0:dd/MM/yyyy}") %></td>
                                        <td><span class='<%# LayMauTrangThai(Eval("TrangThai").ToString()) %>'><%# Eval("TrangThai") %></span></td>
                                        <td class="text-end gia text-nowrap"><%# Eval("TongTien", "{0:N0}") %> đ</td>
                                        <td class="pe-3 text-end text-nowrap">
                                            <asp:Button ID="btnXem" runat="server" Text="Chi tiết" CommandName="Xem"
                                                CommandArgument='<%# Eval("MaDH") %>' CausesValidation="false"
                                                CssClass="nutvien py-1 px-2 me-1" Style="font-size:12px;" />
                                            <a href='<%# ResolveUrl("~/KhachHang/HoaDon.aspx?id=" + Eval("MaDH")) %>' class="nutvien py-1 px-2" style="font-size:12px;">In</a>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="col-lg-5">
            <asp:Panel ID="PanelCho" runat="server" CssClass="khungform p-4 text-center text-muted small">
                Chọn một đơn hàng bên trái để xem chi tiết sản phẩm và cập nhật trạng thái.
            </asp:Panel>

            <asp:Panel ID="PanelChiTiet" runat="server" Visible="false" CssClass="khungform p-4">
                <asp:HiddenField ID="hfMaDH" runat="server" />
                <div class="d-flex justify-content-between align-items-center pb-2 mb-3 border-bottom">
                    <h5 class="fw-semibold mb-0">Đơn hàng #<asp:Label ID="lblMaDH" runat="server" /></h5>
                    <asp:HyperLink ID="lnkInHoaDon" runat="server" CssClass="nutvien py-1 px-2" Style="font-size:12px;" Text="In hóa đơn" />
                </div>

                <div class="small mb-3">
                    <div><strong>Khách hàng:</strong> <asp:Label ID="lblKhach" runat="server" /></div>
                    <div><strong>SĐT:</strong> <asp:Label ID="lblSDT" runat="server" /></div>
                    <div><strong>Địa chỉ:</strong> <asp:Label ID="lblDiaChi" runat="server" /></div>
                    <div><strong>Ngày đặt:</strong> <asp:Label ID="lblNgayDat" runat="server" /></div>
                </div>

                <table class="table table-sm table-bordered small mb-3">
                    <thead style="background:#faf8f5;">
                        <tr>
                            <th>Sản phẩm</th>
                            <th class="text-center">SL</th>
                            <th class="text-end">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="RepeaterCT" runat="server">
                            <ItemTemplate>
                                <tr class="align-middle">
                                    <td>
                                        <div class="d-flex align-items-start gap-2">
                                            <img src='<%# ResolveUrl("~/hinh_anh/" + Eval("HinhAnh")) %>' class="anh-ct-don"
                                                alt='<%# Eval("TenSP") %>'
                                                data-ten='<%# HttpUtility.HtmlAttributeEncode(Convert.ToString(Eval("TenSP"))) %>'
                                                title="Bấm để phóng to ảnh"
                                                onclick="phongToAnh(this);" />
                                            <div>
                                                <div class="fw-medium text-dark">
                                                    <%# Eval("TenSP") %>
                                                    <%# (bool)Eval("LaThietKe") ? " <span class=\"badge-tk\">Tự thiết kế</span>" : "" %>
                                                </div>
                                                <%# (bool)Eval("LaThietKe") ? "<div class=\"text-muted mt-1\" style=\"font-size:11px;line-height:1.4;\">" + Server.HtmlEncode(LayMoTaThietKe(Eval("MoTa"))) + "</div>" : "" %>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="text-center"><%# Eval("SoLuong") %></td>
                                    <td class="text-end text-nowrap"><%# Eval("ThanhTien", "{0:N0}") %> đ</td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>

                <div class="d-flex justify-content-between small mb-1">
                    <span class="text-muted">Phí ship</span>
                    <span><asp:Label ID="lblPhiShip" runat="server" /></span>
                </div>
                <div class="d-flex justify-content-between fw-bold gia mb-3 pb-3 border-bottom">
                    <span>Tổng thanh toán</span>
                    <span><asp:Label ID="lblTongTien" runat="server" /> đ</span>
                </div>

                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Cập nhật trạng thái đơn hàng</label>
                    <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select form-select-sm">
                        <asp:ListItem Text="Chờ xác nhận" Value="Chờ xác nhận" />
                        <asp:ListItem Text="Đang giao" Value="Đang giao" />
                        <asp:ListItem Text="Hoàn thành" Value="Hoàn thành" />
                        <asp:ListItem Text="Đã hủy" Value="Đã hủy" />
                    </asp:DropDownList>
                </div>
                <asp:Button ID="btnCapNhat" runat="server" Text="Lưu trạng thái"
                    OnClick="btnCapNhat_Click" CssClass="nutden w-100" />
            </asp:Panel>
        </div>
    </div>

    <div class="modal fade" id="modalXemAnh" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content" style="border:1px solid #ece7df;">
                <div class="modal-header py-2" style="background:#faf8f5;border-bottom:1px solid #ece7df;">
                    <h6 class="modal-title fw-semibold mb-0" id="modalXemAnhTen"></h6>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                </div>
                <div class="modal-body text-center p-4" style="background:#fcfbf9;">
                    <img id="modalXemAnhImg" src="" alt="Xem ảnh lớn" class="img-fluid" style="max-height:460px;object-fit:contain;" />
                </div>
            </div>
        </div>
    </div>

    <script>
        // @ts-nocheck
        function phongToAnh(imgEl) {
            var src = imgEl.getAttribute('src');
            var ten = imgEl.getAttribute('data-ten') || 'Ảnh sản phẩm';
            document.getElementById('modalXemAnhImg').src = src;
            document.getElementById('modalXemAnhTen').textContent = ten;
            var modal = new bootstrap.Modal(document.getElementById('modalXemAnh'));
            modal.show();
        }
    </script>
</asp:Content>
