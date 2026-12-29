using ShopVongTay.Models;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;

namespace ShopVongTay
{
    public partial class ChiTietSanPham : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] == null)
                {
                    Response.Redirect("TrangChu.aspx");
                    return;
                }

                int masp = int.Parse(Request.QueryString["id"]);
                var sp = (from s in csdl.SanPhams
                          join l in csdl.LoaiVongs on s.MaLoai equals l.MaLoai
                          where s.MaSP == masp
                          select new
                          {
                              s.MaSP,
                              s.MaLoai,
                              s.TenSP,
                              l.TenLoai,
                              s.Gia,
                              s.SoLuong,
                              s.MoTa,
                              s.HinhAnh
                          }).FirstOrDefault();

                hfMaSP.Value = sp.MaSP.ToString();
                lblLoaiNav.Text = sp.TenLoai;
                lblTenNav.Text = sp.TenSP;
                lblTenSP.Text = sp.TenSP;
                lblLoai.Text = sp.TenLoai;
                lblGia.Text = sp.Gia.ToString("N0");
                lblSoLuong.Text = sp.SoLuong.ToString();
                lblMoTa.Text = sp.MoTa;
                imgSP.ImageUrl = "~/hinh_anh/" + sp.HinhAnh;

                List<string> dsAnh = new List<string>();
                if (!string.IsNullOrEmpty(sp.HinhAnh) && sp.HinhAnh.EndsWith("1.jpg"))
                {
                    string goc = sp.HinhAnh.Substring(0, sp.HinhAnh.Length - 5);
                    for (int i = 1; i <= 4; i++)
                    {
                        string tenFile = goc + i + ".jpg";
                        if (File.Exists(Server.MapPath("~/hinh_anh/") + tenFile))
                            dsAnh.Add(tenFile);
                    }
                }
                if (dsAnh.Count > 1)
                {
                    PanelAnhPhu.Visible = true;
                    RepeaterAnh.DataSource = dsAnh;
                    RepeaterAnh.DataBind();
                }

                var dslq = csdl.SanPhams
                    .Where(x => x.MaLoai == sp.MaLoai && x.MaSP != sp.MaSP)
                    .OrderByDescending(x => x.MaSP)
                    .Take(4)
                    .ToList();
                PanelLienQuan.Visible = dslq.Count > 0;
                RepeaterLienQuan.DataSource = dslq;
                RepeaterLienQuan.DataBind();
            }
        }

        protected void btnThemGio_Click(object sender, EventArgs e)
        {
            int masp = int.Parse(hfMaSP.Value);
            int slMua = int.Parse(txtSoLuongMua.Text.Trim());

            var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == masp);

            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null)
                gioHang = new List<CartItem>();

            var item = gioHang.FirstOrDefault(x => x.MaSP == masp);
            if (item != null)
            {
                item.SoLuong += slMua;
            }
            else
            {
                gioHang.Add(new CartItem
                {
                    MaSP = sp.MaSP,
                    TenSP = sp.TenSP,
                    HinhAnh = sp.HinhAnh,
                    Gia = sp.Gia,
                    SoLuong = slMua
                });
            }

            Session["GioHang"] = gioHang;
            lblKQ.Text = "Đã thêm vào giỏ hàng!";
            lblKQ.ForeColor = Color.Green;
        }
    }
}
