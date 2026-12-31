<%@ Page Title="Dashboard Quản trị" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="AdminDashboard.aspx.cs" Inherits="ShopVongTay.AdminDashboard" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="uc" TagName="AdminNav" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4 pb-3 border-bottom">
        <uc:AdminNav ID="AdminNav1" runat="server" ActiveTab="Dashboard" />
        <div class="d-flex align-items-center gap-2">
            <asp:DropDownList ID="ddlNam" runat="server" CssClass="form-select form-select-sm"
                Style="width: 170px;" AutoPostBack="true" OnSelectedIndexChanged="ddlNam_SelectedIndexChanged" />
            <asp:Button ID="btnXuatExcel" runat="server" Text="Xuất Excel (.csv)"
                OnClick="btnXuatExcel_Click" CssClass="nutvien py-1 px-3" />
        </div>
    </div>

    <div class="mb-3">
        <h3 class="fw-semibold mb-1" style="color:#1c1917;">Tổng quan doanh thu</h3>
        <div class="text-muted small">Doanh thu tính trên các đơn không bị hủy</div>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-6 col-lg-3">
            <div class="khungform p-3 h-100">
                <div class="nhan-loai mb-1">Tổng doanh thu</div>
                <div class="fs-4 fw-bold gia">
                    <asp:Label ID="lblTongDoanhThu" runat="server" Text="0" /> <span class="fs-6">đ</span>
                </div>
                <div class="text-muted small mt-1">Theo bộ lọc hiện tại</div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="khungform p-3 h-100">
                <div class="nhan-loai mb-1">Đơn hợp lệ</div>
                <div class="fs-4 fw-bold" style="color:#1c1917;">
                    <asp:Label ID="lblTongDonHang" runat="server" Text="0" />
                </div>
                <div class="text-muted small mt-1">Không tính đơn đã hủy</div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="khungform p-3 h-100">
                <div class="nhan-loai mb-1">Sản phẩm</div>
                <div class="fs-4 fw-bold" style="color:#1c1917;">
                    <asp:Label ID="lblTongSanPham" runat="server" Text="0" />
                </div>
                <div class="text-muted small mt-1">
                    Tồn kho: <asp:Label ID="lblTongTonKho" runat="server" Text="0" /> sản phẩm
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="khungform p-3 h-100">
                <div class="nhan-loai mb-1">Đã bán</div>
                <div class="fs-4 fw-bold" style="color:#1c1917;">
                    <asp:Label ID="lblTongDaBan" runat="server" Text="0" />
                </div>
                <div class="text-muted small mt-1">Vòng tay đã giao dịch</div>
            </div>
        </div>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-lg-8">
            <div class="khungform p-4 h-100">
                <h5 class="fw-semibold mb-3">Doanh thu theo tháng</h5>
                <canvas id="chartDoanhThu" height="120"></canvas>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="khungform p-4 h-100">
                <h5 class="fw-semibold mb-3">Doanh thu theo loại vòng</h5>
                <canvas id="chartLoaiVong" height="220"></canvas>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-lg-5">
            <div class="khungform p-4 h-100">
                <h5 class="fw-semibold mb-3">Top 5 vòng tay bán chạy</h5>
                <asp:Repeater ID="RepeaterTopSP" runat="server">
                    <ItemTemplate>
                        <div class="d-flex align-items-center gap-3 py-2 border-bottom">
                            <img src='<%# ResolveUrl("~/hinh_anh/" + Eval("HinhAnh")) %>' class="rounded border"
                                style="width:48px;height:48px;object-fit:cover;" alt="Ảnh" />
                            <div class="flex-grow-1">
                                <div class="fw-medium small"><%# Eval("TenSP") %></div>
                                <div class="text-muted" style="font-size:12px;">Đã bán: <%# Eval("DaBan") %> sản phẩm</div>
                            </div>
                            <div class="gia small text-nowrap"><%# Eval("DoanhThu", "{0:N0}") %> đ</div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
        <div class="col-lg-7">
            <div class="khungform p-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="fw-semibold mb-0">Đơn hàng gần đây</h5>
                    <a href='<%= ResolveUrl("~/Admin/QuanLyDonHang.aspx") %>' class="menu-link small">Xem tất cả ›</a>
                </div>
                <div class="table-responsive">
                    <table class="table table-sm table-hover align-middle mb-0">
                        <thead>
                            <tr class="text-muted small">
                                <th>Mã ĐH</th>
                                <th>Khách hàng</th>
                                <th>Ngày đặt</th>
                                <th>Trạng thái</th>
                                <th class="text-end">Tổng tiền</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="RepeaterDonHang" runat="server">
                                <ItemTemplate>
                                    <tr class="small">
                                        <td class="fw-semibold">#<%# Eval("MaDH") %></td>
                                        <td><%# Eval("TenKhach") %></td>
                                        <td><%# Eval("NgayDat", "{0:dd/MM/yyyy}") %></td>
                                        <td><span class='<%# LayMauTrangThai(Eval("TrangThai").ToString()) %>'><%# Eval("TrangThai") %></span></td>
                                        <td class="text-end gia text-nowrap"><%# Eval("TongTien", "{0:N0}") %> đ</td>
                                        <td class="text-end"><a href='<%# ResolveUrl("~/KhachHang/HoaDon.aspx?id=" + Eval("MaDH")) %>' class="nutvien py-1 px-2" style="font-size:12px;">Hóa đơn</a></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <asp:HiddenField ID="hfThang" runat="server" ClientIDMode="Static" Value="[]" />
    <asp:HiddenField ID="hfDoanhThu" runat="server" ClientIDMode="Static" Value="[]" />
    <asp:HiddenField ID="hfTenLoai" runat="server" ClientIDMode="Static" Value="[]" />
    <asp:HiddenField ID="hfDoanhThuLoai" runat="server" ClientIDMode="Static" Value="[]" />
    <script src='<%= ResolveUrl("~/Scripts/chart.umd.min.js") %>'></script>
    <script>
        // @ts-nocheck
        var dsThang = JSON.parse(document.getElementById('hfThang').value);
        var dsDoanhThu = JSON.parse(document.getElementById('hfDoanhThu').value);
        var dsTenLoai = JSON.parse(document.getElementById('hfTenLoai').value);
        var dsDoanhThuLoai = JSON.parse(document.getElementById('hfDoanhThuLoai').value);

        new Chart(document.getElementById('chartDoanhThu'), {
            type: 'bar',
            data: {
                labels: dsThang,
                datasets: [{
                    label: 'Doanh thu (VNĐ)',
                    data: dsDoanhThu,
                    backgroundColor: '#b08d57',
                    borderRadius: 5,
                    maxBarThickness: 48
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        callbacks: {
                            label: function (ctx) {
                                return ctx.raw.toLocaleString('vi-VN') + ' VNĐ';
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function (v) { return (v / 1000).toLocaleString('vi-VN') + 'k'; }
                        }
                    }
                }
            }
        });

        new Chart(document.getElementById('chartLoaiVong'), {
            type: 'doughnut',
            data: {
                labels: dsTenLoai,
                datasets: [{
                    data: dsDoanhThuLoai,
                    backgroundColor: ['#b08d57', '#1c1917', '#78716c', '#d6c3a3']
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'bottom', labels: { boxWidth: 12, font: { size: 12 } } },
                    tooltip: {
                        callbacks: {
                            label: function (ctx) {
                                return ctx.label + ': ' + ctx.raw.toLocaleString('vi-VN') + ' VNĐ';
                            }
                        }
                    }
                }
            }
        });
    </script>
</asp:Content>
