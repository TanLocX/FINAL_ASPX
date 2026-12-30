<%@ Page Title="Quản lý đơn hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="QuanLyDonHang.aspx.cs" Inherits="ShopVongTay.QuanLyDonHang" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="uc" TagName="AdminNav" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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
                                        <td class="ps-3 fw-semibold">#<%# Eval("MaDH") %></td>
                                        <td>
                                            <div class="fw-medium"><%# Eval("TenKhach") %></div>
                                            <div class="text-muted" style="font-size:11.5px;"><%# Eval("SoDienThoai") %></div>
                                        </td>
                                        <td><%# Eval("NgayDat", "{0:dd/MM/yyyy}") %></td>
                                        <td><span class='<%# LayMauTrangThai(Eval("TrangThai").ToString()) %>'><%# Eval("TrangThai") %></span></td>
                                        <td class="text-end gia text-nowrap"><%# Eval("TongTien", "{0:N0}") %> đ</td>
                                        <td class="pe-3 text-end text-nowrap">
                                            <asp:Button ID="btnXem" runat="server" Text="Chi tiết" CommandName="Xem"
                                                CommandArgument='<%# Eval("MaDH") %>' CausesValidation="false"
                                                CssClass="nutvien py-1 px-2 me-1" Style="font-size:12px;" />
                                            <a href='HoaDon.aspx?id=<%# Eval("MaDH") %>' class="menu-link small">In</a>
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
                                <tr>
                                    <td><%# Eval("TenSP") %></td>
                                    <td class="text-center"><%# Eval("SoLuong") %></td>
                                    <td class="text-end"><%# Eval("ThanhTien", "{0:N0}") %> đ</td>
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
</asp:Content>
