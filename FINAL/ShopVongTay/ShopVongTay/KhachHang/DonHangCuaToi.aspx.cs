using ShopVongTay.Models;
using System;
using System.Linq;

namespace ShopVongTay
{
    public partial class DonHangCuaToi : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["MaND"] == null)
            {
                Response.Redirect("~/TaiKhoan/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int maND = Convert.ToInt32(Session["MaND"]);
                var ds = csdl.DonHangs
                    .Where(x => x.MaND == maND)
                    .OrderByDescending(x => x.NgayDat)
                    .ToList();

                RepeaterDonHang.Visible = ds.Count > 0;
                lblTrong.Visible = ds.Count == 0;
                RepeaterDonHang.DataSource = ds;
                RepeaterDonHang.DataBind();
            }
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
