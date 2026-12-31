using ShopVongTay.Models;
using System;
using System.Drawing;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class QuanLyLoai : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Quyen"] == null || Session["Quyen"].ToString() != "Admin")
            {
                Response.Redirect("~/TaiKhoan/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LamMoiForm();
                LoadLoai();
            }
        }

        private void LoadLoai()
        {
            var ds = csdl.LoaiVongs
                .Select(l => new
                {
                    l.MaLoai,
                    l.TenLoai,
                    SoSP = l.SanPhams.Count(x => x.MoTa == null || !x.MoTa.StartsWith("[Thiết kế riêng]"))
                })
                .OrderBy(x => x.MaLoai)
                .ToList();

            RepeaterLoai.DataSource = ds;
            RepeaterLoai.DataBind();
        }

        private void LamMoiForm()
        {
            lblTieuDeForm.Text = "Thêm loại vòng mới";
            txtMaLoai.Text = "";
            txtTenLoai.Text = "";
            BtnInsert.Enabled = true;
            btnUpdate.Enabled = false;
        }

        protected void BtnInsert_Click(object sender, EventArgs e)
        {
            LoaiVong lv = new LoaiVong();
            lv.TenLoai = txtTenLoai.Text.Trim();
            csdl.LoaiVongs.Add(lv);
            csdl.SaveChanges();

            LamMoiForm();
            LoadLoai();
            lblKQ.Text = "Thêm loại vòng thành công!";
            lblKQ.ForeColor = Color.Green;
        }

        protected void RepeaterLoai_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int maLoai = int.Parse(e.CommandArgument.ToString());
            var lv = csdl.LoaiVongs.FirstOrDefault(x => x.MaLoai == maLoai);
            if (lv == null) return;

            if (e.CommandName == "Chon")
            {
                lblTieuDeForm.Text = "Sửa loại vòng #" + lv.MaLoai;
                txtMaLoai.Text = lv.MaLoai.ToString();
                txtTenLoai.Text = lv.TenLoai;
                BtnInsert.Enabled = false;
                btnUpdate.Enabled = true;
                lblKQ.Text = "";
            }
            else if (e.CommandName == "Xoa")
            {
                if (csdl.SanPhams.Any(x => x.MaLoai == maLoai))
                {
                    lblKQ.Text = "Không thể xóa loại vòng đang có sản phẩm!";
                    lblKQ.ForeColor = Color.Red;
                    return;
                }

                csdl.LoaiVongs.Remove(lv);
                csdl.SaveChanges();
                LamMoiForm();
                LoadLoai();
                lblKQ.Text = "Đã xóa loại vòng!";
                lblKQ.ForeColor = Color.Green;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int maLoai = int.Parse(txtMaLoai.Text);
            var lv = csdl.LoaiVongs.FirstOrDefault(x => x.MaLoai == maLoai);
            if (lv != null)
            {
                lv.TenLoai = txtTenLoai.Text.Trim();
                csdl.SaveChanges();
                LamMoiForm();
                LoadLoai();
                lblKQ.Text = "Cập nhật thành công!";
                lblKQ.ForeColor = Color.Green;
            }
        }

        protected void BtnCancel_Click(object sender, EventArgs e)
        {
            LamMoiForm();
            lblKQ.Text = "";
        }
    }
}
