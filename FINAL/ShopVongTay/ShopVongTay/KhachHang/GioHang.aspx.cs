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
                if (Session["HoTen"] != null && string.IsNullOrEmpty(txtTenKhach.Text))
                {
                    txtTenKhach.Text = Session["HoTen"].ToString();
                }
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
                lblTamTinh.Text = "0";
                lblPhiShip.Text = "0 VNĐ";
                lblTongTien.Text = "0";
                PanelDatHang.Enabled = false;
                return;
            }

            lblTrong.Visible = false;
            PanelDatHang.Enabled = true;
            RepeaterGio.DataSource = gioHang;
            RepeaterGio.DataBind();

            decimal tamTinh = gioHang.Sum(x => x.ThanhTien);
            decimal phiShip = tamTinh >= 500000 ? 0 : 30000;
            decimal tongCong = tamTinh + phiShip;

            lblTamTinh.Text = tamTinh.ToString("N0");
            lblPhiShip.Text = phiShip == 0 ? "Miễn phí" : phiShip.ToString("N0") + " VNĐ";
            lblTongTien.Text = tongCong.ToString("N0");
        }

        protected void RepeaterGio_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null) return;

            int masp = int.Parse(e.CommandArgument.ToString());
            var item = gioHang.FirstOrDefault(x => x.MaSP == masp);
            if (item == null) return;

            if (e.CommandName == "Delete")
            {
                gioHang.Remove(item);
                lblKQ.Text = "";
            }
            else if (e.CommandName == "Tang")
            {
                var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == masp);
                if (sp != null && item.SoLuong + 1 > sp.SoLuong)
                {
                    lblKQ.Text = "Sản phẩm \"" + sp.TenSP + "\" chỉ còn " + sp.SoLuong + " trong kho!";
                    lblKQ.ForeColor = Color.Red;
                    return;
                }
                item.SoLuong += 1;
                lblKQ.Text = "";
            }
            else if (e.CommandName == "Giam")
            {
                if (item.SoLuong > 1)
                    item.SoLuong -= 1;
                else
                    gioHang.Remove(item);
                lblKQ.Text = "";
            }

            Session["GioHang"] = gioHang;
            LoadGioHang();
        }

        protected void btnDatHang_Click(object sender, EventArgs e)
        {
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null || gioHang.Count == 0)
            {
                lblKQ.Text = "Giỏ hàng đang trống!";
                lblKQ.ForeColor = Color.Red;
                return;
            }

            // Kiểm tra tồn kho trước khi tạo đơn
            foreach (var item in gioHang)
            {
                var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == item.MaSP);
                if (sp == null || item.SoLuong > sp.SoLuong)
                {
                    int ton = sp != null ? sp.SoLuong : 0;
                    lblKQ.Text = "Sản phẩm \"" + item.TenSP + "\" chỉ còn " + ton + " sản phẩm. Vui lòng điều chỉnh giỏ hàng!";
                    lblKQ.ForeColor = Color.Red;
                    return;
                }
            }

            decimal tamTinh = gioHang.Sum(x => x.ThanhTien);
            decimal phiShip = tamTinh >= 500000 ? 0 : 30000;
            decimal tongCong = tamTinh + phiShip;

            DonHang dh = new DonHang();
            if (Session["MaND"] != null)
            {
                dh.MaND = Convert.ToInt32(Session["MaND"]);
            }
            dh.TenKhach = txtTenKhach.Text.Trim();
            dh.SoDienThoai = txtSDT.Text.Trim();
            dh.DiaChi = txtDiaChi.Text.Trim();
            dh.NgayDat = DateTime.Now;
            dh.PhiShip = phiShip;
            dh.TrangThai = "Chờ xác nhận";
            dh.TongTien = tongCong;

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
                if (sp != null)
                    sp.SoLuong -= item.SoLuong;
            }
            csdl.SaveChanges();

            Session["GioHang"] = null;
            Session["LastOrderId"] = dh.MaDH;

            txtTenKhach.Text = Session["HoTen"] != null ? Session["HoTen"].ToString() : "";
            txtSDT.Text = "";
            txtDiaChi.Text = "";
            LoadGioHang();

            lblKQ.Text = "Đặt hàng thành công! Mã đơn hàng của bạn là #" + dh.MaDH + ".";
            lblKQ.ForeColor = Color.Green;
            lnkHoaDon.NavigateUrl = "~/KhachHang/HoaDon.aspx?id=" + dh.MaDH;
            lnkHoaDon.Visible = true;
        }
    }
}
