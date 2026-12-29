using ShopVongTay.Models;
using System;
using System.Linq;
using System.Text;
using System.Web.Script.Serialization;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        public string JsonThang = "[]";
        public string JsonDoanhThu = "[]";
        public string JsonTenLoai = "[]";
        public string JsonDoanhThuLoai = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Quyen"] == null || Session["Quyen"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadNam();
                LoadThongKe();
            }
        }

        private void LoadNam()
        {
            ddlNam.Items.Add(new ListItem("-- Tất cả các năm --", "0"));

            var dsNam = csdl.DonHangs
                .Select(x => x.NgayDat.Year)
                .Distinct()
                .OrderByDescending(x => x)
                .ToList();

            foreach (int nam in dsNam)
            {
                ddlNam.Items.Add(new ListItem("Năm " + nam, nam.ToString()));
            }
        }

        private IQueryable<DonHang> LayDonHangTheoNam()
        {
            int namChon = int.Parse(ddlNam.SelectedValue);
            var queryDH = csdl.DonHangs.AsQueryable();
            if (namChon != 0)
                queryDH = queryDH.Where(x => x.NgayDat.Year == namChon);
            return queryDH;
        }

        private void LoadThongKe()
        {
            var dsDH = LayDonHangTheoNam().ToList();
            var dsMaDH = dsDH.Select(x => x.MaDH).ToList();

            var dsCT = (from ct in csdl.ChiTietDonHangs
                        join sp in csdl.SanPhams on ct.MaSP equals sp.MaSP
                        join lv in csdl.LoaiVongs on sp.MaLoai equals lv.MaLoai
                        where dsMaDH.Contains(ct.MaDH)
                        select new
                        {
                            ct.MaSP,
                            sp.TenSP,
                            sp.HinhAnh,
                            lv.TenLoai,
                            ct.SoLuong,
                            ThanhTien = ct.SoLuong * ct.DonGia
                        }).ToList();

            // 4 thẻ KPI
            decimal tongDoanhThu = dsDH.Sum(x => x.TongTien);
            lblTongDoanhThu.Text = tongDoanhThu.ToString("N0");
            lblTongDonHang.Text = dsDH.Count.ToString();
            lblTongSanPham.Text = csdl.SanPhams.Count().ToString();
            lblTongTonKho.Text = csdl.SanPhams.Sum(x => x.SoLuong).ToString("N0");
            lblTongDaBan.Text = dsCT.Sum(x => x.SoLuong).ToString("N0");

            JavaScriptSerializer js = new JavaScriptSerializer();

            // Biểu đồ doanh thu theo tháng
            var theoThang = dsDH
                .GroupBy(x => new { x.NgayDat.Year, x.NgayDat.Month })
                .OrderBy(g => g.Key.Year).ThenBy(g => g.Key.Month)
                .Select(g => new
                {
                    Nhan = "T" + g.Key.Month + "/" + g.Key.Year,
                    Tong = g.Sum(x => x.TongTien)
                }).ToList();

            JsonThang = js.Serialize(theoThang.Select(x => x.Nhan).ToList());
            JsonDoanhThu = js.Serialize(theoThang.Select(x => x.Tong).ToList());

            // Biểu đồ doanh thu theo loại vòng
            var theoLoai = dsCT
                .GroupBy(x => x.TenLoai)
                .Select(g => new
                {
                    TenLoai = g.Key,
                    Tong = g.Sum(x => x.ThanhTien)
                }).OrderByDescending(x => x.Tong).ToList();

            JsonTenLoai = js.Serialize(theoLoai.Select(x => x.TenLoai).ToList());
            JsonDoanhThuLoai = js.Serialize(theoLoai.Select(x => x.Tong).ToList());

            // Top 5 sản phẩm bán chạy
            var topSP = dsCT
                .GroupBy(x => new { x.MaSP, x.TenSP, x.HinhAnh })
                .Select(g => new
                {
                    g.Key.TenSP,
                    g.Key.HinhAnh,
                    DaBan = g.Sum(x => x.SoLuong),
                    DoanhThu = g.Sum(x => x.ThanhTien)
                })
                .OrderByDescending(x => x.DaBan)
                .ThenByDescending(x => x.DoanhThu)
                .Take(5)
                .ToList();

            RepeaterTopSP.DataSource = topSP;
            RepeaterTopSP.DataBind();

            // 10 đơn hàng gần đây
            RepeaterDonHang.DataSource = dsDH.OrderByDescending(x => x.NgayDat).Take(10).ToList();
            RepeaterDonHang.DataBind();
        }

        protected void ddlNam_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadThongKe();
        }

        protected void btnXuatExcel_Click(object sender, EventArgs e)
        {
            var dsDH = LayDonHangTheoNam().OrderByDescending(x => x.NgayDat).ToList();

            StringBuilder sb = new StringBuilder();
            sb.Append('\uFEFF');
            sb.AppendLine("MaDH,TenKhach,SoDienThoai,DiaChi,NgayDat,TongTien");
            foreach (var dh in dsDH)
            {
                sb.AppendLine(string.Format("{0},\"{1}\",\"{2}\",\"{3}\",{4:dd/MM/yyyy},{5:0}",
                    dh.MaDH, dh.TenKhach, dh.SoDienThoai, dh.DiaChi, dh.NgayDat, dh.TongTien));
            }

            Response.Clear();
            Response.ContentType = "text/csv; charset=utf-8";
            Response.AddHeader("Content-Disposition", "attachment;filename=BaoCaoDoanhThu.csv");
            Response.ContentEncoding = Encoding.UTF8;
            Response.Write(sb.ToString());
            Response.End();
        }
    }
}
