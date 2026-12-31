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
                    hinh = ResolveUrl("~/hinh_anh/studio/" + x.HinhAnh),
                    hinhTrenVong = string.IsNullOrWhiteSpace(x.HinhTrenVong)
                        ? ResolveUrl("~/hinh_anh/studio/" + x.HinhAnh)
                        : ResolveUrl("~/hinh_anh/studio/" + x.HinhTrenVong)
                })
                .ToList();

            var dsDay = dsTatCa.Where(x => x.nhom == "DayDeo").ToList();
            var dsCharm = dsTatCa.Where(x => x.nhom == "Charm").ToList();
            var dsVC = dsTatCa.Where(x => x.nhom == "VongChan").ToList();

            JavaScriptSerializer serializer = new JavaScriptSerializer();
            hfJsonDay.Value = serializer.Serialize(dsDay);
            hfJsonCharm.Value = serializer.Serialize(dsCharm);
            hfJsonVC.Value = serializer.Serialize(dsVC);

            if (!IsPostBack)
            {
                string preset = (Request.QueryString["preset"] ?? "").Trim().ToLower();
                string maDayMacDinh = "day-cuoc-1";
                string[] goiY = new string[] { "vc-vc-1", "charm-bear-1", "vc-vc-1" };

                if (preset == "kitty")
                {
                    maDayMacDinh = "day-cuoc-2";
                    goiY = new string[] { "vc-vc-1", "charm-hk-1", "charm-bhk-bac", "vc-vc-1" };
                }
                else if (preset == "phat")
                {
                    maDayMacDinh = "day-dan-1";
                    goiY = new string[] { "vc-dua-1", "charm-phat-1", "charm-ht-100", "vc-dua-1" };
                }
                else if (preset == "bear")
                {
                    maDayMacDinh = "day-cuoc-1";
                    goiY = new string[] { "vc-hoa-1", "charm-bear-1", "charm-bear-5", "vc-hoa-1" };
                }

                if (dsDay.Count > 0)
                {
                    var macDinhDay = dsDay.FirstOrDefault(x => x.ma == maDayMacDinh) ?? dsDay[0];
                    hfDayDeo.Value = macDinhDay.ma;
                }
                else
                {
                    hfDayDeo.Value = "";
                }

                List<string> monMacDinh = new List<string>();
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
