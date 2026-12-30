<%@ Page Title="Hóa đơn đơn hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="HoaDon.aspx.cs" Inherits="ShopVongTay.HoaDon" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .hd-wrap {
            max-width: 820px;
            margin: 0 auto;
        }
        .hd-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 16px;
        }
        .hd-tong {
            width: 320px;
            margin-left: auto;
        }
        .hd-table th, .hd-table td {
            padding: 10px 12px;
        }
        @page {
            size: A4 portrait;
            margin: 14mm;
        }
        @media print {
            body {
                background: #ffffff !important;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
            .container {
                max-width: 100% !important;
                width: 100% !important;
                padding: 0 !important;
                margin: 0 !important;
            }
            .hd-wrap {
                max-width: 100% !important;
                width: 100% !important;
                padding: 0 !important;
                margin: 0 !important;
                border: none !important;
                box-shadow: none !important;
            }
            .table-responsive {
                overflow: visible !important;
            }
            .hd-info, .hd-table thead {
                background: #faf8f5 !important;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3 no-print hd-wrap">
        <a href="javascript:history.back()" class="nutvien">‹ Quay lại</a>
        <button type="button" class="nutden" onclick="window.print();">In / Lưu PDF hóa đơn</button>
    </div>

    <div class="khungform p-4 p-md-5 hd-wrap">
        <div class="hd-header pb-3 mb-4 border-bottom">
            <div>
                <h3 class="font-serif fw-bold mb-1" style="letter-spacing:1.5px;color:#1c1917;">TIỆM VÒNG TAY MỘC AN</h3>
                <div class="small text-muted" style="line-height:1.7;">
                    Cao Lãnh, Đồng Tháp<br />
                    Điện thoại: 0939 456 789 &bull; Email: mocan.vongtay@gmail.com
                </div>
            </div>
            <div class="text-end flex-shrink-0">
                <div class="nhan-loai mb-1" style="color:#b08d57;">Hóa đơn bán hàng</div>
                <div class="fs-4 fw-bold text-nowrap">#<asp:Label ID="lblMaDH" runat="server" /></div>
                <div class="small text-muted text-nowrap">Ngày đặt: <asp:Label ID="lblNgayDat" runat="server" /></div>
                <div class="mt-2"><asp:Label ID="lblTrangThai" runat="server" /></div>
            </div>
        </div>

        <div class="hd-info p-3 rounded mb-4" style="background:#faf8f5;border:1px solid #ece7df;">
            <div class="nhan-loai mb-1">Thông tin người nhận</div>
            <div class="fw-semibold"><asp:Label ID="lblTenKhach" runat="server" /> &nbsp;—&nbsp; <asp:Label ID="lblSDT" runat="server" /></div>
            <div class="small text-muted mt-1">Địa chỉ giao hàng: <asp:Label ID="lblDiaChi" runat="server" /></div>
        </div>

        <div class="table-responsive mb-4">
            <table class="table table-bordered align-middle small mb-0 hd-table">
                <thead style="background:#faf8f5;">
                    <tr>
                        <th style="width:44px;" class="text-center">STT</th>
                        <th>Sản phẩm</th>
                        <th class="text-end text-nowrap" style="width:120px;">Đơn giá</th>
                        <th class="text-center text-nowrap" style="width:54px;">SL</th>
                        <th class="text-end text-nowrap" style="width:135px;">Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="RepeaterCT" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td class="text-center"><%# Container.ItemIndex + 1 %></td>
                                <td class="fw-medium"><%# Eval("TenSP") %></td>
                                <td class="text-end text-nowrap"><%# Eval("DonGia", "{0:N0}") %> đ</td>
                                <td class="text-center"><%# Eval("SoLuong") %></td>
                                <td class="text-end fw-semibold text-nowrap"><%# Eval("ThanhTien", "{0:N0}") %> đ</td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <div class="hd-tong mb-4">
            <div class="d-flex justify-content-between small mb-2">
                <span class="text-muted">Tạm tính</span>
                <span class="text-nowrap"><asp:Label ID="lblTamTinh" runat="server" /> đ</span>
            </div>
            <div class="d-flex justify-content-between small mb-2 pb-2 border-bottom">
                <span class="text-muted">Phí vận chuyển</span>
                <span class="text-nowrap"><asp:Label ID="lblPhiShip" runat="server" /></span>
            </div>
            <div class="d-flex justify-content-between align-items-baseline fs-5 fw-bold gia">
                <span class="text-nowrap">Tổng cộng</span>
                <span class="text-nowrap"><asp:Label ID="lblTongTien" runat="server" /> đ</span>
            </div>
        </div>

        <div class="text-center small text-muted pt-3 border-top" style="line-height:1.8;">
            Cảm ơn quý khách đã ủng hộ Tiệm Vòng Tay Mộc An!<br />
            Mọi thắc mắc hoặc cần chỉnh size dây, vui lòng liên hệ 0939 456 789.
        </div>
    </div>
</asp:Content>
