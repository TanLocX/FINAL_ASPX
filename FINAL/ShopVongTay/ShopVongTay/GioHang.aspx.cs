using ShopVongTay.Models;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class GioHang : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadGioHang();
            }
        }

        private void LoadGioHang()
        {
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null || gioHang.Count == 0)
            {
                RepeaterGio.DataSource = null;
                RepeaterGio.DataBind();
                lblTrong.Visible = true;
                lblTongTien.Text = "0";
                PanelDatHang.Enabled = false;
                return;
            }

            lblTrong.Visible = false;
            PanelDatHang.Enabled = true;
            RepeaterGio.DataSource = gioHang;
            RepeaterGio.DataBind();
            decimal tongTien = gioHang.Sum(x => x.ThanhTien);
            lblTongTien.Text = tongTien.ToString("N0");
        }

        protected void RepeaterGio_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Delete")
            {
                int masp = int.Parse(e.CommandArgument.ToString());
                List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
                var item = gioHang.FirstOrDefault(x => x.MaSP == masp);
                gioHang.Remove(item);
                Session["GioHang"] = gioHang;
                LoadGioHang();
            }
        }

        protected void btnDatHang_Click(object sender, EventArgs e)
        {
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;

            DonHang dh = new DonHang();
            dh.TenKhach = txtTenKhach.Text.Trim();
            dh.SoDienThoai = txtSDT.Text.Trim();
            dh.DiaChi = txtDiaChi.Text.Trim();
            dh.NgayDat = DateTime.Now;
            dh.TongTien = gioHang.Sum(x => x.ThanhTien);

            csdl.DonHangs.Add(dh);
            csdl.SaveChanges();

            foreach (var item in gioHang)
            {
                ChiTietDonHang ct = new ChiTietDonHang();
                ct.MaDH = dh.MaDH;
                ct.MaSP = item.MaSP;
                ct.SoLuong = item.SoLuong;
                ct.DonGia = item.Gia;
                csdl.ChiTietDonHangs.Add(ct);

                var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == item.MaSP);
                sp.SoLuong -= item.SoLuong;
            }
            csdl.SaveChanges();

            Session["GioHang"] = null;
            txtTenKhach.Text = "";
            txtSDT.Text = "";
            txtDiaChi.Text = "";
            LoadGioHang();

            lblKQ.Text = "Đặt hàng thành công!";
            lblKQ.ForeColor = Color.Green;
        }
    }
}
