using ShopVongTay.Models;
using System;
using System.Drawing;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class QuanLySanPham : System.Web.UI.Page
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
                LoadLoaiHang();
                LamMoiForm();
            }
        }

        private void LoadLoaiHang()
        {
            var dsloai = csdl.LoaiVongs.OrderBy(x => x.TenLoai).ToList();

            ddlLoaiHang.DataSource = dsloai;
            ddlLoaiHang.DataTextField = "TenLoai";
            ddlLoaiHang.DataValueField = "MaLoai";
            ddlLoaiHang.DataBind();

            ddlLocLoai.DataSource = dsloai;
            ddlLocLoai.DataTextField = "TenLoai";
            ddlLocLoai.DataValueField = "MaLoai";
            ddlLocLoai.DataBind();
            ddlLocLoai.Items.Insert(0, new ListItem("-- Tất cả loại --", "0"));
        }

        private void LoadSanPham()
        {
            int maLoai = int.Parse(ddlLocLoai.SelectedValue);
            string tuKhoa = txtTimAdmin.Text.Trim();

            var query = from sp in csdl.SanPhams
                        join lh in csdl.LoaiVongs on sp.MaLoai equals lh.MaLoai
                        select new
                        {
                            sp.MaSP,
                            sp.MaLoai,
                            sp.TenSP,
                            lh.TenLoai,
                            sp.Gia,
                            sp.SoLuong,
                            sp.HinhAnh
                        };

            if (maLoai != 0)
                query = query.Where(x => x.MaLoai == maLoai);

            if (tuKhoa != "")
                query = query.Where(x => x.TenSP.Contains(tuKhoa));

            var dssp = query.OrderByDescending(x => x.MaSP).ToList();
            ListViewSP.DataSource = dssp;
            ListViewSP.DataBind();
            lblTongSP.Text = dssp.Count.ToString();
        }

        private void LamMoiForm()
        {
            lblTieuDeForm.Text = "Thêm sản phẩm mới";
            txtMaSP.Text = "";
            txtTenSP.Text = "";
            txtMoTa.Text = "";
            txtGia.Text = "";
            txtSoLuong.Text = "";
            BtnInsert.Enabled = true;
            btnUpdate.Enabled = false;
            imgSP.ImageUrl = "";
            imgSP.Style["display"] = "none";
        }

        protected void DataPagerSP_PreRender(object sender, EventArgs e)
        {
            LoadSanPham();
        }

        protected void ddlLocLoai_SelectedIndexChanged(object sender, EventArgs e)
        {
            DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
        }

        protected void btnTimAdmin_Click(object sender, EventArgs e)
        {
            DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
        }

        protected void BtnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                SanPham spmoi = new SanPham();
                spmoi.TenSP = txtTenSP.Text.Trim();
                spmoi.MaLoai = int.Parse(ddlLoaiHang.SelectedValue);
                spmoi.MoTa = txtMoTa.Text.Trim();
                spmoi.Gia = decimal.Parse(txtGia.Text.Trim());
                spmoi.SoLuong = int.Parse(txtSoLuong.Text.Trim());

                if (fuHinhAnh.HasFile)
                {
                    string tenanh = fuHinhAnh.FileName;
                    fuHinhAnh.SaveAs(Server.MapPath("~/hinh_anh/") + tenanh);
                    spmoi.HinhAnh = tenanh;
                }

                csdl.SanPhams.Add(spmoi);
                csdl.SaveChanges();

                LamMoiForm();
                lblKQ.Text = "Thêm sản phẩm thành công!";
                lblKQ.ForeColor = Color.Green;
            }
            catch (Exception)
            {
                lblKQ.Text = "Thêm sản phẩm thất bại!";
                lblKQ.ForeColor = Color.Red;
            }
        }

        protected void ListViewSP_ItemCommand(object sender, ListViewCommandEventArgs e)
        {
            int masp = int.Parse(e.CommandArgument.ToString());
            var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == masp);
            if (sp == null) return;

            if (e.CommandName == "Chon")
            {
                lblTieuDeForm.Text = "Chỉnh sửa sản phẩm #" + sp.MaSP;
                txtMaSP.Text = sp.MaSP.ToString();
                txtTenSP.Text = sp.TenSP;
                txtMoTa.Text = sp.MoTa;
                txtGia.Text = sp.Gia.ToString("0");
                txtSoLuong.Text = sp.SoLuong.ToString();
                ddlLoaiHang.SelectedValue = sp.MaLoai.ToString();

                BtnInsert.Enabled = false;
                btnUpdate.Enabled = true;
                lblKQ.Text = "";

                if (!string.IsNullOrEmpty(sp.HinhAnh))
                {
                    imgSP.ImageUrl = "~/hinh_anh/" + sp.HinhAnh;
                    imgSP.Style["display"] = "block";
                }
                else
                {
                    imgSP.ImageUrl = "";
                    imgSP.Style["display"] = "none";
                }
            }
            else if (e.CommandName == "Xoa")
            {
                if (csdl.ChiTietDonHangs.Any(x => x.MaSP == masp))
                {
                    lblKQ.Text = "Không thể xóa sản phẩm đã có trong đơn hàng! Bạn có thể cập nhật tồn kho về 0 để ngừng bán.";
                    lblKQ.ForeColor = Color.Red;
                    return;
                }

                csdl.SanPhams.Remove(sp);
                csdl.SaveChanges();
                LamMoiForm();

                lblKQ.Text = "Đã xóa sản phẩm!";
                lblKQ.ForeColor = Color.Green;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int masp = int.Parse(txtMaSP.Text);
            var spsua = csdl.SanPhams.FirstOrDefault(x => x.MaSP == masp);
            if (spsua != null)
            {
                spsua.TenSP = txtTenSP.Text.Trim();
                spsua.MaLoai = int.Parse(ddlLoaiHang.SelectedValue);
                spsua.MoTa = txtMoTa.Text.Trim();
                spsua.Gia = decimal.Parse(txtGia.Text.Trim());
                spsua.SoLuong = int.Parse(txtSoLuong.Text.Trim());

                if (fuHinhAnh.HasFile)
                {
                    string tenanh = fuHinhAnh.FileName;
                    fuHinhAnh.SaveAs(Server.MapPath("~/hinh_anh/") + tenanh);
                    spsua.HinhAnh = tenanh;
                }

                csdl.SaveChanges();
                LamMoiForm();

                lblKQ.Text = "Cập nhật sản phẩm thành công!";
                lblKQ.ForeColor = Color.Green;
            }
            else
            {
                lblKQ.Text = "Cập nhật sản phẩm thất bại!";
                lblKQ.ForeColor = Color.Red;
            }
        }

        protected void BtnCancel_Click(object sender, EventArgs e)
        {
            LamMoiForm();
            lblKQ.Text = "";
        }
    }
}
