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
                int masp;
                if (Request.QueryString["id"] == null || !int.TryParse(Request.QueryString["id"], out masp))
                {
                    Response.Redirect("TrangChu.aspx");
                    return;
                }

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

                if (sp == null)
                {
                    Response.Redirect("TrangChu.aspx");
                    return;
                }

                hfMaSP.Value = sp.MaSP.ToString();
                lblLoaiNav.Text = sp.TenLoai;
                lblTenNav.Text = sp.TenSP;
                lblTenSP.Text = sp.TenSP;
                lblLoai.Text = sp.TenLoai;
                lblGia.Text = sp.Gia.ToString("N0");
                lblMoTa.Text = sp.MoTa;
                imgSP.ImageUrl = "~/hinh_anh/" + sp.HinhAnh;

                if (sp.SoLuong > 0)
                {
                    lblSoLuong.Text = "Còn " + sp.SoLuong + " sản phẩm";
                    btnThemGio.Enabled = true;
                }
                else
                {
                    lblSoLuong.Text = "Tạm hết hàng";
                    lblSoLuong.ForeColor = Color.Red;
                    btnThemGio.Enabled = false;
                    btnThemGio.Text = "Hết hàng";
                }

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
            int masp;
            int slMua;
            if (!int.TryParse(hfMaSP.Value, out masp) || !int.TryParse(txtSoLuongMua.Text.Trim(), out slMua) || slMua <= 0)
                return;

            var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == masp);
            if (sp == null)
            {
                Response.Redirect("TrangChu.aspx");
                return;
            }

            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null)
                gioHang = new List<CartItem>();

            var item = gioHang.FirstOrDefault(x => x.MaSP == masp);
            int daCoTrongGio = item != null ? item.SoLuong : 0;

            if (daCoTrongGio + slMua > sp.SoLuong)
            {
                lblKQ.Text = "Số lượng vượt quá tồn kho hiện có (" + sp.SoLuong + " sản phẩm)!";
                lblKQ.ForeColor = Color.Red;
                return;
            }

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
