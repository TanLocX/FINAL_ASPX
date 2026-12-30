using ShopVongTay.Models;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Web.Script.Serialization;

namespace ShopVongTay
{
    public partial class ThietKeVong : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        public string JsonDayDeo { get; set; }
        public string JsonCharm { get; set; }
        public string JsonVongChan { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            NapDuLieuThietKe();
        }

        private void NapDuLieuThietKe()
        {
            var dsMo = csdl.NguyenLieuThietKes
                .Where(x => x.DangMoBan)
                .OrderBy(x => x.MaNL)
                .ToList();

            var dsTatCa = dsMo
                .Select(x => new
                {
                    ma = x.MaCode,
                    ten = x.TenNL,
                    nhom = x.Nhom,
                    chuDe = string.IsNullOrWhiteSpace(x.ChuDe) ? "Khác" : x.ChuDe,
                    gia = x.Gia,
                    hinh = "hinh_anh/studio/" + x.HinhAnh,
                    hinhTrenVong = string.IsNullOrWhiteSpace(x.HinhTrenVong)
                        ? "hinh_anh/studio/" + x.HinhAnh
                        : "hinh_anh/studio/" + x.HinhTrenVong
                })
                .ToList();

            var dsDay = dsTatCa.Where(x => x.nhom == "DayDeo").ToList();
            var dsCharm = dsTatCa.Where(x => x.nhom == "Charm").ToList();
            var dsVC = dsTatCa.Where(x => x.nhom == "VongChan").ToList();

            JavaScriptSerializer serializer = new JavaScriptSerializer();
            JsonDayDeo = serializer.Serialize(dsDay);
            JsonCharm = serializer.Serialize(dsCharm);
            JsonVongChan = serializer.Serialize(dsVC);

            if (!IsPostBack)
            {
                if (dsDay.Count > 0)
                {
                    var macDinhDay = dsDay.FirstOrDefault(x => x.ma == "day-cuoc-1") ?? dsDay[0];
                    hfDayDeo.Value = macDinhDay.ma;
                }
                else
                {
                    hfDayDeo.Value = "";
                }

                // Gợi ý sẵn 1 mẫu phối đẹp khi mới mở trang
                List<string> monMacDinh = new List<string>();
                string[] goiY = new string[] { "vc-vc-1", "charm-bear-1", "vc-vc-1" };
                foreach (string ma in goiY)
                {
                    bool tonTai = dsVC.Any(x => x.ma == ma) || dsCharm.Any(x => x.ma == ma);
                    if (tonTai) monMacDinh.Add(ma);
                }
                if (monMacDinh.Count == 0 && dsCharm.Count > 0)
                    monMacDinh.Add(dsCharm[0].ma);

                hfDanhSachMon.Value = string.Join(",", monMacDinh);
            }
        }

        private string LuuAnhThietKe(string base64)
        {
            if (string.IsNullOrWhiteSpace(base64))
                return "charm-hoa-cuc.jpg";

            byte[] bytes = Convert.FromBase64String(base64);
            string tenFile = "custom_" + DateTime.Now.ToString("yyyyMMddHHmmssfff") + ".png";
            File.WriteAllBytes(Path.Combine(Server.MapPath("~/hinh_anh/"), tenFile), bytes);
            return tenFile;
        }

        protected void btnThemGio_Click(object sender, EventArgs e)
        {
            lblLoi.Text = "";
            PanelThanhCong.Visible = false;

            var dsMo = csdl.NguyenLieuThietKes.Where(x => x.DangMoBan).ToList();
            string maDay = hfDayDeo.Value.Trim();

            var dayDeo = dsMo.FirstOrDefault(x => x.Nhom == "DayDeo" && x.MaCode == maDay);
            if (dayDeo == null)
            {
                lblLoi.Text = "Dây đeo đã chọn hiện không còn mở bán. Vui lòng chọn lại!";
                return;
            }

            double chuVi = double.Parse(hfChuVi.Value, CultureInfo.InvariantCulture);

            decimal tongTien = dayDeo.Gia;
            int soCharm = 0;
            int soVC = 0;
            List<string> tenCacMon = new List<string>();

            if (!string.IsNullOrWhiteSpace(hfDanhSachMon.Value))
            {
                string[] tach = hfDanhSachMon.Value.Split(',');
                foreach (string item in tach)
                {
                    if (tenCacMon.Count >= 9) break;
                    string ma = item.Trim();
                    if (ma == "") continue;

                    var mon = dsMo.FirstOrDefault(x => (x.Nhom == "Charm" || x.Nhom == "VongChan") && x.MaCode == ma);
                    if (mon != null)
                    {
                        tenCacMon.Add(mon.TenNL);
                        tongTien += mon.Gia;
                        if (mon.Nhom == "Charm") soCharm++;
                        else soVC++;
                    }
                }
            }

            string khacTen = txtKhacTen.Text.Trim();
            string tenAnh = LuuAnhThietKe(hfAnhBase64.Value);
            hfAnhBase64.Value = "";

            var loaiHandmade = csdl.LoaiVongs.First(x => x.TenLoai.Contains("handmade") || x.TenLoai.Contains("charm"));

            string tenSP = "Vòng tự thiết kế: " + dayDeo.TenNL;
            if (soCharm > 0) tenSP += " + " + soCharm + " charm";
            if (soVC > 0) tenSP += " + " + soVC + " chặn";
            if (khacTen != "") tenSP += " [" + khacTen + "]";
            if (tenSP.Length > 150) tenSP = tenSP.Substring(0, 150);

            string moTa = "[Thiết kế riêng] "
                + "Cổ tay: " + chuVi.ToString("0.0", CultureInfo.InvariantCulture) + "cm; "
                + "Dây đeo: " + dayDeo.TenNL;
            if (tenCacMon.Count > 0)
                moTa += "; Phối (trái→phải): " + string.Join(" → ", tenCacMon);
            else
                moTa += "; Chỉ dây đeo trơn";
            if (khacTen != "")
                moTa += "; Ghi chú: " + khacTen;
            if (moTa.Length > 500) moTa = moTa.Substring(0, 500);

            SanPham sp = new SanPham();
            sp.MaLoai = loaiHandmade.MaLoai;
            sp.TenSP = tenSP;
            sp.MoTa = moTa;
            sp.Gia = tongTien;
            sp.SoLuong = 5;
            sp.HinhAnh = tenAnh;

            csdl.SanPhams.Add(sp);
            csdl.SaveChanges();

            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null)
                gioHang = new List<CartItem>();

            gioHang.Add(new CartItem
            {
                MaSP = sp.MaSP,
                TenSP = sp.TenSP,
                HinhAnh = sp.HinhAnh,
                Gia = sp.Gia,
                SoLuong = 1
            });

            Session["GioHang"] = gioHang;

            PanelThanhCong.Visible = true;
            imgDaLuu.ImageUrl = "~/hinh_anh/" + sp.HinhAnh;
            lblKQ.Text = Server.HtmlEncode(sp.TenSP) + " — <strong>" + sp.Gia.ToString("N0") + "đ</strong>";
        }
    }
}
