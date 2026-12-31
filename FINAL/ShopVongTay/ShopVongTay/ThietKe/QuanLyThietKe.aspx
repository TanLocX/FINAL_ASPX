<%@ Page Title="Quản lý thiết kế" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="QuanLyThietKe.aspx.cs" Inherits="ShopVongTay.QuanLyThietKe" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="uc" TagName="AdminNav" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .tab-admin {
            background: transparent;
            border: none;
            border-bottom: 2px solid transparent;
            padding: 10px 4px;
            font-size: 14px;
            font-weight: 500;
            color: #78716c;
            cursor: pointer;
            transition: all 0.2s;
        }
        .tab-admin:hover {
            color: #1c1917;
        }
        .tab-admin-active {
            color: #1c1917;
            font-weight: 600;
            border-bottom-color: #b08d57;
        }
        .anh-nl-bang {
            width: 46px;
            height: 46px;
            border: 1px solid #ece7df;
            border-radius: 6px;
            background: #fcfbf9;
            object-fit: contain;
            padding: 2px;
        }
        .anh-nl-day {
            width: 58px;
            height: 22px;
            border: 1px solid #ece7df;
            border-radius: 999px;
            object-fit: cover;
            background: #f5f2ec;
        }
        .badge-nhom {
            display: inline-block;
            font-size: 11.5px;
            padding: 2px 8px;
            border: 1px solid #e7e0d3;
            background: #f5efe6;
            color: #44403c;
            white-space: nowrap;
        }
        .badge-nhom-charm {
            border-color: #e6d3ad;
            background: #faf4e8;
            color: #7c5c2b;
        }
        .badge-nhom-vc {
            border-color: #cbd5e1;
            background: #f1f5f9;
            color: #334155;
        }
        .anh-mau-tk {
            width: 68px;
            height: 68px;
            object-fit: contain;
            border: 1px solid #ece7df;
            border-radius: 6px;
            background: #fcfbf9;
        }
        .khung-preview-nl {
            width: 96px;
            height: 96px;
            border: 1px solid #ece7df;
            border-radius: 8px;
            background: #fcfbf9;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        .khung-preview-nl img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="mb-4 pb-3 border-bottom">
        <uc:AdminNav ID="AdminNav1" runat="server" ActiveTab="ThietKe" />
    </div>

    <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-3">
        <div>
            <h3 class="fw-semibold mb-1" style="color:#1c1917;">Quản lý xưởng tự thiết kế</h3>
            <div class="text-muted small">Quản lý ảnh PNG thật cho Dây đeo / Charm / Vòng chặn và duyệt các mẫu khách đã phối</div>
        </div>
        <a href='<%= ResolveUrl("~/ThietKe/ThietKeVong.aspx") %>' class="nutvien py-1 px-3">Mở xưởng thiết kế &rarr;</a>
    </div>

    <div class="d-flex gap-4 mb-4 border-bottom">
        <asp:Button ID="btnTabNguyenLieu" runat="server" Text="Nguyên liệu thiết kế" CausesValidation="false"
            OnClick="btnTabNguyenLieu_Click" CssClass="tab-admin tab-admin-active" />
        <asp:Button ID="btnTabMauKhach" runat="server" Text="Mẫu khách đã thiết kế" CausesValidation="false"
            OnClick="btnTabMauKhach_Click" CssClass="tab-admin" />
    </div>

    <!-- TAB 1: QUẢN LÝ NGUYÊN LIỆU ẢNH THẬT -->
    <asp:Panel ID="PanelNguyenLieu" runat="server">
        <div class="row g-4 align-items-start">
            <div class="col-lg-7">
                <div class="khungform p-3 mb-3">
                    <div class="row g-2 align-items-end">
                        <div class="col-sm-4">
                            <label class="form-label small text-muted mb-1">Nhóm nguyên liệu</label>
                            <asp:DropDownList ID="ddlLocNhom" runat="server" CssClass="form-select form-select-sm"
                                AutoPostBack="true" OnSelectedIndexChanged="BoLocNL_Changed">
                                <asp:ListItem Value="">-- Tất cả nhóm --</asp:ListItem>
                                <asp:ListItem Value="DayDeo">Dây đeo</asp:ListItem>
                                <asp:ListItem Value="Charm">Mặt charm</asp:ListItem>
                                <asp:ListItem Value="VongChan">Vòng chặn &amp; Khoen</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-sm-5">
                            <label class="form-label small text-muted mb-1">Tìm theo tên / chủ đề / mã</label>
                            <asp:TextBox ID="txtTimNL" runat="server" CssClass="form-control form-control-sm"
                                placeholder="VD: Hello Kitty, Dây đan..." />
                        </div>
                        <div class="col-sm-3 d-grid">
                            <asp:Button ID="btnTimNL" runat="server" Text="Tìm kiếm" CausesValidation="false"
                                OnClick="BoLocNL_Changed" CssClass="nutden py-1" />
                        </div>
                    </div>
                </div>

                <div class="khungform overflow-hidden">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead style="background:#faf8f5;border-bottom:1px solid #ece7df;">
                                <tr class="nhan-loai">
                                    <th class="ps-3 py-3 text-center">Ảnh</th>
                                    <th class="py-3">Tên &amp; Chủ đề</th>
                                    <th class="py-3">Nhóm</th>
                                    <th class="py-3 text-end">Giá</th>
                                    <th class="py-3 text-center">Trạng thái</th>
                                    <th class="pe-3 py-3 text-end">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="RepeaterNL" runat="server" OnItemCommand="RepeaterNL_ItemCommand">
                                    <ItemTemplate>
                                        <tr class="small">
                                            <td class="ps-3 text-center">
                                                <img src='<%# ResolveUrl("~/hinh_anh/studio/" + Eval("HinhAnh")) %>'
                                                    class='<%# Eval("Nhom").ToString() == "DayDeo" ? "anh-nl-day" : "anh-nl-bang" %>'
                                                    alt='<%# Eval("TenNL") %>' />
                                            </td>
                                            <td>
                                                <div class="fw-medium text-dark"><%# Eval("TenNL") %></div>
                                                <div class="text-muted" style="font-size:11px;">
                                                    <%# Eval("ChuDe") %> &bull; <%# Eval("MaCode") %>
                                                </div>
                                            </td>
                                            <td>
                                                <span class='<%# LayClassNhom(Eval("Nhom")) %>'><%# LayTenNhom(Eval("Nhom")) %></span>
                                            </td>
                                            <td class="text-end gia text-nowrap"><%# string.Format("{0:N0} đ", Eval("Gia")) %></td>
                                            <td class="text-center">
                                                <span class='<%# (bool)Eval("DangMoBan") ? "tt-don tt-xong" : "tt-don" %>'>
                                                    <%# (bool)Eval("DangMoBan") ? "Đang mở" : "Tạm ẩn" %>
                                                </span>
                                            </td>
                                            <td class="pe-3 text-end text-nowrap">
                                                <asp:Button ID="btnSuaNL" runat="server" Text="Sửa" CommandName="Chon"
                                                    CommandArgument='<%# Eval("MaNL") %>' CausesValidation="false"
                                                    CssClass="nutvien py-1 px-2 me-1" Style="font-size:12px;" />
                                                <asp:Button ID="btnAnHien" runat="server"
                                                    Text='<%# (bool)Eval("DangMoBan") ? "Tạm ẩn" : "Mở lại" %>'
                                                    CommandName="DoiTrangThai"
                                                    CommandArgument='<%# Eval("MaNL") %>' CausesValidation="false"
                                                    CssClass="nutvien py-1 px-2 me-1" Style="font-size:12px;" />
                                                <asp:Button ID="btnXoaNL" runat="server" Text="Xóa" CommandName="Xoa"
                                                    CommandArgument='<%# Eval("MaNL") %>' CausesValidation="false"
                                                    OnClientClick="return confirm('Bạn có chắc muốn xóa nguyên liệu này?');"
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
                <div style="position:sticky;top:84px;">
                    <asp:Label ID="lblKQ" runat="server" CssClass="small fw-semibold d-block mb-2" />
                    <asp:Panel ID="PanelFormNL" runat="server" CssClass="khungform p-4">
                        <h5 class="fw-semibold mb-3 pb-2 border-bottom">
                            <asp:Label ID="lblTieuDeForm" runat="server" Text="Thêm nguyên liệu mới" />
                        </h5>

                        <div class="row g-2 mb-2">
                            <div class="col-4">
                                <label class="form-label small text-muted mb-1">Mã NL</label>
                                <asp:TextBox ID="txtMaNL" runat="server" CssClass="form-control form-control-sm bg-light"
                                    ReadOnly="true" placeholder="Tự động" />
                            </div>
                            <div class="col-8">
                                <label class="form-label small text-muted mb-1">Nhóm</label>
                                <asp:DropDownList ID="ddlNhom" runat="server" CssClass="form-select form-select-sm">
                                    <asp:ListItem Value="DayDeo">Dây đeo</asp:ListItem>
                                    <asp:ListItem Value="Charm" Selected="True">Mặt charm</asp:ListItem>
                                    <asp:ListItem Value="VongChan">Vòng chặn &amp; Khoen</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div class="mb-2">
                            <label class="form-label small text-muted mb-1">Tên nguyên liệu</label>
                            <asp:RequiredFieldValidator ID="rfvTenNL" runat="server" ControlToValidate="txtTenNL"
                                ValidationGroup="valNL" Text="*" ErrorMessage="Vui lòng nhập tên nguyên liệu!" ForeColor="Red" />
                            <asp:TextBox ID="txtTenNL" runat="server" CssClass="form-control form-control-sm"
                                placeholder="VD: Chiikawa #1, Dây cước hồng..." />
                        </div>

                        <div class="row g-2 mb-2">
                            <div class="col-6">
                                <label class="form-label small text-muted mb-1">Chủ đề lọc</label>
                                <asp:TextBox ID="txtChuDe" runat="server" CssClass="form-control form-control-sm"
                                    placeholder="VD: Hello Kitty, Dây cước..." />
                            </div>
                            <div class="col-6">
                                <label class="form-label small text-muted mb-1">Giá (VNĐ)</label>
                                <asp:RequiredFieldValidator ID="rfvGia" runat="server" ControlToValidate="txtGia"
                                    ValidationGroup="valNL" Text="*" ErrorMessage="Vui lòng nhập giá!" ForeColor="Red" />
                                <asp:RangeValidator ID="rvGia" runat="server" ControlToValidate="txtGia"
                                    ValidationGroup="valNL" Type="Double" MinimumValue="0" MaximumValue="50000000"
                                    Text="*" ErrorMessage="Giá phải từ 0 đến 50.000.000!" ForeColor="Red" />
                                <asp:TextBox ID="txtGia" runat="server" CssClass="form-control form-control-sm"
                                    placeholder="VD: 65000" />
                            </div>
                        </div>

                        <div class="mb-2">
                            <label class="form-label small text-muted mb-1">Ảnh PNG chính (nền trong suốt)</label>
                            <div class="d-flex align-items-center gap-3 p-2 rounded-2" style="background:#faf8f5;border:1px solid #ece7df;">
                                <div class="khung-preview-nl flex-shrink-0">
                                    <asp:Image ID="imgNL" runat="server" Style="display:none;" AlternateText="Xem trước ảnh" />
                                </div>
                                <div class="flex-grow-1">
                                    <asp:FileUpload ID="fuHinhAnh" runat="server" CssClass="form-control form-control-sm mb-1"
                                        accept=".png,.jpg,.jpeg,.webp" onchange="xemAnhNL(this);" />
                                    <div class="text-muted" style="font-size:11px;">
                                        Bắt buộc khi thêm mới. File sẽ lưu vào <code>hinh_anh/studio/</code>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label small text-muted mb-1">Ảnh góc trên vòng (<code>_trenvong.png</code>, tùy chọn)</label>
                            <asp:FileUpload ID="fuHinhTrenVong" runat="server" CssClass="form-control form-control-sm"
                                accept=".png,.jpg,.jpeg,.webp" />
                        </div>

                        <div class="form-check mb-3">
                            <asp:CheckBox ID="chkMoBan" runat="server" Checked="true" CssClass="form-check-input" />
                            <label class="form-check-label small text-dark" for="<%= chkMoBan.ClientID %>">
                                Đang mở bán trong xưởng thiết kế
                            </label>
                        </div>

                        <asp:ValidationSummary ID="vsNL" runat="server" ValidationGroup="valNL"
                            ForeColor="Red" ShowMessageBox="True" ShowSummary="False" />

                        <div class="d-flex gap-2">
                            <asp:Button ID="BtnInsert" runat="server" Text="Thêm mới" ValidationGroup="valNL"
                                OnClick="BtnInsert_Click" CssClass="nutden flex-grow-1 py-1" />
                            <asp:Button ID="btnUpdate" runat="server" Text="Cập nhật" ValidationGroup="valNL"
                                OnClick="btnUpdate_Click" CssClass="btn btn-sm flex-grow-1 py-1"
                                Style="background:#b08d57;border-color:#b08d57;color:#fff;font-weight:500;" />
                            <asp:Button ID="BtnCancel" runat="server" Text="Làm mới" CausesValidation="false"
                                OnClick="BtnCancel_Click" CssClass="nutvien py-1 px-3" />
                        </div>
                    </asp:Panel>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- TAB 2: MẪU KHÁCH ĐÃ TỰ THIẾT KẾ -->
    <asp:Panel ID="PanelMauKhach" runat="server" Visible="false">
        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
            <div>
                <asp:Label ID="lblKQMau" runat="server" CssClass="small fw-semibold d-block" />
                <div class="small text-muted">
                    Các mẫu khách phối từ xưởng thiết kế (đang tạm ẩn khỏi Cửa hàng cho tới khi bạn đưa lên bán sẵn)
                </div>
            </div>
            <asp:Button ID="btnDonMauRac" runat="server" Text="Dọn mẫu chưa đặt đơn" CausesValidation="false"
                OnClick="btnDonMauRac_Click"
                OnClientClick="return confirm('Xóa toàn bộ mẫu thiết kế riêng chưa có đơn hàng nào?');"
                CssClass="btn btn-outline-danger btn-sm py-1 px-3" />
        </div>

        <asp:Panel ID="PanelKhongCoMau" runat="server" Visible="false" CssClass="khungform p-5 text-center text-muted">
            Chưa có mẫu vòng tự thiết kế nào từ khách hàng.
        </asp:Panel>

        <asp:Panel ID="PanelBangMau" runat="server" CssClass="khungform overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead style="background:#faf8f5;border-bottom:1px solid #ece7df;">
                        <tr class="nhan-loai">
                            <th class="ps-3 py-3">Ảnh</th>
                            <th class="py-3">Tên mẫu &amp; Thông số</th>
                            <th class="py-3 text-end">Giá</th>
                            <th class="py-3 text-center">Trạng thái</th>
                            <th class="pe-3 py-3 text-end">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="RepeaterMauKhach" runat="server" OnItemCommand="RepeaterMauKhach_ItemCommand">
                            <ItemTemplate>
                                <tr class="small">
                                    <td class="ps-3">
                                        <img src='<%# ResolveUrl("~/hinh_anh/" + Eval("HinhAnh")) %>' class="anh-mau-tk" alt="Mẫu tự thiết kế" />
                                    </td>
                                    <td style="max-width:440px;">
                                        <div class="fw-semibold text-dark mb-1"><%# Eval("TenSP") %></div>
                                        <div class="text-muted" style="font-size:12px;line-height:1.45;"><%# BoTienTo(Eval("MoTa")) %></div>
                                    </td>
                                    <td class="text-end gia text-nowrap"><%# string.Format("{0:N0} đ", Eval("Gia")) %></td>
                                    <td class="text-center">
                                        <span class='<%# Convert.ToInt32(Eval("SoDon")) > 0 ? "tt-don tt-xong" : "tt-don tt-cho" %>'>
                                            <%# Convert.ToInt32(Eval("SoDon")) > 0 ? "Đã đặt (" + Eval("SoDon") + " đơn)" : "Chưa đặt đơn" %>
                                        </span>
                                    </td>
                                    <td class="pe-3 text-end text-nowrap">
                                        <asp:Button ID="btnDuaLen" runat="server" Text="Đưa lên Cửa hàng" CommandName="DuaLenShop"
                                            CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                                            OnClientClick="return confirm('Đưa mẫu này lên bán công khai tại Cửa hàng?');"
                                            CssClass="nutden py-1 px-2 me-1" Style="font-size:12px;" />
                                        <asp:Button ID="btnXoaMau" runat="server" Text="Xóa" CommandName="XoaMau"
                                            CommandArgument='<%# Eval("MaSP") %>' CausesValidation="false"
                                            OnClientClick="return confirm('Bạn có chắc muốn xóa mẫu thiết kế này?');"
                                            CssClass="btn btn-outline-danger btn-sm py-1 px-2" Style="font-size:12px;" />
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </asp:Panel>
    </asp:Panel>

    <script>
        // @ts-nocheck
        function xemAnhNL(fu) {
            if (fu.files && fu.files[0]) {
                var img = document.getElementById('<%= imgNL.ClientID %>');
                img.src = URL.createObjectURL(fu.files[0]);
                img.style.display = 'block';
            }
        }
    </script>
</asp:Content>
