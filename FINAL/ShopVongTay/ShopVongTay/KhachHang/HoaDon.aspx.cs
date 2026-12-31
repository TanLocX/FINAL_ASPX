using ShopVongTay.Models;
using System;
using System.Linq;

namespace ShopVongTay
{
    public partial class HoaDon : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int maDH;
                if (Request.QueryString["id"] == null || !int.TryParse(Request.QueryString["id"], out maDH))
                {
                    Response.Redirect("~/TrangChu.aspx");
                    return;
                }

                var dh = csdl.DonHangs.FirstOrDefault(x => x.MaDH == maDH);
                if (dh == null)
                {
                    Response.Redirect("~/TrangChu.aspx");
                    return;
                }

                bool laAdmin = Session["Quyen"] != null && Session["Quyen"].ToString() == "Admin";
                bool laChuDon = Session["MaND"] != null && dh.MaND.HasValue && Convert.ToInt32(Session["MaND"]) == dh.MaND.Value;
                bool vuaDat = Session["LastOrderId"] != null && Convert.ToInt32(Session["LastOrderId"]) == dh.MaDH;

                if (!laAdmin && !laChuDon && !vuaDat)
                {
                    Response.Redirect("~/TrangChu.aspx");
                    return;
                }

                lblMaDH.Text = dh.MaDH.ToString();
                lblNgayDat.Text = dh.NgayDat.ToString("dd/MM/yyyy HH:mm");
                lblTenKhach.Text = Server.HtmlEncode(dh.TenKhach);
                lblSDT.Text = Server.HtmlEncode(dh.SoDienThoai);
                lblDiaChi.Text = Server.HtmlEncode(dh.DiaChi);

                string ttCss = "tt-don tt-cho";
                if (dh.TrangThai == "Hoàn thành") ttCss = "tt-don tt-xong";
                else if (dh.TrangThai == "Đang giao") ttCss = "tt-don tt-giao";
                else if (dh.TrangThai == "Đã hủy") ttCss = "tt-don tt-huy";
                lblTrangThai.Text = "<span class='" + ttCss + "'>" + Server.HtmlEncode(dh.TrangThai) + "</span>";

                var dsCT = (from ct in csdl.ChiTietDonHangs
                            join sp in csdl.SanPhams on ct.MaSP equals sp.MaSP
                            where ct.MaDH == maDH
                            select new
                            {
                                sp.TenSP,
                                ct.DonGia,
                                ct.SoLuong,
                                ThanhTien = ct.SoLuong * ct.DonGia
                            }).ToList();

                RepeaterCT.DataSource = dsCT;
                RepeaterCT.DataBind();

                decimal tamTinh = dsCT.Sum(x => (decimal?)x.ThanhTien) ?? 0;
                lblTamTinh.Text = tamTinh.ToString("N0");
                lblPhiShip.Text = dh.PhiShip == 0 ? "Miễn phí" : dh.PhiShip.ToString("N0") + " đ";
                lblTongTien.Text = dh.TongTien.ToString("N0");
            }
        }
    }
}
