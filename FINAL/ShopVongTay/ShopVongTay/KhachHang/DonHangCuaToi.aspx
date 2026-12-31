<%@ Page Title="Đơn hàng của tôi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="DonHangCuaToi.aspx.cs" Inherits="ShopVongTay.DonHangCuaToi" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-semibold mb-1" style="color:#1c1917;">Đơn hàng của tôi</h3>
            <div class="text-muted small">Theo dõi lịch sử và trạng thái các đơn hàng bạn đã đặt</div>
        </div>
        <a href='<%= ResolveUrl("~/TrangChu.aspx") %>' class="nutvien">‹ Tiếp tục mua sắm</a>
    </div>

    <div class="khungform overflow-hidden">
        <div class="table-responsive">
            <asp:Repeater ID="RepeaterDonHang" runat="server">
                <HeaderTemplate>
                    <table class="table table-hover align-middle mb-0">
                        <thead style="background:#faf8f5;border-bottom:1px solid #ece7df;">
                            <tr class="nhan-loai">
                                <th class="ps-3 py-3">Mã ĐH</th>
                                <th class="py-3">Ngày đặt</th>
                                <th class="py-3">Người nhận</th>
                                <th class="py-3">Trạng thái</th>
                                <th class="py-3 text-end">Phí ship</th>
                                <th class="py-3 text-end">Tổng tiền</th>
                                <th class="pe-3 py-3 text-end">Hóa đơn</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr class="small">
                        <td class="ps-3 fw-semibold">#<%# Eval("MaDH") %></td>
                        <td><%# Eval("NgayDat", "{0:dd/MM/yyyy HH:mm}") %></td>
                        <td><%# Eval("TenKhach") %> &bull; <span class="text-muted"><%# Eval("SoDienThoai") %></span></td>
                        <td><span class='<%# LayMauTrangThai(Eval("TrangThai").ToString()) %>'><%# Eval("TrangThai") %></span></td>
                        <td class="text-end"><%# Convert.ToDecimal(Eval("PhiShip")) == 0 ? "Miễn phí" : string.Format("{0:N0} đ", Eval("PhiShip")) %></td>
                        <td class="text-end gia fw-semibold"><%# Eval("TongTien", "{0:N0}") %> đ</td>
                        <td class="pe-3 text-end"><a href='<%# ResolveUrl("~/KhachHang/HoaDon.aspx?id=" + Eval("MaDH")) %>' class="nutvien py-1 px-2" style="font-size:12px;">Xem / In</a></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
        <asp:Label ID="lblTrong" runat="server" Visible="false"
            Text="Bạn chưa có đơn hàng nào." CssClass="d-block p-5 text-center text-muted" />
    </div>
</asp:Content>
