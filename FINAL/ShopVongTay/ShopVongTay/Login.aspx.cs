using ShopVongTay.Models;
using System;
using System.Drawing;
using System.Linq;

namespace ShopVongTay
{
    public partial class Login : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string u = txtUsername.Text.Trim();
            string p = txtPassword.Text.Trim();

            var nd = csdl.NguoiDungs.FirstOrDefault(x => x.TenDangNhap == u && x.MatKhau == p);
            if (nd != null)
            {
                Session["MaND"] = nd.MaND;
                Session["Username"] = nd.TenDangNhap;
                Session["HoTen"] = nd.HoTen;
                Session["Quyen"] = nd.Quyen;

                if (nd.Quyen == "Admin")
                    Response.Redirect("AdminDashboard.aspx");
                else
                    Response.Redirect("TrangChu.aspx");
            }
            else
            {
                lblKQ.Text = "Sai tài khoản hoặc mật khẩu!";
                lblKQ.ForeColor = Color.Red;
            }
        }
    }
}
