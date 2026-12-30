<%@ Page Title="Quản lý loại vòng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="QuanLyLoai.aspx.cs" Inherits="ShopVongTay.QuanLyLoai" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="uc" TagName="AdminNav" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="mb-4 pb-3 border-bottom">
        <uc:AdminNav ID="AdminNav1" runat="server" ActiveTab="Loai" />
    </div>

    <div class="mb-3">
        <h3 class="fw-semibold mb-1" style="color:#1c1917;">Quản lý loại vòng</h3>
        <div class="text-muted small">Thêm, sửa, xóa danh mục phân loại sản phẩm</div>
    </div>

    <div class="row g-4 align-items-start">
        <div class="col-lg-7">
            <div class="khungform overflow-hidden">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead style="background:#faf8f5;border-bottom:1px solid #ece7df;">
                            <tr class="nhan-loai">
                                <th class="ps-3 py-3">Mã loại</th>
                                <th class="py-3">Tên loại vòng</th>
                                <th class="py-3 text-center">Số SP</th>
                                <th class="pe-3 py-3 text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="RepeaterLoai" runat="server" OnItemCommand="RepeaterLoai_ItemCommand">
                                <ItemTemplate>
                                    <tr class="small">
                                        <td class="ps-3 fw-semibold">#<%# Eval("MaLoai") %></td>
                                        <td class="fw-medium"><%# Eval("TenLoai") %></td>
                                        <td class="text-center"><span style="display:inline-block;font-size:12px;padding:2px 8px;border-radius:0;background:#f5efe6;color:#44403c;border:1px solid #e7e0d3;"><%# Eval("SoSP") %></span></td>
                                        <td class="pe-3 text-end text-nowrap">
                                            <asp:Button ID="btnChon" runat="server" Text="Sửa" CommandName="Chon"
                                                CommandArgument='<%# Eval("MaLoai") %>' CausesValidation="false"
                                                CssClass="nutvien py-1 px-2 me-1" Style="font-size:12px;" />
                                            <asp:Button ID="btnXoa" runat="server" Text="Xóa" CommandName="Xoa"
                                                CommandArgument='<%# Eval("MaLoai") %>' CausesValidation="false"
                                                OnClientClick="return confirm('Bạn có chắc muốn xóa loại vòng này?');"
                                                CssClass="btn btn-outline-danger btn-sm py-1 px-2" Style="font-size:12px;" />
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
            <asp:Label ID="lblKQ" runat="server" CssClass="small fw-semibold d-block mb-2" />
            <asp:Panel ID="PanelLoai" runat="server" CssClass="khungform p-4">
                <h5 class="fw-semibold mb-3 pb-2 border-bottom">
                    <asp:Label ID="lblTieuDeForm" runat="server" Text="Thêm loại vòng mới" />
                </h5>
                <div class="mb-2">
                    <label class="form-label small text-muted mb-1">Mã loại</label>
                    <asp:TextBox ID="txtMaLoai" runat="server" CssClass="form-control form-control-sm bg-light" ReadOnly="true" placeholder="Tự động" />
                </div>
                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Tên loại vòng</label>
                    <asp:RequiredFieldValidator ID="rfvTenLoai" runat="server" ControlToValidate="txtTenLoai"
                        ValidationGroup="valLoai" Text="*" ErrorMessage="Vui lòng nhập tên loại vòng!" ForeColor="Red" />
                    <asp:TextBox ID="txtTenLoai" runat="server" CssClass="form-control form-control-sm" />
                </div>
                <asp:ValidationSummary ID="vsLoai" runat="server" ValidationGroup="valLoai"
                    ForeColor="Red" ShowMessageBox="True" ShowSummary="False" />
                <div class="d-flex gap-2">
                    <asp:Button ID="BtnInsert" runat="server" Text="Thêm mới" ValidationGroup="valLoai"
                        OnClick="BtnInsert_Click" CssClass="nutden flex-grow-1 py-1" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Cập nhật" ValidationGroup="valLoai"
                        OnClick="btnUpdate_Click" CssClass="btn btn-sm flex-grow-1 py-1"
                        Style="background:#b08d57;border-color:#b08d57;color:#fff;font-weight:500;" />
                    <asp:Button ID="BtnCancel" runat="server" Text="Làm mới" CausesValidation="false"
                        OnClick="BtnCancel_Click" CssClass="nutvien py-1 px-3" />
                </div>
            </asp:Panel>
        </div>
    </div>
</asp:Content>
