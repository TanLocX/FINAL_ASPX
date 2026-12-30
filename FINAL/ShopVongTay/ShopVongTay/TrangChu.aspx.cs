using ShopVongTay.Models;
using System;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class TrangChu : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        private void LoadLoai()
        {
            int tongSP = csdl.SanPhams.Count(x => x.MoTa == null || !x.MoTa.StartsWith("[Thiết kế riêng]"));
            var dsTab = csdl.LoaiVongs
                .OrderBy(x => x.TenLoai)
                .Select(l => new
                {
                    l.MaLoai,
                    l.TenLoai,
                    SoSP = l.SanPhams.Count(x => x.MoTa == null || !x.MoTa.StartsWith("[Thiết kế riêng]"))
                })
                .ToList();

            dsTab.Insert(0, new { MaLoai = 0, TenLoai = "Tất cả", SoSP = tongSP });
            RepeaterLoai.DataSource = dsTab;
            RepeaterLoai.DataBind();
        }

        public string LayClassTab(object maLoai)
        {
            if (maLoai.ToString() == hfMaLoai.Value)
                return "tab-loai tab-loai-active";
            return "tab-loai";
        }

        private void LoadSanPham()
        {
            int maLoai = int.Parse(hfMaLoai.Value);
            string tuKhoa = txtTimKiem.Text.Trim();
            string khoangGia = ddlKhoangGia.SelectedValue;
            string sapXep = ddlSapXep.SelectedValue;
            bool conHang = chkConHang.Checked;

            var query = from sp in csdl.SanPhams
                        join lh in csdl.LoaiVongs on sp.MaLoai equals lh.MaLoai
                        where sp.MoTa == null || !sp.MoTa.StartsWith("[Thiết kế riêng]")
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

            if (khoangGia == "duoi300")
                query = query.Where(x => x.Gia < 300000);
            else if (khoangGia == "300-500")
                query = query.Where(x => x.Gia >= 300000 && x.Gia <= 500000);
            else if (khoangGia == "tren500")
                query = query.Where(x => x.Gia > 500000);

            if (conHang)
                query = query.Where(x => x.SoLuong > 0);

            if (sapXep == "tang")
                query = query.OrderBy(x => x.Gia);
            else if (sapXep == "giam")
                query = query.OrderByDescending(x => x.Gia);
            else
                query = query.OrderBy(x => x.HinhAnh != null && x.HinhAnh.StartsWith("pt") ? 1 : 0)
                             .ThenByDescending(x => x.MaSP);

            var dssp = query.ToList();
            ListViewSP.DataSource = dssp;
            ListViewSP.DataBind();
            lblTong.Text = dssp.Count.ToString();

            LoadLoai();
            btnXoaLoc.Visible = maLoai != 0 || tuKhoa != "" || khoangGia != "" || sapXep != "moi" || conHang;
        }

        protected void DataPagerSP_PreRender(object sender, EventArgs e)
        {
            LoadSanPham();
        }

        protected void RepeaterLoai_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ChonLoai")
            {
                hfMaLoai.Value = e.CommandArgument.ToString();
                DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
            }
        }

        protected void BoLoc_Changed(object sender, EventArgs e)
        {
            DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
        }

        protected void btnTim_Click(object sender, EventArgs e)
        {
            DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
        }

        protected void btnXoaLoc_Click(object sender, EventArgs e)
        {
            hfMaLoai.Value = "0";
            txtTimKiem.Text = "";
            ddlKhoangGia.SelectedValue = "";
            ddlSapXep.SelectedValue = "moi";
            chkConHang.Checked = false;
            DataPagerSP.SetPageProperties(0, DataPagerSP.PageSize, false);
        }
    }
}
