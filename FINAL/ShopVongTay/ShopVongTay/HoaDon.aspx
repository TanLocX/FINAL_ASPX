<%@ Page Title="Hóa đơn đơn hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="HoaDon.aspx.cs" Inherits="ShopVongTay.HoaDon" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3 no-print">
        <a href="javascript:history.back()" class="nutvien">‹ Quay lại</a>
        <button type="button" class="nutden" onclick="window.print();">In / Lưu PDF hóa đơn</button>
    </div>

    <div class="khungform p-4 p-md-5 mx-auto" style="max-width:780px;">
        <div class="d-flex flex-wrap justify-content-between align-items-start gap-3 pb-3 mb-4 border-bottom">
            <div>
                <h3 class="font-serif fw-bold mb-1" style="letter-spacing:1.5px;">TIỆM VÒNG TAY MỘC AN</h3>
                <div class="small text-muted">
                    Cao Lãnh, Đồng Tháp<br />
                    Điện thoại: 0939 456 789 &bull; Email: mocan.vongtay@gmail.com
                </div>
            </div>
            <div class="text-md-end">
                <div class="nhan-loai mb-1" style="color:#b08d57;">Hóa đơn bán hàng</div>
                <div class="fs-4 fw-bold">#<asp:Label ID="lblMaDH" runat="server" /></div>
                <div class="small text-muted">Ngày đặt: <asp:Label ID="lblNgayDat" runat="server" /></div>
                <div class="mt-1"><asp:Label ID="lblTrangThai" runat="server" /></div>
            </div>
        </div>

        <div class="p-3 rounded mb-4" style="background:#faf8f5;border:1px solid #ece7df;">
            <div class="nhan-loai mb-1">Thông tin người nhận</div>
            <div class="fw-semibold"><asp:Label ID="lblTenKhach" runat="server" /> &nbsp;—&nbsp; <asp:Label ID="lblSDT" runat="server" /></div>
            <div class="small text-muted mt-1">Địa chỉ giao hàng: <asp:Label ID="lblDiaChi" runat="server" /></div>
        </div>

        <div class="table-responsive mb-4">
            <table class="table table-bordered align-middle small mb-0">
                <thead style="background:#faf8f5;">
                    <tr>
                        <th style="width:48px;" class="text-center">STT</th>
                        <th>Sản phẩm</th>
                        <th class="text-end" style="width:120px;">Đơn giá</th>
                        <th class="text-center" style="width:80px;">SL</th>
                        <th class="text-end" style="width:130px;">Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="RepeaterCT" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td class="text-center"><%# Container.ItemIndex + 1 %></td>
                                <td class="fw-medium"><%# Eval("TenSP") %></td>
                                <td class="text-end"><%# Eval("DonGia", "{0:N0}") %> đ</td>
                                <td class="text-center"><%# Eval("SoLuong") %></td>
                                <td class="text-end fw-semibold"><%# Eval("ThanhTien", "{0:N0}") %> đ</td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <div class="row justify-content-end mb-4">
            <div class="col-sm-6 col-md-5">
                <div class="d-flex justify-content-between small mb-1">
                    <span class="text-muted">Tạm tính</span>
                    <span><asp:Label ID="lblTamTinh" runat="server" /> đ</span>
                </div>
                <div class="d-flex justify-content-between small mb-2 pb-2 border-bottom">
                    <span class="text-muted">Phí vận chuyển</span>
                    <span><asp:Label ID="lblPhiShip" runat="server" /></span>
                </div>
                <div class="d-flex justify-content-between fs-5 fw-bold gia">
                    <span>Tổng cộng</span>
                    <span><asp:Label ID="lblTongTien" runat="server" /> đ</span>
                </div>
            </div>
        </div>

        <div class="text-center small text-muted pt-3 border-top">
            Cảm ơn quý khách đã ủng hộ Tiệm Vòng Tay Mộc An!<br />
            Mọi thắc mắc hoặc cần chỉnh size dây, vui lòng liên hệ 0939 456 789.
        </div>
    </div>
</asp:Content>
