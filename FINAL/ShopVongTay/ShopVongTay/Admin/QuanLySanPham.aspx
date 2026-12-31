<%@ Page Title="Quản lý vòng tay" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="QuanLySanPham.aspx.cs" Inherits="ShopVongTay.QuanLySanPham" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="uc" TagName="AdminNav" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .ton-thap, .ton-du {
            display: inline-block;
            font-size: 12px;
            padding: 2px 8px;
            border-radius: 0;
            font-weight: 400;
        }
        .ton-thap {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }
        .ton-du {
            background: #f5efe6;
            color: #44403c;
            border: 1px solid #e7e0d3;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="mb-4 pb-3 border-bottom">
        <uc:AdminNav ID="AdminNav1" runat="server" ActiveTab="SanPham" />
    </div>

    <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-3">
        <div>
            <h3 class="fw-semibold mb-1" style="color:#1c1917;">Quản lý sản phẩm</h3>
            <div class="text-muted small">Thêm, chỉnh sửa, tìm kiếm và quản lý tồn kho các mẫu vòng tay</div>
        </div>
        <span class="px-3 py-1 fw-medium small" style="display:inline-block;border-radius:0;background:#f5efe6;color:#1c1917;border:1px solid #ece7df;">
            <asp:Label ID="lblTongSP" runat="server" Text="0" /> sản phẩm
        </span>
    </div>

    <div class="row g-4 align-items-start">
        <div class="col-lg-8">
            <div class="khungform p-3 mb-3">
                <div class="row g-2 align-items-center">
                    <div class="col-md-4">
                        <asp:DropDownList ID="ddlLocLoai" runat="server" CssClass="form-select form-select-sm"
                            AutoPostBack="true" OnSelectedIndexChanged="ddlLocLoai_SelectedIndexChanged" />
                    </div>
                    <div class="col-md-6">
                        <asp:TextBox ID="txtTimAdmin" runat="server" CssClass="form-control form-control-sm"
                            placeholder="Tìm tên sản phẩm..." />
                    </div>
                    <div class="col-md-2">
                        <asp:Button ID="btnTimAdmin" runat="server" Text="Tìm" CausesValidation="false"
                            OnClick="btnTimAdmin_Click" CssClass="nutden w-100 py-1" />
                    </div>
                </div>
            </div>

            <div class="khungform overflow-hidden">
                <div class="table-responsive">
                    <asp:ListView ID="ListViewSP" runat="server" OnItemCommand="ListViewSP_ItemCommand">
                        <LayoutTemplate>
                            <table class="table table-hover align-middle mb-0">
                                <thead style="background:#faf8f5;border-bottom:1px solid #ece7df;">
                                    <tr class="nhan-loai">
                                        <th class="ps-3 py-3 fw-semibold">Sản phẩm</th>
                                        <th class="py-3 fw-semibold">Loại</th>
                                        <th class="py-3 fw-semibold text-end">Giá bán</th>
                                        <th class="py-3 fw-semibold text-center">Tồn kho</th>
                                        <th class="pe-3 py-3 fw-semibold text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr runat="server" id="itemPlaceholder" />
                                </tbody>
                            </table>
                        </LayoutTemplate>
                        <ItemTemplate>
                            <tr style="border-bottom:1px solid #f2ede5;">
                                <td class="ps-3 py-2">
                                    <div class="d-flex align-items-center gap-3">
                                        <img src='<%# ResolveUrl("~/hinh_anh/" + Eval("HinhAnh")) %>' class="rounded border flex-shrink-0"
                                            style="width:52px;height:52px;object-fit:cover;background:#fff;" alt="Ảnh" />
                                        <div>
                                            <div class="fw-medium small" style="color:#1c1917;"><%# Eval("TenSP") %></div>
                                            <div class="text-muted" style="font-size:11.5px;">Mã #<%# Eval("MaSP") %></div>
                                        </div>
                                    </div>
                                </td>
                                <td class="small text-muted"><%# Eval("TenLoai") %></td>
                                <td class="small text-end gia text-nowrap"><%# Eval("Gia", "{0:N0}") %> đ</td>
                                <td class="text-center">
                                    <span class='<%# Convert.ToInt32(Eval("SoLuong")) < 10 ? "ton-thap" : "ton-du" %>'>
                                        <%# Eval("SoLuong") %>
                                    </span>
                                </td>
                                <td class="pe-3 text-end text-nowrap">
                                    <asp:Button ID="btnSelect" runat="server" Text="Sửa" CommandName="Chon"
                                        CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                                        CssClass="nutvien py-1 px-2 me-1" Style="font-size:12px;" />
                                    <asp:Button ID="btnDelete" runat="server" Text="Xóa" CommandName="Xoa"
                                        CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                                        OnClientClick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');"
                                        CssClass="btn btn-outline-danger btn-sm py-1 px-2" Style="font-size:12px;" />
                                </td>
                            </tr>
                        </ItemTemplate>
                        <EmptyDataTemplate>
                            <div class="p-5 text-center text-muted small">
                                Không tìm thấy sản phẩm phù hợp.
                            </div>
                        </EmptyDataTemplate>
                    </asp:ListView>
                </div>
            </div>

            <div class="phantrang text-center mt-3">
                <asp:DataPager ID="DataPagerSP" runat="server" PagedControlID="ListViewSP"
                    OnPreRender="DataPagerSP_PreRender" PageSize="8">
                    <Fields>
                        <asp:NextPreviousPagerField ButtonType="Button" ShowFirstPageButton="false"
                            ShowPreviousPageButton="true" PreviousPageText="‹ Trước" ShowNextPageButton="false" />
                        <asp:NumericPagerField ButtonType="Link" />
                        <asp:NextPreviousPagerField ButtonType="Button" ShowPreviousPageButton="false"
                            ShowNextPageButton="true" NextPageText="Sau ›" ShowLastPageButton="false" />
                    </Fields>
                </asp:DataPager>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="sticky-top" style="top: 88px;">
                <asp:Label ID="lblKQ" runat="server" Text="" CssClass="small fw-semibold d-block mb-2" />
                <asp:Panel ID="PanelSP" runat="server" CssClass="khungform p-4">
                    <h5 class="fw-semibold mb-3 pb-2 border-bottom">
                        <asp:Label ID="lblTieuDeForm" runat="server" Text="Thêm sản phẩm mới" />
                    </h5>

                    <div class="row g-2 mb-2">
                        <div class="col-4">
                            <label class="form-label small text-muted mb-1">Mã SP</label>
                            <asp:TextBox ID="txtMaSP" runat="server" CssClass="form-control form-control-sm bg-light" ReadOnly="true" placeholder="Tự động" />
                        </div>
                        <div class="col-8">
                            <label class="form-label small text-muted mb-1">Loại vòng</label>
                            <asp:DropDownList ID="ddlLoaiHang" runat="server" CssClass="form-select form-select-sm" />
                        </div>
                    </div>

                    <div class="mb-2">
                        <label class="form-label small text-muted mb-1">Tên vòng tay</label>
                        <asp:RequiredFieldValidator ID="rfvTenSP" runat="server" ControlToValidate="txtTenSP"
                            ValidationGroup="valSP" Text="*" ErrorMessage="Tên sản phẩm không được rỗng!" ForeColor="Red" />
                        <asp:TextBox ID="txtTenSP" runat="server" CssClass="form-control form-control-sm" />
                    </div>

                    <div class="row g-2 mb-2">
                        <div class="col-7">
                            <label class="form-label small text-muted mb-1">Giá tiền (VNĐ)</label>
                            <asp:RequiredFieldValidator ID="rfvGia" runat="server" ControlToValidate="txtGia"
                                ValidationGroup="valSP" Text="*" ErrorMessage="Giá tiền không được rỗng!" ForeColor="Red" />
                            <asp:RangeValidator ID="rvGia" runat="server" ControlToValidate="txtGia"
                                ValidationGroup="valSP" Type="Double" MinimumValue="1000" MaximumValue="100000000"
                                Text="*" ErrorMessage="Giá tiền phải từ 1.000 đến 100.000.000!" ForeColor="Red" />
                            <asp:TextBox ID="txtGia" runat="server" CssClass="form-control form-control-sm" />
                        </div>
                        <div class="col-5">
                            <label class="form-label small text-muted mb-1">Số lượng</label>
                            <asp:RequiredFieldValidator ID="rfvSoLuong" runat="server" ControlToValidate="txtSoLuong"
                                ValidationGroup="valSP" Text="*" ErrorMessage="Số lượng không được rỗng!" ForeColor="Red" />
                            <asp:RangeValidator ID="rvSoLuong" runat="server" ControlToValidate="txtSoLuong"
                                ValidationGroup="valSP" Type="Integer" MinimumValue="0" MaximumValue="10000"
                                Text="*" ErrorMessage="Số lượng phải từ 0 đến 10.000!" ForeColor="Red" />
                            <asp:TextBox ID="txtSoLuong" runat="server" CssClass="form-control form-control-sm" />
                        </div>
                    </div>

                    <div class="mb-2">
                        <label class="form-label small text-muted mb-1">Mô tả</label>
                        <asp:TextBox ID="txtMoTa" runat="server" TextMode="MultiLine" Rows="2"
                            CssClass="form-control form-control-sm" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label small text-muted mb-1">Ảnh sản phẩm</label>
                        <div class="p-3 rounded text-center" style="background:#faf8f5;border:1px solid #ece7df;">
                            <div class="rounded border bg-white d-flex align-items-center justify-content-center mx-auto mb-3 overflow-hidden"
                                style="width:180px;height:180px;border-color:#ece7df !important;">
                                <asp:Image ID="imgSP" runat="server" ClientIDMode="Static"
                                    Style="width:180px;height:180px;object-fit:cover;display:none;" />
                            </div>
                            <asp:FileUpload ID="fuHinhAnh" runat="server" ClientIDMode="Static"
                                CssClass="form-control form-control-sm" onchange="xemAnh()" />
                            <div class="text-muted mt-2" style="font-size:11.5px;">Chọn file ảnh mới để xem trước</div>
                        </div>
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ValidationGroup="valSP"
                        ForeColor="Red" ShowMessageBox="True" ShowSummary="False" />

                    <div class="d-flex gap-2">
                        <asp:Button ID="BtnInsert" runat="server" Text="Thêm mới" ValidationGroup="valSP"
                            OnClick="BtnInsert_Click" CssClass="nutden flex-grow-1 py-1" />
                        <asp:Button ID="btnUpdate" runat="server" Text="Cập nhật" ValidationGroup="valSP"
                            OnClick="btnUpdate_Click" CssClass="btn btn-sm flex-grow-1 py-1"
                            Style="background:#b08d57;border-color:#b08d57;color:#fff;font-weight:500;" />
                        <asp:Button ID="BtnCancel" runat="server" Text="Làm mới" CausesValidation="false"
                            OnClick="BtnCancel_Click" CssClass="nutvien py-1 px-3" />
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>

    <script>
        function xemAnh() {
            var fu = document.getElementById('fuHinhAnh');
            var img = document.getElementById('imgSP');
            if (fu.files && fu.files[0]) {
                img.src = URL.createObjectURL(fu.files[0]);
                img.style.display = 'block';
            }
        }
    </script>
</asp:Content>
