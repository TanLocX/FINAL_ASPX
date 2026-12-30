using ShopVongTay.Models;
using System;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class TrangChu : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLoai();
            }
        }

        private void LoadLoai()
        {
            ddlLoaiLoc.DataSource = csdl.LoaiVongs.OrderBy(x => x.TenLoai).ToList();
            ddlLoaiLoc.DataTextField = "TenLoai";
            ddlLoaiLoc.DataValueField = "MaLoai";
            ddlLoaiLoc.DataBind();
            ddlLoaiLoc.Items.Insert(0, new ListItem("-- Tất cả loại --", "0"));
        }

        private void LoadSanPham()
        {
            int maLoai = int.Parse(ddlLoaiLoc.SelectedValue);
            string tuKhoa = txtTimKiem.Text.Trim();
            string sapXep = ddlSapXep.SelectedValue;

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

            if (sapXep == "tang")
                query = query.OrderBy(x => x.Gia);
            else if (sapXep == "giam")
                query = query.OrderByDescending(x => x.Gia);
            else
                query = query.OrderByDescending(x => x.MaSP);

            var dssp = query.ToList();
            ListViewSP.DataSource = dssp;
            ListViewSP.DataBind();
            lblTong.Text = dssp.Count.ToString();
        }

        protected void DataPagerSP_PreRender(object sender, EventArgs e)
        {
            LoadSanPham();
        }

        protected void ddlLoaiLoc_SelectedIndexChanged(object sender, EventArgs e)
        {
            DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
        }

        protected void ddlSapXep_SelectedIndexChanged(object sender, EventArgs e)
        {
            DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
        }

        protected void btnTim_Click(object sender, EventArgs e)
        {
            DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
        }
    }
}
