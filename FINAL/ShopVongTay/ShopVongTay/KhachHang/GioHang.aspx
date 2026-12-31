<%@ Page Title="Giỏ hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="GioHang.aspx.cs" Inherits="ShopVongTay.GioHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h3 class="fw-semibold mb-4" style="color:#1c1917;">Giỏ hàng của bạn</h3>
    <div class="row g-4">
        <div class="col-lg-8">
            <asp:Label ID="lblTrong" runat="server" Text="Giỏ hàng đang trống. Hãy chọn một mẫu vòng tay bạn yêu thích!"
                CssClass="khungform p-5 text-center text-muted d-block mb-3" Visible="false" />

            <asp:Repeater ID="RepeaterGio" runat="server" OnItemCommand="RepeaterGio_ItemCommand">
                <ItemTemplate>
                    <div class="d-flex flex-wrap gap-3 thesp p-3 mb-2 align-items-center">
                        <img src='<%# ResolveUrl("~/hinh_anh/" + Eval("HinhAnh")) %>' class="anhsp" alt="Ảnh" />
                        <div class="flex-grow-1" style="min-width:180px;">
                            <div class="fw-semibold mb-1"><%# Eval("TenSP") %></div>
                            <div class="text-muted small mb-2">
                                Đơn giá: <%# Eval("Gia", "{0:N0}") %> VNĐ
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <asp:Button ID="btnGiam" runat="server" Text="-" CommandName="Giam"
                                    CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                                    CssClass="nutvien py-0 px-2" />
                                <span class="fw-semibold px-2"><%# Eval("SoLuong") %></span>
                                <asp:Button ID="btnTang" runat="server" Text="+" CommandName="Tang"
                                    CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                                    CssClass="nutvien py-0 px-2" />
                                <span class="gia ms-3"><%# Eval("ThanhTien", "{0:N0}") %> VNĐ</span>
                            </div>
                        </div>
                        <asp:Button ID="btnXoa" runat="server" Text="Xóa" CommandName="Delete"
                            CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                            CssClass="nutvien py-1 px-3" />
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <div class="khungform p-3 mt-3">
                <div class="d-flex justify-content-between small mb-2">
                    <span class="text-muted">Tạm tính</span>
                    <span><asp:Label ID="lblTamTinh" runat="server" Text="0" /> VNĐ</span>
                </div>
                <div class="d-flex justify-content-between small mb-2 pb-2 border-bottom">
                    <span class="text-muted">Phí vận chuyển (Miễn phí đơn từ 500.000đ)</span>
                    <span><asp:Label ID="lblPhiShip" runat="server" Text="0 VNĐ" /></span>
                </div>
                <div class="d-flex flex-wrap justify-content-between align-items-center gap-2">
                    <a href='<%= ResolveUrl("~/TrangChu.aspx") %>' class="nutvien">‹ Tiếp tục mua sắm</a>
                    <div class="fs-5 fw-semibold gia">
                        Tổng thanh toán: <asp:Label ID="lblTongTien" runat="server" Text="0" /> VNĐ
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-4">
            <asp:Label ID="lblKQ" runat="server" Text="" CssClass="fw-semibold small d-block mb-2" />
            <asp:HyperLink ID="lnkHoaDon" runat="server" Visible="false" CssClass="nutvien w-100 text-center mb-3" Text="Xem / In hóa đơn đơn vừa đặt" />

            <asp:Panel ID="PanelDatHang" runat="server" CssClass="khungform p-4">
                <h5 class="fw-semibold mb-3">Thông tin đặt hàng</h5>
                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Họ tên khách hàng</label>
                    <asp:RequiredFieldValidator ID="rfvTenKhach" runat="server" ControlToValidate="txtTenKhach"
                        ValidationGroup="valDH" Text="*" ErrorMessage="Vui lòng nhập họ tên!" ForeColor="Red" />
                    <asp:TextBox ID="txtTenKhach" runat="server" CssClass="form-control form-control-sm" />
                </div>
                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Số điện thoại</label>
                    <asp:RequiredFieldValidator ID="rfvSDT" runat="server" ControlToValidate="txtSDT"
                        ValidationGroup="valDH" Text="*" ErrorMessage="Vui lòng nhập số điện thoại!" ForeColor="Red" />
                    <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control form-control-sm" />
                </div>
                <div class="mb-4">
                    <label class="form-label small text-muted mb-1">Địa chỉ giao hàng</label>
                    <asp:RequiredFieldValidator ID="rfvDiaChi" runat="server" ControlToValidate="txtDiaChi"
                        ValidationGroup="valDH" Text="*" ErrorMessage="Vui lòng nhập địa chỉ!" ForeColor="Red" />
                    <asp:TextBox ID="txtDiaChi" runat="server" TextMode="MultiLine" Rows="2"
                        CssClass="form-control form-control-sm" />
                </div>

                <asp:ValidationSummary ID="vsDatHang" runat="server" ValidationGroup="valDH"
                    ForeColor="Red" ShowMessageBox="True" ShowSummary="False" />

                <asp:Button ID="btnDatHang" runat="server" Text="Xác nhận đặt hàng" ValidationGroup="valDH"
                    OnClick="btnDatHang_Click" CssClass="nutden w-100" />
            </asp:Panel>
        </div>
    </div>
</asp:Content>
