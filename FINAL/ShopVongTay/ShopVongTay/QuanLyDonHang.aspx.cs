using ShopVongTay.Models;
using System;
using System.Drawing;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class QuanLyDonHang : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Quyen"] == null || Session["Quyen"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDonHang();
            }
        }

        private void LoadDonHang()
        {
            string tt = ddlLocTrangThai.SelectedValue;
            var query = csdl.DonHangs.AsQueryable();
            if (!string.IsNullOrEmpty(tt))
                query = query.Where(x => x.TrangThai == tt);

            RepeaterDH.DataSource = query.OrderByDescending(x => x.NgayDat).ToList();
            RepeaterDH.DataBind();
        }

        protected void ddlLocTrangThai_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadDonHang();
        }

        protected void RepeaterDH_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Xem")
            {
                int maDH = int.Parse(e.CommandArgument.ToString());
                HienChiTiet(maDH);
            }
        }

        private void HienChiTiet(int maDH)
        {
            var dh = csdl.DonHangs.FirstOrDefault(x => x.MaDH == maDH);
            if (dh == null) return;

            PanelCho.Visible = false;
            PanelChiTiet.Visible = true;
            hfMaDH.Value = dh.MaDH.ToString();
            lblMaDH.Text = dh.MaDH.ToString();
            lnkInHoaDon.NavigateUrl = "HoaDon.aspx?id=" + dh.MaDH;
            lblKhach.Text = Server.HtmlEncode(dh.TenKhach);
            lblSDT.Text = Server.HtmlEncode(dh.SoDienThoai);
            lblDiaChi.Text = Server.HtmlEncode(dh.DiaChi);
            lblNgayDat.Text = dh.NgayDat.ToString("dd/MM/yyyy HH:mm");
            lblPhiShip.Text = dh.PhiShip == 0 ? "Miễn phí" : dh.PhiShip.ToString("N0") + " đ";
            lblTongTien.Text = dh.TongTien.ToString("N0");
            ddlTrangThai.SelectedValue = dh.TrangThai;

            var dsCT = (from ct in csdl.ChiTietDonHangs
                        join sp in csdl.SanPhams on ct.MaSP equals sp.MaSP
                        where ct.MaDH == maDH
                        select new
                        {
                            sp.TenSP,
                            ct.SoLuong,
                            ThanhTien = ct.SoLuong * ct.DonGia
                        }).ToList();

            RepeaterCT.DataSource = dsCT;
            RepeaterCT.DataBind();
        }

        protected void btnCapNhat_Click(object sender, EventArgs e)
        {
            int maDH;
            if (!int.TryParse(hfMaDH.Value, out maDH)) return;

            var dh = csdl.DonHangs.FirstOrDefault(x => x.MaDH == maDH);
            if (dh == null) return;

            string ttCu = dh.TrangThai;
            string ttMoi = ddlTrangThai.SelectedValue;

            if (ttCu != "Đã hủy" && ttMoi == "Đã hủy")
            {
                // Hoàn lại tồn kho khi hủy đơn
                var dsCT = csdl.ChiTietDonHangs.Where(x => x.MaDH == maDH).ToList();
                foreach (var ct in dsCT)
                {
                    var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == ct.MaSP);
                    if (sp != null) sp.SoLuong += ct.SoLuong;
                }
            }
            else if (ttCu == "Đã hủy" && ttMoi != "Đã hủy")
            {
                // Kiểm tra và trừ lại tồn kho nếu khôi phục đơn đã hủy
                var dsCT = csdl.ChiTietDonHangs.Where(x => x.MaDH == maDH).ToList();
                foreach (var ct in dsCT)
                {
                    var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == ct.MaSP);
                    if (sp == null || sp.SoLuong < ct.SoLuong)
                    {
                        lblKQ.Text = "Không đủ tồn kho để khôi phục đơn hàng #" + maDH + "!";
                        lblKQ.ForeColor = Color.Red;
                        return;
                    }
                }
                foreach (var ct in dsCT)
                {
                    var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == ct.MaSP);
                    sp.SoLuong -= ct.SoLuong;
                }
            }

            dh.TrangThai = ttMoi;
            csdl.SaveChanges();

            lblKQ.Text = "Đã cập nhật trạng thái đơn hàng #" + maDH + " sang \"" + ttMoi + "\".";
            lblKQ.ForeColor = Color.Green;
            LoadDonHang();
            HienChiTiet(maDH);
        }

        public string LayMauTrangThai(string tt)
        {
            if (tt == "Hoàn thành") return "tt-don tt-xong";
            if (tt == "Đang giao") return "tt-don tt-giao";
            if (tt == "Đã hủy") return "tt-don tt-huy";
            return "tt-don tt-cho";
        }
    }
}
