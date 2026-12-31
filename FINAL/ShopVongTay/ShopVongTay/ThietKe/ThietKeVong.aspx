<%@ Page Title="Tự thiết kế vòng tay" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="ThietKeVong.aspx.cs" Inherits="ShopVongTay.ThietKeVong" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .khung-studio {
            background: #ffffff;
            border: 1px solid #ece7df;
            border-radius: 10px;
        }
        .khung-preview {
            background: #fcfbf9;
            border: 1px solid #ece7df;
            border-radius: 10px;
            overflow: hidden;
        }
        .khay-mon {
            background: #ffffff;
            border-top: 1px solid #f0ebe2;
            padding: 10px 16px;
        }
        #cvVongTay {
            touch-action: none;
            user-select: none;
            -webkit-user-select: none;
        }
        .tab-bar {
            display: flex;
            gap: 24px;
            padding: 0 24px;
            border-bottom: 1px solid #f0ebe2;
            overflow-x: auto;
        }
        .tab-nut {
            background: none;
            border: none;
            border-bottom: 2px solid transparent;
            padding: 14px 2px;
            font-size: 13.5px;
            font-weight: 500;
            color: #78716c;
            white-space: nowrap;
            cursor: pointer;
            transition: color 0.2s, border-color 0.2s;
        }
        .tab-nut:hover {
            color: #1c1917;
        }
        .tab-nut.active {
            color: #1c1917;
            font-weight: 600;
            border-bottom-color: #b08d57;
        }
        .chip-loc {
            background: #f7f4ee;
            border: 1px solid transparent;
            border-radius: 999px;
            padding: 4px 12px;
            font-size: 12px;
            font-weight: 500;
            color: #57534e;
            cursor: pointer;
            transition: all 0.15s;
            white-space: nowrap;
        }
        .chip-loc:hover {
            color: #1c1917;
            border-color: #d6c3a3;
        }
        .chip-loc.chon {
            background: #1c1917;
            color: #ffffff;
        }
        .the-day {
            width: 100%;
            border: 1px solid #ece7df;
            background: #fcfbf9;
            border-radius: 8px;
            padding: 10px 12px;
            text-align: left;
            cursor: pointer;
            transition: all 0.15s;
        }
        .the-day:hover {
            border-color: #c8b28e;
            background: #ffffff;
        }
        .the-day.chon {
            border-color: #b08d57;
            background: #faf4e8;
            box-shadow: 0 0 0 1px #b08d57;
        }
        .anh-day-preview {
            width: 100%;
            height: 22px;
            object-fit: cover;
            border-radius: 999px;
            display: block;
            margin-bottom: 8px;
            background: #f2ede5;
        }
        .the-item {
            width: 100%;
            border: 1px solid #ece7df;
            background: #fcfbf9;
            border-radius: 8px;
            padding: 10px 6px 8px;
            text-align: center;
            cursor: pointer;
            transition: all 0.15s;
            height: 100%;
        }
        .the-item:hover {
            border-color: #b08d57;
            background: #ffffff;
            transform: translateY(-1px);
        }
        .khung-anh-item {
            height: 58px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 6px;
        }
        .khung-anh-item img {
            max-width: 100%;
            max-height: 58px;
            object-fit: contain;
        }
        .ten-item {
            font-size: 12px;
            font-weight: 500;
            color: #1c1917;
            line-height: 1.25;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .gia-item {
            font-size: 11px;
            color: #8c6a34;
            font-weight: 600;
        }
        .nut-nho {
            background: #ffffff;
            border: 1px solid #e5dfd5;
            border-radius: 5px;
            padding: 4px 10px;
            font-size: 12px;
            font-weight: 500;
            color: #44403c;
            cursor: pointer;
            transition: all 0.15s;
            white-space: nowrap;
        }
        .nut-nho:hover:not(:disabled) {
            border-color: #1c1917;
            color: #1c1917;
        }
        .nut-nho:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }
        .nut-nho-do {
            color: #991b1b;
            border-color: #efc9c9;
        }
        .nut-nho-do:hover:not(:disabled) {
            background: #fdf2f2;
            border-color: #b91c1c;
            color: #991b1b;
        }
        .chan-the {
            border-top: 1px solid #f0ebe2;
            background: #fcfbf9;
            border-radius: 0 0 10px 10px;
            padding: 15px 24px;
        }
        .form-range::-webkit-slider-thumb {
            background: #b08d57;
        }
        .form-range::-moz-range-thumb {
            background: #b08d57;
        }
        @media (max-width: 767.98px) {
            .tab-bar {
                padding: 0 14px;
                gap: 16px;
            }
            .chan-the {
                padding: 14px 16px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-baseline gap-2 mb-3">
        <div>
            <div class="nhan-loai mb-1" style="color:#b08d57;">Xưởng phối vòng Mộc An</div>
            <h3 class="fw-semibold mb-0" style="color:#1c1917;">Tự thiết kế vòng charm</h3>
        </div>
        <a href='<%= ResolveUrl("~/TrangChu.aspx") %>' class="small text-muted text-decoration-none">&larr; Quay lại cửa hàng</a>
    </div>

    <asp:Panel ID="PanelThanhCong" runat="server" Visible="false" CssClass="khung-studio p-3 mb-3" style="border-color:#c6dcd0;background:#f4faf6;">
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div class="d-flex align-items-center gap-3">
                <asp:Image ID="imgDaLuu" runat="server" CssClass="anhsp" style="width:72px;height:72px;object-fit:contain;" AlternateText="Mẫu vòng tự thiết kế" />
                <div>
                    <div class="fw-semibold small mb-1" style="color:#234735;">Đã thêm mẫu tự thiết kế vào giỏ hàng!</div>
                    <div class="small text-dark">
                        <asp:Label ID="lblKQ" runat="server" />
                    </div>
                </div>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <a href='<%= ResolveUrl("~/KhachHang/GioHang.aspx") %>' class="nutden py-1 px-3">Xem giỏ hàng</a>
                <a href='<%= ResolveUrl("~/ThietKe/ThietKeVong.aspx") %>' class="nutvien py-1 px-3">Thiết kế mẫu khác</a>
            </div>
        </div>
    </asp:Panel>

    <asp:Label ID="lblLoi" runat="server" CssClass="d-block small text-danger mb-2" />
    <div id="divCanhBao" class="small text-danger mb-2" style="display:none;"></div>

    <asp:HiddenField ID="hfDayDeo" runat="server" Value="" />
    <asp:HiddenField ID="hfDanhSachMon" runat="server" Value="" />
    <asp:HiddenField ID="hfChuVi" runat="server" Value="16" />
    <asp:HiddenField ID="hfAnhBase64" runat="server" Value="" />

    <!-- Khung xem trước vòng nằm ngang bằng ảnh PNG thật -->
    <div class="khung-preview mb-3">
        <div class="px-2 pt-3 pb-2 text-center">
            <canvas id="cvVongTay" width="1200" height="360" style="width:100%;max-width:960px;height:auto;display:block;margin:0 auto;"></canvas>
        </div>

        <div class="khay-mon d-flex flex-wrap justify-content-between align-items-center gap-2">
            <div class="d-flex flex-wrap align-items-center gap-2">
                <span class="small fw-semibold text-dark text-nowrap">Trên dây (<span id="spDemMon">0</span>/9)</span>
                <span class="text-muted">•</span>
                <span class="small text-muted" id="spTenMonChon">Kéo charm trên dây để đổi chỗ • Nhấp đúp để nhân đôi đối xứng</span>
                <button type="button" class="nut-nho" id="btnNhanDoi" onclick="nhanDoiDoiXung();" style="display:none;">Nhân đôi đối xứng</button>
            </div>
            <div class="d-flex flex-wrap gap-1">
                <button type="button" class="nut-nho" onclick="phoiNgauNhien();">Ngẫu nhiên</button>
                <button type="button" class="nut-nho nut-nho-do" onclick="xoaHetMon();">Xóa hết</button>
                <button type="button" class="nut-nho" onclick="taiAnhMau();">Tải PNG</button>
            </div>
        </div>
    </div>

    <!-- Thẻ chọn nguyên liệu gọn 3 Tab -->
    <div class="khung-studio">
        <div class="tab-bar">
            <button type="button" class="tab-nut active" id="tabBtn-day" onclick="chuyenTab('day');">
                1. Dây đeo (<span id="spCountDay">0</span>)
            </button>
            <button type="button" class="tab-nut" id="tabBtn-charm" onclick="chuyenTab('charm');">
                2. Charm (<span id="spCountCharm">0</span>)
            </button>
            <button type="button" class="tab-nut" id="tabBtn-vc" onclick="chuyenTab('vc');">
                3. Vòng chặn &amp; Size
            </button>
        </div>

        <div class="p-3 p-md-4">
            <!-- TAB 1: Dây đeo -->
            <div id="tabPane-day">
                <div class="d-flex flex-wrap gap-2 mb-3" id="locDay"></div>
                <div class="row g-2" id="gridDay"></div>
            </div>

            <!-- TAB 2: Charm -->
            <div id="tabPane-charm" style="display:none;">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
                    <div class="d-flex flex-wrap gap-1" id="locCharm"></div>
                    <span class="small text-muted">Bấm vào ảnh để gắn lên dây</span>
                </div>
                <div class="row g-2" id="gridCharm"></div>
            </div>

            <!-- TAB 3: Vòng chặn & Size -->
            <div id="tabPane-vc" style="display:none;">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
                    <div class="d-flex flex-wrap gap-1" id="locVC"></div>
                    <span class="small text-muted">Bấm vào hạt chặn / khoen để gắn lên dây</span>
                </div>
                <div class="row g-2 mb-4" id="gridVC"></div>

                <div class="row g-3 pt-3" style="border-top:1px solid #f0ebe2;">
                    <div class="col-md-6">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <label for="rngChuVi" class="small fw-semibold text-dark mb-0">Chu vi cổ tay</label>
                            <strong style="color:#b08d57;" id="lblChuVi">16.0 cm</strong>
                        </div>
                        <input type="range" id="rngChuVi" min="13" max="21" step="0.5" value="16" class="form-range" oninput="doiChuVi(this.value);" />
                        <div class="d-flex justify-content-between small text-muted">
                            <span>13 cm</span>
                            <span>17 cm</span>
                            <span>21 cm</span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label for="<%= txtKhacTen.ClientID %>" class="small fw-semibold text-dark mb-1">
                            Ghi chú / tên mẫu <span class="text-muted fw-normal">(tùy chọn, tối đa 20 ký tự)</span>
                        </label>
                        <asp:TextBox ID="txtKhacTen" runat="server" CssClass="form-control form-control-sm" MaxLength="20"
                            placeholder="VD: Quà 20/10, Bảo Ngọc..." oninput="vePreview();" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Thanh tổng kết cố định đáy -->
        <div class="chan-the d-flex flex-wrap justify-content-between align-items-center gap-3">
            <div>
                <div class="small text-muted" id="spTomTat">Dây đeo • 0 charm • 0 vòng chặn • 16.0 cm</div>
                <div class="d-flex align-items-baseline gap-2">
                    <span class="gia fs-5" id="spTongTien">0đ</span>
                    <span class="small" id="divShipHint" style="color:#78716c;"></span>
                </div>
            </div>
            <div class="d-flex gap-2 align-items-center">
                <button type="button" class="nutvien" id="btnTiepTheo" onclick="tiepTheoTab();">Tiếp theo &rarr;</button>
                <asp:Button ID="btnThemGio" runat="server" Text="Thêm vào giỏ hàng"
                    CssClass="nutden" OnClientClick="return chuanBiGuiThietKe();"
                    OnClick="btnThemGio_Click" />
            </div>
        </div>
    </div>

    <asp:HiddenField ID="hfJsonDay" runat="server" ClientIDMode="Static" Value="[]" />
    <asp:HiddenField ID="hfJsonCharm" runat="server" ClientIDMode="Static" Value="[]" />
    <asp:HiddenField ID="hfJsonVC" runat="server" ClientIDMode="Static" Value="[]" />
    <script>
        // @ts-nocheck
        var DS_DAY = JSON.parse(document.getElementById('hfJsonDay').value);
        var DS_CHARM = JSON.parse(document.getElementById('hfJsonCharm').value);
        var DS_VC = JSON.parse(document.getElementById('hfJsonVC').value);
        var MAX_MON = 9;
        var IMG_CACHE = {};

        var HIT_BOXES = [];
        var hoverIdx = -1;
        var hoverDel = false;
        var DRAG = {
            active: false,
            idx: -1,
            startX: 0,
            startY: 0,
            curX: 0,
            curY: 0,
            offsetX: 0,
            offsetY: 0,
            moved: false,
            overTrash: false
        };

        var state = {
            maDay: '',
            danhSachMon: [],
            selectedIdx: -1,
            chuVi: 16,
            tab: 'day',
            locDay: 'Tất cả',
            locCharm: 'Tất cả',
            locVC: 'Tất cả'
        };

        function el(id) {
            return document.getElementById(id);
        }

        function dinhDangTien(so) {
            return Math.round(so).toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.') + 'đ';
        }

        function dinhDangNgan(so) {
            return Math.round(so / 1000) + 'k';
        }

        function timDay(ma) {
            for (var i = 0; i < DS_DAY.length; i++) {
                if (DS_DAY[i].ma === ma) return DS_DAY[i];
            }
            return DS_DAY.length > 0 ? DS_DAY[0] : null;
        }

        function timMon(ma) {
            for (var i = 0; i < DS_CHARM.length; i++) {
                if (DS_CHARM[i].ma === ma) return DS_CHARM[i];
            }
            for (var j = 0; j < DS_VC.length; j++) {
                if (DS_VC[j].ma === ma) return DS_VC[j];
            }
            return null;
        }

        function hienCanhBao(msg) {
            var d = el('divCanhBao');
            if (!msg) {
                d.style.display = 'none';
                d.textContent = '';
            } else {
                d.style.display = 'block';
                d.textContent = msg;
                setTimeout(function () {
                    if (d.textContent === msg) d.style.display = 'none';
                }, 2600);
            }
        }

        function layAnh(url) {
            if (!url) return null;
            if (!IMG_CACHE[url]) {
                var img = new Image();
                img.onload = function () {
                    vePreview();
                };
                img.src = url;
                IMG_CACHE[url] = img;
            }
            var cached = IMG_CACHE[url];
            return (cached && cached.complete && cached.naturalWidth > 0) ? cached : null;
        }

        function layDanhSachChuDe(arr) {
            var kq = ['Tất cả'];
            for (var i = 0; i < arr.length; i++) {
                var cd = arr[i].chuDe || 'Khác';
                if (kq.indexOf(cd) === -1) kq.push(cd);
            }
            return kq;
        }

        function docStateTuHidden() {
            var d = el('<%= hfDayDeo.ClientID %>').value;
            var ms = el('<%= hfDanhSachMon.ClientID %>').value;
            var cv = parseFloat(el('<%= hfChuVi.ClientID %>').value);

            var dayObj = timDay(d);
            state.maDay = dayObj ? dayObj.ma : '';

            state.danhSachMon = [];
            if (ms && ms.trim() !== '') {
                var parts = ms.split(',');
                for (var i = 0; i < parts.length; i++) {
                    var ma = parts[i].trim();
                    if (ma && timMon(ma) && state.danhSachMon.length < MAX_MON) {
                        state.danhSachMon.push(ma);
                    }
                }
            }
            if (!isNaN(cv) && cv >= 13 && cv <= 21) state.chuVi = cv;
            el('rngChuVi').value = state.chuVi;
            el('lblChuVi').textContent = state.chuVi.toFixed(1) + ' cm';
        }

        function ghiStateVaoHidden() {
            el('<%= hfDayDeo.ClientID %>').value = state.maDay;
            el('<%= hfDanhSachMon.ClientID %>').value = state.danhSachMon.join(',');
            el('<%= hfChuVi.ClientID %>').value = state.chuVi.toString();
        }

        function chuyenTab(tenTab) {
            state.tab = tenTab;
            var tabs = ['day', 'charm', 'vc'];
            for (var i = 0; i < tabs.length; i++) {
                var t = tabs[i];
                el('tabBtn-' + t).classList.toggle('active', t === tenTab);
                el('tabPane-' + t).style.display = (t === tenTab) ? 'block' : 'none';
            }
            el('btnTiepTheo').style.display = (tenTab === 'vc') ? 'none' : 'inline-block';
        }

        function tiepTheoTab() {
            if (state.tab === 'day') chuyenTab('charm');
            else if (state.tab === 'charm') chuyenTab('vc');
        }

        function renderLocChips(containerId, list, activeVal, fnName) {
            var html = '';
            for (var i = 0; i < list.length; i++) {
                var val = list[i];
                var cls = (val === activeVal) ? 'chip-loc chon' : 'chip-loc';
                html += '<button type="button" class="' + cls + '" onclick="' + fnName + '(\'' + val.replace(/'/g, "\\'") + '\');">'
                    + val + '</button>';
            }
            el(containerId).innerHTML = html;
        }

        function locDayFn(val) {
            state.locDay = val;
            renderDay();
        }

        function locCharmFn(val) {
            state.locCharm = val;
            renderCharm();
        }

        function locVCFn(val) {
            state.locVC = val;
            renderVC();
        }

        function renderDay() {
            el('spCountDay').textContent = DS_DAY.length;
            renderLocChips('locDay', layDanhSachChuDe(DS_DAY), state.locDay, 'locDayFn');
            var html = '';
            for (var i = 0; i < DS_DAY.length; i++) {
                var d = DS_DAY[i];
                if (state.locDay !== 'Tất cả' && d.chuDe !== state.locDay) continue;
                var cls = (d.ma === state.maDay) ? 'the-day chon' : 'the-day';
                html += '<div class="col-6 col-md-4 col-lg-3">'
                    + '<button type="button" class="' + cls + '" onclick="chonDay(\'' + d.ma + '\');">'
                    + '<img src="' + d.hinh + '" class="anh-day-preview" alt="' + d.ten + '" />'
                    + '<div class="ten-item">' + d.ten + '</div>'
                    + '<div class="gia-item">' + dinhDangTien(d.gia) + '</div>'
                    + '</button></div>';
            }
            if (html === '') {
                html = '<div class="col-12 small text-muted text-center py-3">Chưa có dây đeo nào đang mở bán.</div>';
            }
            el('gridDay').innerHTML = html;
        }

        function renderCharm() {
            el('spCountCharm').textContent = DS_CHARM.length;
            renderLocChips('locCharm', layDanhSachChuDe(DS_CHARM), state.locCharm, 'locCharmFn');
            var html = '';
            for (var i = 0; i < DS_CHARM.length; i++) {
                var c = DS_CHARM[i];
                if (state.locCharm !== 'Tất cả' && c.chuDe !== state.locCharm) continue;
                html += '<div class="col-4 col-sm-3 col-md-2">'
                    + '<button type="button" class="the-item" onclick="themMon(\'' + c.ma + '\');">'
                    + '<div class="khung-anh-item"><img src="' + c.hinh + '" alt="' + c.ten + '" /></div>'
                    + '<div class="ten-item" title="' + c.ten + '">' + c.ten + '</div>'
                    + '<div class="gia-item">+' + dinhDangNgan(c.gia) + '</div>'
                    + '</button></div>';
            }
            if (html === '') {
                html = '<div class="col-12 small text-muted text-center py-3">Chưa có charm nào đang mở bán.</div>';
            }
            el('gridCharm').innerHTML = html;
        }

        function renderVC() {
            renderLocChips('locVC', layDanhSachChuDe(DS_VC), state.locVC, 'locVCFn');
            var html = '';
            for (var i = 0; i < DS_VC.length; i++) {
                var v = DS_VC[i];
                if (state.locVC !== 'Tất cả' && v.chuDe !== state.locVC) continue;
                html += '<div class="col-4 col-sm-3 col-md-2">'
                    + '<button type="button" class="the-item" onclick="themMon(\'' + v.ma + '\');">'
                    + '<div class="khung-anh-item"><img src="' + v.hinh + '" alt="' + v.ten + '" /></div>'
                    + '<div class="ten-item" title="' + v.ten + '">' + v.ten + '</div>'
                    + '<div class="gia-item">+' + dinhDangNgan(v.gia) + '</div>'
                    + '</button></div>';
            }
            if (html === '') {
                html = '<div class="col-12 small text-muted text-center py-3">Chưa có vòng chặn / khoen nào đang mở bán.</div>';
            }
            el('gridVC').innerHTML = html;
        }

        function renderKhayMon() {
            el('spDemMon').textContent = state.danhSachMon.length;
            var coChon = state.selectedIdx >= 0 && state.selectedIdx < state.danhSachMon.length;
            var btnND = el('btnNhanDoi');
            if (coChon) {
                var obj = timMon(state.danhSachMon[state.selectedIdx]);
                el('spTenMonChon').innerHTML = 'Đang chọn: <strong class="text-dark">' + obj.ten + '</strong> (' + dinhDangTien(obj.gia) + ')';
                btnND.style.display = 'inline-block';
                btnND.disabled = state.danhSachMon.length >= MAX_MON;
            } else {
                el('spTenMonChon').textContent = state.danhSachMon.length === 0
                    ? 'Chưa có phụ kiện — hãy chọn ở bên dưới'
                    : 'Kéo charm trên dây để đổi chỗ • Nhấp đúp để nhân đôi đối xứng';
                btnND.style.display = 'none';
            }
        }

        function capNhatTongTien() {
            var d = timDay(state.maDay);
            var tong = d ? d.gia : 0;
            var soCharm = 0;
            var soVC = 0;
            for (var i = 0; i < state.danhSachMon.length; i++) {
                var m = timMon(state.danhSachMon[i]);
                if (!m) continue;
                tong += m.gia;
                if (m.nhom === 'Charm') soCharm++;
                else soVC++;
            }

            var tenDay = d ? d.ten : 'Chưa chọn dây';
            el('spTomTat').textContent = tenDay + ' • ' + soCharm + ' charm • ' + soVC + ' vòng chặn • ' + state.chuVi.toFixed(1) + ' cm';
            el('spTongTien').textContent = dinhDangTien(tong);

            var ship = el('divShipHint');
            if (tong >= 500000) {
                ship.style.color = '#234735';
                ship.textContent = '• Miễn phí vận chuyển';
            } else {
                ship.style.color = '#78716c';
                ship.textContent = '• Thêm ' + dinhDangNgan(500000 - tong) + ' freeship';
            }
        }

        function veHopBoGoc(ctx, x, y, w, h, r) {
            var rr = Math.min(r, w / 2, h / 2);
            ctx.beginPath();
            ctx.moveTo(x + rr, y);
            ctx.lineTo(x + w - rr, y);
            ctx.quadraticCurveTo(x + w, y, x + w, y + rr);
            ctx.lineTo(x + w, y + h - rr);
            ctx.quadraticCurveTo(x + w, y + h, x + w - rr, y + h);
            ctx.lineTo(x + rr, y + h);
            ctx.quadraticCurveTo(x, y + h, x, y + h - rr);
            ctx.lineTo(x, y + rr);
            ctx.quadraticCurveTo(x, y, x + rr, y);
            ctx.closePath();
        }

        function veVongLenCanvas(cv, isExport) {
            var ctx = cv.getContext('2d');
            var W = cv.width;
            var H = cv.height;
            var cordY = H * 0.44;
            var cordH = isExport ? 26 : 38;
            var maxRowW = isExport ? W * 0.86 : W * 0.84;

            ctx.clearRect(0, 0, W, H);
            ctx.fillStyle = '#fcfbf9';
            ctx.fillRect(0, 0, W, H);

            if (isExport) {
                ctx.fillStyle = '#b08d57';
                ctx.font = '600 18px "Be Vietnam Pro", "Segoe UI", sans-serif';
                ctx.textAlign = 'center';
                ctx.fillText('MỘC AN  •  STUDIO', W / 2, 58);
            }

            // Vẽ dây đeo ngang lặp liền mạch bằng ảnh thật
            var day = timDay(state.maDay);
            var cordImg = day ? layAnh(day.hinh) : null;
            var cordStartX = isExport ? 24 : 56;
            var cordEndX = W - cordStartX;
            var cordW = cordEndX - cordStartX;

            ctx.save();
            ctx.shadowColor = 'rgba(28, 25, 23, 0.14)';
            ctx.shadowBlur = 10;
            ctx.shadowOffsetY = 5;
            if (cordImg) {
                var tileW = Math.max(40, cordImg.naturalWidth * (cordH / cordImg.naturalHeight));
                ctx.beginPath();
                ctx.rect(cordStartX, cordY - cordH / 2, cordW, cordH);
                ctx.clip();
                for (var tx = cordStartX; tx < cordEndX; tx += tileW - 1) {
                    ctx.drawImage(cordImg, tx, cordY - cordH / 2, tileW, cordH);
                }
            } else {
                ctx.fillStyle = '#d6c3a3';
                ctx.fillRect(cordStartX, cordY - cordH / 2, cordW, cordH);
            }
            ctx.restore();

            // Làm mờ nhẹ hai đầu dây để hòa vào nền kem
            var fadeW = isExport ? 46 : 110;
            var gradL = ctx.createLinearGradient(cordStartX, 0, cordStartX + fadeW, 0);
            gradL.addColorStop(0, '#fcfbf9');
            gradL.addColorStop(1, 'rgba(252,251,249,0)');
            ctx.fillStyle = gradL;
            ctx.fillRect(cordStartX - 2, cordY - cordH, fadeW + 4, cordH * 2);

            var gradR = ctx.createLinearGradient(cordEndX - fadeW, 0, cordEndX, 0);
            gradR.addColorStop(0, 'rgba(252,251,249,0)');
            gradR.addColorStop(1, '#fcfbf9');
            ctx.fillStyle = gradR;
            ctx.fillRect(cordEndX - fadeW - 2, cordY - cordH, fadeW + 4, cordH * 2);

            // Tính kích thước từng món trên dây
            var layouts = [];
            var gap = isExport ? 8 : 14;
            var tongW = 0;

            for (var i = 0; i < state.danhSachMon.length; i++) {
                var m = timMon(state.danhSachMon[i]);
                if (!m) continue;
                var imgUrl = m.hinhTrenVong || m.hinh;
                var img = layAnh(imgUrl);

                var w = 68;
                var h = 88;
                var yOffset = 0;

                if (img) {
                    var ratio = img.naturalWidth / img.naturalHeight;
                    if (m.nhom === 'VongChan') {
                        h = (m.chuDe === 'Khoen kim loại') ? 58 : 84;
                        w = h * ratio;
                        if (w > 96) {
                            w = 96;
                            h = w / ratio;
                        }
                    } else {
                        if (ratio > 2.0) {
                            w = 175;
                            h = w / ratio;
                        } else if (m.chuDe === 'Charm bạc') {
                            h = 128;
                            w = h * ratio;
                            yOffset = h * 0.34;
                        } else {
                            h = 118;
                            w = h * ratio;
                            if (w > 135) {
                                w = 135;
                                h = w / ratio;
                            }
                        }
                    }
                }

                layouts.push({ idx: i, m: m, img: img, w: w, h: h, yOffset: yOffset });
                tongW += w + (layouts.length > 1 ? gap : 0);
            }

            var scale = 1;
            if (isExport) {
                scale = Math.min(0.68, maxRowW / Math.max(tongW, 1));
            } else if (tongW > maxRowW) {
                scale = maxRowW / tongW;
            }

            var startX = W / 2 - (tongW * scale) / 2;
            var curX = startX;
            if (!isExport) HIT_BOXES = [];

            var dangKeo = (!isExport && DRAG.active && DRAG.moved);
            var itemKeo = null;
            var focusIdx = (!isExport && !dangKeo) ? (hoverIdx >= 0 ? hoverIdx : state.selectedIdx) : -1;

            for (var j = 0; j < layouts.length; j++) {
                var it = layouts[j];
                var dw = it.w * scale;
                var dh = it.h * scale;
                var cx = curX + dw / 2;
                var dy = cordY + it.yOffset * scale - dh / 2;

                if (!isExport) {
                    HIT_BOXES.push({
                        idx: it.idx,
                        x: curX,
                        y: dy,
                        w: dw,
                        h: dh,
                        cx: cx,
                        cy: dy + dh / 2,
                        delX: curX + dw + 2,
                        delY: dy - 2,
                        delR: 15
                    });
                }

                if (dangKeo && it.idx === DRAG.idx) {
                    // Đánh dấu vị trí dự kiến trên dây bằng nét đứt vàng
                    ctx.save();
                    ctx.setLineDash([7, 6]);
                    ctx.strokeStyle = '#b08d57';
                    ctx.lineWidth = 2.5;
                    ctx.fillStyle = 'rgba(176, 141, 87, 0.08)';
                    veHopBoGoc(ctx, curX - 4, dy - 4, dw + 8, dh + 8, 12);
                    ctx.fill();
                    ctx.stroke();
                    ctx.restore();
                    itemKeo = { it: it, dw: dw, dh: dh };
                } else {
                    if (it.img) {
                        ctx.save();
                        ctx.shadowColor = 'rgba(28, 25, 23, 0.18)';
                        ctx.shadowBlur = 10 * scale;
                        ctx.shadowOffsetY = 5 * scale;
                        ctx.drawImage(it.img, curX, dy, dw, dh);
                        ctx.restore();
                    } else {
                        ctx.fillStyle = '#ede6dc';
                        ctx.beginPath();
                        ctx.arc(cx, cordY, 22 * scale, 0, Math.PI * 2);
                        ctx.fill();
                    }
                }

                curX += dw + gap * scale;
            }

            // Phản hồi hover / chọn + nút tròn × xóa trực tiếp trên món
            if (!isExport && !dangKeo && focusIdx >= 0) {
                var box = null;
                var lay = null;
                for (var bi = 0; bi < HIT_BOXES.length; bi++) {
                    if (HIT_BOXES[bi].idx === focusIdx) {
                        box = HIT_BOXES[bi];
                        lay = layouts[bi];
                        break;
                    }
                }
                if (box && lay) {
                    ctx.save();
                    ctx.setLineDash([6, 5]);
                    ctx.strokeStyle = (focusIdx === state.selectedIdx) ? '#b08d57' : 'rgba(176, 141, 87, 0.65)';
                    ctx.lineWidth = 2;
                    veHopBoGoc(ctx, box.x - 6, box.y - 6, box.w + 12, box.h + 12, 10);
                    ctx.stroke();
                    ctx.restore();

                    // Nút tròn × ở góc trên bên phải
                    var nutDo = (hoverIdx === focusIdx && hoverDel);
                    ctx.save();
                    ctx.beginPath();
                    ctx.arc(box.delX, box.delY, box.delR, 0, Math.PI * 2);
                    ctx.fillStyle = nutDo ? '#dc2626' : '#1c1917';
                    ctx.fill();
                    ctx.strokeStyle = '#ffffff';
                    ctx.lineWidth = 2.5;
                    ctx.stroke();

                    ctx.beginPath();
                    ctx.moveTo(box.delX - 5, box.delY - 5);
                    ctx.lineTo(box.delX + 5, box.delY + 5);
                    ctx.moveTo(box.delX + 5, box.delY - 5);
                    ctx.lineTo(box.delX - 5, box.delY + 5);
                    ctx.strokeStyle = '#ffffff';
                    ctx.lineWidth = 2.4;
                    ctx.lineCap = 'round';
                    ctx.stroke();
                    ctx.restore();

                    // Nhãn gọn tên & giá phía dưới món
                    var nhan = lay.m.ten + ' • ' + dinhDangTien(lay.m.gia);
                    ctx.save();
                    ctx.font = '500 18px "Be Vietnam Pro", "Segoe UI", sans-serif';
                    var tw = ctx.measureText(nhan).width + 26;
                    var lx = Math.max(20, Math.min(W - tw - 20, box.cx - tw / 2));
                    var ly = H - 56;
                    veHopBoGoc(ctx, lx, ly, tw, 34, 17);
                    ctx.fillStyle = '#ffffff';
                    ctx.fill();
                    ctx.strokeStyle = '#e5dfd5';
                    ctx.lineWidth = 1.5;
                    ctx.stroke();
                    ctx.fillStyle = '#1c1917';
                    ctx.textAlign = 'center';
                    ctx.fillText(nhan, lx + tw / 2, ly + 23);
                    ctx.restore();
                }
            }

            // Vẽ vùng thả xóa ở đáy + món đang kéo nổi theo con trỏ
            if (dangKeo && itemKeo) {
                var pillW = 280;
                var pillH = 44;
                var pillX = W / 2 - pillW / 2;
                var pillY = H - 62;
                ctx.save();
                veHopBoGoc(ctx, pillX, pillY, pillW, pillH, 22);
                ctx.fillStyle = DRAG.overTrash ? '#fee2e2' : '#f7f4ee';
                ctx.fill();
                ctx.strokeStyle = DRAG.overTrash ? '#dc2626' : '#d6c3a3';
                ctx.lineWidth = 2;
                ctx.stroke();
                ctx.fillStyle = DRAG.overTrash ? '#991b1b' : '#57534e';
                ctx.font = '600 17px "Be Vietnam Pro", "Segoe UI", sans-serif';
                ctx.textAlign = 'center';
                ctx.fillText(DRAG.overTrash ? 'Thả để xóa món này' : 'Kéo xuống đây để xóa', W / 2, pillY + 28);
                ctx.restore();

                var scaleKeo = 1.12;
                var kw = itemKeo.dw * scaleKeo;
                var kh = itemKeo.dh * scaleKeo;
                var kx = DRAG.curX - DRAG.offsetX - kw / 2;
                var ky = DRAG.curY - DRAG.offsetY - kh / 2;
                if (itemKeo.it.img) {
                    ctx.save();
                    ctx.globalAlpha = DRAG.overTrash ? 0.6 : 0.96;
                    ctx.shadowColor = 'rgba(28, 25, 23, 0.30)';
                    ctx.shadowBlur = 20;
                    ctx.shadowOffsetY = 12;
                    ctx.drawImage(itemKeo.it.img, kx, ky, kw, kh);
                    ctx.restore();
                }
            }

            if (isExport) {
                ctx.textAlign = 'center';
                ctx.fillStyle = '#1c1917';
                ctx.font = '600 22px "Playfair Display", Georgia, serif';
                ctx.fillText((day ? day.ten : 'Vòng tự thiết kế') + ' • ' + state.chuVi.toFixed(1) + ' cm', W / 2, H - 102);

                var khac = el('<%= txtKhacTen.ClientID %>').value.trim();
                if (khac !== '') {
                    ctx.fillStyle = '#b08d57';
                    ctx.font = 'italic 22px "Playfair Display", Georgia, serif';
                    ctx.fillText('“' + khac + '”', W / 2, H - 62);
                } else {
                    ctx.fillStyle = '#78716c';
                    ctx.font = '400 17px "Be Vietnam Pro", "Segoe UI", sans-serif';
                    ctx.fillText(state.danhSachMon.length + ' phụ kiện phối theo yêu cầu', W / 2, H - 64);
                }
            }
        }

        function vePreview() {
            veVongLenCanvas(el('cvVongTay'), false);
            ghiStateVaoHidden();
        }

        function capNhatTatCa() {
            renderDay();
            renderCharm();
            renderVC();
            renderKhayMon();
            capNhatTongTien();
            vePreview();
        }

        function chonDay(ma) {
            state.maDay = ma;
            renderDay();
            capNhatTongTien();
            vePreview();
        }

        function themMon(ma) {
            if (state.danhSachMon.length >= MAX_MON) {
                hienCanhBao('Tối đa ' + MAX_MON + ' charm / vòng chặn trên một dây.');
                return;
            }
            state.danhSachMon.push(ma);
            state.selectedIdx = state.danhSachMon.length - 1;
            renderKhayMon();
            capNhatTongTien();
            vePreview();
        }

        function nhanDoiDoiXung() {
            if (state.selectedIdx < 0 || state.danhSachMon.length >= MAX_MON) return;
            var ma = state.danhSachMon[state.selectedIdx];
            var viTriDoiXung = state.danhSachMon.length - state.selectedIdx;
            state.danhSachMon.splice(viTriDoiXung, 0, ma);
            renderKhayMon();
            capNhatTongTien();
            vePreview();
        }

        function xoaMonDangChon() {
            if (state.selectedIdx < 0 || state.selectedIdx >= state.danhSachMon.length) return;
            state.danhSachMon.splice(state.selectedIdx, 1);
            if (state.selectedIdx >= state.danhSachMon.length) {
                state.selectedIdx = state.danhSachMon.length - 1;
            }
            renderKhayMon();
            capNhatTongTien();
            vePreview();
        }

        function xoaHetMon() {
            state.danhSachMon = [];
            state.selectedIdx = -1;
            renderKhayMon();
            capNhatTongTien();
            vePreview();
        }

        function doiChuVi(val) {
            state.chuVi = parseFloat(val);
            el('lblChuVi').textContent = state.chuVi.toFixed(1) + ' cm';
            capNhatTongTien();
            vePreview();
        }

        function phoiNgauNhien() {
            if (DS_DAY.length > 0) {
                state.maDay = DS_DAY[Math.floor(Math.random() * DS_DAY.length)].ma;
            }
            state.danhSachMon = [];
            var vc = DS_VC.length > 0 ? DS_VC[Math.floor(Math.random() * DS_VC.length)].ma : null;
            if (vc) state.danhSachMon.push(vc);

            if (DS_CHARM.length > 0) {
                var soCh = 1 + Math.floor(Math.random() * Math.min(3, DS_CHARM.length));
                for (var i = 0; i < soCh; i++) {
                    state.danhSachMon.push(DS_CHARM[Math.floor(Math.random() * DS_CHARM.length)].ma);
                }
            }
            if (vc && state.danhSachMon.length < MAX_MON) state.danhSachMon.push(vc);
            state.selectedIdx = -1;
            capNhatTatCa();
        }

        function xuatAnhVuongBase64() {
            var off = document.createElement('canvas');
            off.width = 640;
            off.height = 640;
            veVongLenCanvas(off, true);
            return off.toDataURL('image/png');
        }

        function taiAnhMau() {
            var link = document.createElement('a');
            link.download = 'thiet-ke-vong-moc-an.png';
            link.href = xuatAnhVuongBase64();
            link.click();
        }

        function chuanBiGuiThietKe() {
            if (!state.maDay) {
                hienCanhBao('Vui lòng chọn một mẫu dây đeo trước khi đặt hàng!');
                return false;
            }
            ghiStateVaoHidden();
            var dataUrl = xuatAnhVuongBase64();
            el('<%= hfAnhBase64.ClientID %>').value = dataUrl.replace(/^data:image\/png;base64,/, '');
            return true;
        }

        function layToaDoCanvas(e) {
            var cv = el('cvVongTay');
            var rect = cv.getBoundingClientRect();
            return {
                x: (e.clientX - rect.left) * (cv.width / rect.width),
                y: (e.clientY - rect.top) * (cv.height / rect.height)
            };
        }

        function timNutXoa(px, py) {
            var focusIdx = hoverIdx >= 0 ? hoverIdx : state.selectedIdx;
            if (focusIdx < 0) return -1;
            for (var i = 0; i < HIT_BOXES.length; i++) {
                var b = HIT_BOXES[i];
                if (b.idx === focusIdx) {
                    var dx = px - b.delX;
                    var dy = py - b.delY;
                    if (dx * dx + dy * dy <= (b.delR + 5) * (b.delR + 5))
                        return b.idx;
                }
            }
            return -1;
        }

        function hitTestMon(px, py) {
            for (var i = HIT_BOXES.length - 1; i >= 0; i--) {
                var b = HIT_BOXES[i];
                if (px >= b.x - 6 && px <= b.x + b.w + 6 && py >= b.y - 6 && py <= b.y + b.h + 6)
                    return b;
            }
            return null;
        }

        function ganSuKienCanvas() {
            var cv = el('cvVongTay');

            cv.addEventListener('pointerdown', function (e) {
                var pt = layToaDoCanvas(e);
                var delIdx = timNutXoa(pt.x, pt.y);
                if (delIdx >= 0) {
                    state.selectedIdx = delIdx;
                    hoverIdx = -1;
                    hoverDel = false;
                    xoaMonDangChon();
                    return;
                }

                var hit = hitTestMon(pt.x, pt.y);
                if (hit) {
                    state.selectedIdx = hit.idx;
                    DRAG.active = true;
                    DRAG.idx = hit.idx;
                    DRAG.startX = pt.x;
                    DRAG.startY = pt.y;
                    DRAG.curX = pt.x;
                    DRAG.curY = pt.y;
                    DRAG.offsetX = pt.x - hit.cx;
                    DRAG.offsetY = pt.y - hit.cy;
                    DRAG.moved = false;
                    DRAG.overTrash = false;
                    if (cv.setPointerCapture) cv.setPointerCapture(e.pointerId);
                    renderKhayMon();
                    vePreview();
                } else {
                    if (state.selectedIdx !== -1) {
                        state.selectedIdx = -1;
                        renderKhayMon();
                        vePreview();
                    }
                }
            });

            cv.addEventListener('pointermove', function (e) {
                var pt = layToaDoCanvas(e);

                if (DRAG.active) {
                    DRAG.curX = pt.x;
                    DRAG.curY = pt.y;
                    var dist = Math.hypot(pt.x - DRAG.startX, pt.y - DRAG.startY);
                    if (dist > 8) DRAG.moved = true;

                    if (DRAG.moved) {
                        cv.style.cursor = 'grabbing';
                        DRAG.overTrash = (pt.y > cv.height - 76);

                        if (!DRAG.overTrash) {
                            var dragCx = pt.x - DRAG.offsetX;
                            var curIdx = DRAG.idx;
                            var swapped = false;

                            if (curIdx > 0 && HIT_BOXES[curIdx - 1] && dragCx < HIT_BOXES[curIdx - 1].cx) {
                                var tmpL = state.danhSachMon[curIdx];
                                state.danhSachMon[curIdx] = state.danhSachMon[curIdx - 1];
                                state.danhSachMon[curIdx - 1] = tmpL;
                                DRAG.idx = curIdx - 1;
                                state.selectedIdx = DRAG.idx;
                                swapped = true;
                            } else if (curIdx < HIT_BOXES.length - 1 && HIT_BOXES[curIdx + 1] && dragCx > HIT_BOXES[curIdx + 1].cx) {
                                var tmpR = state.danhSachMon[curIdx];
                                state.danhSachMon[curIdx] = state.danhSachMon[curIdx + 1];
                                state.danhSachMon[curIdx + 1] = tmpR;
                                DRAG.idx = curIdx + 1;
                                state.selectedIdx = DRAG.idx;
                                swapped = true;
                            }

                            if (swapped) renderKhayMon();
                        }
                        vePreview();
                    }
                    return;
                }

                // Trạng thái hover khi chưa kéo
                var oldHover = hoverIdx;
                var oldDel = hoverDel;
                var delIdx = timNutXoa(pt.x, pt.y);
                if (delIdx >= 0) {
                    hoverIdx = delIdx;
                    hoverDel = true;
                    cv.style.cursor = 'pointer';
                } else {
                    var hit = hitTestMon(pt.x, pt.y);
                    if (hit) {
                        hoverIdx = hit.idx;
                        hoverDel = false;
                        cv.style.cursor = 'grab';
                    } else {
                        hoverIdx = -1;
                        hoverDel = false;
                        cv.style.cursor = 'default';
                    }
                }
                if (hoverIdx !== oldHover || hoverDel !== oldDel) {
                    vePreview();
                }
            });

            function ketThucKeo(e) {
                if (!DRAG.active) return;
                var xoa = DRAG.moved && DRAG.overTrash;
                var idxXoa = DRAG.idx;
                DRAG.active = false;
                DRAG.moved = false;
                DRAG.overTrash = false;
                cv.style.cursor = 'default';

                if (cv.releasePointerCapture && e && e.pointerId !== undefined)
                    cv.releasePointerCapture(e.pointerId);

                if (xoa) {
                    state.selectedIdx = idxXoa;
                    hoverIdx = -1;
                    hoverDel = false;
                    xoaMonDangChon();
                } else {
                    renderKhayMon();
                    capNhatTongTien();
                    vePreview();
                }
            }

            cv.addEventListener('pointerup', ketThucKeo);
            cv.addEventListener('pointercancel', ketThucKeo);
            cv.addEventListener('pointerleave', function () {
                if (!DRAG.active && (hoverIdx !== -1 || hoverDel)) {
                    hoverIdx = -1;
                    hoverDel = false;
                    cv.style.cursor = 'default';
                    vePreview();
                }
            });

            cv.addEventListener('dblclick', function (e) {
                var pt = layToaDoCanvas(e);
                if (timNutXoa(pt.x, pt.y) >= 0) return;
                var hit = hitTestMon(pt.x, pt.y);
                if (hit) {
                    state.selectedIdx = hit.idx;
                    nhanDoiDoiXung();
                }
            });
        }

        window.addEventListener('DOMContentLoaded', function () {
            docStateTuHidden();
            ganSuKienCanvas();
            chuyenTab('day');
            capNhatTatCa();
        });
    </script>
</asp:Content>
