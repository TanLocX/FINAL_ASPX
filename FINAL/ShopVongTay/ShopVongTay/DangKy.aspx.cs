using ShopVongTay.Models;
using System;
using System.Drawing;
using System.Linq;

namespace ShopVongTay
{
    public partial class DangKy : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnDangKy_Click(object sender, EventArgs e)
        {
            string u = txtUsername.Text.Trim();
            string p = txtPassword.Text.Trim();
            string hoTen = txtHoTen.Text.Trim();

            if (csdl.NguoiDungs.Any(x => x.TenDangNhap == u))
            {
                lblKQ.Text = "Tên đăng nhập này đã tồn tại!";
                lblKQ.ForeColor = Color.Red;
                return;
            }

            NguoiDung nd = new NguoiDung();
            nd.TenDangNhap = u;
            nd.MatKhau = p;
            nd.HoTen = hoTen;
            nd.Quyen = "User";

            csdl.NguoiDungs.Add(nd);
            csdl.SaveChanges();

            txtHoTen.Text = "";
            txtUsername.Text = "";
            lblKQ.Text = "Đăng ký thành công! Bạn có thể đăng nhập ngay.";
            lblKQ.ForeColor = Color.Green;
        }
    }
}
